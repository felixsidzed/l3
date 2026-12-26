--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 8606
local syslib = _mglobals + 8616
local _str_1 = _mglobals + 8808
local _str_2 = _mglobals + 8814
local _str_3 = _mglobals + 8819
local _str_4 = _mglobals + 8828
local _str_5 = _mglobals + 8836
local _str_6 = _mglobals + 8841
local _str_7 = _mglobals + 8848
local _str_8 = _mglobals + 8855
local _str_9 = _mglobals + 8862
local _str_10 = _mglobals + 8872
local _str_11 = _mglobals + 8877
local _str_12 = _mglobals + 8885
local _str_14 = _mglobals + 8888
local _str_15 = _mglobals + 8892
local _str_16 = _mglobals + 8896
local _str_17 = _mglobals + 8901
local _str_18 = _mglobals + 8905
local _str_19 = _mglobals + 8911
local _str_20 = _mglobals + 8916
local _str_21 = _mglobals + 8921
local _str_22 = _mglobals + 8926
local _str_23 = _mglobals + 8932
local os_setlocale_cat = _mglobals + 8940
local os_setlocale_catnames = _mglobals + 8968
local _str_24 = _mglobals + 9024
local _str_25 = _mglobals + 9028
local _str_26 = _mglobals + 9036
local _str_27 = _mglobals + 9042
local _str_28 = _mglobals + 9051
local _str_29 = _mglobals + 9059
local _str_30 = _mglobals + 9092

-- i32 (ptr)
function luaopen_os(a0: ptr): number
	luaL_register(a0, _str, syslib)
	return 1
end
_functab[375] = luaopen_os
mwrite("u32", _mfunctab + 1496, 375)

-- i32 (ptr)
function os_clock(a0: ptr): number
	local v0lo: number, v0hi: number, v1: number, v2: number
	v0lo, v0hi = clock()
	v1 = ((v0hi - (v0hi >= 0x80000000 and 0x100000000 or 0)) * 0x100000000 + v0lo)
	v2 = (v1 / 1e+06)
	lua_pushnumber(a0, v2)
	return 1
end
_functab[376] = os_clock
mwrite("u32", _mfunctab + 1500, 376)

