--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 2218
local dblib = _mglobals + 2224
local _str_1 = _mglobals + 2464
local _str_2 = _mglobals + 2472
local _str_3 = _mglobals + 2480
local _str_4 = _mglobals + 2488
local _str_5 = _mglobals + 2497
local _str_6 = _mglobals + 2509
local _str_7 = _mglobals + 2522
local _str_8 = _mglobals + 2533
local _str_9 = _mglobals + 2541
local _str_10 = _mglobals + 2549
local _str_11 = _mglobals + 2558
local _str_12 = _mglobals + 2571
local _str_13 = _mglobals + 2582
local _str_14 = _mglobals + 2592
local _str_16 = _mglobals + 2604
local _str_17 = _mglobals + 2621
local _str_18 = _mglobals + 2623
local hookf_hooknames = _mglobals + 2640
local _str_19 = _mglobals + 2680
local _str_20 = _mglobals + 2685
local _str_21 = _mglobals + 2692
local _str_22 = _mglobals + 2697
local _str_23 = _mglobals + 2703
local KEY_HOOK = _mglobals + 2715
local _str_24 = _mglobals + 2716
local _str_25 = _mglobals + 2722
local _str_26 = _mglobals + 2726
local _str_27 = _mglobals + 2753
local _str_28 = _mglobals + 2768
local _str_29 = _mglobals + 2775
local _str_30 = _mglobals + 2785
local _str_31 = _mglobals + 2797
local _str_32 = _mglobals + 2813
local _str_33 = _mglobals + 2818
local _str_34 = _mglobals + 2830
local _str_35 = _mglobals + 2835
local _str_36 = _mglobals + 2840
local _str_37 = _mglobals + 2849
local _str_38 = _mglobals + 2861
local _str_39 = _mglobals + 2866
local _str_40 = _mglobals + 2885
local _str_41 = _mglobals + 2937
local _str_42 = _mglobals + 2959
local _str_43 = _mglobals + 2960
local _str_44 = _mglobals + 2977
local _str_45 = _mglobals + 2983
local _str_46 = _mglobals + 2986
local _str_47 = _mglobals + 2990
local _str_48 = _mglobals + 2994
local _str_49 = _mglobals + 2998
local _str_50 = _mglobals + 3016
local _str_51 = _mglobals + 3031
local _str_52 = _mglobals + 3034

-- i32 (ptr)
function luaopen_debug(a0: ptr): number
	luaL_register(a0, _str, dblib)
	return 1
end
_functab[247] = luaopen_debug
mwrite("u32", _mfunctab + 740, 247)

-- i32 (ptr)
function db_debug(a0: ptr): number
	local v0: ptr, v1: ptr, v2lo: number, v2hi: number, v3: ptr, v4: ptr, v5: boolean, v6: number, v7: number, v8: ptr, v9: number, v10: number, v11: number, v12: number, v13: boolean, v14: number, v15: boolean, v16lo: number, v16hi: number, v17: number, v18: boolean, v19: number, v20: boolean, v21: ptr, v22: ptr, v23: number, v24: ptr, v25: number, v26: ptr, v27lo: number, v27hi: number, v28: ptr, v29: ptr, v30: boolean
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 16
			v0 = _msp
			_msp += 250
			llvm_lifetime_start_p0(v0)
			v1 = mread("ptr", stderr)
			v2lo, v2hi = fwrite(_str_14, 11, 0, 1, 0, v1)
			v3 = mread("ptr", stdin)
			v4 = fgets(v0, 250, v3)
			v5 = (v4 == 0)
			if v5 then
				_dispatchPc = 6
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v6 = mread("u32", v0)
			v7 = bit32.bxor(v6, 1953394531)
			v8 = (v0 + 4)
			v9 = mread("u16", v8)
			v10 = v9
			v11 = bit32.bxor(v10, 10)
			v12 = bit32.bor(v7, v11)
			v13 = (v12 ~= 0)
			v14 = (v13 and 1 or 0)
			v15 = (v14 == 0)
			if v15 then
				_dispatchPc = 6
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v16lo, v16hi = strlen(v0)
			v17 = luaL_loadbuffer(a0, v0, v16lo, v16hi, _str_16)
			v18 = (v17 == 0)
			if v18 then
				_dispatchPc = 3
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 3 then
			v19 = lua_pcall(a0, 0, 0, 0)
			v20 = (v19 == 0)
			if v20 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v21 = lua_tolstring(a0, 4294967295, 0)
			v22 = mread("ptr", stderr)
			v23 = fputs(v21, v22)
			v24 = mread("ptr", stderr)
			v25 = fputc(10, v24)
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			lua_settop(a0, 0)
			llvm_lifetime_end_p0(v0)
			llvm_lifetime_start_p0(v0)
			v26 = mread("ptr", stderr)
			v27lo, v27hi = fwrite(_str_14, 11, 0, 1, 0, v26)
			v28 = mread("ptr", stdin)
			v29 = fgets(v0, 250, v28)
			v30 = (v29 == 0)
			if v30 then
				_dispatchPc = 6
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 6 then
			llvm_lifetime_end_p0(v0)
			return 0
		end
	end
end
_functab[248] = db_debug
mwrite("u32", _mfunctab + 744, 248)

-- i32 (ptr)
function db_getfenv(a0: ptr): number
	luaL_checkany(a0, 1)
	lua_getfenv(a0, 1)
	return 1
end
_functab[249] = db_getfenv
mwrite("u32", _mfunctab + 748, 249)

