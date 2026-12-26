--!strict
--!optimize 2

local function add64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local lo = bit32.band(alo + blo)
	local carry = if lo < alo then 1 else 0
	local hi = bit32.band(ahi + bhi + carry)

	return lo, hi
end

local function sub64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local lo = bit32.band(alo - blo)
	local borrow = if alo < blo then 1 else 0
	local hi = bit32.band(ahi - bhi - borrow)

	return lo, hi
end

local function neg64(lo: number, hi: number): (number, number)
	lo = bit32.bnot(lo)
	hi = bit32.bnot(hi)

	return add64(lo, hi, 1, 0)
end

local function and64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	return bit32.band(alo, blo), bit32.band(ahi, bhi)
end

local function or64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	return bit32.bor(alo, blo), bit32.bor(ahi, bhi)
end

local function xor64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	return bit32.bxor(alo, blo), bit32.bxor(ahi, bhi)
end

local function not64(lo: number, hi: number): (number, number)
	return bit32.bnot(lo), bit32.bnot(hi)
end

local function shl64(lo: number, hi: number, shift: number): (number, number)
	shift = bit32.band(shift, 127)

	if shift == 0 then
		return lo, hi
	elseif shift >= 64 then
		return 0, 0
	elseif shift >= 32 then
		return 0, bit32.lshift(lo, shift - 32)
	end

	return bit32.lshift(lo, shift),
		bit32.bor(
			bit32.lshift(hi, shift),
			bit32.rshift(lo, 32 - shift)
		)
end

local function shr64(lo: number, hi: number, shift: number): (number, number)
	shift = bit32.band(shift, 127)

	if shift == 0 then
		return lo, hi
	elseif shift >= 64 then
		return 0, 0
	elseif shift >= 32 then
		return bit32.rshift(hi, shift - 32), 0
	end

	return bit32.bor(
		bit32.rshift(lo, shift),
		bit32.lshift(hi, 32 - shift)
	), bit32.rshift(hi, shift)
end

local function sar64(lo: number, hi: number, shift: number): (number, number)
	shift = bit32.band(shift, 127)

	local sign = bit32.band(hi, 0x80000000)

	if shift == 0 then
		return lo, hi
	elseif shift >= 64 then
		return 0, if sign ~= 0 then 0xFFFFFFFF else 0
	elseif shift >= 32 then
		return bit32.arshift(hi, shift - 32), if sign ~= 0 then 0xFFFFFFFF else 0
	end

	return bit32.bor(
		bit32.rshift(lo, shift),
		bit32.lshift(hi, 32 - shift)
	), bit32.arshift(hi, shift)
end

local function cmp64(alo: number, ahi: number, blo: number, bhi: number): number
	if ahi ~= bhi then
		return if ahi < bhi then -1 else 1
	end

	if alo ~= blo then
		return if alo < blo then -1 else 1
	end

	return 0
end

local function cmpi64(alo: number, ahi: number, blo: number, bhi: number): number
	local asign = bit32.band(ahi, 0x80000000)
	local bsign = bit32.band(bhi, 0x80000000)

	if asign ~= bsign then
		return if asign ~= 0 then -1 else 1
	end

	return cmp64(alo, ahi, blo, bhi)
end

local function mul64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local a0 = bit32.band(alo, 0xFFFF)
	local a1 = bit32.rshift(alo, 16)
	local b0 = bit32.band(blo, 0xFFFF)
	local b1 = bit32.rshift(blo, 16)

	local p0 = a0 * b0
	local p1 = a1 * b0
	local p2 = a0 * b1
	local p3 = a1 * b1

	local middle = bit32.rshift(p0, 16) + bit32.band(p1, 0xFFFF) + bit32.band(p2, 0xFFFF)

	local lo = bit32.bor(bit32.lshift(bit32.band(middle, 0xFFFF), 16), bit32.band(p0, 0xFFFF))
	local hi = bit32.band(p3 + bit32.rshift(p1, 16) + bit32.rshift(p2, 16) + bit32.rshift(middle, 16) + ahi * blo + alo * bhi)

	return lo, hi
end

return function(env: {[string]: any}, help: any)
	function env._i64_add(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return add64(alo, ahi, blo, bhi)
	end

	function env._i64_sub(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return sub64(alo, ahi, blo, bhi)
	end

	function env._i64_neg(lo: number, hi: number): (number, number)
		return neg64(lo, hi)
	end

	function env._i64_and(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return and64(alo, ahi, blo, bhi)
	end

	function env._i64_or(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return or64(alo, ahi, blo, bhi)
	end

	function env._i64_xor(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return xor64(alo, ahi, blo, bhi)
	end

	function env._i64_not(lo: number, hi: number): (number, number)
		return not64(lo, hi)
	end

	function env._i64_shl(lo: number, hi: number, shift: number): (number, number)
		return shl64(lo, hi, shift)
	end

	function env._i64_lshr(lo: number, hi: number, shift: number): (number, number)
		return shr64(lo, hi, shift)
	end

	function env._i64_ashr(lo: number, hi: number, shift: number): (number, number)
		return sar64(lo, hi, shift)
	end

	function env._i64_cmp(alo: number, ahi: number, blo: number, bhi: number): number
		return cmp64(alo, ahi, blo, bhi)
	end

	function env._i64_scmp(alo: number, ahi: number, blo: number, bhi: number): number
		return cmpi64(alo, ahi, blo, bhi)
	end

	function env._i64_mul(alo: number, ahi: number, blo: number, bhi: number): number
		return mul64(alo, ahi, blo, bhi)
	end
end
