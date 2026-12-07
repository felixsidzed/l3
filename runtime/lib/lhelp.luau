--!strict
--!optimize 2

-- ????????????????????????????????????/

type ptr = number

local PAGESIZE = 4096
local DIGITS = "0123456789abcdef"

local function digitvalue(byte: number): number
	if byte >= 48 and byte <= 57 then
		return byte - 48
	elseif byte >= 97 and byte <= 122 then
		return byte - 87
	elseif byte >= 65 and byte <= 90 then
		return byte - 55
	end

	return 99
end

local function muladd64(lo: number, hi: number, base: number, add: number): (number, number, boolean)
	local l0 = lo % 65536
	local l1 = lo // 65536
	local l2 = hi % 65536
	local l3 = hi // 65536

	local t = l0 * base + add
	l0 = t % 65536
	t = l1 * base + t // 65536
	l1 = t % 65536
	t = l2 * base + t // 65536
	l2 = t % 65536
	t = l3 * base + t // 65536
	l3 = t % 65536

	return l0 + l1 * 65536, l2 + l3 * 65536, t >= 65536
end

local function tostr64(lo: number, hi: number, base: number): string
	local limbs = {lo % 65536, lo // 65536, hi % 65536, hi // 65536}
	local digits: {string} = {}

	repeat
		local rem = 0
		for i = 4, 1, -1 do
			local cur = rem * 65536 + limbs[i]
			limbs[i] = cur // base
			rem = cur % base
		end

		table.insert(digits, DIGITS:sub(rem + 1, rem + 1))
	until limbs[1] == 0 and limbs[2] == 0 and limbs[3] == 0 and limbs[4] == 0

	return table.concat(digits):reverse()
end

local function parse64(digits: string, base: number): (number, number, boolean)
	local lo = 0
	local hi = 0
	local overflow = false

	for i = 1, #digits do
		local o: boolean
		lo, hi, o = muladd64(lo, hi, base, digitvalue(digits:byte(i)))
		overflow = overflow or o
	end

	return lo, hi, overflow
end

return function(env: {[string]: any}, help: any)
	help.digitvalue = digitvalue
	help.muladd64 = muladd64
	help.tostr64 = tostr64
	help.parse64 = parse64

	function help.readraw(va: ptr, len: number): string
		if len <= 0 then
			return ""
		end

		local parts: {string} = {}
		while len > 0 do
			local n = math.min(len, PAGESIZE - va % PAGESIZE)
			local chunk: string = env.mread("string", va, n)
			table.insert(parts, chunk)
			va += n
			len -= n
		end

		return table.concat(parts)
	end

	function help.writeraw(va: ptr, data: string)
		local i = 1
		local len = #data
		while i <= len do
			local n = math.min(len - i + 1, PAGESIZE - va % PAGESIZE)
			env.mwrite("string", va, data:sub(i, i + n - 1))
			va += n
			i += n
		end
	end

	function help.fill(va: ptr, value: number, len: number)
		local chunk = string.char(value % 256)
		while len > 0 do
			local n = math.min(len, PAGESIZE - va % PAGESIZE)
			env.mwrite("string", va, string.rep(chunk, n))
			va += n
			len -= n
		end
	end

	function help.pfunc(fp: ptr): any
		local f = env._functab[(fp - env._mfunctab) // 4]
		assert(f ~= nil, `invalid function pointer {fp}`)
		return f
	end
end
