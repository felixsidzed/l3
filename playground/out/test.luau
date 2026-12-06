--!native
--!optimize 2

type ptr = number

-- @.str = private unnamed_addr constant [11 x i8] c"output.txt\00", align 1
local _str = _mglobals + 0
local _vmwritetmp = {111, 117, 116, 112, 117, 116, 46, 116, 120, 116, 0}
for i = 1, 11 do mwrite("u8", _str + (i - 1) * 1, _vmwritetmp[i]) end
-- @.str.1 = private unnamed_addr constant [2 x i8] c"w\00", align 1
local _str_1 = _mglobals + 11
local _vmwritetmp = {119, 0}
for i = 1, 2 do mwrite("u8", _str_1 + (i - 1) * 1, _vmwritetmp[i]) end
-- @.str.2 = private unnamed_addr constant [5 x i8] c"hi2\0A\00", align 1
local _str_2 = _mglobals + 13
local _vmwritetmp = {104, 105, 50, 10, 0}
for i = 1, 5 do mwrite("u8", _str_2 + (i - 1) * 1, _vmwritetmp[i]) end
-- @.str.3 = private unnamed_addr constant [11 x i8] c"qwertyuiop\00", align 1
local _str_3 = _mglobals + 18
local _vmwritetmp = {113, 119, 101, 114, 116, 121, 117, 105, 111, 112, 0}
for i = 1, 11 do mwrite("u8", _str_3 + (i - 1) * 1, _vmwritetmp[i]) end
-- @.str.4 = private unnamed_addr constant [9 x i8] c"42 = %d\0A\00", align 1
local _str_4 = _mglobals + 29
local _vmwritetmp = {52, 50, 32, 61, 32, 37, 100, 10, 0}
for i = 1, 9 do mwrite("u8", _str_4 + (i - 1) * 1, _vmwritetmp[i]) end
-- @.str.5 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
local _str_5 = _mglobals + 38
local _vmwritetmp = {37, 115, 0}
for i = 1, 3 do mwrite("u8", _str_5 + (i - 1) * 1, _vmwritetmp[i]) end
-- @.str.6 = private unnamed_addr constant [12 x i8] c"file status\00", align 1
local _str_6 = _mglobals + 41
local _vmwritetmp = {102, 105, 108, 101, 32, 115, 116, 97, 116, 117, 115, 0}
for i = 1, 12 do mwrite("u8", _str_6 + (i - 1) * 1, _vmwritetmp[i]) end
-- @.str.7 = private unnamed_addr constant [35 x i8] c"lorem ipsum dolor sit amen o algo\0A\00", align 1
local _str_7 = _mglobals + 53
local _vmwritetmp = {108, 111, 114, 101, 109, 32, 105, 112, 115, 117, 109, 32, 100, 111, 108, 111, 114, 32, 115, 105, 116, 32, 97, 109, 101, 110, 32, 111, 32, 97, 108, 103, 111, 10, 0}
for i = 1, 35 do mwrite("u8", _str_7 + (i - 1) * 1, _vmwritetmp[i]) end
-- @.str.8 = private unnamed_addr constant [11 x i8] c"muber: %d\0A\00", align 1
local _str_8 = _mglobals + 88
local _vmwritetmp = {109, 117, 98, 101, 114, 58, 32, 37, 100, 10, 0}
for i = 1, 11 do mwrite("u8", _str_8 + (i - 1) * 1, _vmwritetmp[i]) end

-- i32 ()
function main(): number
	_mstack += (-_mstack) % 4
	local v0: ptr = _mstack
	_mstack += 4
	_mstack += (-_mstack) % 8
	local v1: ptr = _mstack
	_mstack += 8
	_mstack += (-_mstack) % 16
	local v2: ptr = _mstack
	_mstack += 64
	mwrite("u32", v0, 0)
	local v3: ptr = fopen(_str, _str_1)
	mwrite("u32", v1, v3)
	local v4: number = printf(_str_2)
	local v5: number = puts(_str_3)
	local v6: number = putchar(65)
	local v7: number = putchar(10)
	local v8: ptr = v2
	local v9: number = snprintf(v8, 64, _str_4, 42)
	local v10: ptr = mread("u32", stdout)
	local v11: ptr = v2
	local v12: number = fprintf(v10, _str_5, v11)
	perror(_str_6)
	local v13: ptr = mread("u32", v1)
	local v14: number = fputs(_str_7, v13)
	local v15: ptr = mread("u32", v1)
	local v16: number = fprintf(v15, _str_8, 123)
	local v17: ptr = mread("u32", v1)
	local v18: number = fclose(v17)
	return 0
end
_functab[1] = main
mwrite("u32", _mfunctab + 0, 1)

