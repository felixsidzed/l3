--!native
--!optimize 2

type ptr = number

-- @.str = private unnamed_addr constant [11 x i8] c"Sum: %lld\0A\00", align 1
local _str = _mglobals + 0
local _vmwritetmp = {83, 117, 109, 58, 32, 37, 108, 108, 100, 10, 0}
for i = 1, 11 do mwrite("u8", _str + (i - 1) * 1, _vmwritetmp[i]) end
-- @.str.1 = private unnamed_addr constant [15 x i8] c"Product: %llu\0A\00", align 1
local _str_1 = _mglobals + 11
local _vmwritetmp = {80, 114, 111, 100, 117, 99, 116, 58, 32, 37, 108, 108, 117, 10, 0}
for i = 1, 15 do mwrite("u8", _str_1 + (i - 1) * 1, _vmwritetmp[i]) end

-- i32 ()
function main(): number
	_mstack += (-_mstack) % 4
	local v0: ptr = _mstack
	_mstack += 4
	_mstack += (-_mstack) % 8
	local v1: ptr = _mstack
	_mstack += 8
	_mstack += (-_mstack) % 8
	local v2: ptr = _mstack
	_mstack += 8
	_mstack += (-_mstack) % 8
	local v3: ptr = _mstack
	_mstack += 8
	_mstack += (-_mstack) % 8
	local v4: ptr = _mstack
	_mstack += 8
	mwrite("u32", v0, 0)
	mwrite("u32", v1, 705032704)
	mwrite("u32", (v1 + 4), 1)
	mwrite("u32", v2, 3000000000)
	mwrite("u32", (v2 + 4), 0)
	local v5lo: number, v5hi: number = mread("u32", v1), mread("u32", (v1 + 4))
	local v6lo: number, v6hi: number = mread("u32", v2), mread("u32", (v2 + 4))
	local v7lo: number, v7hi: number = bit32.band(v5lo + v6lo, 0xFFFFFFFF), bit32.band(v5hi + v6hi + (v5lo + v6lo >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
	mwrite("u32", v3, v7lo)
	mwrite("u32", (v3 + 4), v7hi)
	local v8lo: number, v8hi: number = mread("u32", v1), mread("u32", (v1 + 4))
	local v9lo: number, v9hi: number = mread("u32", v2), mread("u32", (v2 + 4))
	local v10lo: number, v10hi: number = _i64_mul(v8lo, v8hi, v9lo, v9hi)
	mwrite("u32", v4, v10lo)
	mwrite("u32", (v4 + 4), v10hi)
	local v11lo: number, v11hi: number = mread("u32", v3), mread("u32", (v3 + 4))
	local v12: number = printf(_str, v11lo, v11hi)
	local v13lo: number, v13hi: number = mread("u32", v4), mread("u32", (v4 + 4))
	local v14: number = printf(_str_1, v13lo, v13hi)
	return 0
end
_functab[1] = main
mwrite("u32", _mfunctab + 0, 1)

