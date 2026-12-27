--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 176
local _str_1 = _mglobals + 198
local _str_2 = _mglobals + 200
local _str_3 = _mglobals + 207
local _str_4 = _mglobals + 237
local _str_5 = _mglobals + 239
local _str_6 = _mglobals + 269
local _str_7 = _mglobals + 289
local _str_8 = _mglobals + 292
local _str_9 = _mglobals + 300
local _str_10 = _mglobals + 301
local _str_11 = _mglobals + 321
local _str_12 = _mglobals + 341
local _str_13 = _mglobals + 356
local _str_14 = _mglobals + 364
local _str_15 = _mglobals + 394
local _str_16 = _mglobals + 401
local _str_17 = _mglobals + 405
local _str_18 = _mglobals + 407
local _str_20 = _mglobals + 412
local _str_21 = _mglobals + 415
local _str_22 = _mglobals + 422
local _str_23 = _mglobals + 427
local _str_24 = _mglobals + 444
local _str_25 = _mglobals + 446

-- i32 (ptr, i32, ptr)
function luaL_argerror(a0: ptr, a1: number, a2: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: number, v4: number, v5: ptr, v6: ptr, v7: number, v8: boolean, v9: number, v10: boolean, v11: ptr, v12: ptr, v13: number, v14: number, v15: ptr, v16: ptr, v17: boolean, v18: ptr, v19: number, v20: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 120
			llvm_lifetime_start_p0(v0)
			v1 = lua_getstack(a0, 0, v0)
			v2 = (v1 == 0)
			if v2 then
				_dispatchPc = 7
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v4 = lua_getinfo(a0, _str_1, v0)
			v5 = (v0 + 16)
			v6 = mread("ptr", v5)
			v7 = strcmp(v6, _str_2)
			v8 = (v7 == 0)
			if v8 then
				_dispatchPc = 2
			else
				v14 = a1
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v9 = bit32.band((a1 + 4294967295), 4294967295)
			v10 = (v9 == 0)
			if v10 then
				_dispatchPc = 6
			else
				v14 = v9
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v15 = (v0 + 8)
			v16 = mread("ptr", v15)
			v17 = (v16 == 0)
			if v17 then
				_dispatchPc = 4
			else
				v18 = v16
				_dispatchPc = 5
			end
		elseif _dispatchPc == 4 then
			mwrite("ptr", v15, _str_4)
			v18 = _str_4
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v19 = luaL_error(a0, _str_5, v14, v18, a2)
			v20 = v19
			_dispatchPc = 8
		elseif _dispatchPc == 6 then
			v11 = (v0 + 8)
			v12 = mread("ptr", v11)
			v13 = luaL_error(a0, _str_3, v12, a2)
			v20 = v13
			_dispatchPc = 8
		elseif _dispatchPc == 7 then
			v3 = luaL_error(a0, _str, a1, a2)
			v20 = v3
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			llvm_lifetime_end_p0(v0)
			return v20
		end
	end
end
_functab[105] = luaL_argerror
mwrite("u32", _mfunctab + 284, 105)

-- i32 (ptr, ptr, ...)
function luaL_error(a0: ptr, a1: ptr, ...): number
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: number, v5: ptr, v6: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 120
			_msp += (-_msp) % 16
			v1 = _msp
			_msp += 24
			llvm_lifetime_start_p0(v1)
			llvm_va_start_p0(v1, _msp, 2, ...)
			llvm_lifetime_start_p0(v0)
			v2 = lua_getstack(a0, 1, v0)
			v3 = (v2 == 0)
			if v3 then
				_dispatchPc = 3
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v4 = lua_getinfo(a0, _str_7, v0)
			v5 = (v0 + 40)
			v6 = mread("u32", v5)
			v7 = ((bit32.bxor(v6, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v7 then
				_dispatchPc = 2
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v8 = (v0 + 56)
			v9 = lua_pushfstring(a0, _str_8, v8, v6)
			_dispatchPc = 4
		elseif _dispatchPc == 3 then
			lua_pushlstring(a0, _str_9, 0, 0)
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			llvm_lifetime_end_p0(v0)
			v10 = lua_pushvfstring(a0, a1, v1)
			llvm_va_end_p0(v1)
			lua_concat(a0, 2)
			v11 = lua_error(a0)
			llvm_lifetime_end_p0(v1)
			return v11
		end
	end
end
_functab[107] = luaL_error
mwrite("u32", _mfunctab + 288, 107)

-- i32 (ptr, i32, ptr)
function luaL_typerror(a0: ptr, a1: number, a2: ptr): number
	local v0: number, v1: ptr, v2: ptr, v3: number
	v0 = lua_type(a0, a1)
	v1 = lua_typename(a0, v0)
	v2 = lua_pushfstring(a0, _str_6, a2, v1)
	v3 = luaL_argerror(a0, a1, v2)
	return v3
end
_functab[110] = luaL_typerror
mwrite("u32", _mfunctab + 292, 110)

-- void (ptr, i32)
function luaL_where(a0: ptr, a1: number): unknown
	local v0: ptr, v1: number, v2: boolean, v3: number, v4: ptr, v5: number, v6: boolean, v7: ptr, v8: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 120
			llvm_lifetime_start_p0(v0)
			v1 = lua_getstack(a0, a1, v0)
			v2 = (v1 == 0)
			if v2 then
				_dispatchPc = 3
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v3 = lua_getinfo(a0, _str_7, v0)
			v4 = (v0 + 40)
			v5 = mread("u32", v4)
			v6 = ((bit32.bxor(v5, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v6 then
				_dispatchPc = 2
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v7 = (v0 + 56)
			v8 = lua_pushfstring(a0, _str_8, v7, v5)
			_dispatchPc = 4
		elseif _dispatchPc == 3 then
			lua_pushlstring(a0, _str_9, 0, 0)
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			llvm_lifetime_end_p0(v0)
			return
		end
	end
end
_functab[111] = luaL_where
mwrite("u32", _mfunctab + 296, 111)

-- i32 (ptr, i32, ptr, ptr)
function luaL_checkoption(a0: ptr, a1: number, a2: ptr, a3: ptr): number
	local v0: boolean, v1: number, v2: boolean, v3: ptr, v4: ptr, v5: ptr, v6: boolean, v7lo: number, v7hi: number, v8: ptr, v9: number, v10: boolean, v11lo: number, v11hi: number, v12: ptr, v13: ptr, v14: boolean, v15: ptr, v16: number, v17: number, v18: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a2 == 0)
			if v0 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v1 = lua_type(a0, a1)
			v2 = ((bit32.bxor(v1, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
			if v2 then
				v4 = a2
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v3 = luaL_checklstring(a0, a1, 0)
			v4 = v3
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v5 = mread("ptr", a3)
			v6 = (v5 == 0)
			if v6 then
				_dispatchPc = 7
			else
				v7lo, v7hi, v8 = 0, 0, v5
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v9 = strcmp(v8, v4)
			v10 = (v9 == 0)
			if v10 then
				_dispatchPc = 6
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v11lo, v11hi = bit32.band(v7lo + 1, 0xFFFFFFFF), bit32.band(v7hi + 0 + (v7lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v12 = (a3 + (bit32.bxor(v11lo, 2147483648) - 2147483648) * 8)
			v13 = mread("ptr", v12)
			v14 = (v13 == 0)
			if v14 then
				_dispatchPc = 7
			else
				v7lo, v7hi, v8 = v11lo, v11hi, v13
				_dispatchPc = 4
			end
		elseif _dispatchPc == 6 then
			v17 = bit32.band(v7lo, 4294967295)
			v18 = v17
			_dispatchPc = 8
		elseif _dispatchPc == 7 then
			v15 = lua_pushfstring(a0, _str_10, v4)
			v16 = luaL_argerror(a0, a1, v15)
			v18 = v16
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			return v18
		end
	end
end
_functab[112] = luaL_checkoption
mwrite("u32", _mfunctab + 300, 112)

-- ptr (ptr, i32, ptr, ptr)
function luaL_optlstring(a0: ptr, a1: number, a2: ptr, a3: ptr): ptr
	local v0: number, v1: boolean, v2: boolean, v3: boolean, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6: ptr, v7: ptr
	v0 = lua_type(a0, a1)
	v1 = ((bit32.bxor(v0, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
	if v1 then
		v2 = (a3 == 0)
		if v2 then
			v7 = a2
		else
			v3 = (a2 == 0)
			if v3 then
				v5lo, v5hi = 0, 0
			else
				v4lo, v4hi = strlen(a2)
				v5lo, v5hi = v4lo, v4hi
			end
			mwrite("u32", a3, v5lo)
			mwrite("u32", (a3 + 4), v5hi)
			v7 = a2
		end
	else
		v6 = luaL_checklstring(a0, a1, a3)
		v7 = v6
	end
	return v7
end
_functab[113] = luaL_optlstring
mwrite("u32", _mfunctab + 304, 113)

-- ptr (ptr, i32, ptr)
function luaL_checklstring(a0: ptr, a1: number, a2: ptr): ptr
	local v0: ptr, v1: boolean, v2: ptr, v3: number, v4: ptr, v5: ptr, v6: number
	v0 = lua_tolstring(a0, a1, a2)
	v1 = (v0 == 0)
	if v1 then
		v2 = lua_typename(a0, 4)
		v3 = lua_type(a0, a1)
		v4 = lua_typename(a0, v3)
		v5 = lua_pushfstring(a0, _str_6, v2, v4)
		v6 = luaL_argerror(a0, a1, v5)
	end
	return v0
end
_functab[114] = luaL_checklstring
mwrite("u32", _mfunctab + 308, 114)

-- i32 (ptr, ptr)
function luaL_newmetatable(a0: ptr, a1: ptr): number
	local v0: number, v1: boolean, v2: number
	lua_getfield(a0, 4294957296, a1)
	v0 = lua_type(a0, 4294967295)
	v1 = (v0 == 0)
	if v1 then
		lua_settop(a0, 4294967294)
		lua_createtable(a0, 0, 0)
		lua_pushvalue(a0, 4294967295)
		lua_setfield(a0, 4294957296, a1)
		v2 = 1
	else
		v2 = 0
	end
	return v2
end
_functab[115] = luaL_newmetatable
mwrite("u32", _mfunctab + 312, 115)

-- ptr (ptr, i32, ptr)
function luaL_checkudata(a0: ptr, a1: number, a2: ptr): ptr
	local v0: ptr, v1: boolean, v2: number, v3: boolean, v4: number, v5: boolean, v6: number, v7: ptr, v8: ptr, v9: number, v10: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = lua_touserdata(a0, a1)
			v1 = (v0 == 0)
			if v1 then
				_dispatchPc = 4
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v2 = lua_getmetatable(a0, a1)
			v3 = (v2 == 0)
			if v3 then
				_dispatchPc = 4
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			lua_getfield(a0, 4294957296, a2)
			v4 = lua_rawequal(a0, 4294967295, 4294967294)
			v5 = (v4 == 0)
			if v5 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			lua_settop(a0, 4294967293)
			v10 = v0
			_dispatchPc = 5
		elseif _dispatchPc == 4 then
			v6 = lua_type(a0, a1)
			v7 = lua_typename(a0, v6)
			v8 = lua_pushfstring(a0, _str_6, a2, v7)
			v9 = luaL_argerror(a0, a1, v8)
			v10 = 0
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			return v10
		end
	end
end
_functab[116] = luaL_checkudata
mwrite("u32", _mfunctab + 316, 116)

-- void (ptr, i32, ptr)
function luaL_checkstack(a0: ptr, a1: number, a2: ptr): unknown
	local v0: number, v1: boolean, v2: number
	v0 = lua_checkstack(a0, a1)
	v1 = (v0 == 0)
	if v1 then
		v2 = luaL_error(a0, _str_11, a2)
	end
	return
end
_functab[117] = luaL_checkstack
mwrite("u32", _mfunctab + 320, 117)

-- void (ptr, i32, i32)
function luaL_checktype(a0: ptr, a1: number, a2: number): unknown
	local v0: number, v1: boolean, v2: ptr, v3: number, v4: ptr, v5: ptr, v6: number
	v0 = lua_type(a0, a1)
	v1 = (v0 == a2)
	if v1 then
	else
		v2 = lua_typename(a0, a2)
		v3 = lua_type(a0, a1)
		v4 = lua_typename(a0, v3)
		v5 = lua_pushfstring(a0, _str_6, v2, v4)
		v6 = luaL_argerror(a0, a1, v5)
	end
	return
end
_functab[118] = luaL_checktype
mwrite("u32", _mfunctab + 324, 118)

-- void (ptr, i32)
function luaL_checkany(a0: ptr, a1: number): unknown
	local v0: number, v1: boolean, v2: number
	v0 = lua_type(a0, a1)
	v1 = (v0 == 4294967295)
	if v1 then
		v2 = luaL_argerror(a0, a1, _str_12)
	end
	return
end
_functab[119] = luaL_checkany
mwrite("u32", _mfunctab + 328, 119)

-- double (ptr, i32)
function luaL_checknumber(a0: ptr, a1: number): number
	local v0: number, v1: boolean, v2: number, v3: boolean, v4: ptr, v5: number, v6: ptr, v7: ptr, v8: number
	v0 = lua_tonumber(a0, a1)
	v1 = (v0 == 0.0)
	if v1 then
		v2 = lua_isnumber(a0, a1)
		v3 = (v2 == 0)
		if v3 then
			v4 = lua_typename(a0, 3)
			v5 = lua_type(a0, a1)
			v6 = lua_typename(a0, v5)
			v7 = lua_pushfstring(a0, _str_6, v4, v6)
			v8 = luaL_argerror(a0, a1, v7)
		end
	end
	return v0
end
_functab[120] = luaL_checknumber
mwrite("u32", _mfunctab + 332, 120)

-- double (ptr, i32, double)
function luaL_optnumber(a0: ptr, a1: number, a2: number): number
	local v0: number, v1: boolean, v2: number, v3: number
	v0 = lua_type(a0, a1)
	v1 = ((bit32.bxor(v0, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
	if v1 then
		v3 = a2
	else
		v2 = luaL_checknumber(a0, a1)
		v3 = v2
	end
	return v3
end
_functab[121] = luaL_optnumber
mwrite("u32", _mfunctab + 336, 121)

-- i64 (ptr, i32)
function luaL_checkinteger(a0: ptr, a1: number): number
	local v0lo: number, v0hi: number, v1: boolean, v2: number, v3: boolean, v4: ptr, v5: number, v6: ptr, v7: ptr, v8: number
	v0lo, v0hi = lua_tointeger(a0, a1)
	v1 = (v0lo == 0 and v0hi == 0)
	if v1 then
		v2 = lua_isnumber(a0, a1)
		v3 = (v2 == 0)
		if v3 then
			v4 = lua_typename(a0, 3)
			v5 = lua_type(a0, a1)
			v6 = lua_typename(a0, v5)
			v7 = lua_pushfstring(a0, _str_6, v4, v6)
			v8 = luaL_argerror(a0, a1, v7)
		end
	end
	return v0lo, v0hi
end
_functab[122] = luaL_checkinteger
mwrite("u32", _mfunctab + 340, 122)

-- i64 (ptr, i32, i64)
function luaL_optinteger(a0: ptr, a1: number, loa2: number, hia2: number): number
	local v0: number, v1: boolean, v2lo: number, v2hi: number, v3lo: number, v3hi: number
	v0 = lua_type(a0, a1)
	v1 = ((bit32.bxor(v0, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
	if v1 then
		v3lo, v3hi = loa2, hia2
	else
		v2lo, v2hi = luaL_checkinteger(a0, a1)
		v3lo, v3hi = v2lo, v2hi
	end
	return v3lo, v3hi
end
_functab[123] = luaL_optinteger
mwrite("u32", _mfunctab + 344, 123)

-- i32 (ptr, i32, ptr)
function luaL_getmetafield(a0: ptr, a1: number, a2: ptr): number
	local v0: number, v1: boolean, v2: number, v3: boolean, v4: number
	v0 = lua_getmetatable(a0, a1)
	v1 = (v0 == 0)
	if v1 then
		v4 = 0
	else
		lua_pushstring(a0, a2)
		lua_rawget(a0, 4294967294)
		v2 = lua_type(a0, 4294967295)
		v3 = (v2 == 0)
		if v3 then
			lua_settop(a0, 4294967293)
			v4 = 0
		else
			lua_remove(a0, 4294967294)
			v4 = 1
		end
	end
	return v4
end
_functab[124] = luaL_getmetafield
mwrite("u32", _mfunctab + 348, 124)

-- i32 (ptr, i32, ptr)
function luaL_callmeta(a0: ptr, a1: number, a2: ptr): number
	local v0: number, v1: boolean, v2: number, v3: number, v4: number, v5: number, v6: number, v7: boolean, v8: number, v9: boolean, v10: number
	v0 = bit32.band((a1 + 4294967295), 4294967295)
	v1 = (v0 < 4294957296)
	if v1 then
		v5 = a1
	else
		v2 = lua_gettop(a0)
		v3 = bit32.band((a1 + 1), 4294967295)
		v4 = bit32.band((v3 + v2), 4294967295)
		v5 = v4
	end
	v6 = lua_getmetatable(a0, v5)
	v7 = (v6 == 0)
	if v7 then
		v10 = 0
	else
		lua_pushstring(a0, a2)
		lua_rawget(a0, 4294967294)
		v8 = lua_type(a0, 4294967295)
		v9 = (v8 == 0)
		if v9 then
			lua_settop(a0, 4294967293)
			v10 = 0
		else
			lua_remove(a0, 4294967294)
			lua_pushvalue(a0, v5)
			lua_call(a0, 1, 1)
			v10 = 1
		end
	end
	return v10
end
_functab[125] = luaL_callmeta
mwrite("u32", _mfunctab + 352, 125)

-- void (ptr, ptr, ptr)
function luaL_register(a0: ptr, a1: ptr, a2: ptr): unknown
	luaL_openlib(a0, a1, a2, 0)
	return
end
_functab[126] = luaL_register
mwrite("u32", _mfunctab + 356, 126)

-- void (ptr, ptr, ptr, i32)
function luaL_openlib(a0: ptr, a1: ptr, a2: ptr, a3: number): unknown
	local v0: boolean, v1: ptr, v2: boolean, v3: number, v4: ptr, v5: number, v6: ptr, v7: ptr, v8: boolean, v9: number, v10: ptr, v11: number, v12: boolean, v13: ptr, v14: boolean, v15: number, v16: number, v17: ptr, v18: boolean, v19: boolean, v20: number, v21: number, v22: ptr, v23: number, v24: number, v25: boolean, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: boolean, v32: number
	v0 = (a1 == 0)
	if v0 then
	else
		v1 = mread("ptr", a2)
		v2 = (v1 == 0)
		if v2 then
			v9 = 0
		else
			v3, v4 = 0, a2
			while true do
				v5 = bit32.band((v3 + 1), 4294967295)
				v6 = (v4 + 16)
				v7 = mread("ptr", v6)
				v8 = (v7 == 0)
				if v8 then
					v9 = v5
					break
				end
				v3, v4 = v5, v6
			end
		end
		v10 = luaL_findtable(a0, 4294957296, _str_13, 1)
		lua_getfield(a0, 4294967295, a1)
		v11 = lua_type(a0, 4294967295)
		v12 = (v11 == 5)
		if v12 then
		else
			lua_settop(a0, 4294967294)
			v13 = luaL_findtable(a0, 4294957294, a1, v9)
			v14 = (v13 == 0)
			if v14 then
			else
				v15 = luaL_error(a0, _str_14, a1)
			end
			lua_pushvalue(a0, 4294967295)
			lua_setfield(a0, 4294967293, a1)
		end
		lua_remove(a0, 4294967294)
		v16 = bit32.bxor(a3, 4294967295)
		lua_insert(a0, v16)
	end
	v17 = mread("ptr", a2)
	v18 = (v17 == 0)
	if v18 then
	else
		v19 = ((bit32.bxor(a3, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
		v20 = bit32.band((0 - a3), 4294967295)
		v21 = bit32.band((4294967294 - a3), 4294967295)
		v22 = a2
		repeat
			if v19 then
				v23 = 0
				while true do
					lua_pushvalue(a0, v20)
					v24 = bit32.band((v23 + 1), 4294967295)
					v25 = (v24 == a3)
					if v25 then
						break
					end
					v23 = v24
				end
			end
			v26 = (v22 + 8)
			v27 = mread("ptr", v26)
			lua_pushcclosure(a0, v27, a3)
			v28 = mread("ptr", v22)
			lua_setfield(a0, v21, v28)
			v29 = (v22 + 16)
			v30 = mread("ptr", v29)
			v31 = (v30 == 0)
			if not (v31) then
				v22 = v29
			else
			end
		until v31
	end
	v32 = bit32.bxor(a3, 4294967295)
	lua_settop(a0, v32)
	return
end
_functab[127] = luaL_openlib
mwrite("u32", _mfunctab + 360, 127)

-- ptr (ptr, i32, ptr, i32)
function luaL_findtable(a0: ptr, a1: number, a2: ptr, a3: number): ptr
	local v0: ptr, v1: ptr, v2: boolean, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: number, v10: boolean, v11: number, v12: boolean, v13: number, v14: number, v15: boolean, v16: ptr, v17: number, v18: boolean, v19: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			lua_pushvalue(a0, a1)
			v0 = a2
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			v1 = strchr(v0, 46)
			v2 = (v1 == 0)
			if v2 then
				_dispatchPc = 2
			else
				v5 = v1
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v3lo, v3hi = strlen(v0)
			v4 = (v0 + (bit32.bxor(v3lo, 2147483648) - 2147483648))
			v5 = v4
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v6lo, v6hi = v5, 0
			v7lo, v7hi = v0, 0
			v8lo, v8hi = bit32.band(v6lo - v7lo, 0xFFFFFFFF), bit32.band(v6hi - v7hi - (v6lo < v7lo and 1 or 0), 0xFFFFFFFF)
			lua_pushlstring(a0, v0, v8lo, v8hi)
			lua_rawget(a0, 4294967294)
			v9 = lua_type(a0, 4294967295)
			v10 = (v9 == 0)
			if v10 then
				_dispatchPc = 6
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v14 = lua_type(a0, 4294967295)
			v15 = (v14 == 5)
			if v15 then
				_dispatchPc = 7
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			lua_settop(a0, 4294967293)
			v19 = v0
			_dispatchPc = 8
		elseif _dispatchPc == 6 then
			lua_settop(a0, 4294967294)
			v11 = mread("u8", v5)
			v12 = (v11 == 46)
			v13 = (if v12 then 1 else a3)
			lua_createtable(a0, 0, v13)
			lua_pushlstring(a0, v0, v8lo, v8hi)
			lua_pushvalue(a0, 4294967294)
			lua_settable(a0, 4294967292)
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			lua_remove(a0, 4294967294)
			v16 = (v5 + 1)
			v17 = mread("u8", v5)
			v18 = (v17 == 46)
			if v18 then
				v0 = v16
				_dispatchPc = 1
			else
				v19 = 0
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			return v19
		end
	end
end
_functab[128] = luaL_findtable
mwrite("u32", _mfunctab + 364, 128)

-- ptr (ptr, ptr, ptr, ptr)
function luaL_gsub(a0: ptr, a1: ptr, a2: ptr, a3: ptr): ptr
	local v0: ptr, v1lo: number, v1hi: number, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10lo: number, v10hi: number, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13: boolean, v14lo: number, v14hi: number, v15: ptr, v16lo: number, v16hi: number, v17: ptr, v18: boolean, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: number, v24: ptr, v25: boolean, v26lo: number, v26hi: number, v27: boolean, v28lo: number, v28hi: number, v29: ptr, v30lo: number, v30hi: number, v31: ptr, v32: boolean, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: number, v38: ptr, v39: boolean, v40: ptr, v41: ptr, v42: boolean, v43: ptr, v44lo: number, v44hi: number, v45: boolean, v46: ptr, v47lo: number, v47hi: number, v48: ptr, v49lo: number, v49hi: number, v50: ptr, v51: boolean, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: number, v57: ptr, v58: boolean, v59: ptr, v60: boolean, v61: number, v62lo: number, v62hi: number, v63lo: number, v63hi: number, v64lo: number, v64hi: number, v65: ptr, v66: number, v67: number, v68: number, v69: ptr, v70: ptr
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8216
	v1lo, v1hi = strlen(a2)
	llvm_lifetime_start_p0(v0)
	v2 = (v0 + 16)
	mwrite("ptr", v2, a0)
	v3 = (v0 + 24)
	mwrite("ptr", v0, v3)
	v4 = (v0 + 8)
	mwrite("u32", v4, 0)
	v5 = strstr(a1, a2)
	v6 = (v5 == 0)
	if v6 then
		v43 = a1
	else
		v7 = (v0 + 8216)
		v8, v9 = v5, a1
		repeat
			v10lo, v10hi = v8, 0
			v11lo, v11hi = v9, 0
			v12lo, v12hi = bit32.band(v10lo - v11lo, 0xFFFFFFFF), bit32.band(v10hi - v11hi - (v10lo < v11lo and 1 or 0), 0xFFFFFFFF)
			v13 = (v12lo == 0 and v12hi == 0)
			if v13 then
			else
				v14lo, v14hi, v15 = v12lo, v12hi, v9
				repeat
					v16lo, v16hi = bit32.band(v14lo + 4294967295, 0xFFFFFFFF), bit32.band(v14hi + 4294967295 + (v14lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
					v17 = mread("ptr", v0)
					v18 = (v17 < v7)
					if v18 then
						v21 = v17
					else
						v19 = luaL_prepbuffer(v0)
						v20 = mread("ptr", v0)
						v21 = v20
					end
					v22 = (v15 + 1)
					v23 = mread("u8", v15)
					v24 = (v21 + 1)
					mwrite("ptr", v0, v24)
					mwrite("u8", v21, v23)
					v25 = (v16lo == 0 and v16hi == 0)
					if not (v25) then
						v14lo, v14hi, v15 = v16lo, v16hi, v22
					else
					end
				until v25
			end
			v26lo, v26hi = strlen(a3)
			v27 = (v26lo == 0 and v26hi == 0)
			if v27 then
			else
				v28lo, v28hi, v29 = v26lo, v26hi, a3
				repeat
					v30lo, v30hi = bit32.band(v28lo + 4294967295, 0xFFFFFFFF), bit32.band(v28hi + 4294967295 + (v28lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
					v31 = mread("ptr", v0)
					v32 = (v31 < v7)
					if v32 then
						v35 = v31
					else
						v33 = luaL_prepbuffer(v0)
						v34 = mread("ptr", v0)
						v35 = v34
					end
					v36 = (v29 + 1)
					v37 = mread("u8", v29)
					v38 = (v35 + 1)
					mwrite("ptr", v0, v38)
					mwrite("u8", v35, v37)
					v39 = (v30lo == 0 and v30hi == 0)
					if not (v39) then
						v28lo, v28hi, v29 = v30lo, v30hi, v36
					else
					end
				until v39
			end
			v40 = (v8 + (bit32.bxor(v1lo, 2147483648) - 2147483648))
			v41 = strstr(v40, a2)
			v42 = (v41 == 0)
			if not (v42) then
				v8, v9 = v41, v40
			else
				v43 = v40
			end
		until v42
	end
	v44lo, v44hi = strlen(v43)
	v45 = (v44lo == 0 and v44hi == 0)
	if v45 then
	else
		v46 = (v0 + 8216)
		v47lo, v47hi, v48 = v44lo, v44hi, v43
		repeat
			v49lo, v49hi = bit32.band(v47lo + 4294967295, 0xFFFFFFFF), bit32.band(v47hi + 4294967295 + (v47lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v50 = mread("ptr", v0)
			v51 = (v50 < v46)
			if v51 then
				v54 = v50
			else
				v52 = luaL_prepbuffer(v0)
				v53 = mread("ptr", v0)
				v54 = v53
			end
			v55 = (v48 + 1)
			v56 = mread("u8", v48)
			v57 = (v54 + 1)
			mwrite("ptr", v0, v57)
			mwrite("u8", v54, v56)
			v58 = (v49lo == 0 and v49hi == 0)
			if not (v58) then
				v47lo, v47hi, v48 = v49lo, v49hi, v55
			else
			end
		until v58
	end
	v59 = mread("ptr", v0)
	v60 = (v59 == v3)
	if v60 then
		v61 = mread("u32", v4)
		v68 = v61
	else
		v62lo, v62hi = v3, 0
		v63lo, v63hi = v59, 0
		v64lo, v64hi = bit32.band(v63lo - v62lo, 0xFFFFFFFF), bit32.band(v63hi - v62hi - (v63lo < v62lo and 1 or 0), 0xFFFFFFFF)
		v65 = mread("ptr", v2)
		lua_pushlstring(v65, v3, v64lo, v64hi)
		mwrite("ptr", v0, v3)
		v66 = mread("u32", v4)
		v67 = bit32.band((v66 + 1), 4294967295)
		mwrite("u32", v4, v67)
		v68 = v67
	end
	v69 = mread("ptr", v2)
	lua_concat(v69, v68)
	mwrite("u32", v4, 1)
	v70 = lua_tolstring(a0, 4294967295, 0)
	llvm_lifetime_end_p0(v0)
	return v70
end
_functab[129] = luaL_gsub
mwrite("u32", _mfunctab + 368, 129)

-- void (ptr, ptr)
function luaL_buffinit(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr
	v0 = (a1 + 16)
	mwrite("ptr", v0, a0)
	v1 = (a1 + 24)
	mwrite("ptr", a1, v1)
	v2 = (a1 + 8)
	mwrite("u32", v2, 0)
	return
end
_functab[130] = luaL_buffinit
mwrite("u32", _mfunctab + 372, 130)

-- void (ptr, ptr, i64)
function luaL_addlstring(a0: ptr, a1: ptr, loa2: number, hia2: number): unknown
	local v0: boolean, v1: ptr, v2lo: number, v2hi: number, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: number, v12: ptr, v13: boolean
	v0 = (loa2 == 0 and hia2 == 0)
	if v0 then
	else
		v1 = (a0 + 8216)
		v2lo, v2hi, v3 = loa2, hia2, a1
		repeat
			v4lo, v4hi = bit32.band(v2lo + 4294967295, 0xFFFFFFFF), bit32.band(v2hi + 4294967295 + (v2lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v5 = mread("ptr", a0)
			v6 = (v5 < v1)
			if v6 then
				v9 = v5
			else
				v7 = luaL_prepbuffer(a0)
				v8 = mread("ptr", a0)
				v9 = v8
			end
			v10 = (v3 + 1)
			v11 = mread("u8", v3)
			v12 = (v9 + 1)
			mwrite("ptr", a0, v12)
			mwrite("u8", v9, v11)
			v13 = (v4lo == 0 and v4hi == 0)
			if not (v13) then
				v2lo, v2hi, v3 = v4lo, v4hi, v10
			else
			end
		until v13
	end
	return
end
_functab[132] = luaL_addlstring
mwrite("u32", _mfunctab + 376, 132)

-- void (ptr, ptr)
function luaL_addstring(a0: ptr, a1: ptr): unknown
	local v0lo: number, v0hi: number, v1: boolean, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5lo: number, v5hi: number, v6: ptr, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: number, v13: ptr, v14: boolean
	v0lo, v0hi = strlen(a1)
	v1 = (v0lo == 0 and v0hi == 0)
	if v1 then
	else
		v2 = (a0 + 8216)
		v3lo, v3hi, v4 = v0lo, v0hi, a1
		repeat
			v5lo, v5hi = bit32.band(v3lo + 4294967295, 0xFFFFFFFF), bit32.band(v3hi + 4294967295 + (v3lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v6 = mread("ptr", a0)
			v7 = (v6 < v2)
			if v7 then
				v10 = v6
			else
				v8 = luaL_prepbuffer(a0)
				v9 = mread("ptr", a0)
				v10 = v9
			end
			v11 = (v4 + 1)
			v12 = mread("u8", v4)
			v13 = (v10 + 1)
			mwrite("ptr", a0, v13)
			mwrite("u8", v10, v12)
			v14 = (v5lo == 0 and v5hi == 0)
			if not (v14) then
				v3lo, v3hi, v4 = v5lo, v5hi, v11
			else
			end
		until v14
	end
	return
end
_functab[133] = luaL_addstring
mwrite("u32", _mfunctab + 380, 133)

-- void (ptr)
function luaL_pushresult(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: number, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8: ptr, v9: ptr, v10: ptr, v11: number, v12: number, v13: number, v14: ptr, v15: ptr, v16: ptr
	v0 = mread("ptr", a0)
	v1 = (a0 + 24)
	v2 = (v0 == v1)
	if v2 then
		v3 = (a0 + 8)
		v4 = mread("u32", v3)
		v13 = v4
	else
		v5lo, v5hi = v1, 0
		v6lo, v6hi = v0, 0
		v7lo, v7hi = bit32.band(v6lo - v5lo, 0xFFFFFFFF), bit32.band(v6hi - v5hi - (v6lo < v5lo and 1 or 0), 0xFFFFFFFF)
		v8 = (a0 + 16)
		v9 = mread("ptr", v8)
		lua_pushlstring(v9, v1, v7lo, v7hi)
		mwrite("ptr", a0, v1)
		v10 = (a0 + 8)
		v11 = mread("u32", v10)
		v12 = bit32.band((v11 + 1), 4294967295)
		mwrite("u32", v10, v12)
		v13 = v12
	end
	v14 = (a0 + 16)
	v15 = mread("ptr", v14)
	v16 = (a0 + 8)
	lua_concat(v15, v13)
	mwrite("u32", v16, 1)
	return
end
_functab[134] = luaL_pushresult
mwrite("u32", _mfunctab + 384, 134)

-- ptr (ptr)
function luaL_prepbuffer(a0: ptr): ptr
	local v0: ptr, v1: ptr, v2: boolean, v3lo: number, v3hi: number, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: number, v11: boolean, v12: ptr, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15: number, v16: number, v17: number, v18lo: number, v18hi: number, v19: number, v20: number, v21: boolean, v22: boolean, v23: boolean, v24lo: number, v24hi: number, v25: boolean, v26: boolean, v27: number, v28: number, v29: number, v30: number
	v0 = mread("ptr", a0)
	v1 = (a0 + 24)
	v2 = (v0 == v1)
	if v2 then
	else
		v3lo, v3hi = v1, 0
		v4lo, v4hi = v0, 0
		v5lo, v5hi = bit32.band(v4lo - v3lo, 0xFFFFFFFF), bit32.band(v4hi - v3hi - (v4lo < v3lo and 1 or 0), 0xFFFFFFFF)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		lua_pushlstring(v7, v1, v5lo, v5hi)
		mwrite("ptr", a0, v1)
		v8 = (a0 + 8)
		v9 = mread("u32", v8)
		v10 = bit32.band((v9 + 1), 4294967295)
		mwrite("u32", v8, v10)
		v11 = ((bit32.bxor(v9, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
		if v11 then
			v12 = mread("ptr", v6)
			v13lo, v13hi = lua_objlen(v12, 4294967295)
			v14lo, v14hi, v15 = v13lo, v13hi, 1
			while true do
				v16 = bit32.band((v15 + 1), 4294967295)
				v17 = bit32.bxor(v15, 4294967295)
				v18lo, v18hi = lua_objlen(v12, v17)
				v19 = mread("u32", v8)
				v20 = bit32.band((v19 - v15), 4294967295)
				v21 = ((bit32.bxor(v20, 2147483648) - 2147483648) > (bit32.bxor(8, 2147483648) - 2147483648))
				v22 = (v14hi > v18hi or (v14hi == v18hi and v14lo > v18lo))
				v23 = (if v21 then true else v22)
				v24lo, v24hi = bit32.band(v18lo + v14lo, 0xFFFFFFFF), bit32.band(v18hi + v14hi + (v18lo + v14lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v25 = ((bit32.bxor(v16, 2147483648) - 2147483648) < (bit32.bxor(v19, 2147483648) - 2147483648))
				v26 = (if v23 then v25 else false)
				if not (v26) then
					break
				end
				v14lo, v14hi, v15 = v24lo, v24hi, v16
			end
			v27 = (if v23 then v16 else v15)
			lua_concat(v12, v27)
			v28 = mread("u32", v8)
			v29 = bit32.band((v28 - v27), 4294967295)
			v30 = bit32.band((v29 + 1), 4294967295)
			mwrite("u32", v8, v30)
		end
	end
	return v1
end
_functab[136] = luaL_prepbuffer
mwrite("u32", _mfunctab + 388, 136)

-- void (ptr)
function luaL_addvalue(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10lo: number, v10hi: number, v11: boolean, v12lo: number, v12hi: number, v13: ptr, v14: ptr, v15: boolean, v16lo: number, v16hi: number, v17: ptr, v18: ptr, v19: number, v20: number, v21: ptr, v22: number, v23: number, v24: boolean, v25: ptr, v26lo: number, v26hi: number, v27lo: number, v27hi: number, v28: number, v29: number, v30: number, v31lo: number, v31hi: number, v32: number, v33: number, v34: boolean, v35: boolean, v36: boolean, v37lo: number, v37hi: number, v38: boolean, v39: boolean, v40: number, v41: number, v42: number, v43: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	v1 = (a0 + 16)
	v2 = mread("ptr", v1)
	llvm_lifetime_start_p0(v0)
	v3 = lua_tolstring(v2, 4294967295, v0)
	v4lo, v4hi = mread("u32", v0), mread("u32", (v0 + 4))
	v5 = mread("ptr", a0)
	v6 = (a0 + 24)
	v7lo, v7hi = v5, 0
	v8lo, v8hi = v6, 0
	v9lo, v9hi = bit32.band(v8lo + 8192, 0xFFFFFFFF), bit32.band(v8hi + 0 + (v8lo + 8192 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	v10lo, v10hi = bit32.band(v9lo - v7lo, 0xFFFFFFFF), bit32.band(v9hi - v7hi - (v9lo < v7lo and 1 or 0), 0xFFFFFFFF)
	v11 = (v4hi > v10hi or (v4hi == v10hi and v4lo > v10lo))
	if v11 then
		v15 = (v5 == v6)
		if v15 then
		else
			v16lo, v16hi = bit32.band(v7lo - v8lo, 0xFFFFFFFF), bit32.band(v7hi - v8hi - (v7lo < v8lo and 1 or 0), 0xFFFFFFFF)
			v17 = mread("ptr", v1)
			lua_pushlstring(v17, v6, v16lo, v16hi)
			mwrite("ptr", a0, v6)
			v18 = (a0 + 8)
			v19 = mread("u32", v18)
			v20 = bit32.band((v19 + 1), 4294967295)
			mwrite("u32", v18, v20)
			lua_insert(v2, 4294967294)
		end
		v21 = (a0 + 8)
		v22 = mread("u32", v21)
		v23 = bit32.band((v22 + 1), 4294967295)
		mwrite("u32", v21, v23)
		v24 = ((bit32.bxor(v22, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
		if v24 then
			v25 = mread("ptr", v1)
			v26lo, v26hi = lua_objlen(v25, 4294967295)
			v27lo, v27hi, v28 = v26lo, v26hi, 1
			while true do
				v29 = bit32.band((v28 + 1), 4294967295)
				v30 = bit32.bxor(v28, 4294967295)
				v31lo, v31hi = lua_objlen(v25, v30)
				v32 = mread("u32", v21)
				v33 = bit32.band((v32 - v28), 4294967295)
				v34 = ((bit32.bxor(v33, 2147483648) - 2147483648) > (bit32.bxor(8, 2147483648) - 2147483648))
				v35 = (v27hi > v31hi or (v27hi == v31hi and v27lo > v31lo))
				v36 = (if v34 then true else v35)
				v37lo, v37hi = bit32.band(v31lo + v27lo, 0xFFFFFFFF), bit32.band(v31hi + v27hi + (v31lo + v27lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v38 = ((bit32.bxor(v29, 2147483648) - 2147483648) < (bit32.bxor(v32, 2147483648) - 2147483648))
				v39 = (if v36 then v38 else false)
				if not (v39) then
					break
				end
				v27lo, v27hi, v28 = v37lo, v37hi, v29
			end
			v40 = (if v36 then v29 else v28)
			lua_concat(v25, v40)
			v41 = mread("u32", v21)
			v42 = bit32.band((v41 - v40), 4294967295)
			v43 = bit32.band((v42 + 1), 4294967295)
			mwrite("u32", v21, v43)
		end
	else
		llvm_memcpy_p0_p0_i64(v5, v3, v4lo, v4hi, false)
		v12lo, v12hi = mread("u32", v0), mread("u32", (v0 + 4))
		v13 = mread("ptr", a0)
		v14 = (v13 + (bit32.bxor(v12lo, 2147483648) - 2147483648))
		mwrite("ptr", a0, v14)
		lua_settop(v2, 4294967294)
	end
	llvm_lifetime_end_p0(v0)
	return
end
_functab[137] = luaL_addvalue
mwrite("u32", _mfunctab + 392, 137)

-- i32 (ptr, i32)
function luaL_ref(a0: ptr, a1: number): number
	local v0: number, v1: boolean, v2: number, v3: number, v4: number, v5: number, v6: number, v7: boolean, v8lo: number, v8hi: number, v9: number, v10: boolean, v11lo: number, v11hi: number, v12: number, v13: number, v14: number, v15: number
	v0 = bit32.band((a1 + 4294967295), 4294967295)
	v1 = (v0 < 4294957296)
	if v1 then
		v5 = a1
	else
		v2 = lua_gettop(a0)
		v3 = bit32.band((a1 + 1), 4294967295)
		v4 = bit32.band((v3 + v2), 4294967295)
		v5 = v4
	end
	v6 = lua_type(a0, 4294967295)
	v7 = (v6 == 0)
	if v7 then
		lua_settop(a0, 4294967294)
		v15 = 4294967295
	else
		lua_rawgeti(a0, v5, 0)
		v8lo, v8hi = lua_tointeger(a0, 4294967295)
		v9 = bit32.band(v8lo, 4294967295)
		lua_settop(a0, 4294967294)
		v10 = (v9 == 0)
		if v10 then
			v11lo, v11hi = lua_objlen(a0, v5)
			v12 = bit32.band(v11lo, 4294967295)
			v13 = bit32.band((v12 + 1), 4294967295)
			v14 = v13
		else
			lua_rawgeti(a0, v5, v9)
			lua_rawseti(a0, v5, 0)
			v14 = v9
		end
		lua_rawseti(a0, v5, v14)
		v15 = v14
	end
	return v15
end
_functab[138] = luaL_ref
mwrite("u32", _mfunctab + 396, 138)

-- void (ptr, i32, i32)
function luaL_unref(a0: ptr, a1: number, a2: number): unknown
	local v0: boolean, v1: number, v2: boolean, v3: number, v4: number, v5: number, v6: number, v7lo: number, v7hi: number
	v0 = ((bit32.bxor(a2, 2147483648) - 2147483648) > (bit32.bxor(4294967295, 2147483648) - 2147483648))
	if v0 then
		v1 = bit32.band((a1 + 4294967295), 4294967295)
		v2 = (v1 < 4294957296)
		if v2 then
			v6 = a1
		else
			v3 = lua_gettop(a0)
			v4 = bit32.band((a1 + 1), 4294967295)
			v5 = bit32.band((v4 + v3), 4294967295)
			v6 = v5
		end
		lua_rawgeti(a0, v6, 0)
		lua_rawseti(a0, v6, a2)
		v7lo, v7hi = a2, 0
		lua_pushinteger(a0, v7lo, v7hi)
		lua_rawseti(a0, v6, 0)
	end
	return
end
_functab[139] = luaL_unref
mwrite("u32", _mfunctab + 400, 139)

-- i32 (ptr, ptr)
function luaL_loadfile(a0: ptr, a1: ptr): number
	local v0: ptr, v1: number, v2: number, v3: boolean, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: number, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: number, v18: boolean, v19: number, v20: boolean, v21: number, v22: number, v23: boolean, v24: boolean, v25: boolean, v26: ptr, v27: boolean, v28: ptr, v29: number, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: number, v35: ptr, v36: boolean, v37: number, v38: number, v39: ptr, v40: number, v41: ptr, v42: number, v43: number, v44: boolean, v45: ptr, v46: number, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8208
			llvm_lifetime_start_p0(v0)
			v1 = lua_gettop(a0)
			v2 = bit32.band((v1 + 1), 4294967295)
			mwrite("u32", v0, 0)
			v3 = (a1 == 0)
			v4 = (v0 + 8)
			if v3 then
				_dispatchPc = 3
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v6 = lua_pushfstring(a0, _str_16, a1)
			v7 = fopen(a1, _str_17)
			mwrite("ptr", v4, v7)
			v8 = (v7 == 0)
			if v8 then
				_dispatchPc = 2
			else
				v15 = v7
				_dispatchPc = 4
			end
		elseif _dispatchPc == 2 then
			v9 = __errno_location()
			v10 = mread("u32", v9)
			v11 = strerror(v10)
			v12 = lua_tolstring(a0, v2, 0)
			v13 = (v12 + 1)
			v14 = lua_pushfstring(a0, _str_23, _str_18, v13, v11)
			lua_remove(a0, v2)
			v51 = 6
			_dispatchPc = 19
		elseif _dispatchPc == 3 then
			lua_pushlstring(a0, _str_15, 6, 0)
			v5 = mread("ptr", stdin)
			mwrite("ptr", v4, v5)
			v15 = v5
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v16 = (v0 + 8)
			v17 = getc(v15)
			v18 = (v17 == 35)
			if v18 then
				_dispatchPc = 5
			else
				v22 = v17
				_dispatchPc = 9
			end
		elseif _dispatchPc == 5 then
			mwrite("u32", v0, 1)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v19 = getc(v15)
			if v19 == 10 then
				_dispatchPc = 8
			elseif v19 == 4294967295 then
				_dispatchPc = 7
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 7 then
			v20 = (a1 ~= 0)
			v35, v36, v37 = v15, v20, 4294967295
			_dispatchPc = 13
		elseif _dispatchPc == 8 then
			v21 = getc(v15)
			v22 = v21
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v23 = (v22 == 27)
			v24 = (a1 ~= 0)
			v25 = (v24 and v23)
			if v25 then
				_dispatchPc = 10
			else
				v35, v36, v37 = v15, v24, v22
				_dispatchPc = 13
			end
		elseif _dispatchPc == 10 then
			v26 = freopen(a1, _str_20, v15)
			mwrite("ptr", v16, v26)
			v27 = (v26 == 0)
			if v27 then
				_dispatchPc = 18
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v34 = getc(v26)
			if v34 == 4294967295 or v34 == 27 then
				_dispatchPc = 12
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 12 then
			mwrite("u32", v0, 0)
			v35, v36, v37 = v26, true, v34
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			v38 = ungetc(v37, v35)
			v39 = lua_tolstring(a0, 4294967295, 0)
			v40 = lua_load(a0, 145, v0, v39)
			v41 = mread("ptr", v16)
			v42 = ferror(v41)
			if v36 then
				_dispatchPc = 14
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 14 then
			v43 = fclose(v41)
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v44 = (v42 == 0)
			if v44 then
				_dispatchPc = 17
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			lua_settop(a0, v2)
			v45 = __errno_location()
			v46 = mread("u32", v45)
			v47 = strerror(v46)
			v48 = lua_tolstring(a0, v2, 0)
			v49 = (v48 + 1)
			v50 = lua_pushfstring(a0, _str_23, _str_22, v49, v47)
			lua_remove(a0, v2)
			v51 = 6
			_dispatchPc = 19
		elseif _dispatchPc == 17 then
			lua_remove(a0, v2)
			v51 = v40
			_dispatchPc = 19
		elseif _dispatchPc == 18 then
			v28 = __errno_location()
			v29 = mread("u32", v28)
			v30 = strerror(v29)
			v31 = lua_tolstring(a0, v2, 0)
			v32 = (v31 + 1)
			v33 = lua_pushfstring(a0, _str_23, _str_21, v32, v30)
			lua_remove(a0, v2)
			v51 = 6
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			llvm_lifetime_end_p0(v0)
			return v51
		end
	end
end
_functab[140] = luaL_loadfile
mwrite("u32", _mfunctab + 404, 140)

-- ptr (ptr, ptr, ptr)
function getF(a0: ptr, a1: ptr, a2: ptr): ptr
	local v0: number, v1: boolean, v2: ptr, v3: ptr, v4: number, v5: boolean, v6: ptr, v7: ptr, v8lo: number, v8hi: number, v9: boolean, v10: ptr, v11: ptr
	v0 = mread("u32", a1)
	v1 = (v0 == 0)
	if v1 then
		v2 = (a1 + 8)
		v3 = mread("ptr", v2)
		v4 = feof(v3)
		v5 = (v4 == 0)
		if v5 then
			v6 = (a1 + 16)
			v7 = mread("ptr", v2)
			v8lo, v8hi = fread(v6, 1, 0, 8192, 0, v7)
			mwrite("u32", a2, v8lo)
			mwrite("u32", (a2 + 4), v8hi)
			v9 = (v8lo == 0 and v8hi == 0)
			v10 = (if v9 then 0 else v6)
			v11 = v10
		else
			v11 = 0
		end
	else
		mwrite("u32", a1, 0)
		mwrite("u32", a2, 1)
		mwrite("u32", (a2 + 4), 0)
		v11 = _str_24
	end
	return v11
end
_functab[145] = getF
mwrite("u32", _mfunctab + 408, 145)

-- i32 (ptr, ptr, i64, ptr)
function luaL_loadbuffer(a0: ptr, a1: ptr, loa2: number, hia2: number, a3: ptr): number
	local v0: ptr, v1: ptr, v2: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	llvm_lifetime_start_p0(v0)
	mwrite("ptr", v0, a1)
	v1 = (v0 + 8)
	mwrite("u32", v1, loa2)
	mwrite("u32", (v1 + 4), hia2)
	v2 = lua_load(a0, 149, v0, a3)
	llvm_lifetime_end_p0(v0)
	return v2
end
_functab[148] = luaL_loadbuffer
mwrite("u32", _mfunctab + 412, 148)

-- ptr (ptr, ptr, ptr)
function getS(a0: ptr, a1: ptr, a2: ptr): ptr
	local v0: ptr, v1lo: number, v1hi: number, v2: boolean, v3: ptr, v4: ptr
	v0 = (a1 + 8)
	v1lo, v1hi = mread("u32", v0), mread("u32", (v0 + 4))
	v2 = (v1lo == 0 and v1hi == 0)
	if v2 then
		v4 = 0
	else
		mwrite("u32", a2, v1lo)
		mwrite("u32", (a2 + 4), v1hi)
		mwrite("u32", v0, 0)
		mwrite("u32", (v0 + 4), 0)
		v3 = mread("ptr", a1)
		v4 = v3
	end
	return v4
end
_functab[149] = getS
mwrite("u32", _mfunctab + 416, 149)

-- i32 (ptr, ptr)
function luaL_loadstring(a0: ptr, a1: ptr): number
	local v0: ptr, v1lo: number, v1hi: number, v2: ptr, v3: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	v1lo, v1hi = strlen(a1)
	llvm_lifetime_start_p0(v0)
	mwrite("ptr", v0, a1)
	v2 = (v0 + 8)
	mwrite("u32", v2, v1lo)
	mwrite("u32", (v2 + 4), v1hi)
	v3 = lua_load(a0, 149, v0, a1)
	llvm_lifetime_end_p0(v0)
	return v3
end
_functab[150] = luaL_loadstring
mwrite("u32", _mfunctab + 420, 150)

-- ptr ()
function luaL_newstate(): ptr
	local v0: ptr, v1: boolean, v2: ptr
	v0 = lua_newstate(153, 0)
	v1 = (v0 == 0)
	if v1 then
	else
		v2 = lua_atpanic(v0, 154)
	end
	return v0
end
_functab[151] = luaL_newstate
mwrite("u32", _mfunctab + 424, 151)

-- ptr (ptr, ptr, i64, i64)
function l_alloc(a0: ptr, a1: ptr, loa2: number, hia2: number, loa3: number, hia3: number): ptr
	local v0: boolean, v1: ptr, v2: ptr
	v0 = (loa3 == 0 and hia3 == 0)
	if v0 then
		free(a1)
		v2 = 0
	else
		v1 = realloc(a1, loa3, hia3)
		v2 = v1
	end
	return v2
end
_functab[153] = l_alloc
mwrite("u32", _mfunctab + 428, 153)

-- i32 (ptr)
function panic(a0: ptr): number
	local v0: ptr, v1: ptr, v2: number
	v0 = mread("ptr", stderr)
	v1 = lua_tolstring(a0, 4294967295, 0)
	v2 = fprintf(v0, _str_25, v1)
	return 0
end
_functab[154] = panic
mwrite("u32", _mfunctab + 432, 154)

mwrite("u8", _str + 0, 98)
mwrite("u8", _str + 1, 97)
mwrite("u8", _str + 2, 100)
mwrite("u8", _str + 3, 32)
mwrite("u8", _str + 4, 97)
mwrite("u8", _str + 5, 114)
mwrite("u8", _str + 6, 103)
mwrite("u8", _str + 7, 117)
mwrite("u8", _str + 8, 109)
mwrite("u8", _str + 9, 101)
mwrite("u8", _str + 10, 110)
mwrite("u8", _str + 11, 116)
mwrite("u8", _str + 12, 32)
mwrite("u8", _str + 13, 35)
mwrite("u8", _str + 14, 37)
mwrite("u8", _str + 15, 100)
mwrite("u8", _str + 16, 32)
mwrite("u8", _str + 17, 40)
mwrite("u8", _str + 18, 37)
mwrite("u8", _str + 19, 115)
mwrite("u8", _str + 20, 41)
mwrite("u8", _str_1 + 0, 110)
mwrite("u8", _str_2 + 0, 109)
mwrite("u8", _str_2 + 1, 101)
mwrite("u8", _str_2 + 2, 116)
mwrite("u8", _str_2 + 3, 104)
mwrite("u8", _str_2 + 4, 111)
mwrite("u8", _str_2 + 5, 100)
mwrite("u8", _str_3 + 0, 99)
mwrite("u8", _str_3 + 1, 97)
mwrite("u8", _str_3 + 2, 108)
mwrite("u8", _str_3 + 3, 108)
mwrite("u8", _str_3 + 4, 105)
mwrite("u8", _str_3 + 5, 110)
mwrite("u8", _str_3 + 6, 103)
mwrite("u8", _str_3 + 7, 32)
mwrite("u8", _str_3 + 8, 39)
mwrite("u8", _str_3 + 9, 37)
mwrite("u8", _str_3 + 10, 115)
mwrite("u8", _str_3 + 11, 39)
mwrite("u8", _str_3 + 12, 32)
mwrite("u8", _str_3 + 13, 111)
mwrite("u8", _str_3 + 14, 110)
mwrite("u8", _str_3 + 15, 32)
mwrite("u8", _str_3 + 16, 98)
mwrite("u8", _str_3 + 17, 97)
mwrite("u8", _str_3 + 18, 100)
mwrite("u8", _str_3 + 19, 32)
mwrite("u8", _str_3 + 20, 115)
mwrite("u8", _str_3 + 21, 101)
mwrite("u8", _str_3 + 22, 108)
mwrite("u8", _str_3 + 23, 102)
mwrite("u8", _str_3 + 24, 32)
mwrite("u8", _str_3 + 25, 40)
mwrite("u8", _str_3 + 26, 37)
mwrite("u8", _str_3 + 27, 115)
mwrite("u8", _str_3 + 28, 41)
mwrite("u8", _str_4 + 0, 63)
mwrite("u8", _str_5 + 0, 98)
mwrite("u8", _str_5 + 1, 97)
mwrite("u8", _str_5 + 2, 100)
mwrite("u8", _str_5 + 3, 32)
mwrite("u8", _str_5 + 4, 97)
mwrite("u8", _str_5 + 5, 114)
mwrite("u8", _str_5 + 6, 103)
mwrite("u8", _str_5 + 7, 117)
mwrite("u8", _str_5 + 8, 109)
mwrite("u8", _str_5 + 9, 101)
mwrite("u8", _str_5 + 10, 110)
mwrite("u8", _str_5 + 11, 116)
mwrite("u8", _str_5 + 12, 32)
mwrite("u8", _str_5 + 13, 35)
mwrite("u8", _str_5 + 14, 37)
mwrite("u8", _str_5 + 15, 100)
mwrite("u8", _str_5 + 16, 32)
mwrite("u8", _str_5 + 17, 116)
mwrite("u8", _str_5 + 18, 111)
mwrite("u8", _str_5 + 19, 32)
mwrite("u8", _str_5 + 20, 39)
mwrite("u8", _str_5 + 21, 37)
mwrite("u8", _str_5 + 22, 115)
mwrite("u8", _str_5 + 23, 39)
mwrite("u8", _str_5 + 24, 32)
mwrite("u8", _str_5 + 25, 40)
mwrite("u8", _str_5 + 26, 37)
mwrite("u8", _str_5 + 27, 115)
mwrite("u8", _str_5 + 28, 41)
mwrite("u8", _str_6 + 0, 37)
mwrite("u8", _str_6 + 1, 115)
mwrite("u8", _str_6 + 2, 32)
mwrite("u8", _str_6 + 3, 101)
mwrite("u8", _str_6 + 4, 120)
mwrite("u8", _str_6 + 5, 112)
mwrite("u8", _str_6 + 6, 101)
mwrite("u8", _str_6 + 7, 99)
mwrite("u8", _str_6 + 8, 116)
mwrite("u8", _str_6 + 9, 101)
mwrite("u8", _str_6 + 10, 100)
mwrite("u8", _str_6 + 11, 44)
mwrite("u8", _str_6 + 12, 32)
mwrite("u8", _str_6 + 13, 103)
mwrite("u8", _str_6 + 14, 111)
mwrite("u8", _str_6 + 15, 116)
mwrite("u8", _str_6 + 16, 32)
mwrite("u8", _str_6 + 17, 37)
mwrite("u8", _str_6 + 18, 115)
mwrite("u8", _str_7 + 0, 83)
mwrite("u8", _str_7 + 1, 108)
mwrite("u8", _str_8 + 0, 37)
mwrite("u8", _str_8 + 1, 115)
mwrite("u8", _str_8 + 2, 58)
mwrite("u8", _str_8 + 3, 37)
mwrite("u8", _str_8 + 4, 100)
mwrite("u8", _str_8 + 5, 58)
mwrite("u8", _str_8 + 6, 32)
mwrite("u8", _str_10 + 0, 105)
mwrite("u8", _str_10 + 1, 110)
mwrite("u8", _str_10 + 2, 118)
mwrite("u8", _str_10 + 3, 97)
mwrite("u8", _str_10 + 4, 108)
mwrite("u8", _str_10 + 5, 105)
mwrite("u8", _str_10 + 6, 100)
mwrite("u8", _str_10 + 7, 32)
mwrite("u8", _str_10 + 8, 111)
mwrite("u8", _str_10 + 9, 112)
mwrite("u8", _str_10 + 10, 116)
mwrite("u8", _str_10 + 11, 105)
mwrite("u8", _str_10 + 12, 111)
mwrite("u8", _str_10 + 13, 110)
mwrite("u8", _str_10 + 14, 32)
mwrite("u8", _str_10 + 15, 39)
mwrite("u8", _str_10 + 16, 37)
mwrite("u8", _str_10 + 17, 115)
mwrite("u8", _str_10 + 18, 39)
mwrite("u8", _str_11 + 0, 115)
mwrite("u8", _str_11 + 1, 116)
mwrite("u8", _str_11 + 2, 97)
mwrite("u8", _str_11 + 3, 99)
mwrite("u8", _str_11 + 4, 107)
mwrite("u8", _str_11 + 5, 32)
mwrite("u8", _str_11 + 6, 111)
mwrite("u8", _str_11 + 7, 118)
mwrite("u8", _str_11 + 8, 101)
mwrite("u8", _str_11 + 9, 114)
mwrite("u8", _str_11 + 10, 102)
mwrite("u8", _str_11 + 11, 108)
mwrite("u8", _str_11 + 12, 111)
mwrite("u8", _str_11 + 13, 119)
mwrite("u8", _str_11 + 14, 32)
mwrite("u8", _str_11 + 15, 40)
mwrite("u8", _str_11 + 16, 37)
mwrite("u8", _str_11 + 17, 115)
mwrite("u8", _str_11 + 18, 41)
mwrite("u8", _str_12 + 0, 118)
mwrite("u8", _str_12 + 1, 97)
mwrite("u8", _str_12 + 2, 108)
mwrite("u8", _str_12 + 3, 117)
mwrite("u8", _str_12 + 4, 101)
mwrite("u8", _str_12 + 5, 32)
mwrite("u8", _str_12 + 6, 101)
mwrite("u8", _str_12 + 7, 120)
mwrite("u8", _str_12 + 8, 112)
mwrite("u8", _str_12 + 9, 101)
mwrite("u8", _str_12 + 10, 99)
mwrite("u8", _str_12 + 11, 116)
mwrite("u8", _str_12 + 12, 101)
mwrite("u8", _str_12 + 13, 100)
mwrite("u8", _str_13 + 0, 95)
mwrite("u8", _str_13 + 1, 76)
mwrite("u8", _str_13 + 2, 79)
mwrite("u8", _str_13 + 3, 65)
mwrite("u8", _str_13 + 4, 68)
mwrite("u8", _str_13 + 5, 69)
mwrite("u8", _str_13 + 6, 68)
mwrite("u8", _str_14 + 0, 110)
mwrite("u8", _str_14 + 1, 97)
mwrite("u8", _str_14 + 2, 109)
mwrite("u8", _str_14 + 3, 101)
mwrite("u8", _str_14 + 4, 32)
mwrite("u8", _str_14 + 5, 99)
mwrite("u8", _str_14 + 6, 111)
mwrite("u8", _str_14 + 7, 110)
mwrite("u8", _str_14 + 8, 102)
mwrite("u8", _str_14 + 9, 108)
mwrite("u8", _str_14 + 10, 105)
mwrite("u8", _str_14 + 11, 99)
mwrite("u8", _str_14 + 12, 116)
mwrite("u8", _str_14 + 13, 32)
mwrite("u8", _str_14 + 14, 102)
mwrite("u8", _str_14 + 15, 111)
mwrite("u8", _str_14 + 16, 114)
mwrite("u8", _str_14 + 17, 32)
mwrite("u8", _str_14 + 18, 109)
mwrite("u8", _str_14 + 19, 111)
mwrite("u8", _str_14 + 20, 100)
mwrite("u8", _str_14 + 21, 117)
mwrite("u8", _str_14 + 22, 108)
mwrite("u8", _str_14 + 23, 101)
mwrite("u8", _str_14 + 24, 32)
mwrite("u8", _str_14 + 25, 39)
mwrite("u8", _str_14 + 26, 37)
mwrite("u8", _str_14 + 27, 115)
mwrite("u8", _str_14 + 28, 39)
mwrite("u8", _str_15 + 0, 61)
mwrite("u8", _str_15 + 1, 115)
mwrite("u8", _str_15 + 2, 116)
mwrite("u8", _str_15 + 3, 100)
mwrite("u8", _str_15 + 4, 105)
mwrite("u8", _str_15 + 5, 110)
mwrite("u8", _str_16 + 0, 64)
mwrite("u8", _str_16 + 1, 37)
mwrite("u8", _str_16 + 2, 115)
mwrite("u8", _str_17 + 0, 114)
mwrite("u8", _str_18 + 0, 111)
mwrite("u8", _str_18 + 1, 112)
mwrite("u8", _str_18 + 2, 101)
mwrite("u8", _str_18 + 3, 110)
mwrite("u8", _str_20 + 0, 114)
mwrite("u8", _str_20 + 1, 98)
mwrite("u8", _str_21 + 0, 114)
mwrite("u8", _str_21 + 1, 101)
mwrite("u8", _str_21 + 2, 111)
mwrite("u8", _str_21 + 3, 112)
mwrite("u8", _str_21 + 4, 101)
mwrite("u8", _str_21 + 5, 110)
mwrite("u8", _str_22 + 0, 114)
mwrite("u8", _str_22 + 1, 101)
mwrite("u8", _str_22 + 2, 97)
mwrite("u8", _str_22 + 3, 100)
mwrite("u8", _str_23 + 0, 99)
mwrite("u8", _str_23 + 1, 97)
mwrite("u8", _str_23 + 2, 110)
mwrite("u8", _str_23 + 3, 110)
mwrite("u8", _str_23 + 4, 111)
mwrite("u8", _str_23 + 5, 116)
mwrite("u8", _str_23 + 6, 32)
mwrite("u8", _str_23 + 7, 37)
mwrite("u8", _str_23 + 8, 115)
mwrite("u8", _str_23 + 9, 32)
mwrite("u8", _str_23 + 10, 37)
mwrite("u8", _str_23 + 11, 115)
mwrite("u8", _str_23 + 12, 58)
mwrite("u8", _str_23 + 13, 32)
mwrite("u8", _str_23 + 14, 37)
mwrite("u8", _str_23 + 15, 115)
mwrite("u8", _str_24 + 0, 10)
mwrite("u8", _str_25 + 0, 80)
mwrite("u8", _str_25 + 1, 65)
mwrite("u8", _str_25 + 2, 78)
mwrite("u8", _str_25 + 3, 73)
mwrite("u8", _str_25 + 4, 67)
mwrite("u8", _str_25 + 5, 58)
mwrite("u8", _str_25 + 6, 32)
mwrite("u8", _str_25 + 7, 117)
mwrite("u8", _str_25 + 8, 110)
mwrite("u8", _str_25 + 9, 112)
mwrite("u8", _str_25 + 10, 114)
mwrite("u8", _str_25 + 11, 111)
mwrite("u8", _str_25 + 12, 116)
mwrite("u8", _str_25 + 13, 101)
mwrite("u8", _str_25 + 14, 99)
mwrite("u8", _str_25 + 15, 116)
mwrite("u8", _str_25 + 16, 101)
mwrite("u8", _str_25 + 17, 100)
mwrite("u8", _str_25 + 18, 32)
mwrite("u8", _str_25 + 19, 101)
mwrite("u8", _str_25 + 20, 114)
mwrite("u8", _str_25 + 21, 114)
mwrite("u8", _str_25 + 22, 111)
mwrite("u8", _str_25 + 23, 114)
mwrite("u8", _str_25 + 24, 32)
mwrite("u8", _str_25 + 25, 105)
mwrite("u8", _str_25 + 26, 110)
mwrite("u8", _str_25 + 27, 32)
mwrite("u8", _str_25 + 28, 99)
mwrite("u8", _str_25 + 29, 97)
mwrite("u8", _str_25 + 30, 108)
mwrite("u8", _str_25 + 31, 108)
mwrite("u8", _str_25 + 32, 32)
mwrite("u8", _str_25 + 33, 116)
mwrite("u8", _str_25 + 34, 111)
mwrite("u8", _str_25 + 35, 32)
mwrite("u8", _str_25 + 36, 76)
mwrite("u8", _str_25 + 37, 117)
mwrite("u8", _str_25 + 38, 97)
mwrite("u8", _str_25 + 39, 32)
mwrite("u8", _str_25 + 40, 65)
mwrite("u8", _str_25 + 41, 80)
mwrite("u8", _str_25 + 42, 73)
mwrite("u8", _str_25 + 43, 32)
mwrite("u8", _str_25 + 44, 40)
mwrite("u8", _str_25 + 45, 37)
mwrite("u8", _str_25 + 46, 115)
mwrite("u8", _str_25 + 47, 41)
mwrite("u8", _str_25 + 48, 10)
