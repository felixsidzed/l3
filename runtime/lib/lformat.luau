--!strict
--!optimize 2

type ptr = number
type va_list = {any}

local HEX = "0123456789abcdef"

local function tou32(value: any): number
	if type(value) ~= "number" then
		return 0
	end

	return (value // 1) % 4294967296
end

local function toi32(value: any): number
	local v = tou32(value)
	return if v >= 2147483648 then v - 4294967296 else v
end

local function justify(body: string, width: number, left: boolean): string
	if #body >= width then
		return body
	elseif left then
		return body .. string.rep(" ", width - #body)
	end

	return string.rep(" ", width - #body) .. body
end

local function hexfloat(x: number, prec: number?, alt: boolean): string
	local lead = 1
	local frac = 0
	local exp = 0

	if x == 0 then
		lead = 0
	else
		local m, e = math.frexp(x)
		if e - 1 < -1022 then
			lead = 0
			exp = -1022
			frac = math.ldexp(x, 1074)
		else
			exp = e - 1
			frac = math.ldexp(m * 2 - 1, 52)
		end
	end

	local digits: {string} = {}
	local f = frac
	for i = 13, 1, -1 do
		local d = f % 16
		digits[i] = HEX:sub(d + 1, d + 1)
		f = (f - d) / 16
	end

	local hex = table.concat(digits)
	if prec ~= nil and prec < 13 then
		local unit = 2 ^ (4 * (13 - prec))
		local q = frac // unit
		local r = frac - q * unit
		local half = unit / 2

		if r > half or (r == half and q % 2 == 1) then
			q += 1
		end

		local limit = 16 ^ prec
		if q >= limit then
			q -= limit
			lead += 1
		end

		local qd: {string} = {}
		for i = prec, 1, -1 do
			local d = q % 16
			qd[i] = HEX:sub(d + 1, d + 1)
			q = (q - d) / 16
		end

		hex = table.concat(qd)
	elseif prec ~= nil then
		hex ..= string.rep("0", prec - 13)
	else
		hex = hex:gsub("0+$", "")
	end

	return "0x" .. tostring(lead) .. (if #hex > 0 or alt then "." .. hex else "") .. "p" .. (if exp < 0 then "-" else "+") .. tostring(math.abs(exp))
end

local function isspace(byte: number?): boolean
	return byte ~= nil and (byte == 32 or (byte >= 9 and byte <= 13))
end

return function(env: any, help: any)
	local function store2(addr: ptr, length: string, lo: number, hi: number)
		if length == "hh" then
			env.mwrite("u8", addr, lo % 256)
		elseif length == "h" then
			env.mwrite("u16", addr, lo % 65536)
		elseif length == "ll" or length == "j" then
			env.mwrite("u32", addr, lo)
			env.mwrite("u32", addr + 4, hi)
		else
			env.mwrite("u32", addr, lo)
		end
	end

	function help.format(pfmt: ptr, args: va_list): string
		local fmt: string = help.readcstr(pfmt)
		local out: {string} = {}
		local outlen = 0
		local ai = 1
		local pos = 1
		local n = #fmt

		local function emit(s: string)
			table.insert(out, s)
			outlen += #s
		end

		while pos <= n do
			local pct = fmt:find("%", pos, true)
			if not pct then
				emit(fmt:sub(pos))
				break
			end

			if pct > pos then
				emit(fmt:sub(pos, pct - 1))
			end

			local p = pct + 1
			local left, plus, space, alt, zero = false, false, false, false, false
			while true do
				local flag = fmt:sub(p, p)
				if flag == "-" then
					left = true
				elseif flag == "+" then
					plus = true
				elseif flag == " " then
					space = true
				elseif flag == "#" then
					alt = true
				elseif flag == "0" then
					zero = true
				else
					break
				end

				p += 1
			end

			local width = 0
			if fmt:sub(p, p) == "*" then
				width = toi32(args[ai])
				ai += 1
				p += 1

				if width < 0 then
					left = true
					width = -width
				end
			else
				local digits = fmt:match("^%d+", p)
				if digits then
					width = tonumber(digits) :: number
					p += #digits
				end
			end

			local prec: number? = nil
			if fmt:sub(p, p) == "." then
				p += 1
				if fmt:sub(p, p) == "*" then
					local v = toi32(args[ai])
					ai += 1
					p += 1

					if v >= 0 then
						prec = v
					end
				else
					local digits = fmt:match("^%d+", p)
					if digits then
						prec = tonumber(digits) :: number
						p += #digits
					else
						prec = 0
					end
				end
			end

			local length: string = fmt:match("^hh", p) or fmt:match("^ll", p) or fmt:match("^[hlLjzt]", p) or ""
			p += #length

			local conv = fmt:sub(p, p)
			pos = p + 1

			if conv == "" or not conv:find("^[diouxXeEfFgGaAcspn%%]$") then
				emit(fmt:sub(pct, p))
			elseif conv == "%" then
				emit("%")
			elseif conv == "c" then
				emit(justify(string.char(tou32(args[ai]) % 256), width, left))
				ai += 1
			elseif conv == "s" then
				local addr = args[ai]
				ai += 1

				local str = if addr == 0 or addr == nil then "(null)" else help.readcstr(addr, prec) :: string
				if prec ~= nil then
					str = str:sub(1, prec)
				end

				emit(justify(str, width, left))
			elseif conv == "p" then
				local addr = tou32(args[ai])
				ai += 1

				emit(justify(if addr == 0 then "(nil)" else "0x" .. help.tostr64(addr, 0, 16), width, left))
			elseif conv == "n" then
				local addr = args[ai]
				ai += 1

				if length == "hh" then
					env.mwrite("u8", addr, outlen % 256)
				elseif length == "h" then
					env.mwrite("u16", addr, outlen % 65536)
				elseif length == "ll" or length == "j" then
					env.mwrite("u32", addr, outlen)
					env.mwrite("u32", addr + 4, 0)
				else
					env.mwrite("u32", addr, outlen)
				end
			elseif conv == "e" or conv == "E" or conv == "f" or conv == "F" or conv == "g" or conv == "G" or conv == "a" or conv == "A" then
				local raw = args[ai]
				ai += 1

				local value = if type(raw) == "number" then raw else 0
				local lc = conv:lower()
				local upper = conv ~= lc
				local neg = value < 0 or (value == 0 and 1 / value < 0)
				local mag = math.abs(value)
				local finite = mag == mag and mag ~= math.huge

				local body: string
				if mag ~= mag then
					body = "nan"
				elseif mag == math.huge then
					body = "inf"
				elseif lc == "a" then
					body = hexfloat(mag, prec, alt)
				else
					body = string.format("%" .. (if alt then "#" else "") .. "." .. math.min(prec or 6, 99) .. lc, mag)
				end

				if upper then
					body = body:upper()
				end

				local lead = if neg then "-" elseif plus then "+" elseif space then " " else ""
				if lc == "a" and finite then
					lead ..= body:sub(1, 2)
					body = body:sub(3)
				end

				if zero and not left and finite and #lead + #body < width then
					body = string.rep("0", width - #lead - #body) .. body
				end

				emit(justify(lead .. body, width, left))
			else
				local signed = conv == "d" or conv == "i"
				local base = if conv == "o" then 8 elseif conv == "x" or conv == "X" then 16 else 10
				local neg = false
				local lo, hi = 0, 0

				if length == "ll" or length == "j" then
					lo = tou32(args[ai])
					hi = tou32(args[ai + 1])
					ai += 2

					if signed and hi >= 2147483648 then
						neg = true
						lo = (4294967296 - lo) % 4294967296
						hi = (4294967295 - hi + (if lo == 0 then 1 else 0)) % 4294967296
					end
				else
					local range = 2 ^ (if length == "hh" then 8 elseif length == "h" then 16 else 32)
					local v = tou32(args[ai]) % range
					ai += 1

					if signed and v >= range / 2 then
						neg = true
						v = range - v
					end

					lo = v
				end

				local digits: string = help.tostr64(lo, hi, base)
				if conv == "X" then
					digits = digits:upper()
				end

				local isZero = lo == 0 and hi == 0
				if prec ~= nil then
					if prec == 0 and isZero then
						digits = ""
					elseif #digits < prec then
						digits = string.rep("0", prec - #digits) .. digits
					end
				end

				local prefix = ""
				if signed then
					prefix = if neg then "-" elseif plus then "+" elseif space then " " else ""
				elseif alt then
					if (conv == "x" or conv == "X") and not isZero then
						prefix = if conv == "x" then "0x" else "0X"
					elseif conv == "o" and digits:sub(1, 1) ~= "0" then
						digits = "0" .. digits
					end
				end

				if zero and not left and prec == nil and #prefix + #digits < width then
					digits = string.rep("0", width - #prefix - #digits) .. digits
				end

				emit(justify(prefix .. digits, width, left))
			end
		end

		return table.concat(out)
	end

	function help.fmtscan(data: string, start: number, fmt: string, args: va_list): (number, number, boolean)
		local pos = start
		local count = 0
		local ai = 1
		local i = 1
		local n = #fmt
		local failed = false
		local eof = false

		local function skipSpace()
			while isspace(data:byte(pos + 1)) do
				pos += 1
			end
		end

		while i <= n and not failed do
			local c = fmt:byte(i) :: number

			if isspace(c) then
				skipSpace()
				i += 1
			elseif c ~= 37 then
				local d = data:byte(pos + 1)
				if d == nil then
					eof = true
					failed = true
				elseif d ~= c then
					failed = true
				else
					pos += 1
					i += 1
				end
			else
				i += 1

				local suppress = false
				if fmt:byte(i) == 42 then
					suppress = true
					i += 1
				end

				local width = 0
				local digits = fmt:match("^%d+", i)
				if digits then
					width = tonumber(digits) :: number
					i += #digits
				end

				local length: string = fmt:match("^hh", i) or fmt:match("^ll", i) or fmt:match("^[hlLjzt]", i) or ""
				i += #length

				local conv = fmt:sub(i, i)
				i += 1

				if conv == "%" then
					skipSpace()
					local d = data:byte(pos + 1)
					if d == nil then
						eof = true
						failed = true
					elseif d ~= 37 then
						failed = true
					else
						pos += 1
					end
				elseif conv == "n" then
					if not suppress then
						store2(args[ai], length, pos - start, 0)
						ai += 1
					end
				elseif conv == "c" then
					local w = if width > 0 then width else 1
					local chunk = data:sub(pos + 1, pos + w)

					if #chunk < w then
						failed = true
						eof = true
					else
						if not suppress then
							env.mwrite("raw", args[ai], chunk)
							ai += 1
							count += 1
						end

						pos += w
					end
				elseif conv == "s" then
					skipSpace()
					local token = data:match("^%S+", pos + 1)

					if token == nil then
						failed = true
						eof = true
					else
						if width > 0 then
							token = token:sub(1, width)
						end

						if not suppress then
							env.mwrite("raw", args[ai], token .. "\0")
							ai += 1
							count += 1
						end

						pos += #token
					end
				elseif conv == "[" then
					local negate = false
					if fmt:sub(i, i) == "^" then
						negate = true
						i += 1
					end

					local setStart = i
					if fmt:sub(i, i) == "]" then
						i += 1
					end

					while i <= n and fmt:sub(i, i) ~= "]" do
						i += 1
					end

					local chars = fmt:sub(setStart, i - 1)
					i += 1

					local allowed: {[number]: boolean} = {}
					local k = 1
					while k <= #chars do
						local a = chars:byte(k) :: number
						if chars:byte(k + 1) == 45 and k + 2 <= #chars then
							local b = chars:byte(k + 2) :: number
							for x = a, b do
								allowed[x] = true
							end

							k += 3
						else
							allowed[a] = true
							k += 1
						end
					end

					local q = pos
					local limit = if width > 0 then width else math.huge
					while q - pos < limit do
						local d = data:byte(q + 1)
						if d == nil or (allowed[d] == true) == negate then
							break
						end

						q += 1
					end

					if q == pos then
						failed = true
						eof = data:byte(pos + 1) == nil
					else
						if not suppress then
							env.mwrite("raw", args[ai], data:sub(pos + 1, q) .. "\0")
							ai += 1
							count += 1
						end

						pos = q
					end
				elseif conv == "d" or conv == "i" or conv == "u" or conv == "o" or conv == "x" or conv == "X" or conv == "p" then
					skipSpace()

					if data:byte(pos + 1) == nil then
						failed = true
						eof = true
					else
						local q = pos
						local limit = if width > 0 then width else math.huge
						local neg = false

						local d0 = data:byte(q + 1)
						if (d0 == 43 or d0 == 45) and q - pos < limit then
							neg = d0 == 45
							q += 1
						end

						local base = if conv == "o" then 8 elseif conv == "x" or conv == "X" or conv == "p" then 16 elseif conv == "i" then 0 else 10
						if (base == 0 or base == 16) and data:byte(q + 1) == 48 then
							local x = data:byte(q + 2)
							local d = data:byte(q + 3)
							if (x == 120 or x == 88) and d ~= nil and help.digitvalue(d) < 16 and q + 2 - pos < limit then
								q += 2
								base = 16
							elseif base == 0 then
								base = 8
							end
						elseif base == 0 then
							base = 10
						end

						local ds = q
						while q - pos < limit do
							local d = data:byte(q + 1)
							if d == nil or help.digitvalue(d) >= base then
								break
							end

							q += 1
						end

						if q == ds then
							failed = true
						else
							local lo: number, hi: number = help.parse64(data:sub(ds + 1, q), base)
							if neg then
								lo = (4294967296 - lo) % 4294967296
								hi = (4294967295 - hi + (if lo == 0 then 1 else 0)) % 4294967296
							end

							if not suppress then
								store2(args[ai], length, lo, hi)
								ai += 1
								count += 1
							end

							pos = q
						end
					end
				elseif conv == "e" or conv == "E" or conv == "f" or conv == "F" or conv == "g" or conv == "G" or conv == "a" or conv == "A" then
					skipSpace()

					local len: number = help.floattoken(data, pos + 1, width)
					if len == 0 then
						failed = true
						eof = data:byte(pos + 1) == nil
					else
						if not suppress then
							local value: number = help.parsedouble(data:sub(pos + 1, pos + len))
							if length == "l" or length == "L" then
								env.mwrite("f64", args[ai], value)
							else
								env.mwrite("f32", args[ai], value)
							end

							ai += 1
							count += 1
						end

						pos += len
					end
				else
					failed = true
				end
			end
		end

		return if count == 0 and eof then -1 else count, pos, eof
	end
end
