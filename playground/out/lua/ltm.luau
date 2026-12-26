--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 11124
local _str_1 = _mglobals + 11128
local _str_2 = _mglobals + 11136
local _str_3 = _mglobals + 11145
local _str_4 = _mglobals + 11152
local _str_5 = _mglobals + 11159
local _str_6 = _mglobals + 11165
local _str_7 = _mglobals + 11174
local _str_8 = _mglobals + 11181
local _str_9 = _mglobals + 11187
luaT_typenames = _mglobals + 11200
local luaT_init_luaT_eventname = _mglobals + 11288
local _str_10 = _mglobals + 11424
local _str_11 = _mglobals + 11432
local _str_12 = _mglobals + 11443
local _str_13 = _mglobals + 11448
local _str_14 = _mglobals + 11455
local _str_15 = _mglobals + 11460
local _str_16 = _mglobals + 11466
local _str_17 = _mglobals + 11472
local _str_18 = _mglobals + 11478
local _str_19 = _mglobals + 11484
local _str_20 = _mglobals + 11490
local _str_21 = _mglobals + 11496
local _str_22 = _mglobals + 11502
local _str_23 = _mglobals + 11508
local _str_24 = _mglobals + 11513
local _str_25 = _mglobals + 11518
local _str_26 = _mglobals + 11527

-- void (ptr)
function luaT_init(a0: ptr): unknown
	local v0: ptr, v1lo: number, v1hi: number, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: number, v11: number, v12lo: number, v12hi: number, v13: boolean
	v0 = (a0 + 32)
	v1lo, v1hi = 0, 0
	while true do
		v2 = (luaT_init_luaT_eventname + bit32.arshift(bit32.lshift(v1lo, 32 - 32), 32 - 32) * 8)
		v3 = mread("ptr", v2)
		v4lo, v4hi = strlen(v3)
		v5 = luaS_newlstr(a0, v3, v4lo, v4hi)
		v6 = mread("ptr", v0)
		v7 = (v6 + 296)
		v8 = (v7 + bit32.arshift(bit32.lshift(v1lo, 32 - 32), 32 - 32) * 8)
		mwrite("ptr", v8, v5)
		v9 = (v5 + 9)
		v10 = mread("u8", v9)
		v11 = bit32.bor(v10, 32)
		mwrite("u8", v9, v11)
		v12lo, v12hi = bit32.band(v1lo + 1, 0xFFFFFFFF), bit32.band(v1hi + 0 + (v1lo + 1 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
		v13 = (v12lo == 17 and v12hi == 0)
		if v13 then
			break
		end
		v1lo, v1hi = v12lo, v12hi
	end
	return
end
_functab[466] = luaT_init
mwrite("u32", _mfunctab + 1860, 466)

-- ptr (ptr, i32, ptr)
function luaT_gettm(a0: ptr, a1: number, a2: ptr): ptr
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: number, v5: ptr, v6: number, v7: number, v8: number, v9: ptr
	v0 = luaH_getstr(a0, a2)
	v1 = (v0 + 8)
	v2 = mread("u32", v1)
	v3 = (v2 == 0)
	if v3 then
		v4 = bit32.band(bit32.lshift(1, a1), 4294967295)
		v5 = (a0 + 10)
		v6 = mread("u8", v5)
		v7 = bit32.band(v4, 255)
		v8 = bit32.bor(v6, v7)
		mwrite("u8", v5, v8)
		v9 = 0
	else
		v9 = v0
	end
	return v9
end
_functab[467] = luaT_gettm
mwrite("u32", _mfunctab + 1864, 467)

-- ptr (ptr, ptr, i32)
function luaT_gettmbyobj(a0: ptr, a1: ptr, a2: number): ptr
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9lo: number, v9hi: number, v10: ptr, v11: ptr, v12: ptr, v13: boolean, v14: ptr, v15: ptr, v16: ptr, v17lo: number, v17hi: number, v18: ptr, v19: ptr, v20: ptr, v21: ptr
	v0 = (a1 + 8)
	v1 = mread("u32", v0)
	if v1 == 5 then
		v2 = mread("ptr", a1)
		v3 = (v2 + 16)
		v11 = v3
	elseif v1 == 7 then
		v4 = mread("ptr", a1)
		v5 = (v4 + 16)
		v11 = v5
	else
		v6 = (a0 + 32)
		v7 = mread("ptr", v6)
		v8 = (v7 + 224)
		v9lo, v9hi = bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), 31)
		v10 = (v8 + bit32.arshift(bit32.lshift(v9lo, 32 - 32), 32 - 32) * 8)
		v11 = v10
	end
	v12 = mread("ptr", v11)
	v13 = (v12 == 0)
	if v13 then
		v21 = luaO_nilobject_
	else
		v14 = (a0 + 32)
		v15 = mread("ptr", v14)
		v16 = (v15 + 296)
		v17lo, v17hi = a2, 0
		v18 = (v16 + bit32.arshift(bit32.lshift(v17lo, 32 - 32), 32 - 32) * 8)
		v19 = mread("ptr", v18)
		v20 = luaH_getstr(v12, v19)
		v21 = v20
	end
	return v21
