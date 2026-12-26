--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 5040
local mathlib = _mglobals + 5048
local _str_1 = _mglobals + 5512
local _str_2 = _mglobals + 5515
local _str_3 = _mglobals + 5520
local _str_4 = _mglobals + 5525
local _str_5 = _mglobals + 5529
local _str_6 = _mglobals + 5533
local _str_7 = _mglobals + 5538
local _str_8 = _mglobals + 5543
local _str_9 = _mglobals + 5549
local _str_10 = _mglobals + 5554
local _str_11 = _mglobals + 5559
local _str_12 = _mglobals + 5564
local _str_13 = _mglobals + 5568
local _str_14 = _mglobals + 5572
local _str_15 = _mglobals + 5576
local _str_16 = _mglobals + 5582
local _str_17 = _mglobals + 5588
local _str_18 = _mglobals + 5594
local _str_19 = _mglobals + 5600
local _str_20 = _mglobals + 5604
local _str_21 = _mglobals + 5608
local _str_22 = _mglobals + 5612
local _str_23 = _mglobals + 5617
local _str_24 = _mglobals + 5621
local _str_25 = _mglobals + 5625
local _str_26 = _mglobals + 5632
local _str_27 = _mglobals + 5643
local _str_28 = _mglobals + 5648
local _str_29 = _mglobals + 5652
local _str_30 = _mglobals + 5657
local _str_31 = _mglobals + 5662
local _str_32 = _mglobals + 5666
local _str_33 = _mglobals + 5684

-- i32 (ptr)
function luaopen_math(a0: ptr): number
	luaL_register(a0, _str, mathlib)
	lua_pushnumber(a0, 3.141592653589793)
	lua_setfield(a0, 4294967294, _str_1)
	lua_pushnumber(a0, math.huge)
	lua_setfield(a0, 4294967294, _str_2)
	lua_getfield(a0, 4294967295, _str_3)
	lua_setfield(a0, 4294967294, _str_4)
	return 1
end
_functab[310] = luaopen_math
mwrite("u32", _mfunctab + 1236, 310)