-- i32 (ptr)
function db_gethook(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: ptr, v5: number, v6: ptr, v7: boolean, v8: boolean, v9: boolean, v10: number, v11: boolean, v12: number, v13: number, v14: boolean, v15: number, v16lo: number, v16hi: number, v17: ptr, v18: number, v19: number, v20: boolean, v21: number, v22lo: number, v22hi: number, v23: ptr, v24: number, v25lo: number, v25hi: number, v26: ptr, v27: number, v28lo: number, v28hi: number
	_msp += (-_msp) % 1
	v0 = _msp
	_msp += 5
	v1 = lua_type(a0, 1)
	v2 = (v1 == 8)
	if v2 then
		v3 = lua_tothread(a0, 1)
		v4 = v3
	else
		v4 = a0
	end
	llvm_lifetime_start_p0(v0)
	v5 = lua_gethookmask(v4)
	v6 = lua_gethook(v4)
	v7 = (v6 ~= 0)
	v8 = (v6 ~= 265)
	v9 = (v7 and v8)
	if v9 then
		lua_pushlstring(a0, _str_18, 13, 0)
	else
		gethooktable(a0)
		lua_pushlightuserdata(a0, v4)
		lua_rawget(a0, 4294967294)
		lua_remove(a0, 4294967294)
	end
	v10 = bit32.band(v5, 1)
	v11 = (v10 == 0)
	if v11 then
		v12 = 0
	else
		mwrite("u8", v0, 99)
		v12 = 1
	end
	v13 = bit32.band(v5, 2)
	v14 = (v13 == 0)
	if v14 then
		v18 = v12
	else
		v15 = bit32.band((v12 + 1), 4294967295)
		v16lo, v16hi = v12, 0
		v17 = (v0 + (bit32.bxor(v16lo, 2147483648) - 2147483648))
		mwrite("u8", v17, 114)
		v18 = v15
	end
	v19 = bit32.band(v5, 4)
	v20 = (v19 == 0)
	if v20 then
		v24 = v18
	else
		v21 = bit32.band((v18 + 1), 4294967295)
		v22lo, v22hi = v18, 0
		v23 = (v0 + (bit32.bxor(v22lo, 2147483648) - 2147483648))
		mwrite("u8", v23, 108)
		v24 = v21
	end
	v25lo, v25hi = v24, 0
	v26 = (v0 + (bit32.bxor(v25lo, 2147483648) - 2147483648))
	mwrite("u8", v26, 0)
	lua_pushstring(a0, v0)
	v27 = lua_gethookcount(v4)
	v28lo, v28hi = v27, bit32.arshift(v27, 31)
	lua_pushinteger(a0, v28lo, v28hi)
	llvm_lifetime_end_p0(v0)
	return 3
end
_functab[250] = db_gethook
mwrite("u32", _mfunctab + 752, 250)

-- i32 (ptr)
function db_getinfo(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: number, v5: ptr, v6: number, v7: ptr, v8: number, v9: number, v10: boolean, v11lo: number, v11hi: number, v12: number, v13: number, v14: boolean, v15: number, v16: boolean, v17: ptr, v18: ptr, v19: number, v20: ptr, v21: number, v22: boolean, v23: number, v24: ptr, v25: boolean, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: number, v31lo: number, v31hi: number, v32: ptr, v33: number, v34lo: number, v34hi: number, v35: ptr, v36: ptr, v37: ptr, v38: boolean, v39: ptr, v40: number, v41lo: number, v41hi: number, v42: ptr, v43: boolean, v44: ptr, v45: number, v46lo: number, v46hi: number, v47: ptr, v48: boolean, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54: boolean, v55: boolean, v56: ptr, v57: boolean, v58: boolean, v59: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 120
			llvm_lifetime_start_p0(v0)
			v1 = lua_type(a0, 1)
			v2 = (v1 == 8)
			if v2 then
				_dispatchPc = 1
			else
				v4, v5 = 0, a0
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			v3 = lua_tothread(a0, 1)
			v4, v5 = 1, v3
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v6 = bit32.bor(v4, 2)
			v7 = luaL_optlstring(a0, v6, _str_24, 0)
			v8 = bit32.band((v4 + 1), 4294967295)
			v9 = lua_isnumber(a0, v8)
			v10 = (v9 == 0)
			if v10 then
				_dispatchPc = 5
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v11lo, v11hi = lua_tointeger(a0, v8)
			v12 = bit32.band(v11lo, 4294967295)
			v13 = lua_getstack(v5, v12, v0)
			v14 = (v13 == 0)
			if v14 then
				_dispatchPc = 4
			else
				v20 = v7
				_dispatchPc = 8
			end
		elseif _dispatchPc == 4 then
			lua_pushnil(a0)
			v59 = 1
			_dispatchPc = 28
		elseif _dispatchPc == 5 then
			v15 = lua_type(a0, v8)
			v16 = (v15 == 6)
			if v16 then
				_dispatchPc = 7
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v19 = luaL_argerror(a0, v8, _str_26)
			v59 = v19
			_dispatchPc = 28
		elseif _dispatchPc == 7 then
			v17 = lua_pushfstring(a0, _str_25, v7)
			v18 = lua_tolstring(a0, 4294967295, 0)
			lua_pushvalue(a0, v8)
			lua_xmove(a0, v5, 1)
			v20 = v18
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			v21 = lua_getinfo(v5, v20, v0)
			v22 = (v21 == 0)
			if v22 then
				_dispatchPc = 27
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			lua_createtable(a0, 0, 2)
			v24 = strchr(v20, 83)
			v25 = (v24 == 0)
			if v25 then
				_dispatchPc = 11
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v26 = (v0 + 32)
			v27 = mread("ptr", v26)
			lua_pushstring(a0, v27)
			lua_setfield(a0, 4294967294, _str_28)
			v28 = (v0 + 56)
			lua_pushstring(a0, v28)
			lua_setfield(a0, 4294967294, _str_29)
			v29 = (v0 + 48)
			v30 = mread("u32", v29)
			v31lo, v31hi = v30, bit32.arshift(v30, 31)
			lua_pushinteger(a0, v31lo, v31hi)
			lua_setfield(a0, 4294967294, _str_30)
			v32 = (v0 + 52)
			v33 = mread("u32", v32)
			v34lo, v34hi = v33, bit32.arshift(v33, 31)
			lua_pushinteger(a0, v34lo, v34hi)
			lua_setfield(a0, 4294967294, _str_31)
			v35 = (v0 + 24)
			v36 = mread("ptr", v35)
			lua_pushstring(a0, v36)
			lua_setfield(a0, 4294967294, _str_32)
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v37 = strchr(v20, 108)
			v38 = (v37 == 0)
			if v38 then
				_dispatchPc = 13
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			v39 = (v0 + 40)
			v40 = mread("u32", v39)
			v41lo, v41hi = v40, bit32.arshift(v40, 31)
			lua_pushinteger(a0, v41lo, v41hi)
			lua_setfield(a0, 4294967294, _str_33)
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			v42 = strchr(v20, 117)
			v43 = (v42 == 0)
			if v43 then
				_dispatchPc = 15
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			v44 = (v0 + 44)
			v45 = mread("u32", v44)
			v46lo, v46hi = v45, bit32.arshift(v45, 31)
			lua_pushinteger(a0, v46lo, v46hi)
			lua_setfield(a0, 4294967294, _str_34)
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v47 = strchr(v20, 110)
			v48 = (v47 == 0)
			if v48 then
				_dispatchPc = 17
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v49 = (v0 + 8)
			v50 = mread("ptr", v49)
			lua_pushstring(a0, v50)
			lua_setfield(a0, 4294967294, _str_35)
			v51 = (v0 + 16)
			v52 = mread("ptr", v51)
			lua_pushstring(a0, v52)
			lua_setfield(a0, 4294967294, _str_36)
			_dispatchPc = 17
		elseif _dispatchPc == 17 then
			v53 = strchr(v20, 76)
			v54 = (v53 == 0)
			if v54 then
				_dispatchPc = 22
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			v55 = (a0 == v5)
			if v55 then
				_dispatchPc = 20
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 19 then
			lua_xmove(v5, a0, 1)
			_dispatchPc = 21
		elseif _dispatchPc == 20 then
			lua_pushvalue(a0, 4294967294)
			lua_remove(a0, 4294967293)
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			lua_setfield(a0, 4294967294, _str_37)
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			v56 = strchr(v20, 102)
			v57 = (v56 == 0)
			if v57 then
				v59 = 1
				_dispatchPc = 28
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			v58 = (a0 == v5)
			if v58 then
				_dispatchPc = 25
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			lua_xmove(v5, a0, 1)
			_dispatchPc = 26
		elseif _dispatchPc == 25 then
			lua_pushvalue(a0, 4294967294)
			lua_remove(a0, 4294967293)
			_dispatchPc = 26
		elseif _dispatchPc == 26 then
			lua_setfield(a0, 4294967294, _str_38)
			v59 = 1
			_dispatchPc = 28
		elseif _dispatchPc == 27 then
			v23 = luaL_argerror(a0, v6, _str_27)
			v59 = v23
			_dispatchPc = 28
		elseif _dispatchPc == 28 then
			llvm_lifetime_end_p0(v0)
			return v59
		end
	end
end
_functab[251] = db_getinfo
mwrite("u32", _mfunctab + 756, 251)

-- i32 (ptr)
function db_getlocal(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: number, v5: ptr, v6: number, v7lo: number, v7hi: number, v8: number, v9: number, v10: boolean, v11: number, v12: number, v13lo: number, v13hi: number, v14: number, v15: ptr, v16: boolean, v17: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 120
	v1 = lua_type(a0, 1)
	v2 = (v1 == 8)
	if v2 then
		v3 = lua_tothread(a0, 1)
		v4, v5 = 1, v3
	else
		v4, v5 = 0, a0
	end
	llvm_lifetime_start_p0(v0)
	v6 = bit32.band((v4 + 1), 4294967295)
	v7lo, v7hi = luaL_checkinteger(a0, v6)
	v8 = bit32.band(v7lo, 4294967295)
	v9 = lua_getstack(v5, v8, v0)
	v10 = (v9 == 0)
	if v10 then
		v11 = luaL_argerror(a0, v6, _str_39)
		v17 = v11
	else
		v12 = bit32.bor(v4, 2)
		v13lo, v13hi = luaL_checkinteger(a0, v12)
		v14 = bit32.band(v13lo, 4294967295)
		v15 = lua_getlocal(v5, v0, v14)
		v16 = (v15 == 0)
		if v16 then
			lua_pushnil(a0)
			v17 = 1
		else
			lua_xmove(v5, a0, 1)
			lua_pushstring(a0, v15)
			lua_pushvalue(a0, 4294967294)
			v17 = 2
		end
	end
	llvm_lifetime_end_p0(v0)
	return v17
end
_functab[252] = db_getlocal
mwrite("u32", _mfunctab + 760, 252)

-- i32 (ptr)
function db_getregistry(a0: ptr): number
	lua_pushvalue(a0, 4294957296)
	return 1
end
_functab[253] = db_getregistry
mwrite("u32", _mfunctab + 764, 253)

-- i32 (ptr)
function db_getmetatable(a0: ptr): number
	local v0: number, v1: boolean
	luaL_checkany(a0, 1)
	v0 = lua_getmetatable(a0, 1)
	v1 = (v0 == 0)
	if v1 then
		lua_pushnil(a0)
	end
	return 1
end
_functab[254] = db_getmetatable
mwrite("u32", _mfunctab + 768, 254)

-- i32 (ptr)
function db_getupvalue(a0: ptr): number
	local v0: number
	v0 = auxupvalue(a0, 1)
	return v0
end
_functab[255] = db_getupvalue
mwrite("u32", _mfunctab + 772, 255)

-- i32 (ptr)
function db_setfenv(a0: ptr): number
	local v0: number, v1: boolean, v2: number
	luaL_checktype(a0, 2, 5)
	lua_settop(a0, 2)
	v0 = lua_setfenv(a0, 1)
	v1 = (v0 == 0)
	if v1 then
		v2 = luaL_error(a0, _str_40)
	end
	return 1
end
_functab[256] = db_setfenv
mwrite("u32", _mfunctab + 776, 256)

-- i32 (ptr)
function db_sethook(a0: ptr): number
	local v0: number, v1: boolean, v2: ptr, v3: number, v4: ptr, v5: number, v6: number, v7: boolean, v8: number, v9: ptr, v10: number, v11lo: number, v11hi: number, v12: number, v13: ptr, v14: boolean, v15: number, v16: ptr, v17: boolean, v18: number, v19: number, v20: ptr, v21: boolean, v22: number, v23: number, v24: boolean, v25: number, v26: number, v27: ptr, v28: number, v29: number, v30: number
	v0 = lua_type(a0, 1)
	v1 = (v0 == 8)
	if v1 then
		v2 = lua_tothread(a0, 1)
		v3, v4 = 1, v2
	else
		v3, v4 = 0, a0
	end
	v5 = bit32.band((v3 + 1), 4294967295)
	v6 = lua_type(a0, v5)
	v7 = ((bit32.bxor(v6, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
	if v7 then
		lua_settop(a0, v5)
		v27, v28, v29 = 0, 0, 0
	else
		v8 = bit32.bor(v3, 2)
		v9 = luaL_checklstring(a0, v8, 0)
		luaL_checktype(a0, v5, 6)
		v10 = bit32.band((v3 + 3), 4294967295)
		v11lo, v11hi = luaL_optinteger(a0, v10, 0, 0)
		v12 = bit32.band(v11lo, 4294967295)
		v13 = strchr(v9, 99)
		v14 = (v13 ~= 0)
		v15 = (v14 and 1 or 0)
		v16 = strchr(v9, 114)
		v17 = (v16 == 0)
		v18 = bit32.bor(v15, 2)
		v19 = (if v17 then v15 else v18)
		v20 = strchr(v9, 108)
		v21 = (v20 == 0)
		v22 = bit32.bor(v19, 4)
		v23 = (if v21 then v19 else v22)
		v24 = ((bit32.bxor(v12, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
		v25 = bit32.bor(v23, 8)
		v26 = (if v24 then v25 else v23)
		v27, v28, v29 = 265, v12, v26
	end
	gethooktable(a0)
	lua_pushlightuserdata(a0, v4)
	lua_pushvalue(a0, v5)
	lua_rawset(a0, 4294967293)
	lua_settop(a0, 4294967294)
	v30 = lua_sethook(v4, v27, v29, v28)
	return 0
end
_functab[257] = db_sethook
mwrite("u32", _mfunctab + 780, 257)

-- i32 (ptr)
function db_setlocal(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: number, v5: ptr, v6: number, v7lo: number, v7hi: number, v8: number, v9: number, v10: boolean, v11: number, v12: number, v13: number, v14lo: number, v14hi: number, v15: number, v16: ptr, v17: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 120
	v1 = lua_type(a0, 1)
	v2 = (v1 == 8)
	if v2 then
		v3 = lua_tothread(a0, 1)
		v4, v5 = 1, v3
	else
		v4, v5 = 0, a0
	end
	llvm_lifetime_start_p0(v0)
	v6 = bit32.band((v4 + 1), 4294967295)
	v7lo, v7hi = luaL_checkinteger(a0, v6)
	v8 = bit32.band(v7lo, 4294967295)
	v9 = lua_getstack(v5, v8, v0)
	v10 = (v9 == 0)
	if v10 then
		v11 = luaL_argerror(a0, v6, _str_39)
		v17 = v11
	else
		v12 = bit32.band((v4 + 3), 4294967295)
		luaL_checkany(a0, v12)
		lua_settop(a0, v12)
		lua_xmove(a0, v5, 1)
		v13 = bit32.bor(v4, 2)
		v14lo, v14hi = luaL_checkinteger(a0, v13)
		v15 = bit32.band(v14lo, 4294967295)
		v16 = lua_setlocal(v5, v0, v15)
		lua_pushstring(a0, v16)
		v17 = 1
	end
	llvm_lifetime_end_p0(v0)
	return v17
end
_functab[258] = db_setlocal
mwrite("u32", _mfunctab + 784, 258)

-- i32 (ptr)
function db_setmetatable(a0: ptr): number
	local v0: number, v1: number, v2: number
	v0 = lua_type(a0, 2)
	if v0 == 5 or v0 == 0 then
	else
		v1 = luaL_argerror(a0, 2, _str_41)
	end
	lua_settop(a0, 2)
	v2 = lua_setmetatable(a0, 1)
	lua_pushboolean(a0, v2)
	return 1
end
_functab[259] = db_setmetatable
mwrite("u32", _mfunctab + 788, 259)

-- i32 (ptr)
function db_setupvalue(a0: ptr): number
	local v0: number
	luaL_checkany(a0, 3)
	v0 = auxupvalue(a0, 0)
	return v0
end
_functab[260] = db_setupvalue
mwrite("u32", _mfunctab + 792, 260)

-- i32 (ptr)
function db_errorfb(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: number, v5: ptr, v6: number, v7: number, v8: boolean, v9lo: number, v9hi: number, v10: number, v11: boolean, v12: number, v13: number, v14: number, v15: boolean, v16: number, v17: number, v18: boolean, v19: number, v20: boolean, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: boolean, v28: number, v29: number, v30: number, v31: boolean, v32: boolean, v33: number, v34: number, v35: boolean, v36: number, v37: number, v38: number, v39: boolean, v40: number, v41: number, v42: number, v43: boolean, v44: number, v45: ptr, v46: number, v47: boolean, v48: ptr, v49: ptr, v50: number, v51: boolean, v52: ptr, v53: ptr, v54: ptr, v55: number, v56: ptr, v57: number, v58: ptr, v59: number, v60: number, v61: number, v62: boolean, v63: number, v64: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 120
			v1 = lua_type(a0, 1)
			v2 = (v1 == 8)
			if v2 then
				_dispatchPc = 1
			else
				v4, v5 = 0, a0
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			v3 = lua_tothread(a0, 1)
			v4, v5 = 1, v3
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			llvm_lifetime_start_p0(v0)
			v6 = bit32.bor(v4, 2)
			v7 = lua_isnumber(a0, v6)
			v8 = (v7 == 0)
			if v8 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v9lo, v9hi = lua_tointeger(a0, v6)
			v10 = bit32.band(v9lo, 4294967295)
			lua_settop(a0, 4294967294)
			v13 = v10
			_dispatchPc = 5
		elseif _dispatchPc == 4 then
			v11 = (a0 == v5)
			v12 = (v11 and 1 or 0)
			v13 = v12
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v14 = lua_gettop(a0)
			v15 = (v14 == v4)
			if v15 then
				_dispatchPc = 8
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v16 = bit32.band((v4 + 1), 4294967295)
			v17 = lua_isstring(a0, v16)
			v18 = (v17 == 0)
			if v18 then
				_dispatchPc = 27
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			lua_pushlstring(a0, _str_17, 1, 0)
			_dispatchPc = 9
		elseif _dispatchPc == 8 then
			lua_pushlstring(a0, _str_42, 0, 0)
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			lua_pushlstring(a0, _str_43, 16, 0)
			v19 = lua_getstack(v5, v13, v0)
			v20 = (v19 == 0)
			if v20 then
				_dispatchPc = 26
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v21 = (v0 + 56)
			v22 = (v0 + 40)
			v23 = (v0 + 16)
			v24 = (v0 + 8)
			v25 = (v0 + 24)
			v26 = (v0 + 48)
			v27, v28 = true, v13
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v29 = v28
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v30 = bit32.band((v29 + 1), 4294967295)
			v31 = ((bit32.bxor(v29, 2147483648) - 2147483648) > (bit32.bxor(11, 2147483648) - 2147483648))
			v32 = (v31 and v27)
			if v32 then
				_dispatchPc = 22
			else
				_dispatchPc = 13
			end
		elseif _dispatchPc == 13 then
			lua_pushlstring(a0, _str_45, 2, 0)
			v44 = lua_getinfo(v5, _str_46, v0)
			v45 = lua_pushfstring(a0, _str_47, v21)
			v46 = mread("u32", v22)
			v47 = ((bit32.bxor(v46, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v47 then
				_dispatchPc = 14
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 14 then
			v48 = lua_pushfstring(a0, _str_48, v46)
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v49 = mread("ptr", v23)
			v50 = mread("u8", v49)
			v51 = (v50 == 0)
			if v51 then
				_dispatchPc = 17
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v52 = mread("ptr", v24)
			v53 = lua_pushfstring(a0, _str_49, v52)
			_dispatchPc = 21
		elseif _dispatchPc == 17 then
			v54 = mread("ptr", v25)
			v55 = mread("u8", v54)
			if v55 == 109 then
				_dispatchPc = 19
			elseif v55 == 67 or v55 == 116 then
				_dispatchPc = 18
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 18 then
			lua_pushlstring(a0, _str_51, 2, 0)
			_dispatchPc = 21
		elseif _dispatchPc == 19 then
			v56 = lua_pushfstring(a0, _str_50)
			_dispatchPc = 21
		elseif _dispatchPc == 20 then
			v57 = mread("u32", v26)
			v58 = lua_pushfstring(a0, _str_52, v21, v57)
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			v59 = lua_gettop(a0)
			v60 = bit32.band((v59 - v4), 4294967295)
			lua_concat(a0, v60)
			v61 = lua_getstack(v5, v30, v0)
			v62 = (v61 == 0)
			if v62 then
				_dispatchPc = 26
			else
				v29 = v30
				_dispatchPc = 12
			end
		elseif _dispatchPc == 22 then
			v33 = bit32.band((v29 + 11), 4294967295)
			v34 = lua_getstack(v5, v33, v0)
			v35 = (v34 == 0)
			if v35 then
				v41 = v29
				_dispatchPc = 25
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			lua_pushlstring(a0, _str_44, 5, 0)
			v36 = v30
			_dispatchPc = 24
		elseif _dispatchPc == 24 then
			v37 = bit32.band((v36 + 10), 4294967295)
			v38 = lua_getstack(v5, v37, v0)
			v39 = (v38 == 0)
			v40 = bit32.band((v36 + 1), 4294967295)
			if v39 then
				v41 = v36
				_dispatchPc = 25
			else
				v36 = v40
				_dispatchPc = 24
			end
		elseif _dispatchPc == 25 then
			v42 = lua_getstack(v5, v41, v0)
			v43 = (v42 == 0)
			if v43 then
				_dispatchPc = 26
			else
				v27, v28 = false, v41
				_dispatchPc = 11
			end
		elseif _dispatchPc == 26 then
			v63 = lua_gettop(a0)
			v64 = bit32.band((v63 - v4), 4294967295)
			lua_concat(a0, v64)
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			llvm_lifetime_end_p0(v0)
			return 1
		end
	end
end
_functab[261] = db_errorfb
mwrite("u32", _mfunctab + 796, 261)

-- void (ptr, ptr)
function hookf(a0: ptr, a1: ptr): unknown
	local v0: number, v1: boolean, v2: number, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: number, v8: boolean, v9lo: number, v9hi: number
	lua_pushlightuserdata(a0, KEY_HOOK)
	lua_rawget(a0, 4294957296)
	lua_pushlightuserdata(a0, a0)
	lua_rawget(a0, 4294967294)
	v0 = lua_type(a0, 4294967295)
	v1 = (v0 == 6)
	if v1 then
		v2 = mread("u32", a1)
		v3lo, v3hi = v2, bit32.arshift(v2, 31)
		v4 = (hookf_hooknames + (bit32.bxor(v3lo, 2147483648) - 2147483648) * 8)
		v5 = mread("ptr", v4)
		lua_pushstring(a0, v5)
		v6 = (a1 + 40)
		v7 = mread("u32", v6)
		v8 = ((bit32.bxor(v7, 2147483648) - 2147483648) > (bit32.bxor(4294967295, 2147483648) - 2147483648))
		if v8 then
			v9lo, v9hi = v7, 0
			lua_pushinteger(a0, v9lo, v9hi)
		else
			lua_pushnil(a0)
		end
		lua_call(a0, 2, 0)
	end
	return
end
_functab[265] = hookf
mwrite("u32", _mfunctab + 800, 265)

-- void (ptr)
function gethooktable(a0: ptr): unknown
	local v0: number, v1: boolean
	lua_pushlightuserdata(a0, KEY_HOOK)
	lua_rawget(a0, 4294957296)
	v0 = lua_type(a0, 4294967295)
	v1 = (v0 == 5)
	if v1 then
	else
		lua_settop(a0, 4294967294)
		lua_createtable(a0, 0, 1)
		lua_pushlightuserdata(a0, KEY_HOOK)
		lua_pushvalue(a0, 4294967294)
		lua_rawset(a0, 4294957296)
	end
	return
end
_functab[266] = gethooktable
mwrite("u32", _mfunctab + 804, 266)

-- i32 (ptr, i32)
function auxupvalue(a0: ptr, a1: number): number
	local v0lo: number, v0hi: number, v1: number, v2: number, v3: boolean, v4: boolean, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: number, v10: number, v11: number
	v0lo, v0hi = luaL_checkinteger(a0, 2)
	v1 = bit32.band(v0lo, 4294967295)
	luaL_checktype(a0, 1, 6)
	v2 = lua_iscfunction(a0, 1)
	v3 = (v2 == 0)
	if v3 then
		v4 = (a1 == 0)
		if v4 then
			v6 = lua_setupvalue(a0, 1, v1)
			v7 = v6
		else
			v5 = lua_getupvalue(a0, 1, v1)
			v7 = v5
		end
		v8 = (v7 == 0)
		if v8 then
			v11 = 0
		else
			lua_pushstring(a0, v7)
			v9 = bit32.band((a1 + 1), 4294967295)
			v10 = bit32.bxor(a1, 4294967295)
			lua_insert(a0, v10)
			v11 = v9
		end
	else
		v11 = 0
	end
	return v11
end
_functab[269] = auxupvalue
mwrite("u32", _mfunctab + 808, 269)

mwrite("u8", _str + 0, 100)
mwrite("u8", _str + 1, 101)
mwrite("u8", _str + 2, 98)
mwrite("u8", _str + 3, 117)
mwrite("u8", _str + 4, 103)
mwrite("ptr", dblib + 0, _str)
mwrite("ptr", dblib + 8, 248)
mwrite("ptr", dblib + 16, _str_1)
mwrite("ptr", dblib + 24, 249)
mwrite("ptr", dblib + 32, _str_2)
mwrite("ptr", dblib + 40, 250)
mwrite("ptr", dblib + 48, _str_3)
mwrite("ptr", dblib + 56, 251)
mwrite("ptr", dblib + 64, _str_4)
mwrite("ptr", dblib + 72, 252)
mwrite("ptr", dblib + 80, _str_5)
mwrite("ptr", dblib + 88, 253)
mwrite("ptr", dblib + 96, _str_6)
mwrite("ptr", dblib + 104, 254)
mwrite("ptr", dblib + 112, _str_7)
mwrite("ptr", dblib + 120, 255)
mwrite("ptr", dblib + 128, _str_8)
mwrite("ptr", dblib + 136, 256)
mwrite("ptr", dblib + 144, _str_9)
mwrite("ptr", dblib + 152, 257)
mwrite("ptr", dblib + 160, _str_10)
mwrite("ptr", dblib + 168, 258)
mwrite("ptr", dblib + 176, _str_11)
mwrite("ptr", dblib + 184, 259)
mwrite("ptr", dblib + 192, _str_12)
mwrite("ptr", dblib + 200, 260)
mwrite("ptr", dblib + 208, _str_13)
mwrite("ptr", dblib + 216, 261)
mwrite("u8", _str_1 + 0, 103)
mwrite("u8", _str_1 + 1, 101)
mwrite("u8", _str_1 + 2, 116)
mwrite("u8", _str_1 + 3, 102)
mwrite("u8", _str_1 + 4, 101)
mwrite("u8", _str_1 + 5, 110)
mwrite("u8", _str_1 + 6, 118)
mwrite("u8", _str_2 + 0, 103)
mwrite("u8", _str_2 + 1, 101)
mwrite("u8", _str_2 + 2, 116)
mwrite("u8", _str_2 + 3, 104)
mwrite("u8", _str_2 + 4, 111)
mwrite("u8", _str_2 + 5, 111)
mwrite("u8", _str_2 + 6, 107)
mwrite("u8", _str_3 + 0, 103)
mwrite("u8", _str_3 + 1, 101)
mwrite("u8", _str_3 + 2, 116)
mwrite("u8", _str_3 + 3, 105)
mwrite("u8", _str_3 + 4, 110)
mwrite("u8", _str_3 + 5, 102)
mwrite("u8", _str_3 + 6, 111)
mwrite("u8", _str_4 + 0, 103)
mwrite("u8", _str_4 + 1, 101)
mwrite("u8", _str_4 + 2, 116)
mwrite("u8", _str_4 + 3, 108)
mwrite("u8", _str_4 + 4, 111)
mwrite("u8", _str_4 + 5, 99)
mwrite("u8", _str_4 + 6, 97)
mwrite("u8", _str_4 + 7, 108)
mwrite("u8", _str_5 + 0, 103)
mwrite("u8", _str_5 + 1, 101)
mwrite("u8", _str_5 + 2, 116)
mwrite("u8", _str_5 + 3, 114)
mwrite("u8", _str_5 + 4, 101)
mwrite("u8", _str_5 + 5, 103)
mwrite("u8", _str_5 + 6, 105)
mwrite("u8", _str_5 + 7, 115)
mwrite("u8", _str_5 + 8, 116)
mwrite("u8", _str_5 + 9, 114)
mwrite("u8", _str_5 + 10, 121)
mwrite("u8", _str_6 + 0, 103)
mwrite("u8", _str_6 + 1, 101)
mwrite("u8", _str_6 + 2, 116)
mwrite("u8", _str_6 + 3, 109)
mwrite("u8", _str_6 + 4, 101)
mwrite("u8", _str_6 + 5, 116)
mwrite("u8", _str_6 + 6, 97)
mwrite("u8", _str_6 + 7, 116)
mwrite("u8", _str_6 + 8, 97)
mwrite("u8", _str_6 + 9, 98)
mwrite("u8", _str_6 + 10, 108)
mwrite("u8", _str_6 + 11, 101)
mwrite("u8", _str_7 + 0, 103)
mwrite("u8", _str_7 + 1, 101)
mwrite("u8", _str_7 + 2, 116)
mwrite("u8", _str_7 + 3, 117)
mwrite("u8", _str_7 + 4, 112)
mwrite("u8", _str_7 + 5, 118)
mwrite("u8", _str_7 + 6, 97)
mwrite("u8", _str_7 + 7, 108)
mwrite("u8", _str_7 + 8, 117)
mwrite("u8", _str_7 + 9, 101)
mwrite("u8", _str_8 + 0, 115)
mwrite("u8", _str_8 + 1, 101)
mwrite("u8", _str_8 + 2, 116)
mwrite("u8", _str_8 + 3, 102)
mwrite("u8", _str_8 + 4, 101)
mwrite("u8", _str_8 + 5, 110)
mwrite("u8", _str_8 + 6, 118)
mwrite("u8", _str_9 + 0, 115)
mwrite("u8", _str_9 + 1, 101)
mwrite("u8", _str_9 + 2, 116)
mwrite("u8", _str_9 + 3, 104)
mwrite("u8", _str_9 + 4, 111)
mwrite("u8", _str_9 + 5, 111)
mwrite("u8", _str_9 + 6, 107)
mwrite("u8", _str_10 + 0, 115)
mwrite("u8", _str_10 + 1, 101)
mwrite("u8", _str_10 + 2, 116)
mwrite("u8", _str_10 + 3, 108)
mwrite("u8", _str_10 + 4, 111)
mwrite("u8", _str_10 + 5, 99)
mwrite("u8", _str_10 + 6, 97)
mwrite("u8", _str_10 + 7, 108)
mwrite("u8", _str_11 + 0, 115)
mwrite("u8", _str_11 + 1, 101)
mwrite("u8", _str_11 + 2, 116)
mwrite("u8", _str_11 + 3, 109)
mwrite("u8", _str_11 + 4, 101)
mwrite("u8", _str_11 + 5, 116)
mwrite("u8", _str_11 + 6, 97)
mwrite("u8", _str_11 + 7, 116)
mwrite("u8", _str_11 + 8, 97)
mwrite("u8", _str_11 + 9, 98)
mwrite("u8", _str_11 + 10, 108)
mwrite("u8", _str_11 + 11, 101)
mwrite("u8", _str_12 + 0, 115)
mwrite("u8", _str_12 + 1, 101)
mwrite("u8", _str_12 + 2, 116)
mwrite("u8", _str_12 + 3, 117)
mwrite("u8", _str_12 + 4, 112)
mwrite("u8", _str_12 + 5, 118)
mwrite("u8", _str_12 + 6, 97)
mwrite("u8", _str_12 + 7, 108)
mwrite("u8", _str_12 + 8, 117)
mwrite("u8", _str_12 + 9, 101)
mwrite("u8", _str_13 + 0, 116)
mwrite("u8", _str_13 + 1, 114)
mwrite("u8", _str_13 + 2, 97)
mwrite("u8", _str_13 + 3, 99)
mwrite("u8", _str_13 + 4, 101)
mwrite("u8", _str_13 + 5, 98)
mwrite("u8", _str_13 + 6, 97)
mwrite("u8", _str_13 + 7, 99)
mwrite("u8", _str_13 + 8, 107)
mwrite("u8", _str_14 + 0, 108)
mwrite("u8", _str_14 + 1, 117)
mwrite("u8", _str_14 + 2, 97)
mwrite("u8", _str_14 + 3, 95)
mwrite("u8", _str_14 + 4, 100)
mwrite("u8", _str_14 + 5, 101)
mwrite("u8", _str_14 + 6, 98)
mwrite("u8", _str_14 + 7, 117)
mwrite("u8", _str_14 + 8, 103)
mwrite("u8", _str_14 + 9, 62)
mwrite("u8", _str_14 + 10, 32)
mwrite("u8", _str_16 + 0, 61)
mwrite("u8", _str_16 + 1, 40)
mwrite("u8", _str_16 + 2, 100)
mwrite("u8", _str_16 + 3, 101)
mwrite("u8", _str_16 + 4, 98)
mwrite("u8", _str_16 + 5, 117)
mwrite("u8", _str_16 + 6, 103)
mwrite("u8", _str_16 + 7, 32)
mwrite("u8", _str_16 + 8, 99)
mwrite("u8", _str_16 + 9, 111)
mwrite("u8", _str_16 + 10, 109)
mwrite("u8", _str_16 + 11, 109)
mwrite("u8", _str_16 + 12, 97)
mwrite("u8", _str_16 + 13, 110)
mwrite("u8", _str_16 + 14, 100)
mwrite("u8", _str_16 + 15, 41)
mwrite("u8", _str_17 + 0, 10)
mwrite("u8", _str_18 + 0, 101)
mwrite("u8", _str_18 + 1, 120)
mwrite("u8", _str_18 + 2, 116)
mwrite("u8", _str_18 + 3, 101)
mwrite("u8", _str_18 + 4, 114)
mwrite("u8", _str_18 + 5, 110)
mwrite("u8", _str_18 + 6, 97)
mwrite("u8", _str_18 + 7, 108)
mwrite("u8", _str_18 + 8, 32)
mwrite("u8", _str_18 + 9, 104)
mwrite("u8", _str_18 + 10, 111)
mwrite("u8", _str_18 + 11, 111)
mwrite("u8", _str_18 + 12, 107)
mwrite("ptr", hookf_hooknames + 0, _str_19)
mwrite("ptr", hookf_hooknames + 8, _str_20)
mwrite("ptr", hookf_hooknames + 16, _str_21)
mwrite("ptr", hookf_hooknames + 24, _str_22)
mwrite("ptr", hookf_hooknames + 32, _str_23)
mwrite("u8", _str_19 + 0, 99)
mwrite("u8", _str_19 + 1, 97)
mwrite("u8", _str_19 + 2, 108)
mwrite("u8", _str_19 + 3, 108)
mwrite("u8", _str_20 + 0, 114)
mwrite("u8", _str_20 + 1, 101)
mwrite("u8", _str_20 + 2, 116)
mwrite("u8", _str_20 + 3, 117)
mwrite("u8", _str_20 + 4, 114)
mwrite("u8", _str_20 + 5, 110)
mwrite("u8", _str_21 + 0, 108)
mwrite("u8", _str_21 + 1, 105)
mwrite("u8", _str_21 + 2, 110)
mwrite("u8", _str_21 + 3, 101)
mwrite("u8", _str_22 + 0, 99)
mwrite("u8", _str_22 + 1, 111)
mwrite("u8", _str_22 + 2, 117)
mwrite("u8", _str_22 + 3, 110)
mwrite("u8", _str_22 + 4, 116)
mwrite("u8", _str_23 + 0, 116)
mwrite("u8", _str_23 + 1, 97)
mwrite("u8", _str_23 + 2, 105)
mwrite("u8", _str_23 + 3, 108)
mwrite("u8", _str_23 + 4, 32)
mwrite("u8", _str_23 + 5, 114)
mwrite("u8", _str_23 + 6, 101)
mwrite("u8", _str_23 + 7, 116)
mwrite("u8", _str_23 + 8, 117)
mwrite("u8", _str_23 + 9, 114)
mwrite("u8", _str_23 + 10, 110)
mwrite("u8", KEY_HOOK + 0, 104)
mwrite("u8", _str_24 + 0, 102)
mwrite("u8", _str_24 + 1, 108)
mwrite("u8", _str_24 + 2, 110)
mwrite("u8", _str_24 + 3, 83)
mwrite("u8", _str_24 + 4, 117)
mwrite("u8", _str_25 + 0, 62)
mwrite("u8", _str_25 + 1, 37)
mwrite("u8", _str_25 + 2, 115)
mwrite("u8", _str_26 + 0, 102)
mwrite("u8", _str_26 + 1, 117)
mwrite("u8", _str_26 + 2, 110)
mwrite("u8", _str_26 + 3, 99)
mwrite("u8", _str_26 + 4, 116)
mwrite("u8", _str_26 + 5, 105)
mwrite("u8", _str_26 + 6, 111)
mwrite("u8", _str_26 + 7, 110)
mwrite("u8", _str_26 + 8, 32)
mwrite("u8", _str_26 + 9, 111)
mwrite("u8", _str_26 + 10, 114)
mwrite("u8", _str_26 + 11, 32)
mwrite("u8", _str_26 + 12, 108)
mwrite("u8", _str_26 + 13, 101)
mwrite("u8", _str_26 + 14, 118)
mwrite("u8", _str_26 + 15, 101)
mwrite("u8", _str_26 + 16, 108)
mwrite("u8", _str_26 + 17, 32)
mwrite("u8", _str_26 + 18, 101)
mwrite("u8", _str_26 + 19, 120)
mwrite("u8", _str_26 + 20, 112)
mwrite("u8", _str_26 + 21, 101)
mwrite("u8", _str_26 + 22, 99)
mwrite("u8", _str_26 + 23, 116)
mwrite("u8", _str_26 + 24, 101)
mwrite("u8", _str_26 + 25, 100)
mwrite("u8", _str_27 + 0, 105)
mwrite("u8", _str_27 + 1, 110)
mwrite("u8", _str_27 + 2, 118)
mwrite("u8", _str_27 + 3, 97)
mwrite("u8", _str_27 + 4, 108)
mwrite("u8", _str_27 + 5, 105)
mwrite("u8", _str_27 + 6, 100)
mwrite("u8", _str_27 + 7, 32)
mwrite("u8", _str_27 + 8, 111)
mwrite("u8", _str_27 + 9, 112)
mwrite("u8", _str_27 + 10, 116)
mwrite("u8", _str_27 + 11, 105)
mwrite("u8", _str_27 + 12, 111)
mwrite("u8", _str_27 + 13, 110)
mwrite("u8", _str_28 + 0, 115)
mwrite("u8", _str_28 + 1, 111)
mwrite("u8", _str_28 + 2, 117)
mwrite("u8", _str_28 + 3, 114)
mwrite("u8", _str_28 + 4, 99)
mwrite("u8", _str_28 + 5, 101)
mwrite("u8", _str_29 + 0, 115)
mwrite("u8", _str_29 + 1, 104)
mwrite("u8", _str_29 + 2, 111)
mwrite("u8", _str_29 + 3, 114)
mwrite("u8", _str_29 + 4, 116)
mwrite("u8", _str_29 + 5, 95)
mwrite("u8", _str_29 + 6, 115)
mwrite("u8", _str_29 + 7, 114)
mwrite("u8", _str_29 + 8, 99)
mwrite("u8", _str_30 + 0, 108)
mwrite("u8", _str_30 + 1, 105)
mwrite("u8", _str_30 + 2, 110)
mwrite("u8", _str_30 + 3, 101)
mwrite("u8", _str_30 + 4, 100)
mwrite("u8", _str_30 + 5, 101)
mwrite("u8", _str_30 + 6, 102)
mwrite("u8", _str_30 + 7, 105)
mwrite("u8", _str_30 + 8, 110)
mwrite("u8", _str_30 + 9, 101)
mwrite("u8", _str_30 + 10, 100)
mwrite("u8", _str_31 + 0, 108)
mwrite("u8", _str_31 + 1, 97)
mwrite("u8", _str_31 + 2, 115)
mwrite("u8", _str_31 + 3, 116)
mwrite("u8", _str_31 + 4, 108)
mwrite("u8", _str_31 + 5, 105)
mwrite("u8", _str_31 + 6, 110)
mwrite("u8", _str_31 + 7, 101)
mwrite("u8", _str_31 + 8, 100)
mwrite("u8", _str_31 + 9, 101)
mwrite("u8", _str_31 + 10, 102)
mwrite("u8", _str_31 + 11, 105)
mwrite("u8", _str_31 + 12, 110)
mwrite("u8", _str_31 + 13, 101)
mwrite("u8", _str_31 + 14, 100)
mwrite("u8", _str_32 + 0, 119)
mwrite("u8", _str_32 + 1, 104)
mwrite("u8", _str_32 + 2, 97)
mwrite("u8", _str_32 + 3, 116)
mwrite("u8", _str_33 + 0, 99)
mwrite("u8", _str_33 + 1, 117)
mwrite("u8", _str_33 + 2, 114)
mwrite("u8", _str_33 + 3, 114)
mwrite("u8", _str_33 + 4, 101)
mwrite("u8", _str_33 + 5, 110)
mwrite("u8", _str_33 + 6, 116)
mwrite("u8", _str_33 + 7, 108)
mwrite("u8", _str_33 + 8, 105)
mwrite("u8", _str_33 + 9, 110)
mwrite("u8", _str_33 + 10, 101)
mwrite("u8", _str_34 + 0, 110)
mwrite("u8", _str_34 + 1, 117)
mwrite("u8", _str_34 + 2, 112)
mwrite("u8", _str_34 + 3, 115)
mwrite("u8", _str_35 + 0, 110)
mwrite("u8", _str_35 + 1, 97)
mwrite("u8", _str_35 + 2, 109)
mwrite("u8", _str_35 + 3, 101)
mwrite("u8", _str_36 + 0, 110)
mwrite("u8", _str_36 + 1, 97)
mwrite("u8", _str_36 + 2, 109)
mwrite("u8", _str_36 + 3, 101)
mwrite("u8", _str_36 + 4, 119)
mwrite("u8", _str_36 + 5, 104)
mwrite("u8", _str_36 + 6, 97)
mwrite("u8", _str_36 + 7, 116)
mwrite("u8", _str_37 + 0, 97)
mwrite("u8", _str_37 + 1, 99)
mwrite("u8", _str_37 + 2, 116)
mwrite("u8", _str_37 + 3, 105)
mwrite("u8", _str_37 + 4, 118)
mwrite("u8", _str_37 + 5, 101)
mwrite("u8", _str_37 + 6, 108)
mwrite("u8", _str_37 + 7, 105)
mwrite("u8", _str_37 + 8, 110)
mwrite("u8", _str_37 + 9, 101)
mwrite("u8", _str_37 + 10, 115)
mwrite("u8", _str_38 + 0, 102)
mwrite("u8", _str_38 + 1, 117)
mwrite("u8", _str_38 + 2, 110)
mwrite("u8", _str_38 + 3, 99)
mwrite("u8", _str_39 + 0, 108)
mwrite("u8", _str_39 + 1, 101)
mwrite("u8", _str_39 + 2, 118)
mwrite("u8", _str_39 + 3, 101)
mwrite("u8", _str_39 + 4, 108)
mwrite("u8", _str_39 + 5, 32)
mwrite("u8", _str_39 + 6, 111)
mwrite("u8", _str_39 + 7, 117)
mwrite("u8", _str_39 + 8, 116)
mwrite("u8", _str_39 + 9, 32)
mwrite("u8", _str_39 + 10, 111)
mwrite("u8", _str_39 + 11, 102)
mwrite("u8", _str_39 + 12, 32)
mwrite("u8", _str_39 + 13, 114)
mwrite("u8", _str_39 + 14, 97)
mwrite("u8", _str_39 + 15, 110)
mwrite("u8", _str_39 + 16, 103)
mwrite("u8", _str_39 + 17, 101)
mwrite("u8", _str_40 + 0, 39)
mwrite("u8", _str_40 + 1, 115)
mwrite("u8", _str_40 + 2, 101)
mwrite("u8", _str_40 + 3, 116)
mwrite("u8", _str_40 + 4, 102)
mwrite("u8", _str_40 + 5, 101)
mwrite("u8", _str_40 + 6, 110)
mwrite("u8", _str_40 + 7, 118)
mwrite("u8", _str_40 + 8, 39)
mwrite("u8", _str_40 + 9, 32)
mwrite("u8", _str_40 + 10, 99)
mwrite("u8", _str_40 + 11, 97)
mwrite("u8", _str_40 + 12, 110)
mwrite("u8", _str_40 + 13, 110)
mwrite("u8", _str_40 + 14, 111)
mwrite("u8", _str_40 + 15, 116)
mwrite("u8", _str_40 + 16, 32)
mwrite("u8", _str_40 + 17, 99)
mwrite("u8", _str_40 + 18, 104)
mwrite("u8", _str_40 + 19, 97)
mwrite("u8", _str_40 + 20, 110)
mwrite("u8", _str_40 + 21, 103)
mwrite("u8", _str_40 + 22, 101)
mwrite("u8", _str_40 + 23, 32)
mwrite("u8", _str_40 + 24, 101)
mwrite("u8", _str_40 + 25, 110)
mwrite("u8", _str_40 + 26, 118)
mwrite("u8", _str_40 + 27, 105)
mwrite("u8", _str_40 + 28, 114)
mwrite("u8", _str_40 + 29, 111)
mwrite("u8", _str_40 + 30, 110)
mwrite("u8", _str_40 + 31, 109)
mwrite("u8", _str_40 + 32, 101)
mwrite("u8", _str_40 + 33, 110)
mwrite("u8", _str_40 + 34, 116)
mwrite("u8", _str_40 + 35, 32)
mwrite("u8", _str_40 + 36, 111)
mwrite("u8", _str_40 + 37, 102)
mwrite("u8", _str_40 + 38, 32)
mwrite("u8", _str_40 + 39, 103)
mwrite("u8", _str_40 + 40, 105)
mwrite("u8", _str_40 + 41, 118)
mwrite("u8", _str_40 + 42, 101)
mwrite("u8", _str_40 + 43, 110)
mwrite("u8", _str_40 + 44, 32)
mwrite("u8", _str_40 + 45, 111)
mwrite("u8", _str_40 + 46, 98)
mwrite("u8", _str_40 + 47, 106)
mwrite("u8", _str_40 + 48, 101)
mwrite("u8", _str_40 + 49, 99)
mwrite("u8", _str_40 + 50, 116)
mwrite("u8", _str_41 + 0, 110)
mwrite("u8", _str_41 + 1, 105)
mwrite("u8", _str_41 + 2, 108)
mwrite("u8", _str_41 + 3, 32)
mwrite("u8", _str_41 + 4, 111)
mwrite("u8", _str_41 + 5, 114)
mwrite("u8", _str_41 + 6, 32)
mwrite("u8", _str_41 + 7, 116)
mwrite("u8", _str_41 + 8, 97)
mwrite("u8", _str_41 + 9, 98)
mwrite("u8", _str_41 + 10, 108)
mwrite("u8", _str_41 + 11, 101)
mwrite("u8", _str_41 + 12, 32)
mwrite("u8", _str_41 + 13, 101)
mwrite("u8", _str_41 + 14, 120)
mwrite("u8", _str_41 + 15, 112)
mwrite("u8", _str_41 + 16, 101)
mwrite("u8", _str_41 + 17, 99)
mwrite("u8", _str_41 + 18, 116)
mwrite("u8", _str_41 + 19, 101)
mwrite("u8", _str_41 + 20, 100)
mwrite("u8", _str_43 + 0, 115)
mwrite("u8", _str_43 + 1, 116)
mwrite("u8", _str_43 + 2, 97)
mwrite("u8", _str_43 + 3, 99)
mwrite("u8", _str_43 + 4, 107)
mwrite("u8", _str_43 + 5, 32)
mwrite("u8", _str_43 + 6, 116)
mwrite("u8", _str_43 + 7, 114)
mwrite("u8", _str_43 + 8, 97)
mwrite("u8", _str_43 + 9, 99)
mwrite("u8", _str_43 + 10, 101)
mwrite("u8", _str_43 + 11, 98)
mwrite("u8", _str_43 + 12, 97)
mwrite("u8", _str_43 + 13, 99)
mwrite("u8", _str_43 + 14, 107)
mwrite("u8", _str_43 + 15, 58)
mwrite("u8", _str_44 + 0, 10)
mwrite("u8", _str_44 + 1, 9)
mwrite("u8", _str_44 + 2, 46)
mwrite("u8", _str_44 + 3, 46)
mwrite("u8", _str_44 + 4, 46)
mwrite("u8", _str_45 + 0, 10)
mwrite("u8", _str_45 + 1, 9)
mwrite("u8", _str_46 + 0, 83)
mwrite("u8", _str_46 + 1, 110)
mwrite("u8", _str_46 + 2, 108)
mwrite("u8", _str_47 + 0, 37)
mwrite("u8", _str_47 + 1, 115)
mwrite("u8", _str_47 + 2, 58)
mwrite("u8", _str_48 + 0, 37)
mwrite("u8", _str_48 + 1, 100)
mwrite("u8", _str_48 + 2, 58)
mwrite("u8", _str_49 + 0, 32)
mwrite("u8", _str_49 + 1, 105)
mwrite("u8", _str_49 + 2, 110)
mwrite("u8", _str_49 + 3, 32)
mwrite("u8", _str_49 + 4, 102)
mwrite("u8", _str_49 + 5, 117)
mwrite("u8", _str_49 + 6, 110)
mwrite("u8", _str_49 + 7, 99)
mwrite("u8", _str_49 + 8, 116)
mwrite("u8", _str_49 + 9, 105)
mwrite("u8", _str_49 + 10, 111)
mwrite("u8", _str_49 + 11, 110)
mwrite("u8", _str_49 + 12, 32)
mwrite("u8", _str_49 + 13, 39)
mwrite("u8", _str_49 + 14, 37)
mwrite("u8", _str_49 + 15, 115)
mwrite("u8", _str_49 + 16, 39)
mwrite("u8", _str_50 + 0, 32)
mwrite("u8", _str_50 + 1, 105)
mwrite("u8", _str_50 + 2, 110)
mwrite("u8", _str_50 + 3, 32)
mwrite("u8", _str_50 + 4, 109)
mwrite("u8", _str_50 + 5, 97)
mwrite("u8", _str_50 + 6, 105)
mwrite("u8", _str_50 + 7, 110)
mwrite("u8", _str_50 + 8, 32)
mwrite("u8", _str_50 + 9, 99)
mwrite("u8", _str_50 + 10, 104)
mwrite("u8", _str_50 + 11, 117)
mwrite("u8", _str_50 + 12, 110)
mwrite("u8", _str_50 + 13, 107)
mwrite("u8", _str_51 + 0, 32)
mwrite("u8", _str_51 + 1, 63)
mwrite("u8", _str_52 + 0, 32)
mwrite("u8", _str_52 + 1, 105)
mwrite("u8", _str_52 + 2, 110)
mwrite("u8", _str_52 + 3, 32)
mwrite("u8", _str_52 + 4, 102)
mwrite("u8", _str_52 + 5, 117)
mwrite("u8", _str_52 + 6, 110)
mwrite("u8", _str_52 + 7, 99)
mwrite("u8", _str_52 + 8, 116)
mwrite("u8", _str_52 + 9, 105)
mwrite("u8", _str_52 + 10, 111)
mwrite("u8", _str_52 + 11, 110)
mwrite("u8", _str_52 + 12, 32)
mwrite("u8", _str_52 + 13, 60)
mwrite("u8", _str_52 + 14, 37)
mwrite("u8", _str_52 + 15, 115)
mwrite("u8", _str_52 + 16, 58)
mwrite("u8", _str_52 + 17, 37)
mwrite("u8", _str_52 + 18, 100)
mwrite("u8", _str_52 + 19, 62)
