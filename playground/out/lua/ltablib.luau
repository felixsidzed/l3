--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 10751
local tab_funcs = _mglobals + 10760
local _str_1 = _mglobals + 10920
local _str_2 = _mglobals + 10927
local _str_3 = _mglobals + 10935
local _str_4 = _mglobals + 10944
local _str_5 = _mglobals + 10949
local _str_6 = _mglobals + 10954
local _str_7 = _mglobals + 10961
local _str_8 = _mglobals + 10968
local _str_9 = _mglobals + 10973
local _str_10 = _mglobals + 10978
local _str_11 = _mglobals + 10979
local _str_12 = _mglobals + 11032
local _str_13 = _mglobals + 11070
local _str_14 = _mglobals + 11089

-- i32 (ptr)
function luaopen_table(a0: ptr): number
	luaL_register(a0, _str, tab_funcs)
	return 1
end
_functab[334] = luaopen_table
mwrite("u32", _mfunctab + 1812, 334)

-- i32 (ptr)
function tconcat(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: number, v5: number, v6: boolean, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10: number, v11: boolean, v12: number, v13: number, v14: boolean, v15: number, v16: ptr, v17: number, v18lo: number, v18hi: number, v19: number, v20: boolean, v21: boolean, v22: number, v23: boolean, v24: number, v25: ptr, v26: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8216
			_msp += (-_msp) % 8
			v1 = _msp
			_msp += 8
			llvm_lifetime_start_p0(v0)
			llvm_lifetime_start_p0(v1)
			v2 = luaL_optlstring(a0, 2, _str_10, v1)
			luaL_checktype(a0, 1, 5)
			v3lo, v3hi = luaL_optinteger(a0, 3, 1, 0)
			v4 = bit32.band(v3lo, 4294967295)
			v5 = lua_type(a0, 4)
			v6 = ((bit32.bxor(v5, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
			if v6 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v8lo, v8hi = luaL_checkinteger(a0, 4)
			v9lo, v9hi = v8lo, v8hi
			_dispatchPc = 3
		elseif _dispatchPc == 2 then
			v7lo, v7hi = lua_objlen(a0, 1)
			v9lo, v9hi = v7lo, v7hi
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v10 = bit32.band(v9lo, 4294967295)
			luaL_buffinit(a0, v0)
			v11 = ((bit32.bxor(v4, 2147483648) - 2147483648) < (bit32.bxor(v10, 2147483648) - 2147483648))
			if v11 then
				v12 = v4
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v21 = (v4 == v10)
			if v21 then
				_dispatchPc = 8
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 5 then
			lua_rawgeti(a0, 1, v12)
			v13 = lua_isstring(a0, 4294967295)
			v14 = (v13 == 0)
			if v14 then
				_dispatchPc = 6
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 6 then
			v15 = lua_type(a0, 4294967295)
			v16 = lua_typename(a0, v15)
			v17 = luaL_error(a0, _str_11, v16, v12)
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			luaL_addvalue(v0)
			v18lo, v18hi = mread("u32", v1), mread("u32", (v1 + 4))
			luaL_addlstring(v0, v2, v18lo, v18hi)
			v19 = bit32.band((v12 + 1), 4294967295)
			v20 = (v19 == v10)
			if v20 then
				_dispatchPc = 8
			else
				v12 = v19
				_dispatchPc = 5
			end
		elseif _dispatchPc == 8 then
			lua_rawgeti(a0, 1, v10)
			v22 = lua_isstring(a0, 4294967295)
			v23 = (v22 == 0)
			if v23 then
				_dispatchPc = 9
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 9 then
			v24 = lua_type(a0, 4294967295)
			v25 = lua_typename(a0, v24)
			v26 = luaL_error(a0, _str_11, v25, v10)
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			luaL_addvalue(v0)
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			luaL_pushresult(v0)
			llvm_lifetime_end_p0(v1)
			llvm_lifetime_end_p0(v0)
			return 1
		end
	end
end
_functab[539] = tconcat
mwrite("u32", _mfunctab + 1816, 539)

-- i32 (ptr)
function foreach(a0: ptr): number
	local v0: number, v1: boolean, v2: number, v3: boolean, v4: number, v5: boolean, v6: number
	luaL_checktype(a0, 1, 5)
	luaL_checktype(a0, 2, 6)
	lua_pushnil(a0)
	v0 = lua_next(a0, 1)
	v1 = (v0 == 0)
	if v1 then
		v6 = 0
	else
		while true do
			lua_pushvalue(a0, 2)
			lua_pushvalue(a0, 4294967293)
			lua_pushvalue(a0, 4294967293)
			lua_call(a0, 2, 1)
			v2 = lua_type(a0, 4294967295)
			v3 = (v2 == 0)
			if not (v3) then
				v6 = 1
				break
			end
			lua_settop(a0, 4294967293)
			v4 = lua_next(a0, 1)
			v5 = (v4 == 0)
			if v5 then
				v6 = 0
				break
			else
			end
		end
	end
	return v6
end
_functab[540] = foreach
mwrite("u32", _mfunctab + 1820, 540)

-- i32 (ptr)
function foreachi(a0: ptr): number
	local v0lo: number, v0hi: number, v1: number, v2: boolean, v3lo: number, v3hi: number, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6: number, v7: number, v8: boolean, v9lo: number, v9hi: number, v10: boolean, v11: number
	luaL_checktype(a0, 1, 5)
	v0lo, v0hi = lua_objlen(a0, 1)
	v1 = bit32.band(v0lo, 4294967295)
	luaL_checktype(a0, 2, 6)
	v2 = ((bit32.bxor(v1, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
	if v2 then
		v11 = 0
	else
		v3lo, v3hi = bit32.band(v0lo + 1, 0xFFFFFFFF), bit32.band(v0hi + 0 + (v0lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
		v4lo, v4hi = bit32.band(v3lo, 4294967295), bit32.band(v3hi, 0)
		v5lo, v5hi = 1, 0
		while true do
			lua_pushvalue(a0, 2)
			lua_pushinteger(a0, v5lo, v5hi)
			v6 = bit32.band(v5lo, 4294967295)
			lua_rawgeti(a0, 1, v6)
			lua_call(a0, 2, 1)
			v7 = lua_type(a0, 4294967295)
			v8 = (v7 == 0)
			if not (v8) then
				v11 = 1
				break
			end
			lua_settop(a0, 4294967294)
			v9lo, v9hi = bit32.band(v5lo + 1, 0xFFFFFFFF), bit32.band(v5hi + 0 + (v5lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v10 = (v9lo == v4lo and v9hi == v4hi)
			if v10 then
				v11 = 0
				break
			else
				v5lo, v5hi = v9lo, v9hi
			end
		end
	end
	return v11
end
_functab[541] = foreachi
mwrite("u32", _mfunctab + 1824, 541)

-- i32 (ptr)
function getn(a0: ptr): number
	local v0lo: number, v0hi: number, v1lo: number, v1hi: number, v2lo: number, v2hi: number
	luaL_checktype(a0, 1, 5)
	v0lo, v0hi = lua_objlen(a0, 1)
	v1lo, v1hi = _i64_shl(v0lo, v0hi, 32)
	v2lo, v2hi = _i64_ashr(v1lo, v1hi, 32)
	lua_pushinteger(a0, v2lo, v2hi)
	return 1
end
_functab[542] = getn
mwrite("u32", _mfunctab + 1828, 542)

-- i32 (ptr)
function maxn(a0: ptr): number
	local v0: number, v1: boolean, v2: number, v3: number, v4: boolean, v5: number, v6: boolean, v7: number, v8: number, v9: number, v10: boolean, v11: number
	luaL_checktype(a0, 1, 5)
	lua_pushnil(a0)
	v0 = lua_next(a0, 1)
	v1 = (v0 == 0)
	if v1 then
		v11 = 0.0
	else
		v2 = 0.0
		repeat
			lua_settop(a0, 4294967294)
			v3 = lua_type(a0, 4294967295)
			v4 = (v3 == 3)
			if v4 then
				v5 = lua_tonumber(a0, 4294967295)
				v6 = (v5 > v2)
				v7 = (if v6 then v5 else v2)
				v8 = v7
			else
				v8 = v2
			end
			v9 = lua_next(a0, 1)
			v10 = (v9 == 0)
			if not (v10) then
				v2 = v8
			else
				v11 = v8
			end
		until v10
	end
	lua_pushnumber(a0, v11)
	return 1
end
_functab[543] = maxn
mwrite("u32", _mfunctab + 1832, 543)

-- i32 (ptr)
function tinsert(a0: ptr): number
	local v0lo: number, v0hi: number, v1: number, v2: number, v3: number, v4lo: number, v4hi: number, v5: number, v6: boolean, v7: number, v8: number, v9: boolean, v10: number, v11: number, v12: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			luaL_checktype(a0, 1, 5)
			v0lo, v0hi = lua_objlen(a0, 1)
			v1 = bit32.band(v0lo, 4294967295)
			v2 = bit32.band((v1 + 1), 4294967295)
			v3 = lua_gettop(a0)
			if v3 == 2 then
				v11 = v2
				_dispatchPc = 3
			elseif v3 == 3 then
				_dispatchPc = 1
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 1 then
			v4lo, v4hi = luaL_checkinteger(a0, 2)
			v5 = bit32.band(v4lo, 4294967295)
			v6 = ((bit32.bxor(v1, 2147483648) - 2147483648) < (bit32.bxor(v5, 2147483648) - 2147483648))
			if v6 then
				v11 = v5
				_dispatchPc = 3
			else
				v7 = v2
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v8 = bit32.band((v7 + 4294967295), 4294967295)
			lua_rawgeti(a0, 1, v8)
			lua_rawseti(a0, 1, v7)
			v9 = ((bit32.bxor(v8, 2147483648) - 2147483648) > (bit32.bxor(v5, 2147483648) - 2147483648))
			if v9 then
				v7 = v8
				_dispatchPc = 2
			else
				v11 = v5
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			lua_rawseti(a0, 1, v11)
			v12 = 0
			_dispatchPc = 5
		elseif _dispatchPc == 4 then
			v10 = luaL_error(a0, _str_12)
			v12 = v10
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			return v12
		end
	end
end
_functab[544] = tinsert
mwrite("u32", _mfunctab + 1836, 544)

-- i32 (ptr)
function tremove(a0: ptr): number
	local v0lo: number, v0hi: number, v1: number, v2lo: number, v2hi: number, v3lo: number, v3hi: number, v4lo: number, v4hi: number, v5: number, v6: boolean, v7: boolean, v8: boolean, v9: boolean, v10: number, v11: number, v12: boolean, v13: number
	luaL_checktype(a0, 1, 5)
	v0lo, v0hi = lua_objlen(a0, 1)
	v1 = bit32.band(v0lo, 4294967295)
	v2lo, v2hi = _i64_shl(v0lo, v0hi, 32)
	v3lo, v3hi = _i64_ashr(v2lo, v2hi, 32)
	v4lo, v4hi = luaL_optinteger(a0, 2, v3lo, v3hi)
	v5 = bit32.band(v4lo, 4294967295)
	v6 = ((bit32.bxor(v5, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
	v7 = ((bit32.bxor(v5, 2147483648) - 2147483648) > (bit32.bxor(v1, 2147483648) - 2147483648))
	v8 = (v6 or v7)
	if v8 then
		v13 = 0
	else
		lua_rawgeti(a0, 1, v5)
		v9 = ((bit32.bxor(v5, 2147483648) - 2147483648) < (bit32.bxor(v1, 2147483648) - 2147483648))
		if v9 then
			v10 = v5
			while true do
				v11 = bit32.band((v10 + 1), 4294967295)
				lua_rawgeti(a0, 1, v11)
				lua_rawseti(a0, 1, v10)
				v12 = (v11 == v1)
				if v12 then
					break
				end
				v10 = v11
			end
		end
		lua_pushnil(a0)
		lua_rawseti(a0, 1, v1)
		v13 = 1
	end
	return v13
end
_functab[545] = tremove
mwrite("u32", _mfunctab + 1840, 545)

-- i32 (ptr)
function setn(a0: ptr): number
	local v0: number
	luaL_checktype(a0, 1, 5)
	v0 = luaL_error(a0, _str_13)
	lua_pushvalue(a0, 1)
	return 1
end
_functab[546] = setn
mwrite("u32", _mfunctab + 1844, 546)

-- i32 (ptr)
function sort(a0: ptr): number
	local v0lo: number, v0hi: number, v1: number, v2: boolean, v3: number
	luaL_checktype(a0, 1, 5)
	v0lo, v0hi = lua_objlen(a0, 1)
	luaL_checkstack(a0, 40, _str_10)
	v1 = lua_type(a0, 2)
	v2 = ((bit32.bxor(v1, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
	if v2 then
	else
		luaL_checktype(a0, 2, 6)
	end
	v3 = bit32.band(v0lo, 4294967295)
	lua_settop(a0, 2)
	auxsort(a0, 1, v3)
	return 0
end
_functab[547] = sort
mwrite("u32", _mfunctab + 1848, 547)

-- void (ptr, i32, i32)
function auxsort(a0: ptr, a1: number, a2: number): unknown
	local v0: boolean, v1: number, v2: number, v3: number, v4: boolean, v5: number, v6: boolean, v7: number, v8: number, v9: number, v10: boolean, v11: number, v12: boolean, v13: boolean, v14: number, v15: number, v16: number, v17: number, v18: number, v19: number, v20: boolean, v21: number, v22: number, v23: number, v24: number, v25: boolean, v26: number, v27: number, v28: boolean, v29: number, v30: number, v31: number, v32: boolean, v33: number, v34: number, v35: boolean, v36: number, v37: number, v38: number, v39: boolean, v40: number, v41: number, v42: boolean, v43: number, v44: number, v45: boolean, v46: number, v47: number, v48: number, v49: number, v50: number, v51: boolean
	v0 = ((bit32.bxor(a1, 2147483648) - 2147483648) < (bit32.bxor(a2, 2147483648) - 2147483648))
	if v0 then
		v1, v2 = a2, a1
		repeat
			lua_rawgeti(a0, 1, v2)
			lua_rawgeti(a0, 1, v1)
			v3 = sort_comp(a0, 4294967295, 4294967294)
			v4 = (v3 == 0)
			if v4 then
				lua_settop(a0, 4294967293)
			else
				lua_rawseti(a0, 1, v2)
				lua_rawseti(a0, 1, v1)
			end
			v5 = bit32.band((v1 - v2), 4294967295)
			v6 = (v5 == 1)
			if v6 then
				break
			else
				v7 = bit32.band((v1 + v2), 4294967295)
				v8 = bit32.band(math.modf((bit32.bxor(v7, 2147483648) - 2147483648) / (bit32.bxor(2, 2147483648) - 2147483648)), 4294967295)
				lua_rawgeti(a0, 1, v8)
				lua_rawgeti(a0, 1, v2)
				v9 = sort_comp(a0, 4294967294, 4294967295)
				v10 = (v9 == 0)
				if v10 then
					lua_settop(a0, 4294967294)
					lua_rawgeti(a0, 1, v1)
					v11 = sort_comp(a0, 4294967295, 4294967294)
					v12 = (v11 == 0)
					if v12 then
						lua_settop(a0, 4294967293)
					else
						lua_rawseti(a0, 1, v8)
						lua_rawseti(a0, 1, v1)
					end
				else
					lua_rawseti(a0, 1, v8)
					lua_rawseti(a0, 1, v2)
				end
				v13 = (v5 == 2)
				if v13 then
					break
				else
					lua_rawgeti(a0, 1, v8)
					lua_pushvalue(a0, 4294967295)
					v14 = bit32.band((v1 + 4294967295), 4294967295)
					lua_rawgeti(a0, 1, v14)
					v15, v16, v17 = v8, v14, v2
					repeat
						lua_rawseti(a0, 1, v15)
						lua_rawseti(a0, 1, v16)
						v18 = bit32.band((v17 + 1), 4294967295)
						lua_rawgeti(a0, 1, v18)
						v19 = sort_comp(a0, 4294967295, 4294967294)
						v20 = (v19 == 0)
						if v20 then
							v21, v22 = v17, v18
						else
							v26, v27 = v18, v17
							repeat
								v28 = ((bit32.bxor(v27, 2147483648) - 2147483648) < (bit32.bxor(v1, 2147483648) - 2147483648))
								if v28 then
								else
									v29 = luaL_error(a0, _str_14)
								end
								lua_settop(a0, 4294967294)
								v30 = bit32.band((v26 + 1), 4294967295)
								lua_rawgeti(a0, 1, v30)
								v31 = sort_comp(a0, 4294967295, 4294967294)
								v32 = (v31 == 0)
								if not (v32) then
									v26, v27 = v30, v26
								else
									v21, v22 = v26, v30
								end
							until v32
						end
						v23 = bit32.band((v16 + 4294967295), 4294967295)
						lua_rawgeti(a0, 1, v23)
						v24 = sort_comp(a0, 4294967293, 4294967295)
						v25 = (v24 == 0)
						if v25 then
							v40, v41 = v16, v23
						else
							v33, v34 = v23, v16
							repeat
								v35 = ((bit32.bxor(v34, 2147483648) - 2147483648) > (bit32.bxor(v2, 2147483648) - 2147483648))
								if v35 then
								else
									v36 = luaL_error(a0, _str_14)
								end
								lua_settop(a0, 4294967294)
								v37 = bit32.band((v33 + 4294967295), 4294967295)
								lua_rawgeti(a0, 1, v37)
								v38 = sort_comp(a0, 4294967293, 4294967295)
								v39 = (v38 == 0)
								if not (v39) then
									v33, v34 = v37, v33
								else
									v40, v41 = v33, v37
								end
							until v39
						end
						v42 = ((bit32.bxor(v40, 2147483648) - 2147483648) > (bit32.bxor(v22, 2147483648) - 2147483648))
						if v42 then
							v15, v16, v17 = v22, v41, v22
						else
						end
					until not (v42)
					lua_settop(a0, 4294967292)
					lua_rawgeti(a0, 1, v14)
					lua_rawgeti(a0, 1, v22)
					lua_rawseti(a0, 1, v14)
					lua_rawseti(a0, 1, v22)
					v43 = bit32.band((v22 - v2), 4294967295)
					v44 = bit32.band((v1 - v22), 4294967295)
					v45 = ((bit32.bxor(v43, 2147483648) - 2147483648) < (bit32.bxor(v44, 2147483648) - 2147483648))
					v46 = bit32.band((v21 + 2), 4294967295)
					v47 = (if v45 then v46 else v2)
					v48 = (if v45 then v1 else v21)
					v49 = (if v45 then v21 else v1)
					v50 = (if v45 then v2 else v46)
					auxsort(a0, v50, v49)
					v51 = ((bit32.bxor(v47, 2147483648) - 2147483648) < (bit32.bxor(v48, 2147483648) - 2147483648))
					if v51 then
						v1, v2 = v48, v47
					else
					end
				end
			end
		until not (v51)
	end
	return
end
_functab[548] = auxsort
mwrite("u32", _mfunctab + 1852, 548)

-- i32 (ptr, i32, i32)
function sort_comp(a0: ptr, a1: number, a2: number): number
	local v0: number, v1: boolean, v2: number, v3: number, v4: number, v5: number, v6: number
	v0 = lua_type(a0, 2)
	v1 = (v0 == 0)
	if v1 then
		v5 = lua_lessthan(a0, a1, a2)
		v6 = v5
	else
		lua_pushvalue(a0, 2)
		v2 = bit32.band((a1 + 4294967295), 4294967295)
		lua_pushvalue(a0, v2)
		v3 = bit32.band((a2 + 4294967294), 4294967295)
		lua_pushvalue(a0, v3)
		lua_call(a0, 2, 1)
		v4 = lua_toboolean(a0, 4294967295)
		lua_settop(a0, 4294967294)
		v6 = v4
	end
	return v6
end
_functab[549] = sort_comp
mwrite("u32", _mfunctab + 1856, 549)

mwrite("u8", _str + 0, 116)
mwrite("u8", _str + 1, 97)
mwrite("u8", _str + 2, 98)
mwrite("u8", _str + 3, 108)
mwrite("u8", _str + 4, 101)
mwrite("ptr", tab_funcs + 0, _str_1)
mwrite("ptr", tab_funcs + 8, 539)
mwrite("ptr", tab_funcs + 16, _str_2)
mwrite("ptr", tab_funcs + 24, 540)
mwrite("ptr", tab_funcs + 32, _str_3)
mwrite("ptr", tab_funcs + 40, 541)
mwrite("ptr", tab_funcs + 48, _str_4)
mwrite("ptr", tab_funcs + 56, 542)
mwrite("ptr", tab_funcs + 64, _str_5)
mwrite("ptr", tab_funcs + 72, 543)
mwrite("ptr", tab_funcs + 80, _str_6)
mwrite("ptr", tab_funcs + 88, 544)
mwrite("ptr", tab_funcs + 96, _str_7)
mwrite("ptr", tab_funcs + 104, 545)
mwrite("ptr", tab_funcs + 112, _str_8)
mwrite("ptr", tab_funcs + 120, 546)
mwrite("ptr", tab_funcs + 128, _str_9)
mwrite("ptr", tab_funcs + 136, 547)
mwrite("u8", _str_1 + 0, 99)
mwrite("u8", _str_1 + 1, 111)
mwrite("u8", _str_1 + 2, 110)
mwrite("u8", _str_1 + 3, 99)
mwrite("u8", _str_1 + 4, 97)
mwrite("u8", _str_1 + 5, 116)
mwrite("u8", _str_2 + 0, 102)
mwrite("u8", _str_2 + 1, 111)
mwrite("u8", _str_2 + 2, 114)
mwrite("u8", _str_2 + 3, 101)
mwrite("u8", _str_2 + 4, 97)
mwrite("u8", _str_2 + 5, 99)
mwrite("u8", _str_2 + 6, 104)
mwrite("u8", _str_3 + 0, 102)
mwrite("u8", _str_3 + 1, 111)
mwrite("u8", _str_3 + 2, 114)
mwrite("u8", _str_3 + 3, 101)
mwrite("u8", _str_3 + 4, 97)
mwrite("u8", _str_3 + 5, 99)
mwrite("u8", _str_3 + 6, 104)
mwrite("u8", _str_3 + 7, 105)
mwrite("u8", _str_4 + 0, 103)
mwrite("u8", _str_4 + 1, 101)
mwrite("u8", _str_4 + 2, 116)
mwrite("u8", _str_4 + 3, 110)
mwrite("u8", _str_5 + 0, 109)
mwrite("u8", _str_5 + 1, 97)
mwrite("u8", _str_5 + 2, 120)
mwrite("u8", _str_5 + 3, 110)
mwrite("u8", _str_6 + 0, 105)
mwrite("u8", _str_6 + 1, 110)
mwrite("u8", _str_6 + 2, 115)
mwrite("u8", _str_6 + 3, 101)
mwrite("u8", _str_6 + 4, 114)
mwrite("u8", _str_6 + 5, 116)
mwrite("u8", _str_7 + 0, 114)
mwrite("u8", _str_7 + 1, 101)
mwrite("u8", _str_7 + 2, 109)
mwrite("u8", _str_7 + 3, 111)
mwrite("u8", _str_7 + 4, 118)
mwrite("u8", _str_7 + 5, 101)
mwrite("u8", _str_8 + 0, 115)
mwrite("u8", _str_8 + 1, 101)
mwrite("u8", _str_8 + 2, 116)
mwrite("u8", _str_8 + 3, 110)
mwrite("u8", _str_9 + 0, 115)
mwrite("u8", _str_9 + 1, 111)
mwrite("u8", _str_9 + 2, 114)
mwrite("u8", _str_9 + 3, 116)
mwrite("u8", _str_11 + 0, 105)
mwrite("u8", _str_11 + 1, 110)
mwrite("u8", _str_11 + 2, 118)
mwrite("u8", _str_11 + 3, 97)
mwrite("u8", _str_11 + 4, 108)
mwrite("u8", _str_11 + 5, 105)
mwrite("u8", _str_11 + 6, 100)
mwrite("u8", _str_11 + 7, 32)
mwrite("u8", _str_11 + 8, 118)
mwrite("u8", _str_11 + 9, 97)
mwrite("u8", _str_11 + 10, 108)
mwrite("u8", _str_11 + 11, 117)
mwrite("u8", _str_11 + 12, 101)
mwrite("u8", _str_11 + 13, 32)
mwrite("u8", _str_11 + 14, 40)
mwrite("u8", _str_11 + 15, 37)
mwrite("u8", _str_11 + 16, 115)
mwrite("u8", _str_11 + 17, 41)
mwrite("u8", _str_11 + 18, 32)
mwrite("u8", _str_11 + 19, 97)
mwrite("u8", _str_11 + 20, 116)
mwrite("u8", _str_11 + 21, 32)
mwrite("u8", _str_11 + 22, 105)
mwrite("u8", _str_11 + 23, 110)
mwrite("u8", _str_11 + 24, 100)
mwrite("u8", _str_11 + 25, 101)
mwrite("u8", _str_11 + 26, 120)
mwrite("u8", _str_11 + 27, 32)
mwrite("u8", _str_11 + 28, 37)
mwrite("u8", _str_11 + 29, 100)
mwrite("u8", _str_11 + 30, 32)
mwrite("u8", _str_11 + 31, 105)
mwrite("u8", _str_11 + 32, 110)
mwrite("u8", _str_11 + 33, 32)
mwrite("u8", _str_11 + 34, 116)
mwrite("u8", _str_11 + 35, 97)
mwrite("u8", _str_11 + 36, 98)
mwrite("u8", _str_11 + 37, 108)
mwrite("u8", _str_11 + 38, 101)
mwrite("u8", _str_11 + 39, 32)
mwrite("u8", _str_11 + 40, 102)
mwrite("u8", _str_11 + 41, 111)
mwrite("u8", _str_11 + 42, 114)
mwrite("u8", _str_11 + 43, 32)
mwrite("u8", _str_11 + 44, 39)
mwrite("u8", _str_11 + 45, 99)
mwrite("u8", _str_11 + 46, 111)
mwrite("u8", _str_11 + 47, 110)
mwrite("u8", _str_11 + 48, 99)
mwrite("u8", _str_11 + 49, 97)
mwrite("u8", _str_11 + 50, 116)
mwrite("u8", _str_11 + 51, 39)
mwrite("u8", _str_12 + 0, 119)
mwrite("u8", _str_12 + 1, 114)
mwrite("u8", _str_12 + 2, 111)
mwrite("u8", _str_12 + 3, 110)
mwrite("u8", _str_12 + 4, 103)
mwrite("u8", _str_12 + 5, 32)
mwrite("u8", _str_12 + 6, 110)
mwrite("u8", _str_12 + 7, 117)
mwrite("u8", _str_12 + 8, 109)
mwrite("u8", _str_12 + 9, 98)
mwrite("u8", _str_12 + 10, 101)
mwrite("u8", _str_12 + 11, 114)
mwrite("u8", _str_12 + 12, 32)
mwrite("u8", _str_12 + 13, 111)
mwrite("u8", _str_12 + 14, 102)
mwrite("u8", _str_12 + 15, 32)
mwrite("u8", _str_12 + 16, 97)
mwrite("u8", _str_12 + 17, 114)
mwrite("u8", _str_12 + 18, 103)
mwrite("u8", _str_12 + 19, 117)
mwrite("u8", _str_12 + 20, 109)
mwrite("u8", _str_12 + 21, 101)
mwrite("u8", _str_12 + 22, 110)
mwrite("u8", _str_12 + 23, 116)
mwrite("u8", _str_12 + 24, 115)
mwrite("u8", _str_12 + 25, 32)
mwrite("u8", _str_12 + 26, 116)
mwrite("u8", _str_12 + 27, 111)
mwrite("u8", _str_12 + 28, 32)
mwrite("u8", _str_12 + 29, 39)
mwrite("u8", _str_12 + 30, 105)
mwrite("u8", _str_12 + 31, 110)
mwrite("u8", _str_12 + 32, 115)
mwrite("u8", _str_12 + 33, 101)
mwrite("u8", _str_12 + 34, 114)
mwrite("u8", _str_12 + 35, 116)
mwrite("u8", _str_12 + 36, 39)
mwrite("u8", _str_13 + 0, 39)
mwrite("u8", _str_13 + 1, 115)
mwrite("u8", _str_13 + 2, 101)
mwrite("u8", _str_13 + 3, 116)
mwrite("u8", _str_13 + 4, 110)
mwrite("u8", _str_13 + 5, 39)
mwrite("u8", _str_13 + 6, 32)
mwrite("u8", _str_13 + 7, 105)
mwrite("u8", _str_13 + 8, 115)
mwrite("u8", _str_13 + 9, 32)
mwrite("u8", _str_13 + 10, 111)
mwrite("u8", _str_13 + 11, 98)
mwrite("u8", _str_13 + 12, 115)
mwrite("u8", _str_13 + 13, 111)
mwrite("u8", _str_13 + 14, 108)
mwrite("u8", _str_13 + 15, 101)
mwrite("u8", _str_13 + 16, 116)
mwrite("u8", _str_13 + 17, 101)
mwrite("u8", _str_14 + 0, 105)
mwrite("u8", _str_14 + 1, 110)
mwrite("u8", _str_14 + 2, 118)
mwrite("u8", _str_14 + 3, 97)
mwrite("u8", _str_14 + 4, 108)
mwrite("u8", _str_14 + 5, 105)
mwrite("u8", _str_14 + 6, 100)
mwrite("u8", _str_14 + 7, 32)
mwrite("u8", _str_14 + 8, 111)
mwrite("u8", _str_14 + 9, 114)
mwrite("u8", _str_14 + 10, 100)
mwrite("u8", _str_14 + 11, 101)
mwrite("u8", _str_14 + 12, 114)
mwrite("u8", _str_14 + 13, 32)
mwrite("u8", _str_14 + 14, 102)
mwrite("u8", _str_14 + 15, 117)
mwrite("u8", _str_14 + 16, 110)
mwrite("u8", _str_14 + 17, 99)
mwrite("u8", _str_14 + 18, 116)
mwrite("u8", _str_14 + 19, 105)
mwrite("u8", _str_14 + 20, 111)
mwrite("u8", _str_14 + 21, 110)
mwrite("u8", _str_14 + 22, 32)
mwrite("u8", _str_14 + 23, 102)
mwrite("u8", _str_14 + 24, 111)
mwrite("u8", _str_14 + 25, 114)
mwrite("u8", _str_14 + 26, 32)
mwrite("u8", _str_14 + 27, 115)
mwrite("u8", _str_14 + 28, 111)
mwrite("u8", _str_14 + 29, 114)
mwrite("u8", _str_14 + 30, 116)
mwrite("u8", _str_14 + 31, 105)
mwrite("u8", _str_14 + 32, 110)
mwrite("u8", _str_14 + 33, 103)
