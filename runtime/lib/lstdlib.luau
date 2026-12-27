--!strict
--!optimize 2

type ptr = number

const process = (require :: any)("@merry/process")

local function isSpace(byte: number): boolean
	return byte == 32 or (byte >= 9 and byte <= 13)
end

local function floatToken(s: string, start: number, maxlen: number): number
	local limit = #s
	if maxlen > 0 and start + maxlen - 1 < limit then
		limit = start + maxlen - 1
	end

	local p = start
	local c = s:sub(p, p)
	if p <= limit and (c == "+" or c == "-") then
		p += 1
	end

	local rest = s:sub(p, limit):lower()
	local sign = p - start

	if rest:sub(1, 3) == "inf" then
		return sign + (if rest:sub(1, 8) == "infinity" then 8 else 3)
	elseif rest:sub(1, 3) == "nan" then
		local n = sign + 3
		if rest:sub(4, 4) == "(" then
			local close = rest:find(")", 5, true)
			if close and rest:sub(5, close - 1):find("^[%w_]*$") then
				n = sign + close
			end
		end

		return n
	end

	if rest:sub(1, 2) == "0x" then
		local q = 3
		local digits = 0
		while rest:sub(q, q):find("^%x$") do
			q += 1
			digits += 1
		end

		if rest:sub(q, q) == "." then
			local q2 = q + 1
			local frac = 0
			while rest:sub(q2, q2):find("^%x$") do
				q2 += 1
				frac += 1
			end

			if digits + frac > 0 then
				q = q2
				digits += frac
			end
		end

		if digits == 0 then
			return sign + 1
		end

		if rest:sub(q, q) == "p" then
			local q2 = q + 1
			local e = rest:sub(q2, q2)
			if e == "+" or e == "-" then
				q2 += 1
			end

			if rest:sub(q2, q2):find("^%d$") then
				while rest:sub(q2, q2):find("^%d$") do
					q2 += 1
				end

				q = q2
			end
		end

		return sign + q - 1
	end

	local q = 1
	local digits = 0
	while rest:sub(q, q):find("^%d$") do
		q += 1
		digits += 1
	end

	if rest:sub(q, q) == "." then
		local q2 = q + 1
		local frac = 0
		while rest:sub(q2, q2):find("^%d$") do
			q2 += 1
			frac += 1
		end

		if digits + frac > 0 then
			q = q2
			digits += frac
		end
	end

	if digits == 0 then
		return 0
	end

	if rest:sub(q, q) == "e" then
		local q2 = q + 1
		local e = rest:sub(q2, q2)
		if e == "+" or e == "-" then
			q2 += 1
		end

		if rest:sub(q2, q2):find("^%d$") then
			while rest:sub(q2, q2):find("^%d$") do
				q2 += 1
			end

			q = q2
		end
	end

	return sign + q - 1
end

local function parseDouble(token: string): number
	local neg = false
	local s = token
	local first = s:sub(1, 1)
	if first == "-" then
		neg = true
		s = s:sub(2)
	elseif first == "+" then
		s = s:sub(2)
	end

	local lower = s:lower()
	local value: number
	if lower:sub(1, 3) == "inf" then
		value = math.huge
	elseif lower:sub(1, 3) == "nan" then
		value = 0 / 0
	elseif lower:sub(1, 2) == "0x" then
		local mant = 0
		local exp = 0
		local dot = false

		local i = 3
		while i <= #lower do
			local ch = lower:sub(i, i)
			if ch:find("^%x$") then
				mant = mant * 16 + (tonumber(ch, 16) :: number)
				if dot then
					exp -= 4
				end
			elseif ch == "." and not dot then
				dot = true
			else
				if ch == "p" then
					exp += tonumber(lower:sub(i + 1)) or 0
				end

				break
			end

			i += 1
		end

		value = math.ldexp(mant, exp)
	else
		value = tonumber(s) or 0
	end

	return if neg then -value else value
end

