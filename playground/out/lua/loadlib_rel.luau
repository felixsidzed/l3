--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 6702
local _str_1 = _mglobals + 6711
local _str_2 = _mglobals + 6716
local pk_funcs = _mglobals + 6728
local _str_3 = _mglobals + 6776
local _str_4 = _mglobals + 6784
local _str_5 = _mglobals + 6789
local _str_6 = _mglobals + 6798
local _str_7 = _mglobals + 6936
local _str_8 = _mglobals + 6942
local _str_9 = _mglobals + 6952
local _str_10 = _mglobals + 7021
local _str_11 = _mglobals + 7031
local _str_12 = _mglobals + 7038
local _str_13 = _mglobals + 7046
local _str_14 = _mglobals + 7053
local ll_funcs = _mglobals + 7064
local _str_15 = _mglobals + 7112
local _str_16 = _mglobals + 7120
local _str_17 = _mglobals + 7127
local _str_18 = _mglobals + 7134
local _str_19 = _mglobals + 7139
local _str_20 = _mglobals + 7144
local _str_21 = _mglobals + 7154
local _str_22 = _mglobals + 7213
local _str_23 = _mglobals + 7221
local _str_24 = _mglobals + 7255
local _str_25 = _mglobals + 7288
local _str_26 = _mglobals + 7290
local _str_27 = _mglobals + 7292
local _str_28 = _mglobals + 7322
local _str_29 = _mglobals + 7323
local _str_30 = _mglobals + 7325
local _str_32 = _mglobals + 7340
local _str_33 = _mglobals + 7342
local _str_35 = _mglobals + 7388
local _str_36 = _mglobals + 7390
local _str_37 = _mglobals + 7401
local _str_38 = _mglobals + 7431
local _str_39 = _mglobals + 7434
local _str_40 = _mglobals + 7438
local _str_41 = _mglobals + 7440
local _str_42 = _mglobals + 7455
local _str_43 = _mglobals + 7493
local _str_44 = _mglobals + 7495
local _str_45 = _mglobals + 7502
local _str_46 = _mglobals + 7510
local _str_47 = _mglobals + 7540
local _str_48 = _mglobals + 7546
local _str_49 = _mglobals + 7549
local _str_50 = _mglobals + 7558
local _str_51 = _mglobals + 7560
local sentinel_ = _mglobals + 7600
local _str_52 = _mglobals + 7604
local _str_53 = _mglobals + 7647
local _str_54 = _mglobals + 7681

-- i32 (ptr)
function luaopen_package(a0: ptr): number
	local v0: number, v1: ptr
	v0 = luaL_newmetatable(a0, _str)
	lua_pushcclosure(a0, 436, 0)
	lua_setfield(a0, 4294967294, _str_1)
	luaL_register(a0, _str_2, pk_funcs)
	lua_pushvalue(a0, 4294967295)
	lua_replace(a0, 4294957295)
	lua_createtable(a0, 4, 0)
	lua_pushcclosure(a0, 440, 0)
	lua_rawseti(a0, 4294967294, 1)
	lua_pushcclosure(a0, 441, 0)
	lua_rawseti(a0, 4294967294, 2)
	lua_pushcclosure(a0, 442, 0)
	lua_rawseti(a0, 4294967294, 3)
	lua_pushcclosure(a0, 443, 0)
	lua_rawseti(a0, 4294967294, 4)
	lua_setfield(a0, 4294967294, _str_3)
	setpath(a0, _str_4, _str_5, _str_6)
	setpath(a0, _str_7, _str_8, _str_9)
	lua_pushlstring(a0, _str_10, 9, 0)
	lua_setfield(a0, 4294967294, _str_11)
	v1 = luaL_findtable(a0, 4294957296, _str_12, 2)
	lua_setfield(a0, 4294967294, _str_13)
	lua_createtable(a0, 0, 0)
	lua_setfield(a0, 4294967294, _str_14)
	lua_pushvalue(a0, 4294957294)
	luaL_register(a0, 0, ll_funcs)
	lua_settop(a0, 4294967294)
	return 1
end
_functab[333] = luaopen_package
mwrite("u32", _mfunctab + 1412, 333)

-- i32 (ptr)
function gctm(a0: ptr): number
	local v0: ptr
	v0 = luaL_checkudata(a0, 1, _str)
	mwrite("ptr", v0, 0)
	return 0
end
_functab[436] = gctm
mwrite("u32", _mfunctab + 1416, 436)