-- i32 (ptr)
function math_abs(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = llvm_fabs_f64(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[311] = math_abs
mwrite("u32", _mfunctab + 1240, 311)

-- i32 (ptr)
function math_acos(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = acos(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[312] = math_acos
mwrite("u32", _mfunctab + 1244, 312)

-- i32 (ptr)
function math_asin(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = asin(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[313] = math_asin
mwrite("u32", _mfunctab + 1248, 313)

-- i32 (ptr)
function math_atan2(a0: ptr): number
	local v0: number, v1: number, v2: number
	v0 = luaL_checknumber(a0, 1)
	v1 = luaL_checknumber(a0, 2)
	v2 = atan2(v0, v1)
	lua_pushnumber(a0, v2)
	return 1
end
_functab[314] = math_atan2
mwrite("u32", _mfunctab + 1252, 314)

-- i32 (ptr)
function math_atan(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = atan(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[315] = math_atan
mwrite("u32", _mfunctab + 1256, 315)

-- i32 (ptr)
function math_ceil(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = llvm_ceil_f64(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[316] = math_ceil
mwrite("u32", _mfunctab + 1260, 316)

-- i32 (ptr)
function math_cosh(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = cosh(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[317] = math_cosh
mwrite("u32", _mfunctab + 1264, 317)

-- i32 (ptr)
function math_cos(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = cos(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[318] = math_cos
mwrite("u32", _mfunctab + 1268, 318)

-- i32 (ptr)
function math_deg(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = (v0 / 0.017453292519943295)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[319] = math_deg
mwrite("u32", _mfunctab + 1272, 319)

-- i32 (ptr)
function math_exp(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = exp(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[320] = math_exp
mwrite("u32", _mfunctab + 1276, 320)

-- i32 (ptr)
function math_floor(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = llvm_floor_f64(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[321] = math_floor
mwrite("u32", _mfunctab + 1280, 321)

-- i32 (ptr)
function math_fmod(a0: ptr): number
	local v0: number, v1: number, v2: number
	v0 = luaL_checknumber(a0, 1)
	v1 = luaL_checknumber(a0, 2)
	v2 = fmod(v0, v1)
	lua_pushnumber(a0, v2)
	return 1
end
_functab[322] = math_fmod
mwrite("u32", _mfunctab + 1284, 322)

-- i32 (ptr)
function math_frexp(a0: ptr): number
	local v0: ptr, v1: number, v2: number, v3: number, v4lo: number, v4hi: number
	_msp += (-_msp) % 4
	v0 = _msp
	_msp += 4
	llvm_lifetime_start_p0(v0)
	v1 = luaL_checknumber(a0, 1)
	v2 = frexp(v1, v0)
	lua_pushnumber(a0, v2)
	v3 = mread("u32", v0)
	v4lo, v4hi = bit32.arshift(bit32.lshift(v3, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v3, 32 - 32), 32 - 32), 31)
	lua_pushinteger(a0, v4lo, v4hi)
	llvm_lifetime_end_p0(v0)
	return 2
end
_functab[323] = math_frexp
mwrite("u32", _mfunctab + 1288, 323)

-- i32 (ptr)
function math_ldexp(a0: ptr): number
	local v0: number, v1lo: number, v1hi: number, v2: number, v3: number
	v0 = luaL_checknumber(a0, 1)
	v1lo, v1hi = luaL_checkinteger(a0, 2)
	v2 = bit32.band(v1lo, 4294967295)
	v3 = ldexp(v0, v2)
	lua_pushnumber(a0, v3)
	return 1
end
_functab[324] = math_ldexp
mwrite("u32", _mfunctab + 1292, 324)

-- i32 (ptr)
function math_log10(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = log10(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[325] = math_log10
mwrite("u32", _mfunctab + 1296, 325)

-- i32 (ptr)
function math_log(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = log(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[326] = math_log
mwrite("u32", _mfunctab + 1300, 326)

-- i32 (ptr)
function math_max(a0: ptr): number
	local v0: number, v1: number, v2: boolean, v3: number, v4: number, v5: number, v6: boolean, v7: number, v8: number, v9: boolean, v10: number
	v0 = lua_gettop(a0)
	v1 = luaL_checknumber(a0, 1)
	v2 = (bit32.arshift(bit32.lshift(v0, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(2, 32 - 32), 32 - 32))
	if v2 then
		v10 = v1
	else
		v3, v4 = v1, 2
		while true do
			v5 = luaL_checknumber(a0, v4)
			v6 = (v5 > v3)
			v7 = (if v6 then v5 else v3)
			v8 = bit32.band((v4 + 1), 4294967295)
			v9 = (v4 == v0)
			if v9 then
				v10 = v7
				break
			end
			v3, v4 = v7, v8
		end
	end
	lua_pushnumber(a0, v10)
	return 1
end
_functab[327] = math_max
mwrite("u32", _mfunctab + 1304, 327)

-- i32 (ptr)
function math_min(a0: ptr): number
	local v0: number, v1: number, v2: boolean, v3: number, v4: number, v5: number, v6: boolean, v7: number, v8: number, v9: boolean, v10: number
	v0 = lua_gettop(a0)
	v1 = luaL_checknumber(a0, 1)
	v2 = (bit32.arshift(bit32.lshift(v0, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(2, 32 - 32), 32 - 32))
	if v2 then
		v10 = v1
	else
		v3, v4 = v1, 2
		while true do
			v5 = luaL_checknumber(a0, v4)
			v6 = (v5 < v3)
			v7 = (if v6 then v5 else v3)
			v8 = bit32.band((v4 + 1), 4294967295)
			v9 = (v4 == v0)
			if v9 then
				v10 = v7
				break
			end
			v3, v4 = v7, v8
		end
	end
	lua_pushnumber(a0, v10)
	return 1
end
_functab[328] = math_min
mwrite("u32", _mfunctab + 1308, 328)

-- i32 (ptr)
function math_modf(a0: ptr): number
	local v0: number, v1: {[string]: any}, v2: number, v3: number
	v0 = luaL_checknumber(a0, 1)
	v1 = llvm_modf_f64(v0)
	v2 = v1[1]
	v3 = v1[2]
	lua_pushnumber(a0, v3)
	lua_pushnumber(a0, v2)
	return 2
end
_functab[329] = math_modf
mwrite("u32", _mfunctab + 1312, 329)

-- i32 (ptr)
function math_pow(a0: ptr): number
	local v0: number, v1: number, v2: number
	v0 = luaL_checknumber(a0, 1)
	v1 = luaL_checknumber(a0, 2)
	v2 = pow(v0, v1)
	lua_pushnumber(a0, v2)
	return 1
end
_functab[330] = math_pow
mwrite("u32", _mfunctab + 1316, 330)

-- i32 (ptr)
function math_rad(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = (v0 * 0.017453292519943295)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[331] = math_rad
mwrite("u32", _mfunctab + 1320, 331)

-- i32 (ptr)
function math_random(a0: ptr): number
	local v0: number, v1: number, v2: number, v3: number, v4: number, v5lo: number, v5hi: number, v6: number, v7: boolean, v8: number, v9: number, v10: number, v11: number, v12: number, v13lo: number, v13hi: number, v14: number, v15lo: number, v15hi: number, v16: number, v17: boolean, v18: number, v19: number, v20: number, v21: number, v22: number, v23: number, v24: number, v25: number, v26: number, v27: number
	v0 = rand()
	v1 = bit32.band(math.fmod(bit32.arshift(bit32.lshift(v0, 32 - 32), 32 - 32), bit32.arshift(bit32.lshift(2147483647, 32 - 32), 32 - 32)), 4294967295)
	v2 = bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32)
	v3 = (v2 / 2147483647.0)
	v4 = lua_gettop(a0)
	if v4 == 0 then
		lua_pushnumber(a0, v3)
		v27 = 1
	elseif v4 == 1 then
		v5lo, v5hi = luaL_checkinteger(a0, 1)
		v6 = bit32.band(v5lo, 4294967295)
		v7 = (bit32.arshift(bit32.lshift(v6, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
		if v7 then
		else
			v8 = luaL_argerror(a0, 1, _str_32)
		end
		v9 = bit32.arshift(bit32.lshift(v6, 32 - 32), 32 - 32)
		v10 = (v3 * v9)
		v11 = llvm_floor_f64(v10)
		v12 = (v11 + 1.0)
		lua_pushnumber(a0, v12)
		v27 = 1
	elseif v4 == 2 then
		v13lo, v13hi = luaL_checkinteger(a0, 1)
		v14 = bit32.band(v13lo, 4294967295)
		v15lo, v15hi = luaL_checkinteger(a0, 2)
		v16 = bit32.band(v15lo, 4294967295)
		v17 = (bit32.arshift(bit32.lshift(v14, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(v16, 32 - 32), 32 - 32))
		if v17 then
			v18 = luaL_argerror(a0, 2, _str_32)
		end
		v19 = bit32.band((v16 - v14), 4294967295)
		v20 = bit32.band((v19 + 1), 4294967295)
		v21 = bit32.arshift(bit32.lshift(v20, 32 - 32), 32 - 32)
		v22 = (v3 * v21)
		v23 = llvm_floor_f64(v22)
		v24 = bit32.arshift(bit32.lshift(v14, 32 - 32), 32 - 32)
		v25 = (v23 + v24)
		lua_pushnumber(a0, v25)
		v27 = 1
	else
		v26 = luaL_error(a0, _str_33)
		v27 = v26
	end
	return v27
end
_functab[332] = math_random
mwrite("u32", _mfunctab + 1324, 332)

-- i32 (ptr)
function math_randomseed(a0: ptr): number
	local v0lo: number, v0hi: number, v1: number
	v0lo, v0hi = luaL_checkinteger(a0, 1)
	v1 = bit32.band(v0lo, 4294967295)
	srand(v1)
	return 0
end
_functab[333] = math_randomseed
mwrite("u32", _mfunctab + 1328, 333)

-- i32 (ptr)
function math_sinh(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = sinh(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[334] = math_sinh
mwrite("u32", _mfunctab + 1332, 334)

-- i32 (ptr)
function math_sin(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = sin(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[335] = math_sin
mwrite("u32", _mfunctab + 1336, 335)

-- i32 (ptr)
function math_sqrt(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = sqrt(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[336] = math_sqrt
mwrite("u32", _mfunctab + 1340, 336)

-- i32 (ptr)
function math_tanh(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = tanh(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[337] = math_tanh
mwrite("u32", _mfunctab + 1344, 337)

-- i32 (ptr)
function math_tan(a0: ptr): number
	local v0: number, v1: number
	v0 = luaL_checknumber(a0, 1)
	v1 = tan(v0)
	lua_pushnumber(a0, v1)
	return 1
end
_functab[338] = math_tan
mwrite("u32", _mfunctab + 1348, 338)

mwrite("u8", _str + 0, 109)
mwrite("u8", _str + 1, 97)
mwrite("u8", _str + 2, 116)
mwrite("u8", _str + 3, 104)
mwrite("ptr", mathlib + 0, _str_5)
mwrite("ptr", mathlib + 8, 311)
mwrite("ptr", mathlib + 16, _str_6)
mwrite("ptr", mathlib + 24, 312)
mwrite("ptr", mathlib + 32, _str_7)
mwrite("ptr", mathlib + 40, 313)
mwrite("ptr", mathlib + 48, _str_8)
mwrite("ptr", mathlib + 56, 314)
mwrite("ptr", mathlib + 64, _str_9)
mwrite("ptr", mathlib + 72, 315)
mwrite("ptr", mathlib + 80, _str_10)
mwrite("ptr", mathlib + 88, 316)
mwrite("ptr", mathlib + 96, _str_11)
mwrite("ptr", mathlib + 104, 317)
mwrite("ptr", mathlib + 112, _str_12)
mwrite("ptr", mathlib + 120, 318)
mwrite("ptr", mathlib + 128, _str_13)
mwrite("ptr", mathlib + 136, 319)
mwrite("ptr", mathlib + 144, _str_14)
mwrite("ptr", mathlib + 152, 320)
mwrite("ptr", mathlib + 160, _str_15)
mwrite("ptr", mathlib + 168, 321)
mwrite("ptr", mathlib + 176, _str_3)
mwrite("ptr", mathlib + 184, 322)
mwrite("ptr", mathlib + 192, _str_16)
mwrite("ptr", mathlib + 200, 323)
mwrite("ptr", mathlib + 208, _str_17)
mwrite("ptr", mathlib + 216, 324)
mwrite("ptr", mathlib + 224, _str_18)
mwrite("ptr", mathlib + 232, 325)
mwrite("ptr", mathlib + 240, _str_19)
mwrite("ptr", mathlib + 248, 326)
mwrite("ptr", mathlib + 256, _str_20)
mwrite("ptr", mathlib + 264, 327)
mwrite("ptr", mathlib + 272, _str_21)
mwrite("ptr", mathlib + 280, 328)
mwrite("ptr", mathlib + 288, _str_22)
mwrite("ptr", mathlib + 296, 329)
mwrite("ptr", mathlib + 304, _str_23)
mwrite("ptr", mathlib + 312, 330)
mwrite("ptr", mathlib + 320, _str_24)
mwrite("ptr", mathlib + 328, 331)
mwrite("ptr", mathlib + 336, _str_25)
mwrite("ptr", mathlib + 344, 332)
mwrite("ptr", mathlib + 352, _str_26)
mwrite("ptr", mathlib + 360, 333)
mwrite("ptr", mathlib + 368, _str_27)
mwrite("ptr", mathlib + 376, 334)
mwrite("ptr", mathlib + 384, _str_28)
mwrite("ptr", mathlib + 392, 335)
mwrite("ptr", mathlib + 400, _str_29)
mwrite("ptr", mathlib + 408, 336)
mwrite("ptr", mathlib + 416, _str_30)
mwrite("ptr", mathlib + 424, 337)
mwrite("ptr", mathlib + 432, _str_31)
mwrite("ptr", mathlib + 440, 338)
mwrite("u8", _str_1 + 0, 112)
mwrite("u8", _str_1 + 1, 105)
mwrite("u8", _str_2 + 0, 104)
mwrite("u8", _str_2 + 1, 117)
mwrite("u8", _str_2 + 2, 103)
mwrite("u8", _str_2 + 3, 101)
mwrite("u8", _str_3 + 0, 102)
mwrite("u8", _str_3 + 1, 109)
mwrite("u8", _str_3 + 2, 111)
mwrite("u8", _str_3 + 3, 100)
mwrite("u8", _str_4 + 0, 109)
mwrite("u8", _str_4 + 1, 111)
mwrite("u8", _str_4 + 2, 100)
mwrite("u8", _str_5 + 0, 97)
mwrite("u8", _str_5 + 1, 98)
mwrite("u8", _str_5 + 2, 115)
mwrite("u8", _str_6 + 0, 97)
mwrite("u8", _str_6 + 1, 99)
mwrite("u8", _str_6 + 2, 111)
mwrite("u8", _str_6 + 3, 115)
mwrite("u8", _str_7 + 0, 97)
mwrite("u8", _str_7 + 1, 115)
mwrite("u8", _str_7 + 2, 105)
mwrite("u8", _str_7 + 3, 110)
mwrite("u8", _str_8 + 0, 97)
mwrite("u8", _str_8 + 1, 116)
mwrite("u8", _str_8 + 2, 97)
mwrite("u8", _str_8 + 3, 110)
mwrite("u8", _str_8 + 4, 50)
mwrite("u8", _str_9 + 0, 97)
mwrite("u8", _str_9 + 1, 116)
mwrite("u8", _str_9 + 2, 97)
mwrite("u8", _str_9 + 3, 110)
mwrite("u8", _str_10 + 0, 99)
mwrite("u8", _str_10 + 1, 101)
mwrite("u8", _str_10 + 2, 105)
mwrite("u8", _str_10 + 3, 108)
mwrite("u8", _str_11 + 0, 99)
mwrite("u8", _str_11 + 1, 111)
mwrite("u8", _str_11 + 2, 115)
mwrite("u8", _str_11 + 3, 104)
mwrite("u8", _str_12 + 0, 99)
mwrite("u8", _str_12 + 1, 111)
mwrite("u8", _str_12 + 2, 115)
mwrite("u8", _str_13 + 0, 100)
mwrite("u8", _str_13 + 1, 101)
mwrite("u8", _str_13 + 2, 103)
mwrite("u8", _str_14 + 0, 101)
mwrite("u8", _str_14 + 1, 120)
mwrite("u8", _str_14 + 2, 112)
mwrite("u8", _str_15 + 0, 102)
mwrite("u8", _str_15 + 1, 108)
mwrite("u8", _str_15 + 2, 111)
mwrite("u8", _str_15 + 3, 111)
mwrite("u8", _str_15 + 4, 114)
mwrite("u8", _str_16 + 0, 102)
mwrite("u8", _str_16 + 1, 114)
mwrite("u8", _str_16 + 2, 101)
mwrite("u8", _str_16 + 3, 120)
mwrite("u8", _str_16 + 4, 112)
mwrite("u8", _str_17 + 0, 108)
mwrite("u8", _str_17 + 1, 100)
mwrite("u8", _str_17 + 2, 101)
mwrite("u8", _str_17 + 3, 120)
mwrite("u8", _str_17 + 4, 112)
mwrite("u8", _str_18 + 0, 108)
mwrite("u8", _str_18 + 1, 111)
mwrite("u8", _str_18 + 2, 103)
mwrite("u8", _str_18 + 3, 49)
mwrite("u8", _str_18 + 4, 48)
mwrite("u8", _str_19 + 0, 108)
mwrite("u8", _str_19 + 1, 111)
mwrite("u8", _str_19 + 2, 103)
mwrite("u8", _str_20 + 0, 109)
mwrite("u8", _str_20 + 1, 97)
mwrite("u8", _str_20 + 2, 120)
mwrite("u8", _str_21 + 0, 109)
mwrite("u8", _str_21 + 1, 105)
mwrite("u8", _str_21 + 2, 110)
mwrite("u8", _str_22 + 0, 109)
mwrite("u8", _str_22 + 1, 111)
mwrite("u8", _str_22 + 2, 100)
mwrite("u8", _str_22 + 3, 102)
mwrite("u8", _str_23 + 0, 112)
mwrite("u8", _str_23 + 1, 111)
mwrite("u8", _str_23 + 2, 119)
mwrite("u8", _str_24 + 0, 114)
mwrite("u8", _str_24 + 1, 97)
mwrite("u8", _str_24 + 2, 100)
mwrite("u8", _str_25 + 0, 114)
mwrite("u8", _str_25 + 1, 97)
mwrite("u8", _str_25 + 2, 110)
mwrite("u8", _str_25 + 3, 100)
mwrite("u8", _str_25 + 4, 111)
mwrite("u8", _str_25 + 5, 109)
mwrite("u8", _str_26 + 0, 114)
mwrite("u8", _str_26 + 1, 97)
mwrite("u8", _str_26 + 2, 110)
mwrite("u8", _str_26 + 3, 100)
mwrite("u8", _str_26 + 4, 111)
mwrite("u8", _str_26 + 5, 109)
mwrite("u8", _str_26 + 6, 115)
mwrite("u8", _str_26 + 7, 101)
mwrite("u8", _str_26 + 8, 101)
mwrite("u8", _str_26 + 9, 100)
mwrite("u8", _str_27 + 0, 115)
mwrite("u8", _str_27 + 1, 105)
mwrite("u8", _str_27 + 2, 110)
mwrite("u8", _str_27 + 3, 104)
mwrite("u8", _str_28 + 0, 115)
mwrite("u8", _str_28 + 1, 105)
mwrite("u8", _str_28 + 2, 110)
mwrite("u8", _str_29 + 0, 115)
mwrite("u8", _str_29 + 1, 113)
mwrite("u8", _str_29 + 2, 114)
mwrite("u8", _str_29 + 3, 116)
mwrite("u8", _str_30 + 0, 116)
mwrite("u8", _str_30 + 1, 97)
mwrite("u8", _str_30 + 2, 110)
mwrite("u8", _str_30 + 3, 104)
mwrite("u8", _str_31 + 0, 116)
mwrite("u8", _str_31 + 1, 97)
mwrite("u8", _str_31 + 2, 110)
mwrite("u8", _str_32 + 0, 105)
mwrite("u8", _str_32 + 1, 110)
mwrite("u8", _str_32 + 2, 116)
mwrite("u8", _str_32 + 3, 101)
mwrite("u8", _str_32 + 4, 114)
mwrite("u8", _str_32 + 5, 118)
mwrite("u8", _str_32 + 6, 97)
mwrite("u8", _str_32 + 7, 108)
mwrite("u8", _str_32 + 8, 32)
mwrite("u8", _str_32 + 9, 105)
mwrite("u8", _str_32 + 10, 115)
mwrite("u8", _str_32 + 11, 32)
mwrite("u8", _str_32 + 12, 101)
mwrite("u8", _str_32 + 13, 109)
mwrite("u8", _str_32 + 14, 112)
mwrite("u8", _str_32 + 15, 116)
mwrite("u8", _str_32 + 16, 121)
mwrite("u8", _str_33 + 0, 119)
mwrite("u8", _str_33 + 1, 114)
mwrite("u8", _str_33 + 2, 111)
mwrite("u8", _str_33 + 3, 110)
mwrite("u8", _str_33 + 4, 103)
mwrite("u8", _str_33 + 5, 32)
mwrite("u8", _str_33 + 6, 110)
mwrite("u8", _str_33 + 7, 117)
mwrite("u8", _str_33 + 8, 109)
mwrite("u8", _str_33 + 9, 98)
mwrite("u8", _str_33 + 10, 101)
mwrite("u8", _str_33 + 11, 114)
mwrite("u8", _str_33 + 12, 32)
mwrite("u8", _str_33 + 13, 111)
mwrite("u8", _str_33 + 14, 102)
mwrite("u8", _str_33 + 15, 32)
mwrite("u8", _str_33 + 16, 97)
mwrite("u8", _str_33 + 17, 114)
mwrite("u8", _str_33 + 18, 103)
mwrite("u8", _str_33 + 19, 117)
mwrite("u8", _str_33 + 20, 109)
mwrite("u8", _str_33 + 21, 101)
mwrite("u8", _str_33 + 22, 110)
mwrite("u8", _str_33 + 23, 116)
mwrite("u8", _str_33 + 24, 115)
