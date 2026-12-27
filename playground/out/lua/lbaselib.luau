--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 496
local co_funcs = _mglobals + 512
local _str_1 = _mglobals + 624
local base_funcs = _mglobals + 632
local _str_2 = _mglobals + 1032
local _str_3 = _mglobals + 1040
local _str_4 = _mglobals + 1049
local _str_5 = _mglobals + 1056
local _str_6 = _mglobals + 1062
local _str_7 = _mglobals + 1065
local _str_8 = _mglobals + 1072
local _str_9 = _mglobals + 1081
local _str_10 = _mglobals + 1088
local _str_11 = _mglobals + 1103
local _str_12 = _mglobals + 1110
local _str_13 = _mglobals + 1116
local _str_14 = _mglobals + 1123
local _str_15 = _mglobals + 1131
local _str_16 = _mglobals + 1144
local _str_17 = _mglobals + 1153
local _str_18 = _mglobals + 1158
local _str_19 = _mglobals + 1169
local _str_20 = _mglobals + 1174
local _str_21 = _mglobals + 1180
local _str_22 = _mglobals + 1186
local _str_23 = _mglobals + 1195
local _str_24 = _mglobals + 1202
local _str_25 = _mglobals + 1209
local _str_26 = _mglobals + 1216
local _str_27 = _mglobals + 1224
local _str_28 = _mglobals + 1237
local _str_29 = _mglobals + 1246
local _str_30 = _mglobals + 1255
local _str_31 = _mglobals + 1260
local _str_32 = _mglobals + 1267
local _str_33 = _mglobals + 1274
local _str_34 = _mglobals + 1277
local luaB_collectgarbage_opts = _mglobals + 1296
local _str_35 = _mglobals + 1360
local _str_36 = _mglobals + 1365
local _str_37 = _mglobals + 1373
local _str_38 = _mglobals + 1381
local _str_39 = _mglobals + 1387
local _str_40 = _mglobals + 1392
local _str_41 = _mglobals + 1401
local luaB_collectgarbage_optsnum = _mglobals + 1412
local _str_42 = _mglobals + 1440
local _str_43 = _mglobals + 1467
local _str_44 = _mglobals + 1481
local _str_45 = _mglobals + 1483
local _str_46 = _mglobals + 1533
local _str_47 = _mglobals + 1545
local _str_48 = _mglobals + 1553
local _str_49 = _mglobals + 1579
local _str_50 = _mglobals + 1616
local _str_53 = _mglobals + 1659
local _str_54 = _mglobals + 1678
local _str_55 = _mglobals + 1730
local _str_56 = _mglobals + 1752
local _str_57 = _mglobals + 1788
local _str_58 = _mglobals + 1806
local _str_59 = _mglobals + 1817
local _str_60 = _mglobals + 1822
local _str_61 = _mglobals + 1828
local _str_62 = _mglobals + 1832
local _str_63 = _mglobals + 1839
local _str_64 = _mglobals + 1866
local _str_65 = _mglobals + 1892
local _str_66 = _mglobals + 1899
local _str_67 = _mglobals + 1906
local _str_68 = _mglobals + 1914
local _str_69 = _mglobals + 1921
local _str_70 = _mglobals + 1926
local _str_71 = _mglobals + 1932
local _str_72 = _mglobals + 1954
local _str_73 = _mglobals + 1973
local _str_74 = _mglobals + 2002
local statnames = _mglobals + 2032
local _str_75 = _mglobals + 2064
local _str_76 = _mglobals + 2091
local _str_77 = _mglobals + 2101
local _str_78 = _mglobals + 2108

-- i32 (ptr)
function luaopen_base(a0: ptr): number
	local v0: number
	lua_pushvalue(a0, 4294957294)
	lua_setfield(a0, 4294957294, _str_1)
	luaL_register(a0, _str_1, base_funcs)
	lua_pushlstring(a0, _str_2, 7, 0)
	lua_setfield(a0, 4294957294, _str_3)
	lua_pushcclosure(a0, 164, 0)
	lua_pushcclosure(a0, 163, 1)
	lua_setfield(a0, 4294967294, _str_4)
	lua_pushcclosure(a0, 166, 0)
	lua_pushcclosure(a0, 165, 1)
	lua_setfield(a0, 4294967294, _str_5)
	lua_createtable(a0, 0, 1)
	lua_pushvalue(a0, 4294967295)
	v0 = lua_setmetatable(a0, 4294967294)
	lua_pushlstring(a0, _str_6, 2, 0)
	lua_setfield(a0, 4294967294, _str_7)
	lua_pushcclosure(a0, 167, 1)
	lua_setfield(a0, 4294957294, _str_8)
	luaL_register(a0, _str, co_funcs)
	return 2
end
_functab[162] = luaopen_base
mwrite("u32", _mfunctab + 436, 162)

-- i32 (ptr)
function luaB_ipairs(a0: ptr): number
	luaL_checktype(a0, 1, 5)
	lua_pushvalue(a0, 4294957293)
	lua_pushvalue(a0, 1)
	lua_pushinteger(a0, 0, 0)
	return 3
end
_functab[163] = luaB_ipairs
mwrite("u32", _mfunctab + 440, 163)

-- i32 (ptr)
function ipairsaux(a0: ptr): number
	local v0lo: number, v0hi: number, v1: number, v2: number, v3lo: number, v3hi: number, v4: number, v5: boolean, v6: number
	v0lo, v0hi = luaL_checkinteger(a0, 2)
	v1 = bit32.band(v0lo, 4294967295)
	luaL_checktype(a0, 1, 5)
	v2 = bit32.band((v1 + 1), 4294967295)
	v3lo, v3hi = v2, bit32.arshift(v2, 31)
	lua_pushinteger(a0, v3lo, v3hi)
	lua_rawgeti(a0, 1, v2)
	v4 = lua_type(a0, 4294967295)
	v5 = (v4 == 0)
	v6 = (if v5 then 0 else 2)
	return v6
end
_functab[164] = ipairsaux
mwrite("u32", _mfunctab + 444, 164)

-- i32 (ptr)
function luaB_pairs(a0: ptr): number
	luaL_checktype(a0, 1, 5)
	lua_pushvalue(a0, 4294957293)
	lua_pushvalue(a0, 1)
	lua_pushnil(a0)
	return 3
end
_functab[165] = luaB_pairs
mwrite("u32", _mfunctab + 448, 165)

-- i32 (ptr)
function luaB_next(a0: ptr): number
	local v0: number, v1: boolean, v2: number
	luaL_checktype(a0, 1, 5)
	lua_settop(a0, 2)
	v0 = lua_next(a0, 1)
	v1 = (v0 == 0)
	if v1 then
		lua_pushnil(a0)
		v2 = 1
	else
		v2 = 2
	end
	return v2
end
_functab[166] = luaB_next
mwrite("u32", _mfunctab + 452, 166)