-- i32 (ptr)
function os_date(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: boolean, v7lo: number, v7hi: number, v8: number, v9lo: number, v9hi: number, v10lo: number, v10hi: number, v11: number, v12: boolean, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: boolean, v19: number, v20: boolean, v21: ptr, v22: number, v23: boolean, v24: ptr, v25: number, v26: boolean, v27: number, v28lo: number, v28hi: number, v29: ptr, v30: number, v31lo: number, v31hi: number, v32: ptr, v33: number, v34lo: number, v34hi: number, v35: ptr, v36: number, v37lo: number, v37hi: number, v38: ptr, v39: number, v40: number, v41lo: number, v41hi: number, v42: ptr, v43: number, v44: number, v45lo: number, v45hi: number, v46: ptr, v47: number, v48: number, v49lo: number, v49hi: number, v50: ptr, v51: number, v52: number, v53lo: number, v53hi: number, v54: ptr, v55: number, v56: boolean, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: number, v62: ptr, v63: number, v64: boolean, v65: ptr, v66: boolean, v67: ptr, v68: number, v69: ptr, v70: ptr, v71: number, v72: ptr, v73lo: number, v73hi: number, v74: ptr, v75: ptr
	local __PC = 0
	while true do
		if __PC == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			_msp += (-_msp) % 1
			v1 = _msp
			_msp += 3
			_msp += (-_msp) % 8
			v2 = _msp
			_msp += 8216
			_msp += (-_msp) % 16
			v3 = _msp
			_msp += 200
			v4 = luaL_optlstring(a0, 1, _str_12, 0)
			llvm_lifetime_start_p0(v0)
			v5 = lua_type(a0, 2)
			v6 = (bit32.arshift(bit32.lshift(v5, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(1, 32 - 32), 32 - 32))
			if v6 then
				__PC = 2
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v8 = luaL_checknumber(a0, 2)
			v9lo, v9hi = _i64_fptosi(v8)
			v10lo, v10hi = v9lo, v9hi
			__PC = 3
		elseif __PC == 2 then
			v7lo, v7hi = time(0)
			v10lo, v10hi = v7lo, v7hi
			__PC = 3
		elseif __PC == 3 then
			mwrite("u32", v0, v10lo)
			mwrite("u32", (v0 + 4), v10hi)
			v11 = mread("u8", v4)
			v12 = (v11 == 33)
			if v12 then
				__PC = 5
			else
				__PC = 4
			end
		elseif __PC == 4 then
			v15 = localtime(v0)
			v16, v17 = v15, v4
			__PC = 6
		elseif __PC == 5 then
			v13 = gmtime(v0)
			v14 = (v4 + 1)
			v16, v17 = v13, v14
			__PC = 6
		elseif __PC == 6 then
			v18 = (v16 == 0)
			if v18 then
				__PC = 21
			else
				__PC = 7
			end
		elseif __PC == 7 then
			v19 = mread("u8", v17)
			v20 = (v19 == 42)
			if v20 then
				__PC = 8
			else
				__PC = 10
			end
		elseif __PC == 8 then
			v21 = (v17 + 1)
			v22 = mread("u8", v21)
			v23 = (v22 == 116)
			if v23 then
				__PC = 9
			else
				__PC = 10
			end
		elseif __PC == 9 then
			v24 = (v17 + 2)
			v25 = mread("u8", v24)
			v26 = (v25 == 0)
			if v26 then
				__PC = 19
			else
				__PC = 10
			end
		elseif __PC == 10 then
			llvm_lifetime_start_p0(v1)
			llvm_lifetime_start_p0(v2)
			mwrite("u8", v1, 37)
			v57 = (v1 + 2)
			mwrite("u8", v57, 0)
			luaL_buffinit(a0, v2)
			v58 = (v1 + 1)
			v59 = (v2 + 8216)
			v60 = v17
			__PC = 11
		elseif __PC == 11 then
			v61 = mread("u8", v60)
			if v61 == 0 then
				__PC = 14
			elseif v61 == 37 then
				__PC = 12
			else
				__PC = 15
			end
		elseif __PC == 12 then
			v62 = (v60 + 1)
			v63 = mread("u8", v62)
			v64 = (v63 == 0)
			if v64 then
				__PC = 15
			else
				__PC = 13
			end
		elseif __PC == 13 then
			llvm_lifetime_start_p0(v3)
			mwrite("u8", v58, v63)
			v73lo, v73hi = strftime(v3, 200, 0, v1, v16)
			luaL_addlstring(v2, v3, v73lo, v73hi)
			llvm_lifetime_end_p0(v3)
			v74 = v62
			__PC = 18
		elseif __PC == 14 then
			luaL_pushresult(v2)
			llvm_lifetime_end_p0(v2)
			llvm_lifetime_end_p0(v1)
			__PC = 22
		elseif __PC == 15 then
			v65 = mread("ptr", v2)
			v66 = (v65 < v59)
			if v66 then
				v70, v71 = v65, v61
				__PC = 17
			else
				__PC = 16
			end
		elseif __PC == 16 then
			v67 = luaL_prepbuffer(v2)
			v68 = mread("u8", v60)
			v69 = mread("ptr", v2)
			v70, v71 = v69, v68
			__PC = 17
		elseif __PC == 17 then
			v72 = (v70 + 1)
			mwrite("ptr", v2, v72)
			mwrite("u8", v70, v71)
			v74 = v60
			__PC = 18
		elseif __PC == 18 then
			v75 = (v74 + 1)
			v60 = v75
			__PC = 11
		elseif __PC == 19 then
			lua_createtable(a0, 0, 9)
			v27 = mread("u32", v16)
			v28lo, v28hi = bit32.arshift(bit32.lshift(v27, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v27, 32 - 32), 32 - 32), 31)
			lua_pushinteger(a0, v28lo, v28hi)
			lua_setfield(a0, 4294967294, _str_14)
			v29 = (v16 + 4)
			v30 = mread("u32", v29)
			v31lo, v31hi = bit32.arshift(bit32.lshift(v30, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v30, 32 - 32), 32 - 32), 31)
			lua_pushinteger(a0, v31lo, v31hi)
			lua_setfield(a0, 4294967294, _str_15)
			v32 = (v16 + 8)
			v33 = mread("u32", v32)
			v34lo, v34hi = bit32.arshift(bit32.lshift(v33, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v33, 32 - 32), 32 - 32), 31)
			lua_pushinteger(a0, v34lo, v34hi)
			lua_setfield(a0, 4294967294, _str_16)
			v35 = (v16 + 12)
			v36 = mread("u32", v35)
			v37lo, v37hi = bit32.arshift(bit32.lshift(v36, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v36, 32 - 32), 32 - 32), 31)
			lua_pushinteger(a0, v37lo, v37hi)
			lua_setfield(a0, 4294967294, _str_17)
			v38 = (v16 + 16)
			v39 = mread("u32", v38)
			v40 = bit32.band((v39 + 1), 4294967295)
			v41lo, v41hi = bit32.arshift(bit32.lshift(v40, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v40, 32 - 32), 32 - 32), 31)
			lua_pushinteger(a0, v41lo, v41hi)
			lua_setfield(a0, 4294967294, _str_18)
			v42 = (v16 + 20)
			v43 = mread("u32", v42)
			v44 = bit32.band((v43 + 1900), 4294967295)
			v45lo, v45hi = bit32.arshift(bit32.lshift(v44, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v44, 32 - 32), 32 - 32), 31)
			lua_pushinteger(a0, v45lo, v45hi)
			lua_setfield(a0, 4294967294, _str_19)
			v46 = (v16 + 24)
			v47 = mread("u32", v46)
			v48 = bit32.band((v47 + 1), 4294967295)
			v49lo, v49hi = bit32.arshift(bit32.lshift(v48, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v48, 32 - 32), 32 - 32), 31)
			lua_pushinteger(a0, v49lo, v49hi)
			lua_setfield(a0, 4294967294, _str_20)
			v50 = (v16 + 28)
			v51 = mread("u32", v50)
			v52 = bit32.band((v51 + 1), 4294967295)
			v53lo, v53hi = bit32.arshift(bit32.lshift(v52, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v52, 32 - 32), 32 - 32), 31)
			lua_pushinteger(a0, v53lo, v53hi)
			lua_setfield(a0, 4294967294, _str_21)
			v54 = (v16 + 32)
			v55 = mread("u32", v54)
			v56 = (bit32.arshift(bit32.lshift(v55, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v56 then
				__PC = 22
			else
				__PC = 20
			end
		elseif __PC == 20 then
			lua_pushboolean(a0, v55)
			lua_setfield(a0, 4294967294, _str_22)
			__PC = 22
		elseif __PC == 21 then
			lua_pushnil(a0)
			__PC = 22
		elseif __PC == 22 then
			llvm_lifetime_end_p0(v0)
			return 1
		end
	end
end
_functab[377] = os_date
mwrite("u32", _mfunctab + 1504, 377)

-- i32 (ptr)
function os_difftime(a0: ptr): number
	local v0: number, v1lo: number, v1hi: number, v2: number, v3lo: number, v3hi: number, v4: number
	v0 = luaL_checknumber(a0, 1)
	v1lo, v1hi = _i64_fptosi(v0)
	v2 = luaL_optnumber(a0, 2, 0.0)
	v3lo, v3hi = _i64_fptosi(v2)
	v4 = difftime(v1lo, v1hi, v3lo, v3hi)
	lua_pushnumber(a0, v4)
	return 1
end
_functab[378] = os_difftime
mwrite("u32", _mfunctab + 1508, 378)

-- i32 (ptr)
function os_execute(a0: ptr): number
	local v0: ptr, v1: number, v2lo: number, v2hi: number
	v0 = luaL_optlstring(a0, 1, 0, 0)
	v1 = system(v0)
	v2lo, v2hi = bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), 31)
	lua_pushinteger(a0, v2lo, v2hi)
	return 1
end
_functab[379] = os_execute
mwrite("u32", _mfunctab + 1512, 379)

-- i32 (ptr)
function os_exit(a0: ptr): number
	local v0lo: number, v0hi: number, v1: number
	v0lo, v0hi = luaL_optinteger(a0, 1, 0, 0)
	v1 = bit32.band(v0lo, 4294967295)
	exit(v1)
	--   unreachable
end
_functab[380] = os_exit
mwrite("u32", _mfunctab + 1516, 380)

-- i32 (ptr)
function os_getenv(a0: ptr): number
	local v0: ptr, v1: ptr
	v0 = luaL_checklstring(a0, 1, 0)
	v1 = getenv(v0)
	lua_pushstring(a0, v1)
	return 1
end
_functab[381] = os_getenv
mwrite("u32", _mfunctab + 1520, 381)

-- i32 (ptr)
function os_remove(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: number, v5: ptr, v6: ptr, v7lo: number, v7hi: number, v8: number
	v0 = luaL_checklstring(a0, 1, 0)
	v1 = remove(v0)
	v2 = (v1 == 0)
	if v2 then
		lua_pushboolean(a0, 1)
		v8 = 1
	else
		v3 = __errno_location()
		v4 = mread("u32", v3)
		lua_pushnil(a0)
		v5 = strerror(v4)
		v6 = lua_pushfstring(a0, _str_23, v0, v5)
		v7lo, v7hi = bit32.arshift(bit32.lshift(v4, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v4, 32 - 32), 32 - 32), 31)
		lua_pushinteger(a0, v7lo, v7hi)
		v8 = 3
	end
	return v8
end
_functab[382] = os_remove
mwrite("u32", _mfunctab + 1524, 382)

-- i32 (ptr)
function os_rename(a0: ptr): number
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: ptr, v5: number, v6: ptr, v7: ptr, v8lo: number, v8hi: number, v9: number
	v0 = luaL_checklstring(a0, 1, 0)
	v1 = luaL_checklstring(a0, 2, 0)
	v2 = rename(v0, v1)
	v3 = (v2 == 0)
	if v3 then
		lua_pushboolean(a0, 1)
		v9 = 1
	else
		v4 = __errno_location()
		v5 = mread("u32", v4)
		lua_pushnil(a0)
		v6 = strerror(v5)
		v7 = lua_pushfstring(a0, _str_23, v0, v6)
		v8lo, v8hi = bit32.arshift(bit32.lshift(v5, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v5, 32 - 32), 32 - 32), 31)
		lua_pushinteger(a0, v8lo, v8hi)
		v9 = 3
	end
	return v9