end
_functab[468] = luaT_gettmbyobj
mwrite("u32", _mfunctab + 1868, 468)

mwrite("u8", _str + 0, 110)
mwrite("u8", _str + 1, 105)
mwrite("u8", _str + 2, 108)
mwrite("u8", _str_1 + 0, 98)
mwrite("u8", _str_1 + 1, 111)
mwrite("u8", _str_1 + 2, 111)
mwrite("u8", _str_1 + 3, 108)
mwrite("u8", _str_1 + 4, 101)
mwrite("u8", _str_1 + 5, 97)
mwrite("u8", _str_1 + 6, 110)
mwrite("u8", _str_2 + 0, 117)
mwrite("u8", _str_2 + 1, 115)
mwrite("u8", _str_2 + 2, 101)
mwrite("u8", _str_2 + 3, 114)
mwrite("u8", _str_2 + 4, 100)
mwrite("u8", _str_2 + 5, 97)
mwrite("u8", _str_2 + 6, 116)
mwrite("u8", _str_2 + 7, 97)
mwrite("u8", _str_3 + 0, 110)
mwrite("u8", _str_3 + 1, 117)
mwrite("u8", _str_3 + 2, 109)
mwrite("u8", _str_3 + 3, 98)
mwrite("u8", _str_3 + 4, 101)
mwrite("u8", _str_3 + 5, 114)
mwrite("u8", _str_4 + 0, 115)
mwrite("u8", _str_4 + 1, 116)
mwrite("u8", _str_4 + 2, 114)
mwrite("u8", _str_4 + 3, 105)
mwrite("u8", _str_4 + 4, 110)
mwrite("u8", _str_4 + 5, 103)
mwrite("u8", _str_5 + 0, 116)
mwrite("u8", _str_5 + 1, 97)
mwrite("u8", _str_5 + 2, 98)
mwrite("u8", _str_5 + 3, 108)
mwrite("u8", _str_5 + 4, 101)
mwrite("u8", _str_6 + 0, 102)
mwrite("u8", _str_6 + 1, 117)
mwrite("u8", _str_6 + 2, 110)
mwrite("u8", _str_6 + 3, 99)
mwrite("u8", _str_6 + 4, 116)
mwrite("u8", _str_6 + 5, 105)
mwrite("u8", _str_6 + 6, 111)
mwrite("u8", _str_6 + 7, 110)
mwrite("u8", _str_7 + 0, 116)
mwrite("u8", _str_7 + 1, 104)
mwrite("u8", _str_7 + 2, 114)
mwrite("u8", _str_7 + 3, 101)
mwrite("u8", _str_7 + 4, 97)
mwrite("u8", _str_7 + 5, 100)
mwrite("u8", _str_8 + 0, 112)
mwrite("u8", _str_8 + 1, 114)
mwrite("u8", _str_8 + 2, 111)
mwrite("u8", _str_8 + 3, 116)
mwrite("u8", _str_8 + 4, 111)
mwrite("u8", _str_9 + 0, 117)
mwrite("u8", _str_9 + 1, 112)
mwrite("u8", _str_9 + 2, 118)
mwrite("u8", _str_9 + 3, 97)
mwrite("u8", _str_9 + 4, 108)
mwrite("ptr", luaT_typenames + 0, _str)
mwrite("ptr", luaT_typenames + 8, _str_1)
mwrite("ptr", luaT_typenames + 16, _str_2)
mwrite("ptr", luaT_typenames + 24, _str_3)
mwrite("ptr", luaT_typenames + 32, _str_4)
mwrite("ptr", luaT_typenames + 40, _str_5)
mwrite("ptr", luaT_typenames + 48, _str_6)
mwrite("ptr", luaT_typenames + 56, _str_2)
mwrite("ptr", luaT_typenames + 64, _str_7)
mwrite("ptr", luaT_typenames + 72, _str_8)
mwrite("ptr", luaT_typenames + 80, _str_9)
mwrite("ptr", luaT_init_luaT_eventname + 0, _str_10)
mwrite("ptr", luaT_init_luaT_eventname + 8, _str_11)
mwrite("ptr", luaT_init_luaT_eventname + 16, _str_12)
mwrite("ptr", luaT_init_luaT_eventname + 24, _str_13)
mwrite("ptr", luaT_init_luaT_eventname + 32, _str_14)
mwrite("ptr", luaT_init_luaT_eventname + 40, _str_15)
mwrite("ptr", luaT_init_luaT_eventname + 48, _str_16)
mwrite("ptr", luaT_init_luaT_eventname + 56, _str_17)
mwrite("ptr", luaT_init_luaT_eventname + 64, _str_18)
mwrite("ptr", luaT_init_luaT_eventname + 72, _str_19)
mwrite("ptr", luaT_init_luaT_eventname + 80, _str_20)
mwrite("ptr", luaT_init_luaT_eventname + 88, _str_21)
mwrite("ptr", luaT_init_luaT_eventname + 96, _str_22)
mwrite("ptr", luaT_init_luaT_eventname + 104, _str_23)
mwrite("ptr", luaT_init_luaT_eventname + 112, _str_24)
mwrite("ptr", luaT_init_luaT_eventname + 120, _str_25)
mwrite("ptr", luaT_init_luaT_eventname + 128, _str_26)
mwrite("u8", _str_10 + 0, 95)
mwrite("u8", _str_10 + 1, 95)
mwrite("u8", _str_10 + 2, 105)
mwrite("u8", _str_10 + 3, 110)
mwrite("u8", _str_10 + 4, 100)
mwrite("u8", _str_10 + 5, 101)
mwrite("u8", _str_10 + 6, 120)
mwrite("u8", _str_11 + 0, 95)
mwrite("u8", _str_11 + 1, 95)
mwrite("u8", _str_11 + 2, 110)
mwrite("u8", _str_11 + 3, 101)
mwrite("u8", _str_11 + 4, 119)
mwrite("u8", _str_11 + 5, 105)
mwrite("u8", _str_11 + 6, 110)
mwrite("u8", _str_11 + 7, 100)
mwrite("u8", _str_11 + 8, 101)
mwrite("u8", _str_11 + 9, 120)
mwrite("u8", _str_12 + 0, 95)
mwrite("u8", _str_12 + 1, 95)
mwrite("u8", _str_12 + 2, 103)
mwrite("u8", _str_12 + 3, 99)
mwrite("u8", _str_13 + 0, 95)
mwrite("u8", _str_13 + 1, 95)
mwrite("u8", _str_13 + 2, 109)
mwrite("u8", _str_13 + 3, 111)
mwrite("u8", _str_13 + 4, 100)
mwrite("u8", _str_13 + 5, 101)
mwrite("u8", _str_14 + 0, 95)
mwrite("u8", _str_14 + 1, 95)
mwrite("u8", _str_14 + 2, 101)
mwrite("u8", _str_14 + 3, 113)
mwrite("u8", _str_15 + 0, 95)
mwrite("u8", _str_15 + 1, 95)
mwrite("u8", _str_15 + 2, 97)
mwrite("u8", _str_15 + 3, 100)
mwrite("u8", _str_15 + 4, 100)
mwrite("u8", _str_16 + 0, 95)
mwrite("u8", _str_16 + 1, 95)
mwrite("u8", _str_16 + 2, 115)
mwrite("u8", _str_16 + 3, 117)
mwrite("u8", _str_16 + 4, 98)
mwrite("u8", _str_17 + 0, 95)
mwrite("u8", _str_17 + 1, 95)
mwrite("u8", _str_17 + 2, 109)
mwrite("u8", _str_17 + 3, 117)
mwrite("u8", _str_17 + 4, 108)
mwrite("u8", _str_18 + 0, 95)
mwrite("u8", _str_18 + 1, 95)
mwrite("u8", _str_18 + 2, 100)
mwrite("u8", _str_18 + 3, 105)
mwrite("u8", _str_18 + 4, 118)
mwrite("u8", _str_19 + 0, 95)
mwrite("u8", _str_19 + 1, 95)
mwrite("u8", _str_19 + 2, 109)
mwrite("u8", _str_19 + 3, 111)
mwrite("u8", _str_19 + 4, 100)
mwrite("u8", _str_20 + 0, 95)
mwrite("u8", _str_20 + 1, 95)
mwrite("u8", _str_20 + 2, 112)
mwrite("u8", _str_20 + 3, 111)
mwrite("u8", _str_20 + 4, 119)
mwrite("u8", _str_21 + 0, 95)
mwrite("u8", _str_21 + 1, 95)
mwrite("u8", _str_21 + 2, 117)
mwrite("u8", _str_21 + 3, 110)
mwrite("u8", _str_21 + 4, 109)
mwrite("u8", _str_22 + 0, 95)
mwrite("u8", _str_22 + 1, 95)
mwrite("u8", _str_22 + 2, 108)
mwrite("u8", _str_22 + 3, 101)
mwrite("u8", _str_22 + 4, 110)
mwrite("u8", _str_23 + 0, 95)
mwrite("u8", _str_23 + 1, 95)
mwrite("u8", _str_23 + 2, 108)
mwrite("u8", _str_23 + 3, 116)
mwrite("u8", _str_24 + 0, 95)
mwrite("u8", _str_24 + 1, 95)
mwrite("u8", _str_24 + 2, 108)
mwrite("u8", _str_24 + 3, 101)
mwrite("u8", _str_25 + 0, 95)
mwrite("u8", _str_25 + 1, 95)
mwrite("u8", _str_25 + 2, 99)
mwrite("u8", _str_25 + 3, 111)
mwrite("u8", _str_25 + 4, 110)
mwrite("u8", _str_25 + 5, 99)
mwrite("u8", _str_25 + 6, 97)
mwrite("u8", _str_25 + 7, 116)
mwrite("u8", _str_26 + 0, 95)
mwrite("u8", _str_26 + 1, 95)
mwrite("u8", _str_26 + 2, 99)
mwrite("u8", _str_26 + 3, 97)
mwrite("u8", _str_26 + 4, 108)
mwrite("u8", _str_26 + 5, 108)