-- void (ptr, ptr, ptr, ptr)
function setpath(a0: ptr, a1: ptr, a2: ptr, a3: ptr): unknown
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: ptr, v5lo: number, v5hi: number, v6: number, v7: boolean, v8lo: number, v8hi: number, v9: ptr, v10: ptr, v11: boolean, v12: number, v13: ptr, v14: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 16
			v0 = _msp
			_msp += 4097
			v1 = getenv(a2)
			v2 = (v1 == 0)
			if v2 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v3 = luaL_gsub(a0, v1, _str_38, _str_39)
			v4 = luaL_gsub(a0, v3, _str_40, a3)
			lua_remove(a0, 4294967294)
			_dispatchPc = 3
		elseif _dispatchPc == 2 then
			lua_pushstring(a0, a3)
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			llvm_lifetime_start_p0(v0)
			v5lo, v5hi = readlink(_str_41, v0, 4097, 0)
			v6 = bit32.band(v5lo, 4294967295)
			v7 = ((bit32.bxor(v6, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v7 then
				_dispatchPc = 4
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 4 then
			v8lo, v8hi = bit32.band(v5lo, 2147483647), bit32.band(v5hi, 0)
			v9 = (v0 + (bit32.bxor(v8lo, 2147483648) - 2147483648))
			mwrite("u8", v9, 0)
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			if v6 == 0 or v6 == 4097 then
				_dispatchPc = 8
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v10 = strrchr(v0, 47)
			v11 = (v10 == 0)
			if v11 then
				_dispatchPc = 8
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			mwrite("u8", v10, 0)
			v13 = lua_tolstring(a0, 4294967295, 0)
			v14 = luaL_gsub(a0, v13, _str_43, v0)
			lua_remove(a0, 4294967294)
			_dispatchPc = 9
		elseif _dispatchPc == 8 then
			v12 = luaL_error(a0, _str_42)
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			llvm_lifetime_end_p0(v0)
			lua_setfield(a0, 4294967294, a1)
			return
		end
	end
end
_functab[449] = setpath
mwrite("u32", _mfunctab + 1420, 449)

-- i32 (ptr)
function ll_loadlib(a0: ptr): number
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: ptr
	v0 = luaL_checklstring(a0, 1, 0)
	v1 = luaL_checklstring(a0, 2, 0)
	v2 = ll_loadfunc(a0, v0)
	lua_pushnil(a0)
	lua_insert(a0, 4294967294)
	v3 = (v2 == 1)
	v4 = (if v3 then _str_17 else _str_18)
	lua_pushstring(a0, v4)
	return 3
end
_functab[437] = ll_loadlib
mwrite("u32", _mfunctab + 1424, 437)

-- i32 (ptr)
function ll_seeall(a0: ptr): number
	local v0: number, v1: boolean, v2: number
	luaL_checktype(a0, 1, 5)
	v0 = lua_getmetatable(a0, 1)
	v1 = (v0 == 0)
	if v1 then
		lua_createtable(a0, 0, 1)
		lua_pushvalue(a0, 4294967295)
		v2 = lua_setmetatable(a0, 1)
	end
	lua_pushvalue(a0, 4294957294)
	lua_setfield(a0, 4294967294, _str_22)
	return 0
end
_functab[438] = ll_seeall
mwrite("u32", _mfunctab + 1428, 438)

-- i32 (ptr, ptr)
function ll_loadfunc(a0: ptr, a1: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: ptr, v5: number, v6: ptr, v7: ptr, v8: ptr, v9: boolean, v10: number
	v0 = lua_pushfstring(a0, _str_19, _str_20, a1)
	lua_gettable(a0, 4294957296)
	v1 = lua_type(a0, 4294967295)
	v2 = (v1 == 0)
	if v2 then
		lua_settop(a0, 4294967294)
		v4 = lua_newuserdata(a0, 8, 0)
		mwrite("ptr", v4, 0)
		lua_getfield(a0, 4294957296, _str)
		v5 = lua_setmetatable(a0, 4294967294)
		v6 = lua_pushfstring(a0, _str_19, _str_20, a1)
		lua_pushvalue(a0, 4294967294)
		lua_settable(a0, 4294957296)
		v7 = v4
	else
		v3 = lua_touserdata(a0, 4294967295)
		v7 = v3
	end
	v8 = mread("ptr", v7)
	v9 = (v8 == 0)
	lua_pushlstring(a0, _str_21, 58, 0)
	if v9 then
		mwrite("ptr", v7, 0)
		v10 = 1
	else
		v10 = 2
	end
	return v10
end
_functab[439] = ll_loadfunc
mwrite("u32", _mfunctab + 1432, 439)

-- i32 (ptr)
function loader_preload(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: number, v4: number, v5: boolean, v6: ptr
	v0 = luaL_checklstring(a0, 1, 0)
	lua_getfield(a0, 4294957295, _str_14)
	v1 = lua_type(a0, 4294967295)
	v2 = (v1 == 5)
	if v2 then
	else
		v3 = luaL_error(a0, _str_23)
	end
	lua_getfield(a0, 4294967295, v0)
	v4 = lua_type(a0, 4294967295)
	v5 = (v4 == 0)
	if v5 then
		v6 = lua_pushfstring(a0, _str_24, v0)
	end
	return 1
end
_functab[440] = loader_preload
mwrite("u32", _mfunctab + 1436, 440)

-- i32 (ptr)
function loader_Lua(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: boolean, v5: ptr, v6: ptr, v7: number
	v0 = luaL_checklstring(a0, 1, 0)
	v1 = findfile(a0, v0, _str_4)
	v2 = (v1 == 0)
	if v2 then
	else
		v3 = luaL_loadfile(a0, v1)
		v4 = (v3 == 0)
		if v4 then
		else
			v5 = lua_tolstring(a0, 1, 0)
			v6 = lua_tolstring(a0, 4294967295, 0)
			v7 = luaL_error(a0, _str_33, v5, v1, v6)
		end
	end
	return 1
end
_functab[441] = loader_Lua
mwrite("u32", _mfunctab + 1440, 441)

-- i32 (ptr)
function loader_C(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: boolean, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: ptr, v11: ptr, v12: number
	v0 = luaL_checklstring(a0, 1, 0)
	v1 = findfile(a0, v0, _str_7)
	v2 = (v1 == 0)
	if v2 then
	else
		v3 = strchr(v0, 45)
		v4 = (v3 == 0)
		v5 = (v3 + 1)
		v6 = (if v4 then v0 else v5)
		v7 = luaL_gsub(a0, v6, _str_25, _str_35)
		v8 = lua_pushfstring(a0, _str_36, v7)
		lua_remove(a0, 4294967294)
		v9 = ll_loadfunc(a0, v1)
		v10 = lua_tolstring(a0, 1, 0)
		v11 = lua_tolstring(a0, 4294967295, 0)
		v12 = luaL_error(a0, _str_33, v10, v1, v11)
	end
	return 1
end
_functab[442] = loader_C
mwrite("u32", _mfunctab + 1444, 442)

-- i32 (ptr)
function loader_Croot(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3lo: number, v3hi: number, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: number, v16: boolean, v17: ptr, v18: ptr, v19: number, v20: ptr, v21: number
	v0 = luaL_checklstring(a0, 1, 0)
	v1 = strchr(v0, 46)
	v2 = (v1 == 0)
	if v2 then
		v21 = 0
	else
		v3lo, v3hi = v1, 0
		v4lo, v4hi = v0, 0
		v5lo, v5hi = bit32.band(v3lo - v4lo, 0xFFFFFFFF), bit32.band(v3hi - v4hi - (v3lo < v4lo and 1 or 0), 0xFFFFFFFF)
		lua_pushlstring(a0, v0, v5lo, v5hi)
		v6 = lua_tolstring(a0, 4294967295, 0)
		v7 = findfile(a0, v6, _str_7)
		v8 = (v7 == 0)
		if v8 then
			v21 = 1
		else
			v9 = strchr(v0, 45)
			v10 = (v9 == 0)
			v11 = (v9 + 1)
			v12 = (if v10 then v0 else v11)
			v13 = luaL_gsub(a0, v12, _str_25, _str_35)
			v14 = lua_pushfstring(a0, _str_36, v13)
			lua_remove(a0, 4294967294)
			v15 = ll_loadfunc(a0, v7)
			v16 = (v15 == 2)
			if v16 then
			else
				v17 = lua_tolstring(a0, 1, 0)
				v18 = lua_tolstring(a0, 4294967295, 0)
				v19 = luaL_error(a0, _str_33, v17, v7, v18)
			end
			v20 = lua_pushfstring(a0, _str_37, v0, v7)
			v21 = 1
		end
	end
	return v21
end
_functab[443] = loader_Croot
mwrite("u32", _mfunctab + 1448, 443)

-- ptr (ptr, ptr, ptr)
function findfile(a0: ptr, a1: ptr, a2: ptr): ptr
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: ptr, v5: number, v6: ptr, v7: ptr, v8: ptr, v9: boolean, v10lo: number, v10hi: number, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16: ptr, v17: ptr, v18: ptr, v19: boolean, v20: number, v21: ptr, v22: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = luaL_gsub(a0, a1, _str_25, _str_26)
			lua_getfield(a0, 4294957295, a2)
			v1 = lua_tolstring(a0, 4294967295, 0)
			v2 = (v1 == 0)
			if v2 then
				_dispatchPc = 1
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			v3 = luaL_error(a0, _str_27, a2)
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			lua_pushlstring(a0, _str_28, 0, 0)
			v4 = v1
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v5 = mread("u8", v4)
			if v5 == 59 then
				_dispatchPc = 4
			elseif v5 == 0 then
				v22 = 0
				_dispatchPc = 9
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 4 then
			v6 = (v4 + 1)
			v7 = v6
			_dispatchPc = 11
		elseif _dispatchPc == 5 then
			v8 = strchr(v4, 59)
			v9 = (v8 == 0)
			if v9 then
				_dispatchPc = 6
			else
				v12 = v8
				_dispatchPc = 7
			end
		elseif _dispatchPc == 6 then
			v10lo, v10hi = strlen(v4)
			v11 = (v4 + (bit32.bxor(v10lo, 2147483648) - 2147483648))
			v12 = v11
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v13lo, v13hi = v12, 0
			v14lo, v14hi = v4, 0
			v15lo, v15hi = bit32.band(v13lo - v14lo, 0xFFFFFFFF), bit32.band(v13hi - v14hi - (v13lo < v14lo and 1 or 0), 0xFFFFFFFF)
			lua_pushlstring(a0, v4, v15lo, v15hi)
			v16 = lua_tolstring(a0, 4294967295, 0)
			v17 = luaL_gsub(a0, v16, _str_29, v0)
			lua_remove(a0, 4294967294)
			v18 = fopen(v17, _str_32)
			v19 = (v18 == 0)
			if v19 then
				_dispatchPc = 10
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v20 = fclose(v18)
			v22 = v17
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			return v22
		elseif _dispatchPc == 10 then
			v21 = lua_pushfstring(a0, _str_30, v17)
			lua_remove(a0, 4294967294)
			lua_concat(a0, 2)
			v7 = v12
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v4 = v7
			_dispatchPc = 3
		end
	end
end
_functab[444] = findfile
mwrite("u32", _mfunctab + 1452, 444)

-- i32 (ptr)
function ll_module(a0: ptr): number
	local v0: ptr, v1: ptr, v2: number, v3: number, v4: number, v5: boolean, v6: ptr, v7: boolean, v8: number, v9: number, v10: boolean, v11: ptr, v12: boolean, v13: ptr, v14: ptr, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17lo: number, v17hi: number, v18: number, v19: boolean, v20: number, v21: boolean, v22: number, v23: boolean, v24: number, v25: number, v26: boolean, v27: number, v28: number, v29: boolean, v30: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 120
			v1 = luaL_checklstring(a0, 1, 0)
			v2 = lua_gettop(a0)
			v3 = bit32.band((v2 + 1), 4294967295)
			lua_getfield(a0, 4294957296, _str_12)
			lua_getfield(a0, v3, v1)
			v4 = lua_type(a0, 4294967295)
			v5 = (v4 == 5)
			if v5 then
				_dispatchPc = 4
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			lua_settop(a0, 4294967294)
			v6 = luaL_findtable(a0, 4294957294, v1, 1)
			v7 = (v6 == 0)
			if v7 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v8 = luaL_error(a0, _str_46, v1)
			v30 = v8
			_dispatchPc = 12
		elseif _dispatchPc == 3 then
			lua_pushvalue(a0, 4294967295)
			lua_setfield(a0, v3, v1)
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			lua_getfield(a0, 4294967295, _str_47)
			v9 = lua_type(a0, 4294967295)
			v10 = (v9 == 0)
			lua_settop(a0, 4294967294)
			if v10 then
				_dispatchPc = 5
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 5 then
			lua_pushvalue(a0, 4294967295)
			lua_setfield(a0, 4294967294, _str_48)
			lua_pushstring(a0, v1)
			lua_setfield(a0, 4294967294, _str_47)
			v11 = strrchr(v1, 46)
			v12 = (v11 == 0)
			v13 = (v11 + 1)
			v14 = (if v12 then v1 else v13)
			v15lo, v15hi = v14, 0
			v16lo, v16hi = v1, 0
			v17lo, v17hi = bit32.band(v15lo - v16lo, 0xFFFFFFFF), bit32.band(v15hi - v16hi - (v15lo < v16lo and 1 or 0), 0xFFFFFFFF)
			lua_pushlstring(a0, v1, v17lo, v17hi)
			lua_setfield(a0, 4294967294, _str_49)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			lua_pushvalue(a0, 4294967295)
			llvm_lifetime_start_p0(v0)
			v18 = lua_getstack(a0, 1, v0)
			v19 = (v18 == 0)
			if v19 then
				_dispatchPc = 9
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v20 = lua_getinfo(a0, _str_50, v0)
			v21 = (v20 == 0)
			if v21 then
				_dispatchPc = 9
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v22 = lua_iscfunction(a0, 4294967295)
			v23 = (v22 == 0)
			if v23 then
				_dispatchPc = 10
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v24 = luaL_error(a0, _str_51)
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			lua_pushvalue(a0, 4294967294)
			v25 = lua_setfenv(a0, 4294967294)
			lua_settop(a0, 4294967294)
			llvm_lifetime_end_p0(v0)
			v26 = ((bit32.bxor(v2, 2147483648) - 2147483648) < (bit32.bxor(2, 2147483648) - 2147483648))
			if v26 then
				v30 = 0
				_dispatchPc = 12
			else
				v27 = 2
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			lua_pushvalue(a0, v27)
			lua_pushvalue(a0, 4294967294)
			lua_call(a0, 1, 0)
			v28 = bit32.band((v27 + 1), 4294967295)
			v29 = (v27 == v2)
			if v29 then
				v30 = 0
				_dispatchPc = 12
			else
				v27 = v28
				_dispatchPc = 11
			end
		elseif _dispatchPc == 12 then
			return v30
		end
	end
end
_functab[446] = ll_module
mwrite("u32", _mfunctab + 1456, 446)

-- i32 (ptr)
function ll_require(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: boolean, v5: number, v6: number, v7: boolean, v8: number, v9: number, v10: number, v11: boolean, v12: ptr, v13: number, v14: number, v15: boolean, v16: number, v17: boolean, v18: number, v19: number, v20: boolean, v21: ptr, v22: boolean
	v0 = luaL_checklstring(a0, 1, 0)
	lua_settop(a0, 1)
	lua_getfield(a0, 4294957296, _str_12)
	lua_getfield(a0, 2, v0)
	v1 = lua_toboolean(a0, 4294967295)
	v2 = (v1 == 0)
	if v2 then
		lua_getfield(a0, 4294957295, _str_3)
		v6 = lua_type(a0, 4294967295)
		v7 = (v6 == 5)
		if v7 then
		else
			v8 = luaL_error(a0, _str_53)
		end
		lua_pushlstring(a0, _str_28, 0, 0)
		v9 = 1
		while true do
			lua_rawgeti(a0, 4294967294, v9)
			v10 = lua_type(a0, 4294967295)
			v11 = (v10 == 0)
			if v11 then
				v12 = lua_tolstring(a0, 4294967294, 0)
				v13 = luaL_error(a0, _str_54, v0, v12)
			end
			lua_pushstring(a0, v0)
			lua_call(a0, 1, 1)
			v14 = lua_type(a0, 4294967295)
			v15 = (v14 == 6)
			if v15 then
				break
			else
				v16 = lua_isstring(a0, 4294967295)
				v17 = (v16 == 0)
				if v17 then
					lua_settop(a0, 4294967294)
				else
					lua_concat(a0, 2)
				end
				v18 = bit32.band((v9 + 1), 4294967295)
				v9 = v18
			end
		end
		lua_pushlightuserdata(a0, sentinel_)
		lua_setfield(a0, 2, v0)
		lua_pushstring(a0, v0)
		lua_call(a0, 1, 1)
		v19 = lua_type(a0, 4294967295)
		v20 = (v19 == 0)
		if v20 then
		else
			lua_setfield(a0, 2, v0)
		end
		lua_getfield(a0, 2, v0)
		v21 = lua_touserdata(a0, 4294967295)
		v22 = (v21 == sentinel_)
		if v22 then
			lua_pushboolean(a0, 1)
			lua_pushvalue(a0, 4294967295)
			lua_setfield(a0, 2, v0)
		end
	else
		v3 = lua_touserdata(a0, 4294967295)
		v4 = (v3 == sentinel_)
		if v4 then
			v5 = luaL_error(a0, _str_52, v0)
		end
	end
	return 1
end
_functab[447] = ll_require
mwrite("u32", _mfunctab + 1460, 447)

mwrite("u8", _str + 0, 95)
mwrite("u8", _str + 1, 76)
mwrite("u8", _str + 2, 79)
mwrite("u8", _str + 3, 65)
mwrite("u8", _str + 4, 68)
mwrite("u8", _str + 5, 76)
mwrite("u8", _str + 6, 73)
mwrite("u8", _str + 7, 66)
mwrite("u8", _str_1 + 0, 95)
mwrite("u8", _str_1 + 1, 95)
mwrite("u8", _str_1 + 2, 103)
mwrite("u8", _str_1 + 3, 99)
mwrite("u8", _str_2 + 0, 112)
mwrite("u8", _str_2 + 1, 97)
mwrite("u8", _str_2 + 2, 99)
mwrite("u8", _str_2 + 3, 107)
mwrite("u8", _str_2 + 4, 97)
mwrite("u8", _str_2 + 5, 103)
mwrite("u8", _str_2 + 6, 101)
mwrite("ptr", pk_funcs + 0, _str_15)
mwrite("ptr", pk_funcs + 8, 437)
mwrite("ptr", pk_funcs + 16, _str_16)
mwrite("ptr", pk_funcs + 24, 438)
mwrite("u8", _str_3 + 0, 108)
mwrite("u8", _str_3 + 1, 111)
mwrite("u8", _str_3 + 2, 97)
mwrite("u8", _str_3 + 3, 100)
mwrite("u8", _str_3 + 4, 101)
mwrite("u8", _str_3 + 5, 114)
mwrite("u8", _str_3 + 6, 115)
mwrite("u8", _str_4 + 0, 112)
mwrite("u8", _str_4 + 1, 97)
mwrite("u8", _str_4 + 2, 116)
mwrite("u8", _str_4 + 3, 104)
mwrite("u8", _str_5 + 0, 76)
mwrite("u8", _str_5 + 1, 85)
mwrite("u8", _str_5 + 2, 65)
mwrite("u8", _str_5 + 3, 95)
mwrite("u8", _str_5 + 4, 80)
mwrite("u8", _str_5 + 5, 65)
mwrite("u8", _str_5 + 6, 84)
mwrite("u8", _str_5 + 7, 72)
mwrite("u8", _str_6 + 0, 46)
mwrite("u8", _str_6 + 1, 47)
mwrite("u8", _str_6 + 2, 63)
mwrite("u8", _str_6 + 3, 46)
mwrite("u8", _str_6 + 4, 108)
mwrite("u8", _str_6 + 5, 117)
mwrite("u8", _str_6 + 6, 97)
mwrite("u8", _str_6 + 7, 59)
mwrite("u8", _str_6 + 8, 47)
mwrite("u8", _str_6 + 9, 117)
mwrite("u8", _str_6 + 10, 115)
mwrite("u8", _str_6 + 11, 114)
mwrite("u8", _str_6 + 12, 47)
mwrite("u8", _str_6 + 13, 108)
mwrite("u8", _str_6 + 14, 111)
mwrite("u8", _str_6 + 15, 99)
mwrite("u8", _str_6 + 16, 97)
mwrite("u8", _str_6 + 17, 108)
mwrite("u8", _str_6 + 18, 47)
mwrite("u8", _str_6 + 19, 115)
mwrite("u8", _str_6 + 20, 104)
mwrite("u8", _str_6 + 21, 97)
mwrite("u8", _str_6 + 22, 114)
mwrite("u8", _str_6 + 23, 101)
mwrite("u8", _str_6 + 24, 47)
mwrite("u8", _str_6 + 25, 108)
mwrite("u8", _str_6 + 26, 117)
mwrite("u8", _str_6 + 27, 97)
mwrite("u8", _str_6 + 28, 47)
mwrite("u8", _str_6 + 29, 53)
mwrite("u8", _str_6 + 30, 46)
mwrite("u8", _str_6 + 31, 49)
mwrite("u8", _str_6 + 32, 47)
mwrite("u8", _str_6 + 33, 63)
mwrite("u8", _str_6 + 34, 46)
mwrite("u8", _str_6 + 35, 108)
mwrite("u8", _str_6 + 36, 117)
mwrite("u8", _str_6 + 37, 97)
mwrite("u8", _str_6 + 38, 59)
mwrite("u8", _str_6 + 39, 47)
mwrite("u8", _str_6 + 40, 117)
mwrite("u8", _str_6 + 41, 115)
mwrite("u8", _str_6 + 42, 114)
mwrite("u8", _str_6 + 43, 47)
mwrite("u8", _str_6 + 44, 108)
mwrite("u8", _str_6 + 45, 111)
mwrite("u8", _str_6 + 46, 99)
mwrite("u8", _str_6 + 47, 97)
mwrite("u8", _str_6 + 48, 108)
mwrite("u8", _str_6 + 49, 47)
mwrite("u8", _str_6 + 50, 115)
mwrite("u8", _str_6 + 51, 104)
mwrite("u8", _str_6 + 52, 97)
mwrite("u8", _str_6 + 53, 114)
mwrite("u8", _str_6 + 54, 101)
mwrite("u8", _str_6 + 55, 47)
mwrite("u8", _str_6 + 56, 108)
mwrite("u8", _str_6 + 57, 117)
mwrite("u8", _str_6 + 58, 97)
mwrite("u8", _str_6 + 59, 47)
mwrite("u8", _str_6 + 60, 53)
mwrite("u8", _str_6 + 61, 46)
mwrite("u8", _str_6 + 62, 49)
mwrite("u8", _str_6 + 63, 47)
mwrite("u8", _str_6 + 64, 63)
mwrite("u8", _str_6 + 65, 47)
mwrite("u8", _str_6 + 66, 105)
mwrite("u8", _str_6 + 67, 110)
mwrite("u8", _str_6 + 68, 105)
mwrite("u8", _str_6 + 69, 116)
mwrite("u8", _str_6 + 70, 46)
mwrite("u8", _str_6 + 71, 108)
mwrite("u8", _str_6 + 72, 117)
mwrite("u8", _str_6 + 73, 97)
mwrite("u8", _str_6 + 74, 59)
mwrite("u8", _str_6 + 75, 47)
mwrite("u8", _str_6 + 76, 117)
mwrite("u8", _str_6 + 77, 115)
mwrite("u8", _str_6 + 78, 114)
mwrite("u8", _str_6 + 79, 47)
mwrite("u8", _str_6 + 80, 108)
mwrite("u8", _str_6 + 81, 111)
mwrite("u8", _str_6 + 82, 99)
mwrite("u8", _str_6 + 83, 97)
mwrite("u8", _str_6 + 84, 108)
mwrite("u8", _str_6 + 85, 47)
mwrite("u8", _str_6 + 86, 108)
mwrite("u8", _str_6 + 87, 105)
mwrite("u8", _str_6 + 88, 98)
mwrite("u8", _str_6 + 89, 47)
mwrite("u8", _str_6 + 90, 108)
mwrite("u8", _str_6 + 91, 117)
mwrite("u8", _str_6 + 92, 97)
mwrite("u8", _str_6 + 93, 47)
mwrite("u8", _str_6 + 94, 53)
mwrite("u8", _str_6 + 95, 46)
mwrite("u8", _str_6 + 96, 49)
mwrite("u8", _str_6 + 97, 47)
mwrite("u8", _str_6 + 98, 63)
mwrite("u8", _str_6 + 99, 46)
mwrite("u8", _str_6 + 100, 108)
mwrite("u8", _str_6 + 101, 117)
mwrite("u8", _str_6 + 102, 97)
mwrite("u8", _str_6 + 103, 59)
mwrite("u8", _str_6 + 104, 47)
mwrite("u8", _str_6 + 105, 117)
mwrite("u8", _str_6 + 106, 115)
mwrite("u8", _str_6 + 107, 114)
mwrite("u8", _str_6 + 108, 47)
mwrite("u8", _str_6 + 109, 108)
mwrite("u8", _str_6 + 110, 111)
mwrite("u8", _str_6 + 111, 99)
mwrite("u8", _str_6 + 112, 97)
mwrite("u8", _str_6 + 113, 108)
mwrite("u8", _str_6 + 114, 47)
mwrite("u8", _str_6 + 115, 108)
mwrite("u8", _str_6 + 116, 105)
mwrite("u8", _str_6 + 117, 98)
mwrite("u8", _str_6 + 118, 47)
mwrite("u8", _str_6 + 119, 108)
mwrite("u8", _str_6 + 120, 117)
mwrite("u8", _str_6 + 121, 97)
mwrite("u8", _str_6 + 122, 47)
mwrite("u8", _str_6 + 123, 53)
mwrite("u8", _str_6 + 124, 46)
mwrite("u8", _str_6 + 125, 49)
mwrite("u8", _str_6 + 126, 47)
mwrite("u8", _str_6 + 127, 63)
mwrite("u8", _str_6 + 128, 47)
mwrite("u8", _str_6 + 129, 105)
mwrite("u8", _str_6 + 130, 110)
mwrite("u8", _str_6 + 131, 105)
mwrite("u8", _str_6 + 132, 116)
mwrite("u8", _str_6 + 133, 46)
mwrite("u8", _str_6 + 134, 108)
mwrite("u8", _str_6 + 135, 117)
mwrite("u8", _str_6 + 136, 97)
mwrite("u8", _str_7 + 0, 99)
mwrite("u8", _str_7 + 1, 112)
mwrite("u8", _str_7 + 2, 97)
mwrite("u8", _str_7 + 3, 116)
mwrite("u8", _str_7 + 4, 104)
mwrite("u8", _str_8 + 0, 76)
mwrite("u8", _str_8 + 1, 85)
mwrite("u8", _str_8 + 2, 65)
mwrite("u8", _str_8 + 3, 95)
mwrite("u8", _str_8 + 4, 67)
mwrite("u8", _str_8 + 5, 80)
mwrite("u8", _str_8 + 6, 65)
mwrite("u8", _str_8 + 7, 84)
mwrite("u8", _str_8 + 8, 72)
mwrite("u8", _str_9 + 0, 46)
mwrite("u8", _str_9 + 1, 47)
mwrite("u8", _str_9 + 2, 63)
mwrite("u8", _str_9 + 3, 46)
mwrite("u8", _str_9 + 4, 115)
mwrite("u8", _str_9 + 5, 111)
mwrite("u8", _str_9 + 6, 59)
mwrite("u8", _str_9 + 7, 47)
mwrite("u8", _str_9 + 8, 117)
mwrite("u8", _str_9 + 9, 115)
mwrite("u8", _str_9 + 10, 114)
mwrite("u8", _str_9 + 11, 47)
mwrite("u8", _str_9 + 12, 108)
mwrite("u8", _str_9 + 13, 111)
mwrite("u8", _str_9 + 14, 99)
mwrite("u8", _str_9 + 15, 97)
mwrite("u8", _str_9 + 16, 108)
mwrite("u8", _str_9 + 17, 47)
mwrite("u8", _str_9 + 18, 108)
mwrite("u8", _str_9 + 19, 105)
mwrite("u8", _str_9 + 20, 98)
mwrite("u8", _str_9 + 21, 47)
mwrite("u8", _str_9 + 22, 108)
mwrite("u8", _str_9 + 23, 117)
mwrite("u8", _str_9 + 24, 97)
mwrite("u8", _str_9 + 25, 47)
mwrite("u8", _str_9 + 26, 53)
mwrite("u8", _str_9 + 27, 46)
mwrite("u8", _str_9 + 28, 49)
mwrite("u8", _str_9 + 29, 47)
mwrite("u8", _str_9 + 30, 63)
mwrite("u8", _str_9 + 31, 46)
mwrite("u8", _str_9 + 32, 115)
mwrite("u8", _str_9 + 33, 111)
mwrite("u8", _str_9 + 34, 59)
mwrite("u8", _str_9 + 35, 47)
mwrite("u8", _str_9 + 36, 117)
mwrite("u8", _str_9 + 37, 115)
mwrite("u8", _str_9 + 38, 114)
mwrite("u8", _str_9 + 39, 47)
mwrite("u8", _str_9 + 40, 108)
mwrite("u8", _str_9 + 41, 111)
mwrite("u8", _str_9 + 42, 99)
mwrite("u8", _str_9 + 43, 97)
mwrite("u8", _str_9 + 44, 108)
mwrite("u8", _str_9 + 45, 47)
mwrite("u8", _str_9 + 46, 108)
mwrite("u8", _str_9 + 47, 105)
mwrite("u8", _str_9 + 48, 98)
mwrite("u8", _str_9 + 49, 47)
mwrite("u8", _str_9 + 50, 108)
mwrite("u8", _str_9 + 51, 117)
mwrite("u8", _str_9 + 52, 97)
mwrite("u8", _str_9 + 53, 47)
mwrite("u8", _str_9 + 54, 53)
mwrite("u8", _str_9 + 55, 46)
mwrite("u8", _str_9 + 56, 49)
mwrite("u8", _str_9 + 57, 47)
mwrite("u8", _str_9 + 58, 108)
mwrite("u8", _str_9 + 59, 111)
mwrite("u8", _str_9 + 60, 97)
mwrite("u8", _str_9 + 61, 100)
mwrite("u8", _str_9 + 62, 97)
mwrite("u8", _str_9 + 63, 108)
mwrite("u8", _str_9 + 64, 108)
mwrite("u8", _str_9 + 65, 46)
mwrite("u8", _str_9 + 66, 115)
mwrite("u8", _str_9 + 67, 111)
mwrite("u8", _str_10 + 0, 47)
mwrite("u8", _str_10 + 1, 10)
mwrite("u8", _str_10 + 2, 59)
mwrite("u8", _str_10 + 3, 10)
mwrite("u8", _str_10 + 4, 63)
mwrite("u8", _str_10 + 5, 10)
mwrite("u8", _str_10 + 6, 33)
mwrite("u8", _str_10 + 7, 10)
mwrite("u8", _str_10 + 8, 45)
mwrite("u8", _str_11 + 0, 99)
mwrite("u8", _str_11 + 1, 111)
mwrite("u8", _str_11 + 2, 110)
mwrite("u8", _str_11 + 3, 102)
mwrite("u8", _str_11 + 4, 105)
mwrite("u8", _str_11 + 5, 103)
mwrite("u8", _str_12 + 0, 95)
mwrite("u8", _str_12 + 1, 76)
mwrite("u8", _str_12 + 2, 79)
mwrite("u8", _str_12 + 3, 65)
mwrite("u8", _str_12 + 4, 68)
mwrite("u8", _str_12 + 5, 69)
mwrite("u8", _str_12 + 6, 68)
mwrite("u8", _str_13 + 0, 108)
mwrite("u8", _str_13 + 1, 111)
mwrite("u8", _str_13 + 2, 97)
mwrite("u8", _str_13 + 3, 100)
mwrite("u8", _str_13 + 4, 101)
mwrite("u8", _str_13 + 5, 100)
mwrite("u8", _str_14 + 0, 112)
mwrite("u8", _str_14 + 1, 114)
mwrite("u8", _str_14 + 2, 101)
mwrite("u8", _str_14 + 3, 108)
mwrite("u8", _str_14 + 4, 111)
mwrite("u8", _str_14 + 5, 97)
mwrite("u8", _str_14 + 6, 100)
mwrite("ptr", ll_funcs + 0, _str_44)
mwrite("ptr", ll_funcs + 8, 446)
mwrite("ptr", ll_funcs + 16, _str_45)
mwrite("ptr", ll_funcs + 24, 447)
mwrite("u8", _str_15 + 0, 108)
mwrite("u8", _str_15 + 1, 111)
mwrite("u8", _str_15 + 2, 97)
mwrite("u8", _str_15 + 3, 100)
mwrite("u8", _str_15 + 4, 108)
mwrite("u8", _str_15 + 5, 105)
mwrite("u8", _str_15 + 6, 98)
mwrite("u8", _str_16 + 0, 115)
mwrite("u8", _str_16 + 1, 101)
mwrite("u8", _str_16 + 2, 101)
mwrite("u8", _str_16 + 3, 97)
mwrite("u8", _str_16 + 4, 108)
mwrite("u8", _str_16 + 5, 108)
mwrite("u8", _str_17 + 0, 97)
mwrite("u8", _str_17 + 1, 98)
mwrite("u8", _str_17 + 2, 115)
mwrite("u8", _str_17 + 3, 101)
mwrite("u8", _str_17 + 4, 110)
mwrite("u8", _str_17 + 5, 116)
mwrite("u8", _str_18 + 0, 105)
mwrite("u8", _str_18 + 1, 110)
mwrite("u8", _str_18 + 2, 105)
mwrite("u8", _str_18 + 3, 116)
mwrite("u8", _str_19 + 0, 37)
mwrite("u8", _str_19 + 1, 115)
mwrite("u8", _str_19 + 2, 37)
mwrite("u8", _str_19 + 3, 115)
mwrite("u8", _str_20 + 0, 76)
mwrite("u8", _str_20 + 1, 79)
mwrite("u8", _str_20 + 2, 65)
mwrite("u8", _str_20 + 3, 68)
mwrite("u8", _str_20 + 4, 76)
mwrite("u8", _str_20 + 5, 73)
mwrite("u8", _str_20 + 6, 66)
mwrite("u8", _str_20 + 7, 58)
mwrite("u8", _str_20 + 8, 32)
mwrite("u8", _str_21 + 0, 100)
mwrite("u8", _str_21 + 1, 121)
mwrite("u8", _str_21 + 2, 110)
mwrite("u8", _str_21 + 3, 97)
mwrite("u8", _str_21 + 4, 109)
mwrite("u8", _str_21 + 5, 105)
mwrite("u8", _str_21 + 6, 99)
mwrite("u8", _str_21 + 7, 32)
mwrite("u8", _str_21 + 8, 108)
mwrite("u8", _str_21 + 9, 105)
mwrite("u8", _str_21 + 10, 98)
mwrite("u8", _str_21 + 11, 114)
mwrite("u8", _str_21 + 12, 97)
mwrite("u8", _str_21 + 13, 114)
mwrite("u8", _str_21 + 14, 105)
mwrite("u8", _str_21 + 15, 101)
mwrite("u8", _str_21 + 16, 115)
mwrite("u8", _str_21 + 17, 32)
mwrite("u8", _str_21 + 18, 110)
mwrite("u8", _str_21 + 19, 111)
mwrite("u8", _str_21 + 20, 116)
mwrite("u8", _str_21 + 21, 32)
mwrite("u8", _str_21 + 22, 101)
mwrite("u8", _str_21 + 23, 110)
mwrite("u8", _str_21 + 24, 97)
mwrite("u8", _str_21 + 25, 98)
mwrite("u8", _str_21 + 26, 108)
mwrite("u8", _str_21 + 27, 101)
mwrite("u8", _str_21 + 28, 100)
mwrite("u8", _str_21 + 29, 59)
mwrite("u8", _str_21 + 30, 32)
mwrite("u8", _str_21 + 31, 99)
mwrite("u8", _str_21 + 32, 104)
mwrite("u8", _str_21 + 33, 101)
mwrite("u8", _str_21 + 34, 99)
mwrite("u8", _str_21 + 35, 107)
mwrite("u8", _str_21 + 36, 32)
mwrite("u8", _str_21 + 37, 121)
mwrite("u8", _str_21 + 38, 111)
mwrite("u8", _str_21 + 39, 117)
mwrite("u8", _str_21 + 40, 114)
mwrite("u8", _str_21 + 41, 32)
mwrite("u8", _str_21 + 42, 76)
mwrite("u8", _str_21 + 43, 117)
mwrite("u8", _str_21 + 44, 97)
mwrite("u8", _str_21 + 45, 32)
mwrite("u8", _str_21 + 46, 105)
mwrite("u8", _str_21 + 47, 110)
mwrite("u8", _str_21 + 48, 115)
mwrite("u8", _str_21 + 49, 116)
mwrite("u8", _str_21 + 50, 97)
mwrite("u8", _str_21 + 51, 108)
mwrite("u8", _str_21 + 52, 108)
mwrite("u8", _str_21 + 53, 97)
mwrite("u8", _str_21 + 54, 116)
mwrite("u8", _str_21 + 55, 105)
mwrite("u8", _str_21 + 56, 111)
mwrite("u8", _str_21 + 57, 110)
mwrite("u8", _str_22 + 0, 95)
mwrite("u8", _str_22 + 1, 95)
mwrite("u8", _str_22 + 2, 105)
mwrite("u8", _str_22 + 3, 110)
mwrite("u8", _str_22 + 4, 100)
mwrite("u8", _str_22 + 5, 101)
mwrite("u8", _str_22 + 6, 120)
mwrite("u8", _str_23 + 0, 39)
mwrite("u8", _str_23 + 1, 112)
mwrite("u8", _str_23 + 2, 97)
mwrite("u8", _str_23 + 3, 99)
mwrite("u8", _str_23 + 4, 107)
mwrite("u8", _str_23 + 5, 97)
mwrite("u8", _str_23 + 6, 103)
mwrite("u8", _str_23 + 7, 101)
mwrite("u8", _str_23 + 8, 46)
mwrite("u8", _str_23 + 9, 112)
mwrite("u8", _str_23 + 10, 114)
mwrite("u8", _str_23 + 11, 101)
mwrite("u8", _str_23 + 12, 108)
mwrite("u8", _str_23 + 13, 111)
mwrite("u8", _str_23 + 14, 97)
mwrite("u8", _str_23 + 15, 100)
mwrite("u8", _str_23 + 16, 39)
mwrite("u8", _str_23 + 17, 32)
mwrite("u8", _str_23 + 18, 109)
mwrite("u8", _str_23 + 19, 117)
mwrite("u8", _str_23 + 20, 115)
mwrite("u8", _str_23 + 21, 116)
mwrite("u8", _str_23 + 22, 32)
mwrite("u8", _str_23 + 23, 98)
mwrite("u8", _str_23 + 24, 101)
mwrite("u8", _str_23 + 25, 32)
mwrite("u8", _str_23 + 26, 97)
mwrite("u8", _str_23 + 27, 32)
mwrite("u8", _str_23 + 28, 116)
mwrite("u8", _str_23 + 29, 97)
mwrite("u8", _str_23 + 30, 98)
mwrite("u8", _str_23 + 31, 108)
mwrite("u8", _str_23 + 32, 101)
mwrite("u8", _str_24 + 0, 10)
mwrite("u8", _str_24 + 1, 9)
mwrite("u8", _str_24 + 2, 110)
mwrite("u8", _str_24 + 3, 111)
mwrite("u8", _str_24 + 4, 32)
mwrite("u8", _str_24 + 5, 102)
mwrite("u8", _str_24 + 6, 105)
mwrite("u8", _str_24 + 7, 101)
mwrite("u8", _str_24 + 8, 108)
mwrite("u8", _str_24 + 9, 100)
mwrite("u8", _str_24 + 10, 32)
mwrite("u8", _str_24 + 11, 112)
mwrite("u8", _str_24 + 12, 97)
mwrite("u8", _str_24 + 13, 99)
mwrite("u8", _str_24 + 14, 107)
mwrite("u8", _str_24 + 15, 97)
mwrite("u8", _str_24 + 16, 103)
mwrite("u8", _str_24 + 17, 101)
mwrite("u8", _str_24 + 18, 46)
mwrite("u8", _str_24 + 19, 112)
mwrite("u8", _str_24 + 20, 114)
mwrite("u8", _str_24 + 21, 101)
mwrite("u8", _str_24 + 22, 108)
mwrite("u8", _str_24 + 23, 111)
mwrite("u8", _str_24 + 24, 97)
mwrite("u8", _str_24 + 25, 100)
mwrite("u8", _str_24 + 26, 91)
mwrite("u8", _str_24 + 27, 39)
mwrite("u8", _str_24 + 28, 37)
mwrite("u8", _str_24 + 29, 115)
mwrite("u8", _str_24 + 30, 39)
mwrite("u8", _str_24 + 31, 93)
mwrite("u8", _str_25 + 0, 46)
mwrite("u8", _str_26 + 0, 47)
mwrite("u8", _str_27 + 0, 39)
mwrite("u8", _str_27 + 1, 112)
mwrite("u8", _str_27 + 2, 97)
mwrite("u8", _str_27 + 3, 99)
mwrite("u8", _str_27 + 4, 107)
mwrite("u8", _str_27 + 5, 97)
mwrite("u8", _str_27 + 6, 103)
mwrite("u8", _str_27 + 7, 101)
mwrite("u8", _str_27 + 8, 46)
mwrite("u8", _str_27 + 9, 37)
mwrite("u8", _str_27 + 10, 115)
mwrite("u8", _str_27 + 11, 39)
mwrite("u8", _str_27 + 12, 32)
mwrite("u8", _str_27 + 13, 109)
mwrite("u8", _str_27 + 14, 117)
mwrite("u8", _str_27 + 15, 115)
mwrite("u8", _str_27 + 16, 116)
mwrite("u8", _str_27 + 17, 32)
mwrite("u8", _str_27 + 18, 98)
mwrite("u8", _str_27 + 19, 101)
mwrite("u8", _str_27 + 20, 32)
mwrite("u8", _str_27 + 21, 97)
mwrite("u8", _str_27 + 22, 32)
mwrite("u8", _str_27 + 23, 115)
mwrite("u8", _str_27 + 24, 116)
mwrite("u8", _str_27 + 25, 114)
mwrite("u8", _str_27 + 26, 105)
mwrite("u8", _str_27 + 27, 110)
mwrite("u8", _str_27 + 28, 103)
mwrite("u8", _str_29 + 0, 63)
mwrite("u8", _str_30 + 0, 10)
mwrite("u8", _str_30 + 1, 9)
mwrite("u8", _str_30 + 2, 110)
mwrite("u8", _str_30 + 3, 111)
mwrite("u8", _str_30 + 4, 32)
mwrite("u8", _str_30 + 5, 102)
mwrite("u8", _str_30 + 6, 105)
mwrite("u8", _str_30 + 7, 108)
mwrite("u8", _str_30 + 8, 101)
mwrite("u8", _str_30 + 9, 32)
mwrite("u8", _str_30 + 10, 39)
mwrite("u8", _str_30 + 11, 37)
mwrite("u8", _str_30 + 12, 115)
mwrite("u8", _str_30 + 13, 39)
mwrite("u8", _str_32 + 0, 114)
mwrite("u8", _str_33 + 0, 101)
mwrite("u8", _str_33 + 1, 114)
mwrite("u8", _str_33 + 2, 114)
mwrite("u8", _str_33 + 3, 111)
mwrite("u8", _str_33 + 4, 114)
mwrite("u8", _str_33 + 5, 32)
mwrite("u8", _str_33 + 6, 108)
mwrite("u8", _str_33 + 7, 111)
mwrite("u8", _str_33 + 8, 97)
mwrite("u8", _str_33 + 9, 100)
mwrite("u8", _str_33 + 10, 105)
mwrite("u8", _str_33 + 11, 110)
mwrite("u8", _str_33 + 12, 103)
mwrite("u8", _str_33 + 13, 32)
mwrite("u8", _str_33 + 14, 109)
mwrite("u8", _str_33 + 15, 111)
mwrite("u8", _str_33 + 16, 100)
mwrite("u8", _str_33 + 17, 117)
mwrite("u8", _str_33 + 18, 108)
mwrite("u8", _str_33 + 19, 101)
mwrite("u8", _str_33 + 20, 32)
mwrite("u8", _str_33 + 21, 39)
mwrite("u8", _str_33 + 22, 37)
mwrite("u8", _str_33 + 23, 115)
mwrite("u8", _str_33 + 24, 39)
mwrite("u8", _str_33 + 25, 32)
mwrite("u8", _str_33 + 26, 102)
mwrite("u8", _str_33 + 27, 114)
mwrite("u8", _str_33 + 28, 111)
mwrite("u8", _str_33 + 29, 109)
mwrite("u8", _str_33 + 30, 32)
mwrite("u8", _str_33 + 31, 102)
mwrite("u8", _str_33 + 32, 105)
mwrite("u8", _str_33 + 33, 108)
mwrite("u8", _str_33 + 34, 101)
mwrite("u8", _str_33 + 35, 32)
mwrite("u8", _str_33 + 36, 39)
mwrite("u8", _str_33 + 37, 37)
mwrite("u8", _str_33 + 38, 115)
mwrite("u8", _str_33 + 39, 39)
mwrite("u8", _str_33 + 40, 58)
mwrite("u8", _str_33 + 41, 10)
mwrite("u8", _str_33 + 42, 9)
mwrite("u8", _str_33 + 43, 37)
mwrite("u8", _str_33 + 44, 115)
mwrite("u8", _str_35 + 0, 95)
mwrite("u8", _str_36 + 0, 108)
mwrite("u8", _str_36 + 1, 117)
mwrite("u8", _str_36 + 2, 97)
mwrite("u8", _str_36 + 3, 111)
mwrite("u8", _str_36 + 4, 112)
mwrite("u8", _str_36 + 5, 101)
mwrite("u8", _str_36 + 6, 110)
mwrite("u8", _str_36 + 7, 95)
mwrite("u8", _str_36 + 8, 37)
mwrite("u8", _str_36 + 9, 115)
mwrite("u8", _str_37 + 0, 10)
mwrite("u8", _str_37 + 1, 9)
mwrite("u8", _str_37 + 2, 110)
mwrite("u8", _str_37 + 3, 111)
mwrite("u8", _str_37 + 4, 32)
mwrite("u8", _str_37 + 5, 109)
mwrite("u8", _str_37 + 6, 111)
mwrite("u8", _str_37 + 7, 100)
mwrite("u8", _str_37 + 8, 117)
mwrite("u8", _str_37 + 9, 108)
mwrite("u8", _str_37 + 10, 101)
mwrite("u8", _str_37 + 11, 32)
mwrite("u8", _str_37 + 12, 39)
mwrite("u8", _str_37 + 13, 37)
mwrite("u8", _str_37 + 14, 115)
mwrite("u8", _str_37 + 15, 39)
mwrite("u8", _str_37 + 16, 32)
mwrite("u8", _str_37 + 17, 105)
mwrite("u8", _str_37 + 18, 110)
mwrite("u8", _str_37 + 19, 32)
mwrite("u8", _str_37 + 20, 102)
mwrite("u8", _str_37 + 21, 105)
mwrite("u8", _str_37 + 22, 108)
mwrite("u8", _str_37 + 23, 101)
mwrite("u8", _str_37 + 24, 32)
mwrite("u8", _str_37 + 25, 39)
mwrite("u8", _str_37 + 26, 37)
mwrite("u8", _str_37 + 27, 115)
mwrite("u8", _str_37 + 28, 39)
mwrite("u8", _str_38 + 0, 59)
mwrite("u8", _str_38 + 1, 59)
mwrite("u8", _str_39 + 0, 59)
mwrite("u8", _str_39 + 1, 1)
mwrite("u8", _str_39 + 2, 59)
mwrite("u8", _str_40 + 0, 1)
mwrite("u8", _str_41 + 0, 47)
mwrite("u8", _str_41 + 1, 112)
mwrite("u8", _str_41 + 2, 114)
mwrite("u8", _str_41 + 3, 111)
mwrite("u8", _str_41 + 4, 99)
mwrite("u8", _str_41 + 5, 47)
mwrite("u8", _str_41 + 6, 115)
mwrite("u8", _str_41 + 7, 101)
mwrite("u8", _str_41 + 8, 108)
mwrite("u8", _str_41 + 9, 102)
mwrite("u8", _str_41 + 10, 47)
mwrite("u8", _str_41 + 11, 101)
mwrite("u8", _str_41 + 12, 120)
mwrite("u8", _str_41 + 13, 101)
mwrite("u8", _str_42 + 0, 117)
mwrite("u8", _str_42 + 1, 110)
mwrite("u8", _str_42 + 2, 97)
mwrite("u8", _str_42 + 3, 98)
mwrite("u8", _str_42 + 4, 108)
mwrite("u8", _str_42 + 5, 101)
mwrite("u8", _str_42 + 6, 32)
mwrite("u8", _str_42 + 7, 116)
mwrite("u8", _str_42 + 8, 111)
mwrite("u8", _str_42 + 9, 32)
mwrite("u8", _str_42 + 10, 103)
mwrite("u8", _str_42 + 11, 101)
mwrite("u8", _str_42 + 12, 116)
mwrite("u8", _str_42 + 13, 32)
mwrite("u8", _str_42 + 14, 112)
mwrite("u8", _str_42 + 15, 114)
mwrite("u8", _str_42 + 16, 111)
mwrite("u8", _str_42 + 17, 99)
mwrite("u8", _str_42 + 18, 101)
mwrite("u8", _str_42 + 19, 115)
mwrite("u8", _str_42 + 20, 115)
mwrite("u8", _str_42 + 21, 32)
mwrite("u8", _str_42 + 22, 101)
mwrite("u8", _str_42 + 23, 120)
mwrite("u8", _str_42 + 24, 101)
mwrite("u8", _str_42 + 25, 99)
mwrite("u8", _str_42 + 26, 117)
mwrite("u8", _str_42 + 27, 116)
mwrite("u8", _str_42 + 28, 97)
mwrite("u8", _str_42 + 29, 98)
mwrite("u8", _str_42 + 30, 108)
mwrite("u8", _str_42 + 31, 101)
mwrite("u8", _str_42 + 32, 32)
mwrite("u8", _str_42 + 33, 112)
mwrite("u8", _str_42 + 34, 97)
mwrite("u8", _str_42 + 35, 116)
mwrite("u8", _str_42 + 36, 104)
mwrite("u8", _str_43 + 0, 33)
mwrite("u8", _str_44 + 0, 109)
mwrite("u8", _str_44 + 1, 111)
mwrite("u8", _str_44 + 2, 100)
mwrite("u8", _str_44 + 3, 117)
mwrite("u8", _str_44 + 4, 108)
mwrite("u8", _str_44 + 5, 101)
mwrite("u8", _str_45 + 0, 114)
mwrite("u8", _str_45 + 1, 101)
mwrite("u8", _str_45 + 2, 113)
mwrite("u8", _str_45 + 3, 117)
mwrite("u8", _str_45 + 4, 105)
mwrite("u8", _str_45 + 5, 114)
mwrite("u8", _str_45 + 6, 101)
mwrite("u8", _str_46 + 0, 110)
mwrite("u8", _str_46 + 1, 97)
mwrite("u8", _str_46 + 2, 109)
mwrite("u8", _str_46 + 3, 101)
mwrite("u8", _str_46 + 4, 32)
mwrite("u8", _str_46 + 5, 99)
mwrite("u8", _str_46 + 6, 111)
mwrite("u8", _str_46 + 7, 110)
mwrite("u8", _str_46 + 8, 102)
mwrite("u8", _str_46 + 9, 108)
mwrite("u8", _str_46 + 10, 105)
mwrite("u8", _str_46 + 11, 99)
mwrite("u8", _str_46 + 12, 116)
mwrite("u8", _str_46 + 13, 32)
mwrite("u8", _str_46 + 14, 102)
mwrite("u8", _str_46 + 15, 111)
mwrite("u8", _str_46 + 16, 114)
mwrite("u8", _str_46 + 17, 32)
mwrite("u8", _str_46 + 18, 109)
mwrite("u8", _str_46 + 19, 111)
mwrite("u8", _str_46 + 20, 100)
mwrite("u8", _str_46 + 21, 117)
mwrite("u8", _str_46 + 22, 108)
mwrite("u8", _str_46 + 23, 101)
mwrite("u8", _str_46 + 24, 32)
mwrite("u8", _str_46 + 25, 39)
mwrite("u8", _str_46 + 26, 37)
mwrite("u8", _str_46 + 27, 115)
mwrite("u8", _str_46 + 28, 39)
mwrite("u8", _str_47 + 0, 95)
mwrite("u8", _str_47 + 1, 78)
mwrite("u8", _str_47 + 2, 65)
mwrite("u8", _str_47 + 3, 77)
mwrite("u8", _str_47 + 4, 69)
mwrite("u8", _str_48 + 0, 95)
mwrite("u8", _str_48 + 1, 77)
mwrite("u8", _str_49 + 0, 95)
mwrite("u8", _str_49 + 1, 80)
mwrite("u8", _str_49 + 2, 65)
mwrite("u8", _str_49 + 3, 67)
mwrite("u8", _str_49 + 4, 75)
mwrite("u8", _str_49 + 5, 65)
mwrite("u8", _str_49 + 6, 71)
mwrite("u8", _str_49 + 7, 69)
mwrite("u8", _str_50 + 0, 102)
mwrite("u8", _str_51 + 0, 39)
mwrite("u8", _str_51 + 1, 109)
mwrite("u8", _str_51 + 2, 111)
mwrite("u8", _str_51 + 3, 100)
mwrite("u8", _str_51 + 4, 117)
mwrite("u8", _str_51 + 5, 108)
mwrite("u8", _str_51 + 6, 101)
mwrite("u8", _str_51 + 7, 39)
mwrite("u8", _str_51 + 8, 32)
mwrite("u8", _str_51 + 9, 110)
mwrite("u8", _str_51 + 10, 111)
mwrite("u8", _str_51 + 11, 116)
mwrite("u8", _str_51 + 12, 32)
mwrite("u8", _str_51 + 13, 99)
mwrite("u8", _str_51 + 14, 97)
mwrite("u8", _str_51 + 15, 108)
mwrite("u8", _str_51 + 16, 108)
mwrite("u8", _str_51 + 17, 101)
mwrite("u8", _str_51 + 18, 100)
mwrite("u8", _str_51 + 19, 32)
mwrite("u8", _str_51 + 20, 102)
mwrite("u8", _str_51 + 21, 114)
mwrite("u8", _str_51 + 22, 111)
mwrite("u8", _str_51 + 23, 109)
mwrite("u8", _str_51 + 24, 32)
mwrite("u8", _str_51 + 25, 97)
mwrite("u8", _str_51 + 26, 32)
mwrite("u8", _str_51 + 27, 76)
mwrite("u8", _str_51 + 28, 117)
mwrite("u8", _str_51 + 29, 97)
mwrite("u8", _str_51 + 30, 32)
mwrite("u8", _str_51 + 31, 102)
mwrite("u8", _str_51 + 32, 117)
mwrite("u8", _str_51 + 33, 110)
mwrite("u8", _str_51 + 34, 99)
mwrite("u8", _str_51 + 35, 116)
mwrite("u8", _str_51 + 36, 105)
mwrite("u8", _str_51 + 37, 111)
mwrite("u8", _str_51 + 38, 110)
mwrite("u8", _str_52 + 0, 108)
mwrite("u8", _str_52 + 1, 111)
mwrite("u8", _str_52 + 2, 111)
mwrite("u8", _str_52 + 3, 112)
mwrite("u8", _str_52 + 4, 32)
mwrite("u8", _str_52 + 5, 111)
mwrite("u8", _str_52 + 6, 114)
mwrite("u8", _str_52 + 7, 32)
mwrite("u8", _str_52 + 8, 112)
mwrite("u8", _str_52 + 9, 114)
mwrite("u8", _str_52 + 10, 101)
mwrite("u8", _str_52 + 11, 118)
mwrite("u8", _str_52 + 12, 105)
mwrite("u8", _str_52 + 13, 111)
mwrite("u8", _str_52 + 14, 117)
mwrite("u8", _str_52 + 15, 115)
mwrite("u8", _str_52 + 16, 32)
mwrite("u8", _str_52 + 17, 101)
mwrite("u8", _str_52 + 18, 114)
mwrite("u8", _str_52 + 19, 114)
mwrite("u8", _str_52 + 20, 111)
mwrite("u8", _str_52 + 21, 114)
mwrite("u8", _str_52 + 22, 32)
mwrite("u8", _str_52 + 23, 108)
mwrite("u8", _str_52 + 24, 111)
mwrite("u8", _str_52 + 25, 97)
mwrite("u8", _str_52 + 26, 100)
mwrite("u8", _str_52 + 27, 105)
mwrite("u8", _str_52 + 28, 110)
mwrite("u8", _str_52 + 29, 103)
mwrite("u8", _str_52 + 30, 32)
mwrite("u8", _str_52 + 31, 109)
mwrite("u8", _str_52 + 32, 111)
mwrite("u8", _str_52 + 33, 100)
mwrite("u8", _str_52 + 34, 117)
mwrite("u8", _str_52 + 35, 108)
mwrite("u8", _str_52 + 36, 101)
mwrite("u8", _str_52 + 37, 32)
mwrite("u8", _str_52 + 38, 39)
mwrite("u8", _str_52 + 39, 37)
mwrite("u8", _str_52 + 40, 115)
mwrite("u8", _str_52 + 41, 39)
mwrite("u8", _str_53 + 0, 39)
mwrite("u8", _str_53 + 1, 112)
mwrite("u8", _str_53 + 2, 97)
mwrite("u8", _str_53 + 3, 99)
mwrite("u8", _str_53 + 4, 107)
mwrite("u8", _str_53 + 5, 97)
mwrite("u8", _str_53 + 6, 103)
mwrite("u8", _str_53 + 7, 101)
mwrite("u8", _str_53 + 8, 46)
mwrite("u8", _str_53 + 9, 108)
mwrite("u8", _str_53 + 10, 111)
mwrite("u8", _str_53 + 11, 97)
mwrite("u8", _str_53 + 12, 100)
mwrite("u8", _str_53 + 13, 101)
mwrite("u8", _str_53 + 14, 114)
mwrite("u8", _str_53 + 15, 115)
mwrite("u8", _str_53 + 16, 39)
mwrite("u8", _str_53 + 17, 32)
mwrite("u8", _str_53 + 18, 109)
mwrite("u8", _str_53 + 19, 117)
mwrite("u8", _str_53 + 20, 115)
mwrite("u8", _str_53 + 21, 116)
mwrite("u8", _str_53 + 22, 32)
mwrite("u8", _str_53 + 23, 98)
mwrite("u8", _str_53 + 24, 101)
mwrite("u8", _str_53 + 25, 32)
mwrite("u8", _str_53 + 26, 97)
mwrite("u8", _str_53 + 27, 32)
mwrite("u8", _str_53 + 28, 116)
mwrite("u8", _str_53 + 29, 97)
mwrite("u8", _str_53 + 30, 98)
mwrite("u8", _str_53 + 31, 108)
mwrite("u8", _str_53 + 32, 101)
mwrite("u8", _str_54 + 0, 109)
mwrite("u8", _str_54 + 1, 111)
mwrite("u8", _str_54 + 2, 100)
mwrite("u8", _str_54 + 3, 117)
mwrite("u8", _str_54 + 4, 108)
mwrite("u8", _str_54 + 5, 101)
mwrite("u8", _str_54 + 6, 32)
mwrite("u8", _str_54 + 7, 39)
mwrite("u8", _str_54 + 8, 37)
mwrite("u8", _str_54 + 9, 115)
mwrite("u8", _str_54 + 10, 39)
mwrite("u8", _str_54 + 11, 32)
mwrite("u8", _str_54 + 12, 110)
mwrite("u8", _str_54 + 13, 111)
mwrite("u8", _str_54 + 14, 116)
mwrite("u8", _str_54 + 15, 32)
mwrite("u8", _str_54 + 16, 102)
mwrite("u8", _str_54 + 17, 111)
mwrite("u8", _str_54 + 18, 117)
mwrite("u8", _str_54 + 19, 110)
mwrite("u8", _str_54 + 20, 100)
mwrite("u8", _str_54 + 21, 58)
mwrite("u8", _str_54 + 22, 37)
mwrite("u8", _str_54 + 23, 115)