end
_functab[383] = os_rename
mwrite("u32", _mfunctab + 1528, 383)

-- i32 (ptr)
function os_setlocale(a0: ptr): number
	local v0: ptr, v1: number, v2lo: number, v2hi: number, v3: ptr, v4: number, v5: ptr
	v0 = luaL_optlstring(a0, 1, 0, 0)
	v1 = luaL_checkoption(a0, 2, _str_24, os_setlocale_catnames)
	v2lo, v2hi = bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), 31)
	v3 = (os_setlocale_cat + bit32.arshift(bit32.lshift(v2lo, 32 - 32), 32 - 32) * 4)
	v4 = mread("u32", v3)
	v5 = setlocale(v4, v0)
	lua_pushstring(a0, v5)
	return 1
end
_functab[384] = os_setlocale
mwrite("u32", _mfunctab + 1532, 384)

-- i32 (ptr)
function os_time(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3lo: number, v3hi: number, v4: number, v5: boolean, v6lo: number, v6hi: number, v7: number, v8: number, v9: number, v10: boolean, v11lo: number, v11hi: number, v12: number, v13: number, v14: ptr, v15: number, v16: boolean, v17lo: number, v17hi: number, v18: number, v19: number, v20: ptr, v21: number, v22: boolean, v23lo: number, v23hi: number, v24: number, v25: number, v26: number, v27: ptr, v28: number, v29: boolean, v30lo: number, v30hi: number, v31: number, v32: number, v33: number, v34: number, v35: ptr, v36: number, v37: boolean, v38lo: number, v38hi: number, v39: number, v40: number, v41: number, v42: number, v43: ptr, v44: number, v45: boolean, v46: number, v47: number, v48: ptr, v49lo: number, v49hi: number, v50lo: number, v50hi: number, v51: boolean, v52: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 56
	v1 = lua_type(a0, 1)
	v2 = (bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(1, 32 - 32), 32 - 32))
	if v2 then
		v3lo, v3hi = time(0)
		v50lo, v50hi = v3lo, v3hi
	else
		llvm_lifetime_start_p0(v0)
		luaL_checktype(a0, 1, 5)
		lua_settop(a0, 1)
		lua_getfield(a0, 4294967295, _str_14)
		v4 = lua_isnumber(a0, 4294967295)
		v5 = (v4 == 0)
		if v5 then
			v8 = 0
		else
			v6lo, v6hi = lua_tointeger(a0, 4294967295)
			v7 = bit32.band(v6lo, 4294967295)
			v8 = v7
		end
		lua_settop(a0, 4294967294)
		mwrite("u32", v0, v8)
		lua_getfield(a0, 4294967295, _str_15)
		v9 = lua_isnumber(a0, 4294967295)
		v10 = (v9 == 0)
		if v10 then
			v13 = 0
		else
			v11lo, v11hi = lua_tointeger(a0, 4294967295)
			v12 = bit32.band(v11lo, 4294967295)
			v13 = v12
		end
		lua_settop(a0, 4294967294)
		v14 = (v0 + 4)
		mwrite("u32", v14, v13)
		lua_getfield(a0, 4294967295, _str_16)
		v15 = lua_isnumber(a0, 4294967295)
		v16 = (v15 == 0)
		if v16 then
			v19 = 12
		else
			v17lo, v17hi = lua_tointeger(a0, 4294967295)
			v18 = bit32.band(v17lo, 4294967295)
			v19 = v18
		end
		lua_settop(a0, 4294967294)
		v20 = (v0 + 8)
		mwrite("u32", v20, v19)
		lua_getfield(a0, 4294967295, _str_17)
		v21 = lua_isnumber(a0, 4294967295)
		v22 = (v21 == 0)
		if v22 then
			v25 = luaL_error(a0, _str_29, _str_17)
			v26 = v25
		else
			v23lo, v23hi = lua_tointeger(a0, 4294967295)
			v24 = bit32.band(v23lo, 4294967295)
			lua_settop(a0, 4294967294)
			v26 = v24
		end
		v27 = (v0 + 12)
		mwrite("u32", v27, v26)
		lua_getfield(a0, 4294967295, _str_18)
		v28 = lua_isnumber(a0, 4294967295)
		v29 = (v28 == 0)
		if v29 then
			v32 = luaL_error(a0, _str_29, _str_18)
			v33 = v32
		else
			v30lo, v30hi = lua_tointeger(a0, 4294967295)
			v31 = bit32.band(v30lo, 4294967295)
			lua_settop(a0, 4294967294)
			v33 = v31
		end
		v34 = bit32.band((v33 + 4294967295), 4294967295)
		v35 = (v0 + 16)
		mwrite("u32", v35, v34)
		lua_getfield(a0, 4294967295, _str_19)
		v36 = lua_isnumber(a0, 4294967295)
		v37 = (v36 == 0)
		if v37 then
			v40 = luaL_error(a0, _str_29, _str_19)
			v41 = v40
		else
			v38lo, v38hi = lua_tointeger(a0, 4294967295)
			v39 = bit32.band(v38lo, 4294967295)
			lua_settop(a0, 4294967294)
			v41 = v39
		end
		v42 = bit32.band((v41 + 4294965396), 4294967295)
		v43 = (v0 + 20)
		mwrite("u32", v43, v42)
		lua_getfield(a0, 4294967295, _str_22)
		v44 = lua_type(a0, 4294967295)
		v45 = (v44 == 0)
		if v45 then
			v47 = 4294967295
		else
			v46 = lua_toboolean(a0, 4294967295)
			v47 = v46
		end
		lua_settop(a0, 4294967294)
		v48 = (v0 + 32)
		mwrite("u32", v48, v47)
		v49lo, v49hi = mktime(v0)
		llvm_lifetime_end_p0(v0)
		v50lo, v50hi = v49lo, v49hi
	end
	v51 = (v50lo == 4294967295 and v50hi == 4294967295)
	if v51 then
		lua_pushnil(a0)
	else
		v52 = ((v50hi - (v50hi >= 0x80000000 and 0x100000000 or 0)) * 0x100000000 + v50lo)
		lua_pushnumber(a0, v52)
	end
	return 1