return function(env: {[string]: any}, help: any)
	help.floattoken = floatToken
	help.parsedouble = parseDouble

	local f32 = buffer.create(4)
	local function tof32(x: number): number
		buffer.writef32(f32, 0, x)
		return buffer.readf32(f32, 0)
	end

	local function skipSpace(p: ptr): ptr
		while isSpace(env.mread("u8", p)) do
			p += 1
		end

		return p
	end

	local function readWindow(p: ptr): string
		local parts: {string} = {}
		while true do
			local c: number = env.mread("u8", p)
			if (c >= 48 and c <= 57) or (c >= 65 and c <= 90) or (c >= 97 and c <= 122) or c == 46 or c == 43 or c == 45 or c == 40 or c == 41 or c == 95 then
				table.insert(parts, string.char(c))
				p += 1
			else
				break
			end
		end

		return table.concat(parts)
	end

	-- returns negative, lo, hi, overflow
	local function parseInt(nptr: ptr, endptr: ptr, base: number): (boolean, number, number, boolean)
		local function finish(p: ptr)
			if endptr ~= 0 then
				env.mwrite("u32", endptr, p)
			end
		end

		if base == 1 or base < 0 or base > 36 then
			env.set_errno(22) -- EINVAL
			finish(nptr)
			return false, 0, 0, false
		end

		local p = skipSpace(nptr)
		local neg = false
		local c: number = env.mread("u8", p)
		if c == 43 or c == 45 then
			neg = c == 45
			p += 1
		end

		if (base == 0 or base == 16) and env.mread("u8", p) == 48 then
			local x: number = env.mread("u8", p + 1)
			local d: number = env.mread("u8", p + 2)
			if (x == 120 or x == 88) and help.digitvalue(d) < 16 then
				p += 2
				base = 16
			elseif base == 0 then
				base = 8
			end
		elseif base == 0 then
			base = 10
		end

		local digits: {string} = {}
		while true do
			local d: number = env.mread("u8", p)
			if help.digitvalue(d) >= base then
				break
			end

			table.insert(digits, string.char(d))
			p += 1
		end

		if #digits == 0 then
			finish(nptr)
			return false, 0, 0, false
		end

		finish(p)

		local lo: number, hi: number, overflow: boolean = help.parse64(table.concat(digits), base)
		return neg, lo, hi, overflow
	end

	local function negate64(lo: number, hi: number): (number, number)
		local nlo = (4294967296 - lo) % 4294967296
		local nhi = (4294967295 - hi + (if lo == 0 then 1 else 0)) % 4294967296
		return nlo, nhi
	end

	function env.strtol(nptr: ptr, endptr: ptr, base: number): number
		local neg, lo, hi, overflow = parseInt(nptr, endptr, base)

		if neg then
			if overflow or hi ~= 0 or lo > 2147483648 then
				env.set_errno(34) -- ERANGE
				return -2147483648
			end

			return -lo
		end

		if overflow or hi ~= 0 or lo > 2147483647 then
			env.set_errno(34) -- ERANGE
			return 2147483647
		end

		return lo
	end

	function env.strtoul(nptr: ptr, endptr: ptr, base: number): number
		local neg, lo, hi, overflow = parseInt(nptr, endptr, base)

		if overflow or hi ~= 0 then
			env.set_errno(34) -- ERANGE
			return 4294967295
		end

		return if neg then (4294967296 - lo) % 4294967296 else lo
	end

	function env.strtoll(nptr: ptr, endptr: ptr, base: number): (number, number)
		local neg, lo, hi, overflow = parseInt(nptr, endptr, base)

		if neg then
			if overflow or hi > 2147483648 or (hi == 2147483648 and lo > 0) then
				env.set_errno(34) -- ERANGE
				return 0, 2147483648
			end

			return negate64(lo, hi)
		end

		if overflow or hi >= 2147483648 then
			env.set_errno(34) -- ERANGE
			return 4294967295, 2147483647
		end

		return lo, hi
	end

	function env.strtoull(nptr: ptr, endptr: ptr, base: number): (number, number)
		local neg, lo, hi, overflow = parseInt(nptr, endptr, base)

		if overflow then
			env.set_errno(34) -- ERANGE
			return 4294967295, 4294967295
		end

		if neg then
			return negate64(lo, hi)
		end

		return lo, hi
	end

	env.strtoimax = env.strtoll
	env.strtoumax = env.strtoull

	local function strtod(nptr: ptr, endptr: ptr): (number, string)
		local p = skipSpace(nptr)
		local window = readWindow(p)
		local len = floatToken(window, 1, 0)

		if len == 0 then
			if endptr ~= 0 then
				env.mwrite("u32", endptr, nptr)
			end

			return 0, ""
		end

		if endptr ~= 0 then
			env.mwrite("u32", endptr, p + len)
		end

		local token = window:sub(1, len)
		return parseDouble(token), token
	end

	local function nonzero(token: string): boolean
		local s = token:lower()
		return s:match(if s:find("0x", 1, true) then "^[^p]*" else "^[^e]*"):find("[1-9a-f]") ~= nil
	end

	function env.strtod(nptr: ptr, endptr: ptr): number
		local value, token = strtod(nptr, endptr)
		local isInf = token:lower():find("inf", 1, true) ~= nil

		if (math.abs(value) == math.huge and not isInf) or (value == 0 and nonzero(token)) then
			env.set_errno(34) -- ERANGE
		end

		return value
	end

	function env.strtof(nptr: ptr, endptr: ptr): number
		local value, token = strtod(nptr, endptr)
		local isInf = token:lower():find("inf", 1, true) ~= nil
		local result = tof32(value)

		if (math.abs(result) == math.huge and not isInf) or (result == 0 and nonzero(token)) then
			env.set_errno(34) -- ERANGE
		end

		return result
	end

	env.strtold = env.strtod

	local envCache: {[string]: {value: string, addr: ptr}} = {}
	function env.getenv(name: ptr): ptr
		local key: string = help.readcstr(name)
		local value = process.getEnv(key)
		if type(value) ~= "string" then
			return 0
		end

		local cached = envCache[key]
		if cached and cached.value == value then
			return cached.addr
		end

		local addr: ptr = env.malloc(#value + 1)
		if addr ~= 0 then
			env.mwrite("raw", addr, value .. "\0")
			envCache[key] = {value = value, addr = addr}
		end

		return addr
	end

	function env.system(command: ptr): number
		if command == 0 then
			return 0
		end

		env.set_errno(38) -- ENOSYS
		return -1
	end

	function help.runatexit()
		while #help.atexit > 0 do
			assert(table.remove(help.atexit, 1))()
		end
	end

	function env.atexit(fn: ptr): number
		table.insert(help.atexit, 1, function()
			help.pfunc(fn)()
		end)

		return 0
	end

	function env.exit(status: number)
		help.runatexit()
		error(help.eexit(status))
	end

	function env._Exit(status: number)
		error(help.eexit(status))
	end
	env.quick_exit = env._Exit

	function env.abort()
		env.raise(6) -- SIGABRT
		error(help.eexit(3))
	end

	function env.getpid(): number
		return 1
	end

	function env.getuid(): number
		return 1000
	end

	function env.getgid(): number
		return 1000
	end

	local function toInt32(value: number): number
		value %= 4294967296
		return if value >= 2147483648 then value - 4294967296 else value
	end

	function env.qsort(base: ptr, count: number, size: number, compar: ptr)
		if count < 2 or size <= 0 then
			return
		end

		local cmp = help.pfunc(compar)
		local items: {string} = {}
		for i = 0, count - 1 do
			local item: string = env.mread("raw", base + i * size, size)
			items[i + 1] = item
		end

		local a: ptr = env.malloc(size)
		local b: ptr = env.malloc(size)
		if a == 0 or b == 0 then
			if a ~= 0 then
				env.free(a)
			end

			if b ~= 0 then
				env.free(b)
			end

			return
		end

		local function lessEqual(x: string, y: string): boolean
			env.mwrite("raw", a, x)
			env.mwrite("raw", b, y)
			return toInt32(cmp(a, b)) <= 0
		end

		local width = 1
		local src = items
		local dst: {string} = table.create(count, "")
		while width < count do
			local i = 1
			while i <= count do
				local mid = math.min(i + width, count + 1)
				local hi = math.min(i + 2 * width, count + 1)
				local l, r, k = i, mid, i

				while l < mid and r < hi do
					if lessEqual(src[l], src[r]) then
						dst[k] = src[l]
						l += 1
					else
						dst[k] = src[r]
						r += 1
					end

					k += 1
				end

				while l < mid do
					dst[k] = src[l]
					l += 1
					k += 1
				end

				while r < hi do
					dst[k] = src[r]
					r += 1
					k += 1
				end

				i += 2 * width
			end

			src, dst = dst, src
			width *= 2
		end

		env.free(a)
		env.free(b)
		env.mwrite("raw", base, table.concat(src))
	end

	function env.bsearch(key: ptr, base: ptr, count: number, size: number, compar: ptr): ptr
		local cmp = help.pfunc(compar)

		local lo, hi = 0, count - 1
		while lo <= hi do
			local mid = (lo + hi) // 2
			local addr = base + mid * size
			local result = toInt32(cmp(key, addr))

			if result == 0 then
				return addr
			elseif result < 0 then
				hi = mid - 1
			else
				lo = mid + 1
			end
		end

		return 0
	end
end
