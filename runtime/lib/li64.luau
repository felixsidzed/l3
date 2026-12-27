--!strict
--!optimize 2

const TWO32 = 2^32
const TWO63 = 2^63
const TWO64 = 2^64

local function add64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local lo = alo + blo
	local carry = if lo >= TWO32 then 1 else 0
	return bit32.band(lo), bit32.band(ahi + bhi + carry)
end

local function sub64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local borrow = if alo < blo then 1 else 0
	return bit32.band(alo - blo), bit32.band(ahi - bhi - borrow)
end

local function neg64(lo: number, hi: number): (number, number)
	return sub64(0, 0, lo, hi)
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

-- shift amounts are taken modulo 64
local function shl64(lo: number, hi: number, shift: number): (number, number)
	shift = bit32.band(shift, 63)

	if shift == 0 then
		return lo, hi
	elseif shift >= 32 then
		return 0, bit32.lshift(lo, shift - 32)
	end

	return bit32.lshift(lo, shift), bit32.bor(bit32.lshift(hi, shift), bit32.rshift(lo, 32 - shift))
end

local function shr64(lo: number, hi: number, shift: number): (number, number)
	shift = bit32.band(shift, 63)

	if shift == 0 then
		return lo, hi
	elseif shift >= 32 then
		return bit32.rshift(hi, shift - 32), 0
	end

	return bit32.bor(bit32.rshift(lo, shift), bit32.lshift(hi, 32 - shift)), bit32.rshift(hi, shift)
end

local function sar64(lo: number, hi: number, shift: number): (number, number)
	shift = bit32.band(shift, 63)

	if shift == 0 then
		return lo, hi
	elseif shift >= 32 then
		return bit32.arshift(hi, shift - 32), bit32.arshift(hi, 31)
	end

	return bit32.bor(bit32.rshift(lo, shift), bit32.lshift(hi, 32 - shift)), bit32.arshift(hi, shift)
end

-- unsigned comparison: -1, 0 or 1
local function cmp64(alo: number, ahi: number, blo: number, bhi: number): number
	if ahi ~= bhi then
		return if ahi < bhi then -1 else 1
	elseif alo ~= blo then
		return if alo < blo then -1 else 1
	end

	return 0
end

-- signed comparison: flipping the sign bits maps signed order to unsigned order
local function cmpi64(alo: number, ahi: number, blo: number, bhi: number): number
	return cmp64(alo, bit32.bxor(ahi, 0x80000000), blo, bit32.bxor(bhi, 0x80000000))
end

-- full 64-bit product of two 32-bit words, using 16-bit limbs to stay exact
local function umul32(a: number, b: number): (number, number)
	local a0, a1 = bit32.band(a, 0xFFFF), bit32.rshift(a, 16)
	local b0, b1 = bit32.band(b, 0xFFFF), bit32.rshift(b, 16)

	local mid = a0 * b1 + a1 * b0
	local low = a0 * b0 + (mid % 65536) * 65536
	local hi = a1 * b1 + math.floor(mid / 65536) + math.floor(low / TWO32)

	return low % TWO32, hi
end

local function mul64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local lo, hi = umul32(alo, blo)
	local cross1 = umul32(alo, bhi)
	local cross2 = umul32(ahi, blo)

	return lo, bit32.band(hi + cross1 + cross2)
end

local function fptoui64(value: number): (number, number)
	if value ~= value or value <= 0 then
		return 0, 0
	elseif value >= TWO64 then
		return 0xFFFFFFFF, 0xFFFFFFFF
	end

	value = math.floor(value)

	local hi = math.floor(value / TWO32)
	local lo = value - hi * TWO32

	return bit32.band(lo), bit32.band(hi)
end

local function fptosi64(value: number): (number, number)
	if value ~= value then
		return 0, 0
	elseif value >= TWO63 then
		return 0xFFFFFFFF, 0x7FFFFFFF
	elseif value <= -TWO63 then
		return 0, 0x80000000
	elseif value < 0 then
		local lo, hi = fptoui64(-value)
		return neg64(lo, hi)
	end

	return fptoui64(value)
end

local function getbit64(lo: number, hi: number, index: number): number
	if index >= 32 then
		return bit32.band(bit32.rshift(hi, index - 32), 1)
	end

	return bit32.band(bit32.rshift(lo, index), 1)
end

local function setbit64(lo: number, hi: number, index: number): (number, number)
	if index >= 32 then
		hi = bit32.bor(hi, bit32.lshift(1, index - 32))
	else
		lo = bit32.bor(lo, bit32.lshift(1, index))
	end

	return lo, hi
end

local function udivmod64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number
): (number, number, number, number)
	if blo == 0 and bhi == 0 then
		error("integer division by zero", 2)
	end

	local qlo, qhi = 0, 0
	local rlo, rhi = 0, 0

	for i = 63, 0, -1 do
		local carry = bit32.rshift(rhi, 31)

		rlo, rhi = shl64(rlo, rhi, 1)
		rlo = bit32.bor(rlo, getbit64(alo, ahi, i))

		if carry ~= 0 or cmp64(rlo, rhi, blo, bhi) >= 0 then
			rlo, rhi = sub64(rlo, rhi, blo, bhi)
			qlo, qhi = setbit64(qlo, qhi, i)
		end
	end

	return qlo, qhi, rlo, rhi
end

local function udiv64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number
): (number, number)
	local qlo, qhi = udivmod64(alo, ahi, blo, bhi)
	return qlo, qhi
end

local function urem64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number
): (number, number)
	local _, _, rlo, rhi = udivmod64(alo, ahi, blo, bhi)
	return rlo, rhi
end

local function sdiv64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number
): (number, number)
	if blo == 0 and bhi == 0 then
		error("integer division by zero", 2)
	end

	local aneg = bit32.band(ahi, 0x80000000) ~= 0
	local bneg = bit32.band(bhi, 0x80000000) ~= 0

	if aneg then
		alo, ahi = neg64(alo, ahi)
	end

	if bneg then
		blo, bhi = neg64(blo, bhi)
	end

	local lo, hi = udiv64(alo, ahi, blo, bhi)

	if aneg ~= bneg then
		return neg64(lo, hi)
	end

	return lo, hi
end

local function srem64(
	alo: number,
	ahi: number,
	blo: number,
	bhi: number
): (number, number)
	if blo == 0 and bhi == 0 then
		error("integer division by zero", 2)
	end

	local aneg = bit32.band(ahi, 0x80000000) ~= 0
	local bneg = bit32.band(bhi, 0x80000000) ~= 0

	if aneg then
		alo, ahi = neg64(alo, ahi)
	end

	if bneg then
		blo, bhi = neg64(blo, bhi)
	end

	local lo, hi = urem64(alo, ahi, blo, bhi)

	if aneg then
		return neg64(lo, hi)
	end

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

	function env._i64_mul(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return mul64(alo, ahi, blo, bhi)
	end

	function env._i64_fptosi(value: number): (number, number)
		return fptosi64(value)
	end

	function env._i64_fptoui(value: number): (number, number)
		return fptoui64(value)
	end

	function env._i64_udiv(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return udiv64(alo, ahi, blo, bhi)
	end

	function env._i64_sdiv(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return sdiv64(alo, ahi, blo, bhi)
	end

	function env._i64_urem(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return urem64(alo, ahi, blo, bhi)
	end

	function env._i64_srem(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		return srem64(alo, ahi, blo, bhi)
	end
end