end
_functab[385] = os_time
mwrite("u32", _mfunctab + 1536, 385)

-- i32 (ptr)
function os_tmpname(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: number
	_msp += (-_msp) % 16
	v0 = _msp
	_msp += 20
	llvm_lifetime_start_p0(v0)
	v1 = tmpnam(v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_30)
		v4 = v3
	else
		lua_pushstring(a0, v0)
		v4 = 1
	end
	llvm_lifetime_end_p0(v0)
	return v4
end
_functab[386] = os_tmpname
mwrite("u32", _mfunctab + 1540, 386)

mwrite("u8", _str + 0, 111)
mwrite("u8", _str + 1, 115)
mwrite("ptr", syslib + 0, _str_1)
mwrite("ptr", syslib + 8, 376)
mwrite("ptr", syslib + 16, _str_2)
mwrite("ptr", syslib + 24, 377)
mwrite("ptr", syslib + 32, _str_3)
mwrite("ptr", syslib + 40, 378)
mwrite("ptr", syslib + 48, _str_4)
mwrite("ptr", syslib + 56, 379)
mwrite("ptr", syslib + 64, _str_5)
mwrite("ptr", syslib + 72, 380)
mwrite("ptr", syslib + 80, _str_6)
mwrite("ptr", syslib + 88, 381)
mwrite("ptr", syslib + 96, _str_7)
mwrite("ptr", syslib + 104, 382)
mwrite("ptr", syslib + 112, _str_8)
mwrite("ptr", syslib + 120, 383)
mwrite("ptr", syslib + 128, _str_9)
mwrite("ptr", syslib + 136, 384)
mwrite("ptr", syslib + 144, _str_10)
mwrite("ptr", syslib + 152, 385)
mwrite("ptr", syslib + 160, _str_11)
mwrite("ptr", syslib + 168, 386)
mwrite("u8", _str_1 + 0, 99)
mwrite("u8", _str_1 + 1, 108)
mwrite("u8", _str_1 + 2, 111)
mwrite("u8", _str_1 + 3, 99)
mwrite("u8", _str_1 + 4, 107)
mwrite("u8", _str_2 + 0, 100)
mwrite("u8", _str_2 + 1, 97)
mwrite("u8", _str_2 + 2, 116)
mwrite("u8", _str_2 + 3, 101)
mwrite("u8", _str_3 + 0, 100)
mwrite("u8", _str_3 + 1, 105)
mwrite("u8", _str_3 + 2, 102)
mwrite("u8", _str_3 + 3, 102)
mwrite("u8", _str_3 + 4, 116)
mwrite("u8", _str_3 + 5, 105)
mwrite("u8", _str_3 + 6, 109)
mwrite("u8", _str_3 + 7, 101)
mwrite("u8", _str_4 + 0, 101)
mwrite("u8", _str_4 + 1, 120)
mwrite("u8", _str_4 + 2, 101)
mwrite("u8", _str_4 + 3, 99)
mwrite("u8", _str_4 + 4, 117)
mwrite("u8", _str_4 + 5, 116)
mwrite("u8", _str_4 + 6, 101)
mwrite("u8", _str_5 + 0, 101)
mwrite("u8", _str_5 + 1, 120)
mwrite("u8", _str_5 + 2, 105)
mwrite("u8", _str_5 + 3, 116)
mwrite("u8", _str_6 + 0, 103)
mwrite("u8", _str_6 + 1, 101)
mwrite("u8", _str_6 + 2, 116)
mwrite("u8", _str_6 + 3, 101)
mwrite("u8", _str_6 + 4, 110)
mwrite("u8", _str_6 + 5, 118)
mwrite("u8", _str_7 + 0, 114)
mwrite("u8", _str_7 + 1, 101)
mwrite("u8", _str_7 + 2, 109)
mwrite("u8", _str_7 + 3, 111)
mwrite("u8", _str_7 + 4, 118)
mwrite("u8", _str_7 + 5, 101)
mwrite("u8", _str_8 + 0, 114)
mwrite("u8", _str_8 + 1, 101)
mwrite("u8", _str_8 + 2, 110)
mwrite("u8", _str_8 + 3, 97)
mwrite("u8", _str_8 + 4, 109)
mwrite("u8", _str_8 + 5, 101)
mwrite("u8", _str_9 + 0, 115)
mwrite("u8", _str_9 + 1, 101)
mwrite("u8", _str_9 + 2, 116)
mwrite("u8", _str_9 + 3, 108)
mwrite("u8", _str_9 + 4, 111)
mwrite("u8", _str_9 + 5, 99)
mwrite("u8", _str_9 + 6, 97)
mwrite("u8", _str_9 + 7, 108)
mwrite("u8", _str_9 + 8, 101)
mwrite("u8", _str_10 + 0, 116)
mwrite("u8", _str_10 + 1, 105)
mwrite("u8", _str_10 + 2, 109)
mwrite("u8", _str_10 + 3, 101)
mwrite("u8", _str_11 + 0, 116)
mwrite("u8", _str_11 + 1, 109)
mwrite("u8", _str_11 + 2, 112)
mwrite("u8", _str_11 + 3, 110)
mwrite("u8", _str_11 + 4, 97)
mwrite("u8", _str_11 + 5, 109)
mwrite("u8", _str_11 + 6, 101)
mwrite("u8", _str_12 + 0, 37)
mwrite("u8", _str_12 + 1, 99)
mwrite("u8", _str_14 + 0, 115)
mwrite("u8", _str_14 + 1, 101)
mwrite("u8", _str_14 + 2, 99)
mwrite("u8", _str_15 + 0, 109)
mwrite("u8", _str_15 + 1, 105)
mwrite("u8", _str_15 + 2, 110)
mwrite("u8", _str_16 + 0, 104)
mwrite("u8", _str_16 + 1, 111)
mwrite("u8", _str_16 + 2, 117)
mwrite("u8", _str_16 + 3, 114)
mwrite("u8", _str_17 + 0, 100)
mwrite("u8", _str_17 + 1, 97)
mwrite("u8", _str_17 + 2, 121)
mwrite("u8", _str_18 + 0, 109)
mwrite("u8", _str_18 + 1, 111)
mwrite("u8", _str_18 + 2, 110)
mwrite("u8", _str_18 + 3, 116)
mwrite("u8", _str_18 + 4, 104)
mwrite("u8", _str_19 + 0, 121)
mwrite("u8", _str_19 + 1, 101)
mwrite("u8", _str_19 + 2, 97)
mwrite("u8", _str_19 + 3, 114)
mwrite("u8", _str_20 + 0, 119)
mwrite("u8", _str_20 + 1, 100)
mwrite("u8", _str_20 + 2, 97)
mwrite("u8", _str_20 + 3, 121)
mwrite("u8", _str_21 + 0, 121)
mwrite("u8", _str_21 + 1, 100)
mwrite("u8", _str_21 + 2, 97)
mwrite("u8", _str_21 + 3, 121)
mwrite("u8", _str_22 + 0, 105)
mwrite("u8", _str_22 + 1, 115)
mwrite("u8", _str_22 + 2, 100)
mwrite("u8", _str_22 + 3, 115)
mwrite("u8", _str_22 + 4, 116)
mwrite("u8", _str_23 + 0, 37)
mwrite("u8", _str_23 + 1, 115)
mwrite("u8", _str_23 + 2, 58)
mwrite("u8", _str_23 + 3, 32)
mwrite("u8", _str_23 + 4, 37)
mwrite("u8", _str_23 + 5, 115)
mwrite("u32", os_setlocale_cat + 0, 6)
mwrite("u32", os_setlocale_cat + 4, 3)
mwrite("u32", os_setlocale_cat + 12, 4)
mwrite("u32", os_setlocale_cat + 16, 1)
mwrite("u32", os_setlocale_cat + 20, 2)
mwrite("ptr", os_setlocale_catnames + 0, _str_24)
mwrite("ptr", os_setlocale_catnames + 8, _str_25)
mwrite("ptr", os_setlocale_catnames + 16, _str_26)
mwrite("ptr", os_setlocale_catnames + 24, _str_27)
mwrite("ptr", os_setlocale_catnames + 32, _str_28)
mwrite("ptr", os_setlocale_catnames + 40, _str_10)
mwrite("u8", _str_24 + 0, 97)
mwrite("u8", _str_24 + 1, 108)
mwrite("u8", _str_24 + 2, 108)
mwrite("u8", _str_25 + 0, 99)
mwrite("u8", _str_25 + 1, 111)
mwrite("u8", _str_25 + 2, 108)
mwrite("u8", _str_25 + 3, 108)
mwrite("u8", _str_25 + 4, 97)
mwrite("u8", _str_25 + 5, 116)
mwrite("u8", _str_25 + 6, 101)
mwrite("u8", _str_26 + 0, 99)
mwrite("u8", _str_26 + 1, 116)
mwrite("u8", _str_26 + 2, 121)
mwrite("u8", _str_26 + 3, 112)
mwrite("u8", _str_26 + 4, 101)
mwrite("u8", _str_27 + 0, 109)
mwrite("u8", _str_27 + 1, 111)
mwrite("u8", _str_27 + 2, 110)
mwrite("u8", _str_27 + 3, 101)
mwrite("u8", _str_27 + 4, 116)
mwrite("u8", _str_27 + 5, 97)
mwrite("u8", _str_27 + 6, 114)
mwrite("u8", _str_27 + 7, 121)
mwrite("u8", _str_28 + 0, 110)
mwrite("u8", _str_28 + 1, 117)
mwrite("u8", _str_28 + 2, 109)
mwrite("u8", _str_28 + 3, 101)
mwrite("u8", _str_28 + 4, 114)
mwrite("u8", _str_28 + 5, 105)
mwrite("u8", _str_28 + 6, 99)
mwrite("u8", _str_29 + 0, 102)
mwrite("u8", _str_29 + 1, 105)
mwrite("u8", _str_29 + 2, 101)
mwrite("u8", _str_29 + 3, 108)
mwrite("u8", _str_29 + 4, 100)
mwrite("u8", _str_29 + 5, 32)
mwrite("u8", _str_29 + 6, 39)
mwrite("u8", _str_29 + 7, 37)
mwrite("u8", _str_29 + 8, 115)
mwrite("u8", _str_29 + 9, 39)
mwrite("u8", _str_29 + 10, 32)
mwrite("u8", _str_29 + 11, 109)
mwrite("u8", _str_29 + 12, 105)
mwrite("u8", _str_29 + 13, 115)
mwrite("u8", _str_29 + 14, 115)
mwrite("u8", _str_29 + 15, 105)
mwrite("u8", _str_29 + 16, 110)
mwrite("u8", _str_29 + 17, 103)
mwrite("u8", _str_29 + 18, 32)
mwrite("u8", _str_29 + 19, 105)
mwrite("u8", _str_29 + 20, 110)
mwrite("u8", _str_29 + 21, 32)
mwrite("u8", _str_29 + 22, 100)
mwrite("u8", _str_29 + 23, 97)
mwrite("u8", _str_29 + 24, 116)
mwrite("u8", _str_29 + 25, 101)
mwrite("u8", _str_29 + 26, 32)
mwrite("u8", _str_29 + 27, 116)
mwrite("u8", _str_29 + 28, 97)
mwrite("u8", _str_29 + 29, 98)
mwrite("u8", _str_29 + 30, 108)
mwrite("u8", _str_29 + 31, 101)
mwrite("u8", _str_30 + 0, 117)
mwrite("u8", _str_30 + 1, 110)
mwrite("u8", _str_30 + 2, 97)
mwrite("u8", _str_30 + 3, 98)
mwrite("u8", _str_30 + 4, 108)
mwrite("u8", _str_30 + 5, 101)
mwrite("u8", _str_30 + 6, 32)
mwrite("u8", _str_30 + 7, 116)
mwrite("u8", _str_30 + 8, 111)
mwrite("u8", _str_30 + 9, 32)
mwrite("u8", _str_30 + 10, 103)
mwrite("u8", _str_30 + 11, 101)
mwrite("u8", _str_30 + 12, 110)
mwrite("u8", _str_30 + 13, 101)
mwrite("u8", _str_30 + 14, 114)
mwrite("u8", _str_30 + 15, 97)
mwrite("u8", _str_30 + 16, 116)
mwrite("u8", _str_30 + 17, 101)
mwrite("u8", _str_30 + 18, 32)
mwrite("u8", _str_30 + 19, 97)
mwrite("u8", _str_30 + 20, 32)
mwrite("u8", _str_30 + 21, 117)
mwrite("u8", _str_30 + 22, 110)
mwrite("u8", _str_30 + 23, 105)
mwrite("u8", _str_30 + 24, 113)
mwrite("u8", _str_30 + 25, 117)
mwrite("u8", _str_30 + 26, 101)
mwrite("u8", _str_30 + 27, 32)
mwrite("u8", _str_30 + 28, 102)
mwrite("u8", _str_30 + 29, 105)
mwrite("u8", _str_30 + 30, 108)
mwrite("u8", _str_30 + 31, 101)
mwrite("u8", _str_30 + 32, 110)
mwrite("u8", _str_30 + 33, 97)
mwrite("u8", _str_30 + 34, 109)
mwrite("u8", _str_30 + 35, 101)
