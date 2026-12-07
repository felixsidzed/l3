--!native
--!optimize 2

type ptr = number

-- @.str = private unnamed_addr constant [25 x i8] c"argc = %d | argv = 0x%x\0A\00", align 1
local _str = _mglobals + 0
local _vmwritetmp = {97, 114, 103, 99, 32, 61, 32, 37, 100, 32, 124, 32, 97, 114, 103, 118, 32, 61, 32, 48, 120, 37, 120, 10, 0}
for i = 1, 25 do mwrite("u8", _str + (i - 1) * 1, _vmwritetmp[i]) end
-- @.str.1 = private unnamed_addr constant [11 x i8] c"  #%d: %s\0A\00", align 1
local _str_1 = _mglobals + 25
local _vmwritetmp = {32, 32, 35, 37, 100, 58, 32, 37, 115, 10, 0}
for i = 1, 11 do mwrite("u8", _str_1 + (i - 1) * 1, _vmwritetmp[i]) end

-- i32 (i32, ptr)
function main(a0: number, a1: ptr): number
	local v0lo: number, v0hi: number
	local v1lo: number, v1hi: number = a1, 0
	local v2: number = bit32.band(v1lo, 4294967295)
	local v3: number = printf(_str, a0, v2)
	local v4: boolean = (bit32.arshift(bit32.lshift(a0, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v4 then
		local v5lo: number, v5hi: number = a0, 0
		v0lo, v0hi = 0, 0
		while true do
			local v6: ptr = (a1 + bit32.arshift(bit32.lshift(v0lo, 32 - 32), 32 - 32) * 8)
			local v7: ptr = mread("ptr", v6)
			local v8: number = bit32.band(v0lo, 4294967295)
			local v9: number = printf(_str_1, v8, v7)
			local v10lo: number, v10hi: number = bit32.band(v0lo + 1, 0xFFFFFFFF), bit32.band(v0hi + 0 + (v0lo + 1 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			local v11: boolean = (v10lo == v5lo and v10hi == v5hi)
			if v11 then
				break
			end
			v0lo, v0hi = v10lo, v10hi
		end
	end
	return 0
end
_functab[1] = main
mwrite("u32", _mfunctab + 0, 1)