-- i32 (ptr)
function luaB_newproxy(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: number, v4: boolean, v5: number, v6: boolean, v7: number, v8: boolean, v9: number, v10: number, v11: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			lua_settop(a0, 1)
			v0 = lua_newuserdata(a0, 0, 0)
			v1 = lua_toboolean(a0, 1)
			v2 = (v1 == 0)
			if v2 then
				_dispatchPc = 8
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v3 = lua_type(a0, 1)
			v4 = (v3 == 1)
			if v4 then
				_dispatchPc = 6
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v5 = lua_getmetatable(a0, 1)
			v6 = (v5 == 0)
			if v6 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			lua_rawget(a0, 4294957293)
			v7 = lua_toboolean(a0, 4294967295)
			lua_settop(a0, 4294967294)
			v8 = (v7 == 0)
			if v8 then
				_dispatchPc = 4
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 4 then
			v9 = luaL_argerror(a0, 1, _str_64)
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v10 = lua_getmetatable(a0, 1)
			_dispatchPc = 7
		elseif _dispatchPc == 6 then
			lua_createtable(a0, 0, 0)
			lua_pushvalue(a0, 4294967295)
			lua_pushboolean(a0, 1)
			lua_rawset(a0, 4294957293)
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v11 = lua_setmetatable(a0, 2)
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			return 1
		end
	end
end
_functab[167] = luaB_newproxy
mwrite("u32", _mfunctab + 456, 167)

-- i32 (ptr)
function luaB_assert(a0: ptr): number
	local v0: number, v1: boolean, v2: ptr, v3: number, v4: number, v5: number
	luaL_checkany(a0, 1)
	v0 = lua_toboolean(a0, 1)
	v1 = (v0 == 0)
	if v1 then
		v2 = luaL_optlstring(a0, 2, _str_34, 0)
		v3 = luaL_error(a0, _str_33, v2)
		v5 = v3
	else
		v4 = lua_gettop(a0)
		v5 = v4
	end
	return v5
end
_functab[168] = luaB_assert
mwrite("u32", _mfunctab + 460, 168)

-- i32 (ptr)
function luaB_collectgarbage(a0: ptr): number
	local v0: number, v1lo: number, v1hi: number, v2: number, v3lo: number, v3hi: number, v4: ptr, v5: number, v6: number, v7: number, v8: number, v9: number, v10: number, v11: number, v12: number
	v0 = luaL_checkoption(a0, 1, _str_37, luaB_collectgarbage_opts)
	v1lo, v1hi = luaL_optinteger(a0, 2, 0, 0)
	v2 = bit32.band(v1lo, 4294967295)
	v3lo, v3hi = v0, bit32.arshift(v0, 31)
	v4 = (luaB_collectgarbage_optsnum + (bit32.bxor(v3lo, 2147483648) - 2147483648) * 4)
	v5 = mread("u32", v4)
	v6 = lua_gc(a0, v5, v2)
	if v5 == 3 then
		v7 = lua_gc(a0, 4, 0)
		v8 = (bit32.bxor(v6, 2147483648) - 2147483648)
		v9 = (bit32.bxor(v7, 2147483648) - 2147483648)
		v10 = (v9 * 0.0009765625)
		v11 = (v10 + v8)
		lua_pushnumber(a0, v11)
	elseif v5 == 5 then
		lua_pushboolean(a0, v6)
	else
		v12 = (bit32.bxor(v6, 2147483648) - 2147483648)
		lua_pushnumber(a0, v12)
	end
	return 1
end
_functab[169] = luaB_collectgarbage
mwrite("u32", _mfunctab + 464, 169)

-- i32 (ptr)
function luaB_dofile(a0: ptr): number
	local v0: ptr, v1: number, v2: number, v3: boolean, v4: number, v5: number, v6: number
	v0 = luaL_optlstring(a0, 1, 0, 0)
	v1 = lua_gettop(a0)
	v2 = luaL_loadfile(a0, v0)
	v3 = (v2 == 0)
	if v3 then
	else
		v4 = lua_error(a0)
	end
	lua_call(a0, 0, 4294967295)
	v5 = lua_gettop(a0)
	v6 = bit32.band((v5 - v1), 4294967295)
	return v6
end
_functab[170] = luaB_dofile
mwrite("u32", _mfunctab + 468, 170)

-- i32 (ptr)
function luaB_error(a0: ptr): number
	local v0lo: number, v0hi: number, v1: number, v2: number, v3: boolean, v4: boolean, v5: boolean, v6: number
	v0lo, v0hi = luaL_optinteger(a0, 2, 1, 0)
	v1 = bit32.band(v0lo, 4294967295)
	lua_settop(a0, 1)
	v2 = lua_isstring(a0, 1)
	v3 = (v2 ~= 0)
	v4 = ((bit32.bxor(v1, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
	v5 = (if v3 then v4 else false)
	if v5 then
		luaL_where(a0, v1)
		lua_pushvalue(a0, 1)
		lua_concat(a0, 2)
	end
	v6 = lua_error(a0)
	return v6
end
_functab[171] = luaB_error
mwrite("u32", _mfunctab + 472, 171)

-- i32 (ptr)
function luaB_gcinfo(a0: ptr): number
	local v0: number, v1lo: number, v1hi: number
	v0 = lua_gc(a0, 3, 0)
	v1lo, v1hi = v0, bit32.arshift(v0, 31)
	lua_pushinteger(a0, v1lo, v1hi)
	return 1
end
_functab[172] = luaB_gcinfo
mwrite("u32", _mfunctab + 476, 172)

-- i32 (ptr)
function luaB_getfenv(a0: ptr): number
	local v0: number, v1: boolean
	getfunc(a0, 1)
	v0 = lua_iscfunction(a0, 4294967295)
	v1 = (v0 == 0)
	if v1 then
		lua_getfenv(a0, 4294967295)
	else
		lua_pushvalue(a0, 4294957294)
	end
	return 1
end
_functab[173] = luaB_getfenv
mwrite("u32", _mfunctab + 480, 173)

-- i32 (ptr)
function luaB_getmetatable(a0: ptr): number
	local v0: number, v1: boolean, v2: number
	luaL_checkany(a0, 1)
	v0 = lua_getmetatable(a0, 1)
	v1 = (v0 == 0)
	if v1 then
		lua_pushnil(a0)
	else
		v2 = luaL_getmetafield(a0, 1, _str_46)
	end
	return 1
end
_functab[174] = luaB_getmetatable
mwrite("u32", _mfunctab + 484, 174)

-- i32 (ptr)
function luaB_loadfile(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: number
	v0 = luaL_optlstring(a0, 1, 0, 0)
	v1 = luaL_loadfile(a0, v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = 1
	else
		lua_pushnil(a0)
		lua_insert(a0, 4294967294)
		v3 = 2
	end
	return v3
end
_functab[175] = luaB_loadfile
mwrite("u32", _mfunctab + 488, 175)

-- i32 (ptr)
function luaB_load(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: number
	v0 = luaL_optlstring(a0, 2, _str_47, 0)
	luaL_checktype(a0, 1, 6)
	lua_settop(a0, 3)
	v1 = lua_load(a0, 192, 0, v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = 1
	else
		lua_pushnil(a0)
		lua_insert(a0, 4294967294)
		v3 = 2
	end
	return v3
end
_functab[176] = luaB_load
mwrite("u32", _mfunctab + 492, 176)

-- i32 (ptr)
function luaB_loadstring(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: number, v5: boolean, v6: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	llvm_lifetime_start_p0(v0)
	v1 = luaL_checklstring(a0, 1, v0)
	v2 = luaL_optlstring(a0, 2, v1, 0)
	v3lo, v3hi = mread("u32", v0), mread("u32", (v0 + 4))
	v4 = luaL_loadbuffer(a0, v1, v3lo, v3hi, v2)
	v5 = (v4 == 0)
	if v5 then
		v6 = 1
	else
		lua_pushnil(a0)
		lua_insert(a0, 4294967294)
		v6 = 2
	end
	llvm_lifetime_end_p0(v0)
	return v6
end
_functab[177] = luaB_loadstring
mwrite("u32", _mfunctab + 496, 177)

-- i32 (ptr)
function luaB_pcall(a0: ptr): number
	local v0: number, v1: number, v2: number, v3: boolean, v4: number, v5: number
	luaL_checkany(a0, 1)
	v0 = lua_gettop(a0)
	v1 = bit32.band((v0 + 4294967295), 4294967295)
	v2 = lua_pcall(a0, v1, 4294967295, 0)
	v3 = (v2 == 0)
	v4 = (v3 and 1 or 0)
	lua_pushboolean(a0, v4)
	lua_insert(a0, 1)
	v5 = lua_gettop(a0)
	return v5
end
_functab[178] = luaB_pcall
mwrite("u32", _mfunctab + 500, 178)

-- i32 (ptr)
function luaB_print(a0: ptr): number
	local v0: number, v1: boolean, v2: ptr, v3: boolean, v4: ptr, v5: number, v6: boolean, v7: number, v8: ptr, v9: boolean, v10: number, v11: ptr, v12: number, v13: ptr, v14: number, v15: number, v16: boolean, v17: ptr, v18: number, v19: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = lua_gettop(a0)
			lua_getfield(a0, 4294957294, _str_29)
			v1 = ((bit32.bxor(v0, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
			if v1 then
				_dispatchPc = 6
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			lua_pushvalue(a0, 4294967295)
			lua_pushvalue(a0, 1)
			lua_call(a0, 1, 1)
			v2 = lua_tolstring(a0, 4294967295, 0)
			v3 = (v2 == 0)
			if v3 then
				_dispatchPc = 5
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v4 = mread("ptr", stdout)
			v5 = fputs(v2, v4)
			lua_settop(a0, 4294967294)
			v6 = (v0 == 1)
			if v6 then
				_dispatchPc = 6
			else
				v7 = 2
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			lua_pushvalue(a0, 4294967295)
			lua_pushvalue(a0, v7)
			lua_call(a0, 1, 1)
			v8 = lua_tolstring(a0, 4294967295, 0)
			v9 = (v8 == 0)
			if v9 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v11 = mread("ptr", stdout)
			v12 = fputc(9, v11)
			v13 = mread("ptr", stdout)
			v14 = fputs(v8, v13)
			lua_settop(a0, 4294967294)
			v15 = bit32.band((v7 + 1), 4294967295)
			v16 = (v7 == v0)
			if v16 then
				_dispatchPc = 6
			else
				v7 = v15
				_dispatchPc = 3
			end
		elseif _dispatchPc == 5 then
			v10 = luaL_error(a0, _str_50)
			v19 = v10
			_dispatchPc = 7
		elseif _dispatchPc == 6 then
			v17 = mread("ptr", stdout)
			v18 = fputc(10, v17)
			v19 = 0
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			return v19
		end
	end
end
_functab[179] = luaB_print
mwrite("u32", _mfunctab + 504, 179)

-- i32 (ptr)
function luaB_rawequal(a0: ptr): number
	local v0: number
	luaL_checkany(a0, 1)
	luaL_checkany(a0, 2)
	v0 = lua_rawequal(a0, 1, 2)
	lua_pushboolean(a0, v0)
	return 1
end
_functab[180] = luaB_rawequal
mwrite("u32", _mfunctab + 508, 180)

-- i32 (ptr)
function luaB_rawget(a0: ptr): number
	luaL_checktype(a0, 1, 5)
	luaL_checkany(a0, 2)
	lua_settop(a0, 2)
	lua_rawget(a0, 1)
	return 1
end
_functab[181] = luaB_rawget
mwrite("u32", _mfunctab + 512, 181)

-- i32 (ptr)
function luaB_rawset(a0: ptr): number
	luaL_checktype(a0, 1, 5)
	luaL_checkany(a0, 2)
	luaL_checkany(a0, 3)
	lua_settop(a0, 3)
	lua_rawset(a0, 1)
	return 1
end
_functab[182] = luaB_rawset
mwrite("u32", _mfunctab + 516, 182)

-- i32 (ptr)
function luaB_select(a0: ptr): number
	local v0: number, v1: number, v2: boolean, v3: ptr, v4: number, v5: boolean, v6: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: number, v10: boolean, v11: number, v12: number, v13: number, v14: boolean, v15: number, v16: number, v17: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = lua_gettop(a0)
			v1 = lua_type(a0, 1)
			v2 = (v1 == 4)
			if v2 then
				_dispatchPc = 1
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			v3 = lua_tolstring(a0, 1, 0)
			v4 = mread("u8", v3)
			v5 = (v4 == 35)
			if v5 then
				_dispatchPc = 5
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v8lo, v8hi = luaL_checkinteger(a0, 1)
			v9 = bit32.band(v8lo, 4294967295)
			v10 = ((bit32.bxor(v9, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			v11 = bit32.band((v0 + v9), 4294967295)
			v12 = llvm_smin_i32(v0, v9)
			v13 = (if v10 then v11 else v12)
			v14 = ((bit32.bxor(v13, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v14 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v15 = luaL_argerror(a0, 1, _str_53)
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v16 = bit32.band((v0 - v13), 4294967295)
			v17 = v16
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			v6 = bit32.band((v0 + 4294967295), 4294967295)
			v7lo, v7hi = v6, bit32.arshift(v6, 31)
			lua_pushinteger(a0, v7lo, v7hi)
			v17 = 1
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			return v17
		end
	end
end
_functab[183] = luaB_select
mwrite("u32", _mfunctab + 520, 183)

-- i32 (ptr)
function luaB_setfenv(a0: ptr): number
	local v0: number, v1: boolean, v2: number, v3: boolean, v4: number, v5: number, v6: number, v7: boolean, v8: number, v9: boolean, v10: number, v11: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			luaL_checktype(a0, 2, 5)
			getfunc(a0, 0)
			lua_pushvalue(a0, 2)
			v0 = lua_isnumber(a0, 1)
			v1 = (v0 == 0)
			if v1 then
				_dispatchPc = 3
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v2 = lua_tonumber(a0, 1)
			v3 = (v2 == 0.0)
			if v3 then
				_dispatchPc = 2
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v4 = lua_pushthread(a0)
			lua_insert(a0, 4294967294)
			v5 = lua_setfenv(a0, 4294967294)
			v11 = 0
			_dispatchPc = 6
		elseif _dispatchPc == 3 then
			v6 = lua_iscfunction(a0, 4294967294)
			v7 = (v6 == 0)
			if v7 then
				_dispatchPc = 4
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 4 then
			v8 = lua_setfenv(a0, 4294967294)
			v9 = (v8 == 0)
			if v9 then
				_dispatchPc = 5
			else
				v11 = 1
				_dispatchPc = 6
			end
		elseif _dispatchPc == 5 then
			v10 = luaL_error(a0, _str_54)
			v11 = 1
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			return v11
		end
	end
end
_functab[184] = luaB_setfenv
mwrite("u32", _mfunctab + 524, 184)

-- i32 (ptr)
function luaB_setmetatable(a0: ptr): number
	local v0: number, v1: number, v2: number, v3: boolean, v4: number, v5: number
	v0 = lua_type(a0, 2)
	luaL_checktype(a0, 1, 5)
	if v0 == 5 or v0 == 0 then
	else
		v1 = luaL_argerror(a0, 2, _str_55)
	end
	v2 = luaL_getmetafield(a0, 1, _str_46)
	v3 = (v2 == 0)
	if v3 then
	else
		v4 = luaL_error(a0, _str_56)
	end
	lua_settop(a0, 2)
	v5 = lua_setmetatable(a0, 1)
	return 1
end
_functab[185] = luaB_setmetatable
mwrite("u32", _mfunctab + 528, 185)

-- i32 (ptr)
function luaB_tonumber(a0: ptr): number
	local v0: ptr, v1lo: number, v1hi: number, v2: number, v3: boolean, v4: number, v5: boolean, v6: number, v7: ptr, v8: number, v9: boolean, v10: number, v11lo: number, v11hi: number, v12: ptr, v13: boolean, v14: ptr, v15: ptr, v16: ptr, v17: number, v18lo: number, v18hi: number, v19: ptr, v20: number, v21: number, v22: boolean, v23: ptr, v24: boolean, v25: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			v1lo, v1hi = luaL_optinteger(a0, 2, 10, 0)
			v2 = bit32.band(v1lo, 4294967295)
			v3 = (v2 == 10)
			if v3 then
				_dispatchPc = 9
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v7 = luaL_checklstring(a0, 1, 0)
			llvm_lifetime_start_p0(v0)
			v8 = bit32.band((v2 + 4294967294), 4294967295)
			v9 = (v8 < 35)
			if v9 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v10 = luaL_argerror(a0, 2, _str_57)
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v11lo, v11hi = strtoul(v7, v0, v2)
			v12 = mread("ptr", v0)
			v13 = (v7 == v12)
			if v13 then
				_dispatchPc = 8
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v14 = __ctype_b_loc()
			v15 = mread("ptr", v14)
			v16 = v12
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v17 = mread("u8", v16)
			v18lo, v18hi = v17, 0
			v19 = (v15 + (bit32.bxor(v18lo, 2147483648) - 2147483648) * 2)
			v20 = mread("u16", v19)
			v21 = bit32.band(v20, 8192)
			v22 = (v21 == 0)
			v23 = (v16 + 1)
			if v22 then
				_dispatchPc = 6
			else
				v16 = v23
				_dispatchPc = 5
			end
		elseif _dispatchPc == 6 then
			v24 = (v17 == 0)
			if v24 then
				_dispatchPc = 7
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			v25 = (v11hi * 0x100000000 + v11lo)
			lua_pushnumber(a0, v25)
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 12
		elseif _dispatchPc == 8 then
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 11
		elseif _dispatchPc == 9 then
			luaL_checkany(a0, 1)
			v4 = lua_isnumber(a0, 1)
			v5 = (v4 == 0)
			if v5 then
				_dispatchPc = 11
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v6 = lua_tonumber(a0, 1)
			lua_pushnumber(a0, v6)
			_dispatchPc = 12
		elseif _dispatchPc == 11 then
			lua_pushnil(a0)
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			return 1
		end
	end
end
_functab[186] = luaB_tonumber
mwrite("u32", _mfunctab + 532, 186)

-- i32 (ptr)
function luaB_tostring(a0: ptr): number
	local v0: number, v1: boolean, v2: number, v3: ptr, v4: number, v5: boolean, v6: ptr, v7: number, v8: ptr, v9: ptr, v10: ptr
	luaL_checkany(a0, 1)
	v0 = luaL_callmeta(a0, 1, _str_58)
	v1 = (v0 == 0)
	if v1 then
		v2 = lua_type(a0, 1)
		if v2 == 3 then
			v3 = lua_tolstring(a0, 1, 0)
			lua_pushstring(a0, v3)
		elseif v2 == 4 then
			lua_pushvalue(a0, 1)
		elseif v2 == 1 then
			v4 = lua_toboolean(a0, 1)
			v5 = (v4 == 0)
			v6 = (if v5 then _str_60 else _str_59)
			lua_pushstring(a0, v6)
		elseif v2 == 0 then
			lua_pushlstring(a0, _str_61, 3, 0)
		else
			v7 = lua_type(a0, 1)
			v8 = lua_typename(a0, v7)
			v9 = lua_topointer(a0, 1)
			v10 = lua_pushfstring(a0, _str_62, v8, v9)
		end
	end
	return 1
end
_functab[187] = luaB_tostring
mwrite("u32", _mfunctab + 536, 187)

-- i32 (ptr)
function luaB_type(a0: ptr): number
	local v0: number, v1: ptr
	luaL_checkany(a0, 1)
	v0 = lua_type(a0, 1)
	v1 = lua_typename(a0, v0)
	lua_pushstring(a0, v1)
	return 1
end
_functab[188] = luaB_type
mwrite("u32", _mfunctab + 540, 188)

-- i32 (ptr)
function luaB_unpack(a0: ptr): number
	local v0lo: number, v0hi: number, v1: number, v2: number, v3: boolean, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7: number, v8: boolean, v9: number, v10: number, v11: number, v12: boolean, v13: number, v14: boolean, v15: number, v16: number, v17: boolean, v18: number
	luaL_checktype(a0, 1, 5)
	v0lo, v0hi = luaL_optinteger(a0, 2, 1, 0)
	v1 = bit32.band(v0lo, 4294967295)
	v2 = lua_type(a0, 3)
	v3 = ((bit32.bxor(v2, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
	if v3 then
		v4lo, v4hi = lua_objlen(a0, 1)
		v6lo, v6hi = v4lo, v4hi
	else
		v5lo, v5hi = luaL_checkinteger(a0, 3)
		v6lo, v6hi = v5lo, v5hi
	end
	v7 = bit32.band(v6lo, 4294967295)
	v8 = ((bit32.bxor(v1, 2147483648) - 2147483648) > (bit32.bxor(v7, 2147483648) - 2147483648))
	if v8 then
		v18 = 0
	else
		v9 = bit32.band((v7 - v1), 4294967295)
		v10 = bit32.band((v9 + 1), 4294967295)
		v11 = lua_checkstack(a0, v10)
		v12 = (v11 == 0)
		if v12 then
			v13 = luaL_error(a0, _str_63)
			v18 = v13
		else
			lua_rawgeti(a0, 1, v1)
			v14 = ((bit32.bxor(v1, 2147483648) - 2147483648) < (bit32.bxor(v7, 2147483648) - 2147483648))
			if v14 then
				v15 = v1
				while true do
					v16 = bit32.band((v15 + 1), 4294967295)
					lua_rawgeti(a0, 1, v16)
					v17 = (v16 == v7)
					if v17 then
						v18 = v10
						break
					end
					v15 = v16
				end
			else
				v18 = v10
			end
		end
	end
	return v18
end
_functab[189] = luaB_unpack
mwrite("u32", _mfunctab + 544, 189)

-- i32 (ptr)
function luaB_xpcall(a0: ptr): number
	local v0: number, v1: boolean, v2: number, v3: number
	luaL_checkany(a0, 2)
	lua_settop(a0, 2)
	lua_insert(a0, 1)
	v0 = lua_pcall(a0, 0, 4294967295, 1)
	v1 = (v0 == 0)
	v2 = (v1 and 1 or 0)
	lua_pushboolean(a0, v2)
	lua_replace(a0, 1)
	v3 = lua_gettop(a0)
	return v3
end
_functab[190] = luaB_xpcall
mwrite("u32", _mfunctab + 548, 190)

-- void (ptr, i32)
function getfunc(a0: ptr, a1: number): unknown
	local v0: ptr, v1: number, v2: boolean, v3: boolean, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7: number, v8: boolean, v9: number, v10: number, v11: boolean, v12: number, v13: number, v14: number, v15: boolean, v16: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 120
	v1 = lua_type(a0, 1)
	v2 = (v1 == 6)
	if v2 then
		lua_pushvalue(a0, 1)
	else
		llvm_lifetime_start_p0(v0)
		v3 = (a1 == 0)
		if v3 then
			v5lo, v5hi = luaL_checkinteger(a0, 1)
			v6lo, v6hi = v5lo, v5hi
		else
			v4lo, v4hi = luaL_optinteger(a0, 1, 1, 0)
			v6lo, v6hi = v4lo, v4hi
		end
		v7 = bit32.band(v6lo, 4294967295)
		v8 = ((bit32.bxor(v7, 2147483648) - 2147483648) > (bit32.bxor(4294967295, 2147483648) - 2147483648))
		if v8 then
		else
			v9 = luaL_argerror(a0, 1, _str_42)
		end
		v10 = lua_getstack(a0, v7, v0)
		v11 = (v10 == 0)
		if v11 then
			v12 = luaL_argerror(a0, 1, _str_43)
		end
		v13 = lua_getinfo(a0, _str_44, v0)
		v14 = lua_type(a0, 4294967295)
		v15 = (v14 == 0)
		if v15 then
			v16 = luaL_error(a0, _str_45, v7)
		end
		llvm_lifetime_end_p0(v0)
	end
	return
end
_functab[191] = getfunc
mwrite("u32", _mfunctab + 552, 191)

-- ptr (ptr, ptr, ptr)
function generic_reader(a0: ptr, a1: ptr, a2: ptr): ptr
	local v0: number, v1: boolean, v2: number, v3: boolean, v4: ptr, v5: number, v6: ptr
	luaL_checkstack(a0, 2, _str_48)
	lua_pushvalue(a0, 1)
	lua_call(a0, 0, 1)
	v0 = lua_type(a0, 4294967295)
	v1 = (v0 == 0)
	if v1 then
		mwrite("u32", a2, 0)
		mwrite("u32", (a2 + 4), 0)
		v6 = 0
	else
		v2 = lua_isstring(a0, 4294967295)
		v3 = (v2 == 0)
		if v3 then
			v5 = luaL_error(a0, _str_49)
			v6 = 0
		else
			lua_replace(a0, 3)
			v4 = lua_tolstring(a0, 3, a2)
			v6 = v4
		end
	end
	return v6
end
_functab[192] = generic_reader
mwrite("u32", _mfunctab + 556, 192)

-- i32 (ptr)
function luaB_cocreate(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: number, v4: boolean, v5: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = lua_newthread(a0)
			v1 = lua_type(a0, 1)
			v2 = (v1 == 6)
			if v2 then
				_dispatchPc = 1
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			v3 = lua_iscfunction(a0, 1)
			v4 = (v3 == 0)
			if v4 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v5 = luaL_argerror(a0, 1, _str_71)
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			lua_pushvalue(a0, 1)
			lua_xmove(a0, v0, 1)
			return 1
		end
	end
end
_functab[196] = luaB_cocreate
mwrite("u32", _mfunctab + 560, 196)

-- i32 (ptr)
function luaB_coresume(a0: ptr): number
	local v0: ptr, v1: boolean, v2: number, v3: number, v4: number, v5: number, v6: boolean, v7: number, v8: number, v9: number, v10: number
	v0 = lua_tothread(a0, 1)
	v1 = (v0 == 0)
	if v1 then
		v2 = luaL_argerror(a0, 1, _str_72)
	end
	v3 = lua_gettop(a0)
	v4 = bit32.band((v3 + 4294967295), 4294967295)
	v5 = auxresume(a0, v0, v4)
	v6 = ((bit32.bxor(v5, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
	if v6 then
		lua_pushboolean(a0, 0)
		v9, v10 = 4294967294, 2
	else
		lua_pushboolean(a0, 1)
		v7 = bit32.band((v5 + 1), 4294967295)
		v8 = bit32.bxor(v5, 4294967295)
		v9, v10 = v8, v7
	end
	lua_insert(a0, v9)
	return v10
end
_functab[197] = luaB_coresume
mwrite("u32", _mfunctab + 564, 197)

-- i32 (ptr)
function luaB_corunning(a0: ptr): number
	local v0: number, v1: boolean
	v0 = lua_pushthread(a0)
	v1 = (v0 == 0)
	if v1 then
	else
		lua_pushnil(a0)
	end
	return 1
end
_functab[198] = luaB_corunning
mwrite("u32", _mfunctab + 568, 198)

-- i32 (ptr)
function luaB_costatus(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: boolean, v5: number, v6: number, v7: boolean, v8: number, v9: boolean, v10lo: number, v10hi: number, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13: ptr, v14: ptr
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 120
	v1 = lua_tothread(a0, 1)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_argerror(a0, 1, _str_72)
	end
	v4 = (a0 == v1)
	if v4 then
		v12lo, v12hi = 0, 0
	else
		v5 = lua_status(v1)
		if v5 == 1 then
			v12lo, v12hi = 1, 0
		elseif v5 == 0 then
			llvm_lifetime_start_p0(v0)
			v6 = lua_getstack(v1, 0, v0)
			v7 = ((bit32.bxor(v6, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v7 then
				v11lo, v11hi = 2, 0
			else
				v8 = lua_gettop(v1)
				v9 = (v8 == 0)
				v10lo, v10hi = (if v9 then 3 else 1), (if v9 then 0 else 0)
				v11lo, v11hi = v10lo, v10hi
			end
			llvm_lifetime_end_p0(v0)
			v12lo, v12hi = v11lo, v11hi
		else
			v12lo, v12hi = 3, 0
		end
	end
	v13 = (statnames + (bit32.bxor(v12lo, 2147483648) - 2147483648) * 8)
	v14 = mread("ptr", v13)
	lua_pushstring(a0, v14)
	return 1
end
_functab[199] = luaB_costatus
mwrite("u32", _mfunctab + 572, 199)

-- i32 (ptr)
function luaB_cowrap(a0: ptr): number
	local v0: number
	v0 = luaB_cocreate(a0)
	lua_pushcclosure(a0, 204, 1)
	return 1
end
_functab[200] = luaB_cowrap
mwrite("u32", _mfunctab + 576, 200)

-- i32 (ptr)
function luaB_yield(a0: ptr): number
	local v0: number, v1: number
	v0 = lua_gettop(a0)
	v1 = lua_yield(a0, v0)
	return v1
end
_functab[201] = luaB_yield
mwrite("u32", _mfunctab + 580, 201)

-- i32 (ptr, ptr, i32)
function auxresume(a0: ptr, a1: ptr, a2: number): number
	local v0: ptr, v1: boolean, v2: number, v3: number, v4: boolean, v5: number, v6: boolean, v7: number, v8: number, v9: number, v10: number, v11: boolean, v12: number, v13: boolean, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: ptr, v18: number, v19: boolean, v20: number, v21: number, v22: number, v23: boolean, v24: number, v25: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 120
	v1 = (a0 == a1)
	if v1 then
		v9 = 0
	else
		v2 = lua_status(a1)
		if v2 == 1 then
			v9 = v2
		elseif v2 == 0 then
			llvm_lifetime_start_p0(v0)
			v3 = lua_getstack(a1, 0, v0)
			v4 = ((bit32.bxor(v3, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v4 then
				v8 = 2
			else
				v5 = lua_gettop(a1)
				v6 = (v5 == 0)
				v7 = (if v6 then 3 else 1)
				v8 = v7
			end
			llvm_lifetime_end_p0(v0)
			v9 = v8
		else
			v9 = 3
		end
	end
	v10 = lua_checkstack(a1, a2)
	v11 = (v10 == 0)
	if v11 then
		v12 = luaL_error(a0, _str_73)
	end
	v13 = (v9 == 1)
	if v13 then
		lua_xmove(a0, a1, a2)
		lua_setlevel(a0, a1)
		v18 = lua_resume(a1, a2)
		v19 = (v18 < 2)
		if v19 then
			v20 = lua_gettop(a1)
			v21 = bit32.band((v20 + 1), 4294967295)
			v22 = lua_checkstack(a0, v21)
			v23 = (v22 == 0)
			if v23 then
				v24 = luaL_error(a0, _str_75)
			end
			lua_xmove(a1, a0, v20)
			v25 = v20
		else
			lua_xmove(a1, a0, 1)
			v25 = 4294967295
		end
	else
		v14lo, v14hi = v9, 0
		v15 = (statnames + (bit32.bxor(v14lo, 2147483648) - 2147483648) * 8)
		v16 = mread("ptr", v15)
		v17 = lua_pushfstring(a0, _str_74, v16)
		v25 = 4294967295
	end
	return v25
end
_functab[202] = auxresume
mwrite("u32", _mfunctab + 584, 202)

-- i32 (ptr)
function luaB_auxwrap(a0: ptr): number
	local v0: ptr, v1: number, v2: number, v3: boolean, v4: number, v5: boolean, v6: number
	v0 = lua_tothread(a0, 4294957293)
	v1 = lua_gettop(a0)
	v2 = auxresume(a0, v0, v1)
	v3 = ((bit32.bxor(v2, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
	if v3 then
		v4 = lua_isstring(a0, 4294967295)
		v5 = (v4 == 0)
		if v5 then
		else
			luaL_where(a0, 1)
			lua_insert(a0, 4294967294)
			lua_concat(a0, 2)
		end
		v6 = lua_error(a0)
	end
	return v2
end
_functab[204] = luaB_auxwrap
mwrite("u32", _mfunctab + 588, 204)

mwrite("u8", _str + 0, 99)
mwrite("u8", _str + 1, 111)
mwrite("u8", _str + 2, 114)
mwrite("u8", _str + 3, 111)
mwrite("u8", _str + 4, 117)
mwrite("u8", _str + 5, 116)
mwrite("u8", _str + 6, 105)
mwrite("u8", _str + 7, 110)
mwrite("u8", _str + 8, 101)
mwrite("ptr", co_funcs + 0, _str_65)
mwrite("ptr", co_funcs + 8, 196)
mwrite("ptr", co_funcs + 16, _str_66)
mwrite("ptr", co_funcs + 24, 197)
mwrite("ptr", co_funcs + 32, _str_67)
mwrite("ptr", co_funcs + 40, 198)
mwrite("ptr", co_funcs + 48, _str_68)
mwrite("ptr", co_funcs + 56, 199)
mwrite("ptr", co_funcs + 64, _str_69)
mwrite("ptr", co_funcs + 72, 200)
mwrite("ptr", co_funcs + 80, _str_70)
mwrite("ptr", co_funcs + 88, 201)
mwrite("u8", _str_1 + 0, 95)
mwrite("u8", _str_1 + 1, 71)
mwrite("ptr", base_funcs + 0, _str_9)
mwrite("ptr", base_funcs + 8, 168)
mwrite("ptr", base_funcs + 16, _str_10)
mwrite("ptr", base_funcs + 24, 169)
mwrite("ptr", base_funcs + 32, _str_11)
mwrite("ptr", base_funcs + 40, 170)
mwrite("ptr", base_funcs + 48, _str_12)
mwrite("ptr", base_funcs + 56, 171)
mwrite("ptr", base_funcs + 64, _str_13)
mwrite("ptr", base_funcs + 72, 172)
mwrite("ptr", base_funcs + 80, _str_14)
mwrite("ptr", base_funcs + 88, 173)
mwrite("ptr", base_funcs + 96, _str_15)
mwrite("ptr", base_funcs + 104, 174)
mwrite("ptr", base_funcs + 112, _str_16)
mwrite("ptr", base_funcs + 120, 175)
mwrite("ptr", base_funcs + 128, _str_17)
mwrite("ptr", base_funcs + 136, 176)
mwrite("ptr", base_funcs + 144, _str_18)
mwrite("ptr", base_funcs + 152, 177)
mwrite("ptr", base_funcs + 160, _str_19)
mwrite("ptr", base_funcs + 168, 166)
mwrite("ptr", base_funcs + 176, _str_20)
mwrite("ptr", base_funcs + 184, 178)
mwrite("ptr", base_funcs + 192, _str_21)
mwrite("ptr", base_funcs + 200, 179)
mwrite("ptr", base_funcs + 208, _str_22)
mwrite("ptr", base_funcs + 216, 180)
mwrite("ptr", base_funcs + 224, _str_23)
mwrite("ptr", base_funcs + 232, 181)
mwrite("ptr", base_funcs + 240, _str_24)
mwrite("ptr", base_funcs + 248, 182)
mwrite("ptr", base_funcs + 256, _str_25)
mwrite("ptr", base_funcs + 264, 183)
mwrite("ptr", base_funcs + 272, _str_26)
mwrite("ptr", base_funcs + 280, 184)
mwrite("ptr", base_funcs + 288, _str_27)
mwrite("ptr", base_funcs + 296, 185)
mwrite("ptr", base_funcs + 304, _str_28)
mwrite("ptr", base_funcs + 312, 186)
mwrite("ptr", base_funcs + 320, _str_29)
mwrite("ptr", base_funcs + 328, 187)
mwrite("ptr", base_funcs + 336, _str_30)
mwrite("ptr", base_funcs + 344, 188)
mwrite("ptr", base_funcs + 352, _str_31)
mwrite("ptr", base_funcs + 360, 189)
mwrite("ptr", base_funcs + 368, _str_32)
mwrite("ptr", base_funcs + 376, 190)
mwrite("u8", _str_2 + 0, 76)
mwrite("u8", _str_2 + 1, 117)
mwrite("u8", _str_2 + 2, 97)
mwrite("u8", _str_2 + 3, 32)
mwrite("u8", _str_2 + 4, 53)
mwrite("u8", _str_2 + 5, 46)
mwrite("u8", _str_2 + 6, 49)
mwrite("u8", _str_3 + 0, 95)
mwrite("u8", _str_3 + 1, 86)
mwrite("u8", _str_3 + 2, 69)
mwrite("u8", _str_3 + 3, 82)
mwrite("u8", _str_3 + 4, 83)
mwrite("u8", _str_3 + 5, 73)
mwrite("u8", _str_3 + 6, 79)
mwrite("u8", _str_3 + 7, 78)
mwrite("u8", _str_4 + 0, 105)
mwrite("u8", _str_4 + 1, 112)
mwrite("u8", _str_4 + 2, 97)
mwrite("u8", _str_4 + 3, 105)
mwrite("u8", _str_4 + 4, 114)
mwrite("u8", _str_4 + 5, 115)
mwrite("u8", _str_5 + 0, 112)
mwrite("u8", _str_5 + 1, 97)
mwrite("u8", _str_5 + 2, 105)
mwrite("u8", _str_5 + 3, 114)
mwrite("u8", _str_5 + 4, 115)
mwrite("u8", _str_6 + 0, 107)
mwrite("u8", _str_6 + 1, 118)
mwrite("u8", _str_7 + 0, 95)
mwrite("u8", _str_7 + 1, 95)
mwrite("u8", _str_7 + 2, 109)
mwrite("u8", _str_7 + 3, 111)
mwrite("u8", _str_7 + 4, 100)
mwrite("u8", _str_7 + 5, 101)
mwrite("u8", _str_8 + 0, 110)
mwrite("u8", _str_8 + 1, 101)
mwrite("u8", _str_8 + 2, 119)
mwrite("u8", _str_8 + 3, 112)
mwrite("u8", _str_8 + 4, 114)
mwrite("u8", _str_8 + 5, 111)
mwrite("u8", _str_8 + 6, 120)
mwrite("u8", _str_8 + 7, 121)
mwrite("u8", _str_9 + 0, 97)
mwrite("u8", _str_9 + 1, 115)
mwrite("u8", _str_9 + 2, 115)
mwrite("u8", _str_9 + 3, 101)
mwrite("u8", _str_9 + 4, 114)
mwrite("u8", _str_9 + 5, 116)
mwrite("u8", _str_10 + 0, 99)
mwrite("u8", _str_10 + 1, 111)
mwrite("u8", _str_10 + 2, 108)
mwrite("u8", _str_10 + 3, 108)
mwrite("u8", _str_10 + 4, 101)
mwrite("u8", _str_10 + 5, 99)
mwrite("u8", _str_10 + 6, 116)
mwrite("u8", _str_10 + 7, 103)
mwrite("u8", _str_10 + 8, 97)
mwrite("u8", _str_10 + 9, 114)
mwrite("u8", _str_10 + 10, 98)
mwrite("u8", _str_10 + 11, 97)
mwrite("u8", _str_10 + 12, 103)
mwrite("u8", _str_10 + 13, 101)
mwrite("u8", _str_11 + 0, 100)
mwrite("u8", _str_11 + 1, 111)
mwrite("u8", _str_11 + 2, 102)
mwrite("u8", _str_11 + 3, 105)
mwrite("u8", _str_11 + 4, 108)
mwrite("u8", _str_11 + 5, 101)
mwrite("u8", _str_12 + 0, 101)
mwrite("u8", _str_12 + 1, 114)
mwrite("u8", _str_12 + 2, 114)
mwrite("u8", _str_12 + 3, 111)
mwrite("u8", _str_12 + 4, 114)
mwrite("u8", _str_13 + 0, 103)
mwrite("u8", _str_13 + 1, 99)
mwrite("u8", _str_13 + 2, 105)
mwrite("u8", _str_13 + 3, 110)
mwrite("u8", _str_13 + 4, 102)
mwrite("u8", _str_13 + 5, 111)
mwrite("u8", _str_14 + 0, 103)
mwrite("u8", _str_14 + 1, 101)
mwrite("u8", _str_14 + 2, 116)
mwrite("u8", _str_14 + 3, 102)
mwrite("u8", _str_14 + 4, 101)
mwrite("u8", _str_14 + 5, 110)
mwrite("u8", _str_14 + 6, 118)
mwrite("u8", _str_15 + 0, 103)
mwrite("u8", _str_15 + 1, 101)
mwrite("u8", _str_15 + 2, 116)
mwrite("u8", _str_15 + 3, 109)
mwrite("u8", _str_15 + 4, 101)
mwrite("u8", _str_15 + 5, 116)
mwrite("u8", _str_15 + 6, 97)
mwrite("u8", _str_15 + 7, 116)
mwrite("u8", _str_15 + 8, 97)
mwrite("u8", _str_15 + 9, 98)
mwrite("u8", _str_15 + 10, 108)
mwrite("u8", _str_15 + 11, 101)
mwrite("u8", _str_16 + 0, 108)
mwrite("u8", _str_16 + 1, 111)
mwrite("u8", _str_16 + 2, 97)
mwrite("u8", _str_16 + 3, 100)
mwrite("u8", _str_16 + 4, 102)
mwrite("u8", _str_16 + 5, 105)
mwrite("u8", _str_16 + 6, 108)
mwrite("u8", _str_16 + 7, 101)
mwrite("u8", _str_17 + 0, 108)
mwrite("u8", _str_17 + 1, 111)
mwrite("u8", _str_17 + 2, 97)
mwrite("u8", _str_17 + 3, 100)
mwrite("u8", _str_18 + 0, 108)
mwrite("u8", _str_18 + 1, 111)
mwrite("u8", _str_18 + 2, 97)
mwrite("u8", _str_18 + 3, 100)
mwrite("u8", _str_18 + 4, 115)
mwrite("u8", _str_18 + 5, 116)
mwrite("u8", _str_18 + 6, 114)
mwrite("u8", _str_18 + 7, 105)
mwrite("u8", _str_18 + 8, 110)
mwrite("u8", _str_18 + 9, 103)
mwrite("u8", _str_19 + 0, 110)
mwrite("u8", _str_19 + 1, 101)
mwrite("u8", _str_19 + 2, 120)
mwrite("u8", _str_19 + 3, 116)
mwrite("u8", _str_20 + 0, 112)
mwrite("u8", _str_20 + 1, 99)
mwrite("u8", _str_20 + 2, 97)
mwrite("u8", _str_20 + 3, 108)
mwrite("u8", _str_20 + 4, 108)
mwrite("u8", _str_21 + 0, 112)
mwrite("u8", _str_21 + 1, 114)
mwrite("u8", _str_21 + 2, 105)
mwrite("u8", _str_21 + 3, 110)
mwrite("u8", _str_21 + 4, 116)
mwrite("u8", _str_22 + 0, 114)
mwrite("u8", _str_22 + 1, 97)
mwrite("u8", _str_22 + 2, 119)
mwrite("u8", _str_22 + 3, 101)
mwrite("u8", _str_22 + 4, 113)
mwrite("u8", _str_22 + 5, 117)
mwrite("u8", _str_22 + 6, 97)
mwrite("u8", _str_22 + 7, 108)
mwrite("u8", _str_23 + 0, 114)
mwrite("u8", _str_23 + 1, 97)
mwrite("u8", _str_23 + 2, 119)
mwrite("u8", _str_23 + 3, 103)
mwrite("u8", _str_23 + 4, 101)
mwrite("u8", _str_23 + 5, 116)
mwrite("u8", _str_24 + 0, 114)
mwrite("u8", _str_24 + 1, 97)
mwrite("u8", _str_24 + 2, 119)
mwrite("u8", _str_24 + 3, 115)
mwrite("u8", _str_24 + 4, 101)
mwrite("u8", _str_24 + 5, 116)
mwrite("u8", _str_25 + 0, 115)
mwrite("u8", _str_25 + 1, 101)
mwrite("u8", _str_25 + 2, 108)
mwrite("u8", _str_25 + 3, 101)
mwrite("u8", _str_25 + 4, 99)
mwrite("u8", _str_25 + 5, 116)
mwrite("u8", _str_26 + 0, 115)
mwrite("u8", _str_26 + 1, 101)
mwrite("u8", _str_26 + 2, 116)
mwrite("u8", _str_26 + 3, 102)
mwrite("u8", _str_26 + 4, 101)
mwrite("u8", _str_26 + 5, 110)
mwrite("u8", _str_26 + 6, 118)
mwrite("u8", _str_27 + 0, 115)
mwrite("u8", _str_27 + 1, 101)
mwrite("u8", _str_27 + 2, 116)
mwrite("u8", _str_27 + 3, 109)
mwrite("u8", _str_27 + 4, 101)
mwrite("u8", _str_27 + 5, 116)
mwrite("u8", _str_27 + 6, 97)
mwrite("u8", _str_27 + 7, 116)
mwrite("u8", _str_27 + 8, 97)
mwrite("u8", _str_27 + 9, 98)
mwrite("u8", _str_27 + 10, 108)
mwrite("u8", _str_27 + 11, 101)
mwrite("u8", _str_28 + 0, 116)
mwrite("u8", _str_28 + 1, 111)
mwrite("u8", _str_28 + 2, 110)
mwrite("u8", _str_28 + 3, 117)
mwrite("u8", _str_28 + 4, 109)
mwrite("u8", _str_28 + 5, 98)
mwrite("u8", _str_28 + 6, 101)
mwrite("u8", _str_28 + 7, 114)
mwrite("u8", _str_29 + 0, 116)
mwrite("u8", _str_29 + 1, 111)
mwrite("u8", _str_29 + 2, 115)
mwrite("u8", _str_29 + 3, 116)
mwrite("u8", _str_29 + 4, 114)
mwrite("u8", _str_29 + 5, 105)
mwrite("u8", _str_29 + 6, 110)
mwrite("u8", _str_29 + 7, 103)
mwrite("u8", _str_30 + 0, 116)
mwrite("u8", _str_30 + 1, 121)
mwrite("u8", _str_30 + 2, 112)
mwrite("u8", _str_30 + 3, 101)
mwrite("u8", _str_31 + 0, 117)
mwrite("u8", _str_31 + 1, 110)
mwrite("u8", _str_31 + 2, 112)
mwrite("u8", _str_31 + 3, 97)
mwrite("u8", _str_31 + 4, 99)
mwrite("u8", _str_31 + 5, 107)
mwrite("u8", _str_32 + 0, 120)
mwrite("u8", _str_32 + 1, 112)
mwrite("u8", _str_32 + 2, 99)
mwrite("u8", _str_32 + 3, 97)
mwrite("u8", _str_32 + 4, 108)
mwrite("u8", _str_32 + 5, 108)
mwrite("u8", _str_33 + 0, 37)
mwrite("u8", _str_33 + 1, 115)
mwrite("u8", _str_34 + 0, 97)
mwrite("u8", _str_34 + 1, 115)
mwrite("u8", _str_34 + 2, 115)
mwrite("u8", _str_34 + 3, 101)
mwrite("u8", _str_34 + 4, 114)
mwrite("u8", _str_34 + 5, 116)
mwrite("u8", _str_34 + 6, 105)
mwrite("u8", _str_34 + 7, 111)
mwrite("u8", _str_34 + 8, 110)
mwrite("u8", _str_34 + 9, 32)
mwrite("u8", _str_34 + 10, 102)
mwrite("u8", _str_34 + 11, 97)
mwrite("u8", _str_34 + 12, 105)
mwrite("u8", _str_34 + 13, 108)
mwrite("u8", _str_34 + 14, 101)
mwrite("u8", _str_34 + 15, 100)
mwrite("u8", _str_34 + 16, 33)
mwrite("ptr", luaB_collectgarbage_opts + 0, _str_35)
mwrite("ptr", luaB_collectgarbage_opts + 8, _str_36)
mwrite("ptr", luaB_collectgarbage_opts + 16, _str_37)
mwrite("ptr", luaB_collectgarbage_opts + 24, _str_38)
mwrite("ptr", luaB_collectgarbage_opts + 32, _str_39)
mwrite("ptr", luaB_collectgarbage_opts + 40, _str_40)
mwrite("ptr", luaB_collectgarbage_opts + 48, _str_41)
mwrite("u8", _str_35 + 0, 115)
mwrite("u8", _str_35 + 1, 116)
mwrite("u8", _str_35 + 2, 111)
mwrite("u8", _str_35 + 3, 112)
mwrite("u8", _str_36 + 0, 114)
mwrite("u8", _str_36 + 1, 101)
mwrite("u8", _str_36 + 2, 115)
mwrite("u8", _str_36 + 3, 116)
mwrite("u8", _str_36 + 4, 97)
mwrite("u8", _str_36 + 5, 114)
mwrite("u8", _str_36 + 6, 116)
mwrite("u8", _str_37 + 0, 99)
mwrite("u8", _str_37 + 1, 111)
mwrite("u8", _str_37 + 2, 108)
mwrite("u8", _str_37 + 3, 108)
mwrite("u8", _str_37 + 4, 101)
mwrite("u8", _str_37 + 5, 99)
mwrite("u8", _str_37 + 6, 116)
mwrite("u8", _str_38 + 0, 99)
mwrite("u8", _str_38 + 1, 111)
mwrite("u8", _str_38 + 2, 117)
mwrite("u8", _str_38 + 3, 110)
mwrite("u8", _str_38 + 4, 116)
mwrite("u8", _str_39 + 0, 115)
mwrite("u8", _str_39 + 1, 116)
mwrite("u8", _str_39 + 2, 101)
mwrite("u8", _str_39 + 3, 112)
mwrite("u8", _str_40 + 0, 115)
mwrite("u8", _str_40 + 1, 101)
mwrite("u8", _str_40 + 2, 116)
mwrite("u8", _str_40 + 3, 112)
mwrite("u8", _str_40 + 4, 97)
mwrite("u8", _str_40 + 5, 117)
mwrite("u8", _str_40 + 6, 115)
mwrite("u8", _str_40 + 7, 101)
mwrite("u8", _str_41 + 0, 115)
mwrite("u8", _str_41 + 1, 101)
mwrite("u8", _str_41 + 2, 116)
mwrite("u8", _str_41 + 3, 115)
mwrite("u8", _str_41 + 4, 116)
mwrite("u8", _str_41 + 5, 101)
mwrite("u8", _str_41 + 6, 112)
mwrite("u8", _str_41 + 7, 109)
mwrite("u8", _str_41 + 8, 117)
mwrite("u8", _str_41 + 9, 108)
mwrite("u32", luaB_collectgarbage_optsnum + 4, 1)
mwrite("u32", luaB_collectgarbage_optsnum + 8, 2)
mwrite("u32", luaB_collectgarbage_optsnum + 12, 3)
mwrite("u32", luaB_collectgarbage_optsnum + 16, 5)
mwrite("u32", luaB_collectgarbage_optsnum + 20, 6)
mwrite("u32", luaB_collectgarbage_optsnum + 24, 7)
mwrite("u8", _str_42 + 0, 108)
mwrite("u8", _str_42 + 1, 101)
mwrite("u8", _str_42 + 2, 118)
mwrite("u8", _str_42 + 3, 101)
mwrite("u8", _str_42 + 4, 108)
mwrite("u8", _str_42 + 5, 32)
mwrite("u8", _str_42 + 6, 109)
mwrite("u8", _str_42 + 7, 117)
mwrite("u8", _str_42 + 8, 115)
mwrite("u8", _str_42 + 9, 116)
mwrite("u8", _str_42 + 10, 32)
mwrite("u8", _str_42 + 11, 98)
mwrite("u8", _str_42 + 12, 101)
mwrite("u8", _str_42 + 13, 32)
mwrite("u8", _str_42 + 14, 110)
mwrite("u8", _str_42 + 15, 111)
mwrite("u8", _str_42 + 16, 110)
mwrite("u8", _str_42 + 17, 45)
mwrite("u8", _str_42 + 18, 110)
mwrite("u8", _str_42 + 19, 101)
mwrite("u8", _str_42 + 20, 103)
mwrite("u8", _str_42 + 21, 97)
mwrite("u8", _str_42 + 22, 116)
mwrite("u8", _str_42 + 23, 105)
mwrite("u8", _str_42 + 24, 118)
mwrite("u8", _str_42 + 25, 101)
mwrite("u8", _str_43 + 0, 105)
mwrite("u8", _str_43 + 1, 110)
mwrite("u8", _str_43 + 2, 118)
mwrite("u8", _str_43 + 3, 97)
mwrite("u8", _str_43 + 4, 108)
mwrite("u8", _str_43 + 5, 105)
mwrite("u8", _str_43 + 6, 100)
mwrite("u8", _str_43 + 7, 32)
mwrite("u8", _str_43 + 8, 108)
mwrite("u8", _str_43 + 9, 101)
mwrite("u8", _str_43 + 10, 118)
mwrite("u8", _str_43 + 11, 101)
mwrite("u8", _str_43 + 12, 108)
mwrite("u8", _str_44 + 0, 102)
mwrite("u8", _str_45 + 0, 110)
mwrite("u8", _str_45 + 1, 111)
mwrite("u8", _str_45 + 2, 32)
mwrite("u8", _str_45 + 3, 102)
mwrite("u8", _str_45 + 4, 117)
mwrite("u8", _str_45 + 5, 110)
mwrite("u8", _str_45 + 6, 99)
mwrite("u8", _str_45 + 7, 116)
mwrite("u8", _str_45 + 8, 105)
mwrite("u8", _str_45 + 9, 111)
mwrite("u8", _str_45 + 10, 110)
mwrite("u8", _str_45 + 11, 32)
mwrite("u8", _str_45 + 12, 101)
mwrite("u8", _str_45 + 13, 110)
mwrite("u8", _str_45 + 14, 118)
mwrite("u8", _str_45 + 15, 105)
mwrite("u8", _str_45 + 16, 114)
mwrite("u8", _str_45 + 17, 111)
mwrite("u8", _str_45 + 18, 110)
mwrite("u8", _str_45 + 19, 109)
mwrite("u8", _str_45 + 20, 101)
mwrite("u8", _str_45 + 21, 110)
mwrite("u8", _str_45 + 22, 116)
mwrite("u8", _str_45 + 23, 32)
mwrite("u8", _str_45 + 24, 102)
mwrite("u8", _str_45 + 25, 111)
mwrite("u8", _str_45 + 26, 114)
mwrite("u8", _str_45 + 27, 32)
mwrite("u8", _str_45 + 28, 116)
mwrite("u8", _str_45 + 29, 97)
mwrite("u8", _str_45 + 30, 105)
mwrite("u8", _str_45 + 31, 108)
mwrite("u8", _str_45 + 32, 32)
mwrite("u8", _str_45 + 33, 99)
mwrite("u8", _str_45 + 34, 97)
mwrite("u8", _str_45 + 35, 108)
mwrite("u8", _str_45 + 36, 108)
mwrite("u8", _str_45 + 37, 32)
mwrite("u8", _str_45 + 38, 97)
mwrite("u8", _str_45 + 39, 116)
mwrite("u8", _str_45 + 40, 32)
mwrite("u8", _str_45 + 41, 108)
mwrite("u8", _str_45 + 42, 101)
mwrite("u8", _str_45 + 43, 118)
mwrite("u8", _str_45 + 44, 101)
mwrite("u8", _str_45 + 45, 108)
mwrite("u8", _str_45 + 46, 32)
mwrite("u8", _str_45 + 47, 37)
mwrite("u8", _str_45 + 48, 100)
mwrite("u8", _str_46 + 0, 95)
mwrite("u8", _str_46 + 1, 95)
mwrite("u8", _str_46 + 2, 109)
mwrite("u8", _str_46 + 3, 101)
mwrite("u8", _str_46 + 4, 116)
mwrite("u8", _str_46 + 5, 97)
mwrite("u8", _str_46 + 6, 116)
mwrite("u8", _str_46 + 7, 97)
mwrite("u8", _str_46 + 8, 98)
mwrite("u8", _str_46 + 9, 108)
mwrite("u8", _str_46 + 10, 101)
mwrite("u8", _str_47 + 0, 61)
mwrite("u8", _str_47 + 1, 40)
mwrite("u8", _str_47 + 2, 108)
mwrite("u8", _str_47 + 3, 111)
mwrite("u8", _str_47 + 4, 97)
mwrite("u8", _str_47 + 5, 100)
mwrite("u8", _str_47 + 6, 41)
mwrite("u8", _str_48 + 0, 116)
mwrite("u8", _str_48 + 1, 111)
mwrite("u8", _str_48 + 2, 111)
mwrite("u8", _str_48 + 3, 32)
mwrite("u8", _str_48 + 4, 109)
mwrite("u8", _str_48 + 5, 97)
mwrite("u8", _str_48 + 6, 110)
mwrite("u8", _str_48 + 7, 121)
mwrite("u8", _str_48 + 8, 32)
mwrite("u8", _str_48 + 9, 110)
mwrite("u8", _str_48 + 10, 101)
mwrite("u8", _str_48 + 11, 115)
mwrite("u8", _str_48 + 12, 116)
mwrite("u8", _str_48 + 13, 101)
mwrite("u8", _str_48 + 14, 100)
mwrite("u8", _str_48 + 15, 32)
mwrite("u8", _str_48 + 16, 102)
mwrite("u8", _str_48 + 17, 117)
mwrite("u8", _str_48 + 18, 110)
mwrite("u8", _str_48 + 19, 99)
mwrite("u8", _str_48 + 20, 116)
mwrite("u8", _str_48 + 21, 105)
mwrite("u8", _str_48 + 22, 111)
mwrite("u8", _str_48 + 23, 110)
mwrite("u8", _str_48 + 24, 115)
mwrite("u8", _str_49 + 0, 114)
mwrite("u8", _str_49 + 1, 101)
mwrite("u8", _str_49 + 2, 97)
mwrite("u8", _str_49 + 3, 100)
mwrite("u8", _str_49 + 4, 101)
mwrite("u8", _str_49 + 5, 114)
mwrite("u8", _str_49 + 6, 32)
mwrite("u8", _str_49 + 7, 102)
mwrite("u8", _str_49 + 8, 117)
mwrite("u8", _str_49 + 9, 110)
mwrite("u8", _str_49 + 10, 99)
mwrite("u8", _str_49 + 11, 116)
mwrite("u8", _str_49 + 12, 105)
mwrite("u8", _str_49 + 13, 111)
mwrite("u8", _str_49 + 14, 110)
mwrite("u8", _str_49 + 15, 32)
mwrite("u8", _str_49 + 16, 109)
mwrite("u8", _str_49 + 17, 117)
mwrite("u8", _str_49 + 18, 115)
mwrite("u8", _str_49 + 19, 116)
mwrite("u8", _str_49 + 20, 32)
mwrite("u8", _str_49 + 21, 114)
mwrite("u8", _str_49 + 22, 101)
mwrite("u8", _str_49 + 23, 116)
mwrite("u8", _str_49 + 24, 117)
mwrite("u8", _str_49 + 25, 114)
mwrite("u8", _str_49 + 26, 110)
mwrite("u8", _str_49 + 27, 32)
mwrite("u8", _str_49 + 28, 97)
mwrite("u8", _str_49 + 29, 32)
mwrite("u8", _str_49 + 30, 115)
mwrite("u8", _str_49 + 31, 116)
mwrite("u8", _str_49 + 32, 114)
mwrite("u8", _str_49 + 33, 105)
mwrite("u8", _str_49 + 34, 110)
mwrite("u8", _str_49 + 35, 103)
mwrite("u8", _str_50 + 0, 39)
mwrite("u8", _str_50 + 1, 116)
mwrite("u8", _str_50 + 2, 111)
mwrite("u8", _str_50 + 3, 115)
mwrite("u8", _str_50 + 4, 116)
mwrite("u8", _str_50 + 5, 114)
mwrite("u8", _str_50 + 6, 105)
mwrite("u8", _str_50 + 7, 110)
mwrite("u8", _str_50 + 8, 103)
mwrite("u8", _str_50 + 9, 39)
mwrite("u8", _str_50 + 10, 32)
mwrite("u8", _str_50 + 11, 109)
mwrite("u8", _str_50 + 12, 117)
mwrite("u8", _str_50 + 13, 115)
mwrite("u8", _str_50 + 14, 116)
mwrite("u8", _str_50 + 15, 32)
mwrite("u8", _str_50 + 16, 114)
mwrite("u8", _str_50 + 17, 101)
mwrite("u8", _str_50 + 18, 116)
mwrite("u8", _str_50 + 19, 117)
mwrite("u8", _str_50 + 20, 114)
mwrite("u8", _str_50 + 21, 110)
mwrite("u8", _str_50 + 22, 32)
mwrite("u8", _str_50 + 23, 97)
mwrite("u8", _str_50 + 24, 32)
mwrite("u8", _str_50 + 25, 115)
mwrite("u8", _str_50 + 26, 116)
mwrite("u8", _str_50 + 27, 114)
mwrite("u8", _str_50 + 28, 105)
mwrite("u8", _str_50 + 29, 110)
mwrite("u8", _str_50 + 30, 103)
mwrite("u8", _str_50 + 31, 32)
mwrite("u8", _str_50 + 32, 116)
mwrite("u8", _str_50 + 33, 111)
mwrite("u8", _str_50 + 34, 32)
mwrite("u8", _str_50 + 35, 39)
mwrite("u8", _str_50 + 36, 112)
mwrite("u8", _str_50 + 37, 114)
mwrite("u8", _str_50 + 38, 105)
mwrite("u8", _str_50 + 39, 110)
mwrite("u8", _str_50 + 40, 116)
mwrite("u8", _str_50 + 41, 39)
mwrite("u8", _str_53 + 0, 105)
mwrite("u8", _str_53 + 1, 110)
mwrite("u8", _str_53 + 2, 100)
mwrite("u8", _str_53 + 3, 101)
mwrite("u8", _str_53 + 4, 120)
mwrite("u8", _str_53 + 5, 32)
mwrite("u8", _str_53 + 6, 111)
mwrite("u8", _str_53 + 7, 117)
mwrite("u8", _str_53 + 8, 116)
mwrite("u8", _str_53 + 9, 32)
mwrite("u8", _str_53 + 10, 111)
mwrite("u8", _str_53 + 11, 102)
mwrite("u8", _str_53 + 12, 32)
mwrite("u8", _str_53 + 13, 114)
mwrite("u8", _str_53 + 14, 97)
mwrite("u8", _str_53 + 15, 110)
mwrite("u8", _str_53 + 16, 103)
mwrite("u8", _str_53 + 17, 101)
mwrite("u8", _str_54 + 0, 39)
mwrite("u8", _str_54 + 1, 115)
mwrite("u8", _str_54 + 2, 101)
mwrite("u8", _str_54 + 3, 116)
mwrite("u8", _str_54 + 4, 102)
mwrite("u8", _str_54 + 5, 101)
mwrite("u8", _str_54 + 6, 110)
mwrite("u8", _str_54 + 7, 118)
mwrite("u8", _str_54 + 8, 39)
mwrite("u8", _str_54 + 9, 32)
mwrite("u8", _str_54 + 10, 99)
mwrite("u8", _str_54 + 11, 97)
mwrite("u8", _str_54 + 12, 110)
mwrite("u8", _str_54 + 13, 110)
mwrite("u8", _str_54 + 14, 111)
mwrite("u8", _str_54 + 15, 116)
mwrite("u8", _str_54 + 16, 32)
mwrite("u8", _str_54 + 17, 99)
mwrite("u8", _str_54 + 18, 104)
mwrite("u8", _str_54 + 19, 97)
mwrite("u8", _str_54 + 20, 110)
mwrite("u8", _str_54 + 21, 103)
mwrite("u8", _str_54 + 22, 101)
mwrite("u8", _str_54 + 23, 32)
mwrite("u8", _str_54 + 24, 101)
mwrite("u8", _str_54 + 25, 110)
mwrite("u8", _str_54 + 26, 118)
mwrite("u8", _str_54 + 27, 105)
mwrite("u8", _str_54 + 28, 114)
mwrite("u8", _str_54 + 29, 111)
mwrite("u8", _str_54 + 30, 110)
mwrite("u8", _str_54 + 31, 109)
mwrite("u8", _str_54 + 32, 101)
mwrite("u8", _str_54 + 33, 110)
mwrite("u8", _str_54 + 34, 116)
mwrite("u8", _str_54 + 35, 32)
mwrite("u8", _str_54 + 36, 111)
mwrite("u8", _str_54 + 37, 102)
mwrite("u8", _str_54 + 38, 32)
mwrite("u8", _str_54 + 39, 103)
mwrite("u8", _str_54 + 40, 105)
mwrite("u8", _str_54 + 41, 118)
mwrite("u8", _str_54 + 42, 101)
mwrite("u8", _str_54 + 43, 110)
mwrite("u8", _str_54 + 44, 32)
mwrite("u8", _str_54 + 45, 111)
mwrite("u8", _str_54 + 46, 98)
mwrite("u8", _str_54 + 47, 106)
mwrite("u8", _str_54 + 48, 101)
mwrite("u8", _str_54 + 49, 99)
mwrite("u8", _str_54 + 50, 116)
mwrite("u8", _str_55 + 0, 110)
mwrite("u8", _str_55 + 1, 105)
mwrite("u8", _str_55 + 2, 108)
mwrite("u8", _str_55 + 3, 32)
mwrite("u8", _str_55 + 4, 111)
mwrite("u8", _str_55 + 5, 114)
mwrite("u8", _str_55 + 6, 32)
mwrite("u8", _str_55 + 7, 116)
mwrite("u8", _str_55 + 8, 97)
mwrite("u8", _str_55 + 9, 98)
mwrite("u8", _str_55 + 10, 108)
mwrite("u8", _str_55 + 11, 101)
mwrite("u8", _str_55 + 12, 32)
mwrite("u8", _str_55 + 13, 101)
mwrite("u8", _str_55 + 14, 120)
mwrite("u8", _str_55 + 15, 112)
mwrite("u8", _str_55 + 16, 101)
mwrite("u8", _str_55 + 17, 99)
mwrite("u8", _str_55 + 18, 116)
mwrite("u8", _str_55 + 19, 101)
mwrite("u8", _str_55 + 20, 100)
mwrite("u8", _str_56 + 0, 99)
mwrite("u8", _str_56 + 1, 97)
mwrite("u8", _str_56 + 2, 110)
mwrite("u8", _str_56 + 3, 110)
mwrite("u8", _str_56 + 4, 111)
mwrite("u8", _str_56 + 5, 116)
mwrite("u8", _str_56 + 6, 32)
mwrite("u8", _str_56 + 7, 99)
mwrite("u8", _str_56 + 8, 104)
mwrite("u8", _str_56 + 9, 97)
mwrite("u8", _str_56 + 10, 110)
mwrite("u8", _str_56 + 11, 103)
mwrite("u8", _str_56 + 12, 101)
mwrite("u8", _str_56 + 13, 32)
mwrite("u8", _str_56 + 14, 97)
mwrite("u8", _str_56 + 15, 32)
mwrite("u8", _str_56 + 16, 112)
mwrite("u8", _str_56 + 17, 114)
mwrite("u8", _str_56 + 18, 111)
mwrite("u8", _str_56 + 19, 116)
mwrite("u8", _str_56 + 20, 101)
mwrite("u8", _str_56 + 21, 99)
mwrite("u8", _str_56 + 22, 116)
mwrite("u8", _str_56 + 23, 101)
mwrite("u8", _str_56 + 24, 100)
mwrite("u8", _str_56 + 25, 32)
mwrite("u8", _str_56 + 26, 109)
mwrite("u8", _str_56 + 27, 101)
mwrite("u8", _str_56 + 28, 116)
mwrite("u8", _str_56 + 29, 97)
mwrite("u8", _str_56 + 30, 116)
mwrite("u8", _str_56 + 31, 97)
mwrite("u8", _str_56 + 32, 98)
mwrite("u8", _str_56 + 33, 108)
mwrite("u8", _str_56 + 34, 101)
mwrite("u8", _str_57 + 0, 98)
mwrite("u8", _str_57 + 1, 97)
mwrite("u8", _str_57 + 2, 115)
mwrite("u8", _str_57 + 3, 101)
mwrite("u8", _str_57 + 4, 32)
mwrite("u8", _str_57 + 5, 111)
mwrite("u8", _str_57 + 6, 117)
mwrite("u8", _str_57 + 7, 116)
mwrite("u8", _str_57 + 8, 32)
mwrite("u8", _str_57 + 9, 111)
mwrite("u8", _str_57 + 10, 102)
mwrite("u8", _str_57 + 11, 32)
mwrite("u8", _str_57 + 12, 114)
mwrite("u8", _str_57 + 13, 97)
mwrite("u8", _str_57 + 14, 110)
mwrite("u8", _str_57 + 15, 103)
mwrite("u8", _str_57 + 16, 101)
mwrite("u8", _str_58 + 0, 95)
mwrite("u8", _str_58 + 1, 95)
mwrite("u8", _str_58 + 2, 116)
mwrite("u8", _str_58 + 3, 111)
mwrite("u8", _str_58 + 4, 115)
mwrite("u8", _str_58 + 5, 116)
mwrite("u8", _str_58 + 6, 114)
mwrite("u8", _str_58 + 7, 105)
mwrite("u8", _str_58 + 8, 110)
mwrite("u8", _str_58 + 9, 103)
mwrite("u8", _str_59 + 0, 116)
mwrite("u8", _str_59 + 1, 114)
mwrite("u8", _str_59 + 2, 117)
mwrite("u8", _str_59 + 3, 101)
mwrite("u8", _str_60 + 0, 102)
mwrite("u8", _str_60 + 1, 97)
mwrite("u8", _str_60 + 2, 108)
mwrite("u8", _str_60 + 3, 115)
mwrite("u8", _str_60 + 4, 101)
mwrite("u8", _str_61 + 0, 110)
mwrite("u8", _str_61 + 1, 105)
mwrite("u8", _str_61 + 2, 108)
mwrite("u8", _str_62 + 0, 37)
mwrite("u8", _str_62 + 1, 115)
mwrite("u8", _str_62 + 2, 58)
mwrite("u8", _str_62 + 3, 32)
mwrite("u8", _str_62 + 4, 37)
mwrite("u8", _str_62 + 5, 112)
mwrite("u8", _str_63 + 0, 116)
mwrite("u8", _str_63 + 1, 111)
mwrite("u8", _str_63 + 2, 111)
mwrite("u8", _str_63 + 3, 32)
mwrite("u8", _str_63 + 4, 109)
mwrite("u8", _str_63 + 5, 97)
mwrite("u8", _str_63 + 6, 110)
mwrite("u8", _str_63 + 7, 121)
mwrite("u8", _str_63 + 8, 32)
mwrite("u8", _str_63 + 9, 114)
mwrite("u8", _str_63 + 10, 101)
mwrite("u8", _str_63 + 11, 115)
mwrite("u8", _str_63 + 12, 117)
mwrite("u8", _str_63 + 13, 108)
mwrite("u8", _str_63 + 14, 116)
mwrite("u8", _str_63 + 15, 115)
mwrite("u8", _str_63 + 16, 32)
mwrite("u8", _str_63 + 17, 116)
mwrite("u8", _str_63 + 18, 111)
mwrite("u8", _str_63 + 19, 32)
mwrite("u8", _str_63 + 20, 117)
mwrite("u8", _str_63 + 21, 110)
mwrite("u8", _str_63 + 22, 112)
mwrite("u8", _str_63 + 23, 97)
mwrite("u8", _str_63 + 24, 99)
mwrite("u8", _str_63 + 25, 107)
mwrite("u8", _str_64 + 0, 98)
mwrite("u8", _str_64 + 1, 111)
mwrite("u8", _str_64 + 2, 111)
mwrite("u8", _str_64 + 3, 108)
mwrite("u8", _str_64 + 4, 101)
mwrite("u8", _str_64 + 5, 97)
mwrite("u8", _str_64 + 6, 110)
mwrite("u8", _str_64 + 7, 32)
mwrite("u8", _str_64 + 8, 111)
mwrite("u8", _str_64 + 9, 114)
mwrite("u8", _str_64 + 10, 32)
mwrite("u8", _str_64 + 11, 112)
mwrite("u8", _str_64 + 12, 114)
mwrite("u8", _str_64 + 13, 111)
mwrite("u8", _str_64 + 14, 120)
mwrite("u8", _str_64 + 15, 121)
mwrite("u8", _str_64 + 16, 32)
mwrite("u8", _str_64 + 17, 101)
mwrite("u8", _str_64 + 18, 120)
mwrite("u8", _str_64 + 19, 112)
mwrite("u8", _str_64 + 20, 101)
mwrite("u8", _str_64 + 21, 99)
mwrite("u8", _str_64 + 22, 116)
mwrite("u8", _str_64 + 23, 101)
mwrite("u8", _str_64 + 24, 100)
mwrite("u8", _str_65 + 0, 99)
mwrite("u8", _str_65 + 1, 114)
mwrite("u8", _str_65 + 2, 101)
mwrite("u8", _str_65 + 3, 97)
mwrite("u8", _str_65 + 4, 116)
mwrite("u8", _str_65 + 5, 101)
mwrite("u8", _str_66 + 0, 114)
mwrite("u8", _str_66 + 1, 101)
mwrite("u8", _str_66 + 2, 115)
mwrite("u8", _str_66 + 3, 117)
mwrite("u8", _str_66 + 4, 109)
mwrite("u8", _str_66 + 5, 101)
mwrite("u8", _str_67 + 0, 114)
mwrite("u8", _str_67 + 1, 117)
mwrite("u8", _str_67 + 2, 110)
mwrite("u8", _str_67 + 3, 110)
mwrite("u8", _str_67 + 4, 105)
mwrite("u8", _str_67 + 5, 110)
mwrite("u8", _str_67 + 6, 103)
mwrite("u8", _str_68 + 0, 115)
mwrite("u8", _str_68 + 1, 116)
mwrite("u8", _str_68 + 2, 97)
mwrite("u8", _str_68 + 3, 116)
mwrite("u8", _str_68 + 4, 117)
mwrite("u8", _str_68 + 5, 115)
mwrite("u8", _str_69 + 0, 119)
mwrite("u8", _str_69 + 1, 114)
mwrite("u8", _str_69 + 2, 97)
mwrite("u8", _str_69 + 3, 112)
mwrite("u8", _str_70 + 0, 121)
mwrite("u8", _str_70 + 1, 105)
mwrite("u8", _str_70 + 2, 101)
mwrite("u8", _str_70 + 3, 108)
mwrite("u8", _str_70 + 4, 100)
mwrite("u8", _str_71 + 0, 76)
mwrite("u8", _str_71 + 1, 117)
mwrite("u8", _str_71 + 2, 97)
mwrite("u8", _str_71 + 3, 32)
mwrite("u8", _str_71 + 4, 102)
mwrite("u8", _str_71 + 5, 117)
mwrite("u8", _str_71 + 6, 110)
mwrite("u8", _str_71 + 7, 99)
mwrite("u8", _str_71 + 8, 116)
mwrite("u8", _str_71 + 9, 105)
mwrite("u8", _str_71 + 10, 111)
mwrite("u8", _str_71 + 11, 110)
mwrite("u8", _str_71 + 12, 32)
mwrite("u8", _str_71 + 13, 101)
mwrite("u8", _str_71 + 14, 120)
mwrite("u8", _str_71 + 15, 112)
mwrite("u8", _str_71 + 16, 101)
mwrite("u8", _str_71 + 17, 99)
mwrite("u8", _str_71 + 18, 116)
mwrite("u8", _str_71 + 19, 101)
mwrite("u8", _str_71 + 20, 100)
mwrite("u8", _str_72 + 0, 99)
mwrite("u8", _str_72 + 1, 111)
mwrite("u8", _str_72 + 2, 114)
mwrite("u8", _str_72 + 3, 111)
mwrite("u8", _str_72 + 4, 117)
mwrite("u8", _str_72 + 5, 116)
mwrite("u8", _str_72 + 6, 105)
mwrite("u8", _str_72 + 7, 110)
mwrite("u8", _str_72 + 8, 101)
mwrite("u8", _str_72 + 9, 32)
mwrite("u8", _str_72 + 10, 101)
mwrite("u8", _str_72 + 11, 120)
mwrite("u8", _str_72 + 12, 112)
mwrite("u8", _str_72 + 13, 101)
mwrite("u8", _str_72 + 14, 99)
mwrite("u8", _str_72 + 15, 116)
mwrite("u8", _str_72 + 16, 101)
mwrite("u8", _str_72 + 17, 100)
mwrite("u8", _str_73 + 0, 116)
mwrite("u8", _str_73 + 1, 111)
mwrite("u8", _str_73 + 2, 111)
mwrite("u8", _str_73 + 3, 32)
mwrite("u8", _str_73 + 4, 109)
mwrite("u8", _str_73 + 5, 97)
mwrite("u8", _str_73 + 6, 110)
mwrite("u8", _str_73 + 7, 121)
mwrite("u8", _str_73 + 8, 32)
mwrite("u8", _str_73 + 9, 97)
mwrite("u8", _str_73 + 10, 114)
mwrite("u8", _str_73 + 11, 103)
mwrite("u8", _str_73 + 12, 117)
mwrite("u8", _str_73 + 13, 109)
mwrite("u8", _str_73 + 14, 101)
mwrite("u8", _str_73 + 15, 110)
mwrite("u8", _str_73 + 16, 116)
mwrite("u8", _str_73 + 17, 115)
mwrite("u8", _str_73 + 18, 32)
mwrite("u8", _str_73 + 19, 116)
mwrite("u8", _str_73 + 20, 111)
mwrite("u8", _str_73 + 21, 32)
mwrite("u8", _str_73 + 22, 114)
mwrite("u8", _str_73 + 23, 101)
mwrite("u8", _str_73 + 24, 115)
mwrite("u8", _str_73 + 25, 117)
mwrite("u8", _str_73 + 26, 109)
mwrite("u8", _str_73 + 27, 101)
mwrite("u8", _str_74 + 0, 99)
mwrite("u8", _str_74 + 1, 97)
mwrite("u8", _str_74 + 2, 110)
mwrite("u8", _str_74 + 3, 110)
mwrite("u8", _str_74 + 4, 111)
mwrite("u8", _str_74 + 5, 116)
mwrite("u8", _str_74 + 6, 32)
mwrite("u8", _str_74 + 7, 114)
mwrite("u8", _str_74 + 8, 101)
mwrite("u8", _str_74 + 9, 115)
mwrite("u8", _str_74 + 10, 117)
mwrite("u8", _str_74 + 11, 109)
mwrite("u8", _str_74 + 12, 101)
mwrite("u8", _str_74 + 13, 32)
mwrite("u8", _str_74 + 14, 37)
mwrite("u8", _str_74 + 15, 115)
mwrite("u8", _str_74 + 16, 32)
mwrite("u8", _str_74 + 17, 99)
mwrite("u8", _str_74 + 18, 111)
mwrite("u8", _str_74 + 19, 114)
mwrite("u8", _str_74 + 20, 111)
mwrite("u8", _str_74 + 21, 117)
mwrite("u8", _str_74 + 22, 116)
mwrite("u8", _str_74 + 23, 105)
mwrite("u8", _str_74 + 24, 110)
mwrite("u8", _str_74 + 25, 101)
mwrite("ptr", statnames + 0, _str_67)
mwrite("ptr", statnames + 8, _str_76)
mwrite("ptr", statnames + 16, _str_77)
mwrite("ptr", statnames + 24, _str_78)
mwrite("u8", _str_75 + 0, 116)
mwrite("u8", _str_75 + 1, 111)
mwrite("u8", _str_75 + 2, 111)
mwrite("u8", _str_75 + 3, 32)
mwrite("u8", _str_75 + 4, 109)
mwrite("u8", _str_75 + 5, 97)
mwrite("u8", _str_75 + 6, 110)
mwrite("u8", _str_75 + 7, 121)
mwrite("u8", _str_75 + 8, 32)
mwrite("u8", _str_75 + 9, 114)
mwrite("u8", _str_75 + 10, 101)
mwrite("u8", _str_75 + 11, 115)
mwrite("u8", _str_75 + 12, 117)
mwrite("u8", _str_75 + 13, 108)
mwrite("u8", _str_75 + 14, 116)
mwrite("u8", _str_75 + 15, 115)
mwrite("u8", _str_75 + 16, 32)
mwrite("u8", _str_75 + 17, 116)
mwrite("u8", _str_75 + 18, 111)
mwrite("u8", _str_75 + 19, 32)
mwrite("u8", _str_75 + 20, 114)
mwrite("u8", _str_75 + 21, 101)
mwrite("u8", _str_75 + 22, 115)
mwrite("u8", _str_75 + 23, 117)
mwrite("u8", _str_75 + 24, 109)
mwrite("u8", _str_75 + 25, 101)
mwrite("u8", _str_76 + 0, 115)
mwrite("u8", _str_76 + 1, 117)
mwrite("u8", _str_76 + 2, 115)
mwrite("u8", _str_76 + 3, 112)
mwrite("u8", _str_76 + 4, 101)
mwrite("u8", _str_76 + 5, 110)
mwrite("u8", _str_76 + 6, 100)
mwrite("u8", _str_76 + 7, 101)
mwrite("u8", _str_76 + 8, 100)
mwrite("u8", _str_77 + 0, 110)
mwrite("u8", _str_77 + 1, 111)
mwrite("u8", _str_77 + 2, 114)
mwrite("u8", _str_77 + 3, 109)
mwrite("u8", _str_77 + 4, 97)
mwrite("u8", _str_77 + 5, 108)
mwrite("u8", _str_78 + 0, 100)
mwrite("u8", _str_78 + 1, 101)
mwrite("u8", _str_78 + 2, 97)
mwrite("u8", _str_78 + 3, 100)
