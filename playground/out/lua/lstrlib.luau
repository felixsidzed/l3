--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 9761
local strlib = _mglobals + 9768
local _str_1 = _mglobals + 10024
local _str_2 = _mglobals + 10031
local _str_3 = _mglobals + 10037
local _str_4 = _mglobals + 10042
local _str_5 = _mglobals + 10047
local _str_6 = _mglobals + 10052
local _str_7 = _mglobals + 10057
local _str_8 = _mglobals + 10064
local _str_9 = _mglobals + 10069
local _str_10 = _mglobals + 10073
local _str_11 = _mglobals + 10079
local _str_12 = _mglobals + 10085
local _str_13 = _mglobals + 10089
local _str_14 = _mglobals + 10097
local _str_15 = _mglobals + 10101
local _str_16 = _mglobals + 10107
local _str_17 = _mglobals + 10129
local _str_18 = _mglobals + 10143
local _str_19 = _mglobals + 10173
local _str_20 = _mglobals + 10184
local _str_21 = _mglobals + 10219
local _str_22 = _mglobals + 10237
local _str_23 = _mglobals + 10261
local _str_24 = _mglobals + 10280
local _str_25 = _mglobals + 10315
local _str_26 = _mglobals + 10347
local _str_27 = _mglobals + 10369
local _str_28 = _mglobals + 10388
local _str_29 = _mglobals + 10397
local _str_31 = _mglobals + 10431
local _str_32 = _mglobals + 10463
local _str_34 = _mglobals + 10508
local _str_35 = _mglobals + 10511
local _str_36 = _mglobals + 10516
local _str_37 = _mglobals + 10562
local _str_38 = _mglobals + 10593
local _str_39 = _mglobals + 10626
local _str_40 = _mglobals + 10627

-- i32 (ptr)
function luaopen_string(a0: ptr): number
	local v0: number
	luaL_register(a0, _str, strlib)
	lua_getfield(a0, 4294967295, _str_1)
	lua_setfield(a0, 4294967294, _str_2)
	lua_createtable(a0, 0, 1)
	lua_pushlstring(a0, _str_39, 0, 0)
	lua_pushvalue(a0, 4294967294)
	v0 = lua_setmetatable(a0, 4294967294)
	lua_settop(a0, 4294967294)
	lua_pushvalue(a0, 4294967294)
	lua_setfield(a0, 4294967294, _str_40)
	lua_settop(a0, 4294967294)
	return 1
end
_functab[337] = luaopen_string
mwrite("u32", _mfunctab + 1668, 337)

-- i32 (ptr)
function str_byte(a0: ptr): number
	local v0: ptr, v1: ptr, v2lo: number, v2hi: number, v3lo: number, v3hi: number, v4: boolean, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10lo: number, v10hi: number, v11: boolean, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17lo: number, v17hi: number, v18: boolean, v19lo: number, v19hi: number, v20: number, v21: number, v22lo: number, v22hi: number, v23lo: number, v23hi: number, v24: boolean, v25: number, v26: boolean, v27: ptr, v28lo: number, v28hi: number, v29lo: number, v29hi: number, v30: ptr, v31: ptr, v32: number, v33lo: number, v33hi: number, v34lo: number, v34hi: number, v35: boolean, v36: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	llvm_lifetime_start_p0(v0)
	v1 = luaL_checklstring(a0, 1, v0)
	v2lo, v2hi = luaL_optinteger(a0, 2, 1, 0)
	v3lo, v3hi = mread("u32", v0), mread("u32", (v0 + 4))
	v4 = (bit32.bxor(v2hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v2hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v2lo < 0))
	v5lo, v5hi = bit32.band(v3lo + 1, 0xFFFFFFFF), bit32.band(v3hi + 0 + (v3lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	v6lo, v6hi = (if v4 then v5lo else 0), (if v4 then v5hi else 0)
	v7lo, v7hi = bit32.band(v6lo + v2lo, 0xFFFFFFFF), bit32.band(v6hi + v2hi + (v6lo + v2lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	v8lo, v8hi = llvm_smax_i64(v7lo, v7hi, 0, 0)
	v9lo, v9hi = luaL_optinteger(a0, 3, v8lo, v8hi)
	v10lo, v10hi = mread("u32", v0), mread("u32", (v0 + 4))
	v11 = (bit32.bxor(v9hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v9hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v9lo < 0))
	v12lo, v12hi = bit32.band(v10lo + 1, 0xFFFFFFFF), bit32.band(v10hi + 0 + (v10lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	v13lo, v13hi = (if v11 then v12lo else 0), (if v11 then v12hi else 0)
	v14lo, v14hi = bit32.band(v13lo + v9lo, 0xFFFFFFFF), bit32.band(v13hi + v9hi + (v13lo + v9lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	v15lo, v15hi = llvm_smax_i64(v14lo, v14hi, 0, 0)
	v16lo, v16hi = llvm_smax_i64(v7lo, v7hi, 1, 0)
	v17lo, v17hi = llvm_umin_i64(v15lo, v15hi, v10lo, v10hi)
	v18 = (v16hi > v17hi or (v16hi == v17hi and v16lo > v17lo))
	if v18 then
		v36 = 0
	else
		v19lo, v19hi = bit32.band(v17lo - v16lo, 0xFFFFFFFF), bit32.band(v17hi - v16hi - (v17lo < v16lo and 1 or 0), 0xFFFFFFFF)
		v20 = bit32.band(v19lo, 4294967295)
		v21 = bit32.band((v20 + 1), 4294967295)
		v22lo, v22hi = v21, bit32.arshift(v21, 31)
		v23lo, v23hi = bit32.band(v16lo + v22lo, 0xFFFFFFFF), bit32.band(v16hi + v22hi + (v16lo + v22lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
		v24 = (bit32.bxor(v23hi, 0x80000000) > bit32.bxor(v17hi, 0x80000000) or (bit32.bxor(v23hi, 0x80000000) == bit32.bxor(v17hi, 0x80000000) and v23lo > v17lo))
		if v24 then
		else
			v25 = luaL_error(a0, _str_16)
		end
		luaL_checkstack(a0, v21, _str_16)
		v26 = (v20 < 2147483647)
		if v26 then
			v27 = (v1 + (bit32.bxor(v16lo, 2147483648) - 2147483648))
			v28lo, v28hi = v21, 0
			v29lo, v29hi = 0, 0
			while true do
				v30 = (v27 + (bit32.bxor(v29lo, 2147483648) - 2147483648))
				v31 = (v30 - 1)
				v32 = mread("u8", v31)
				v33lo, v33hi = v32, 0
				lua_pushinteger(a0, v33lo, v33hi)
				v34lo, v34hi = bit32.band(v29lo + 1, 0xFFFFFFFF), bit32.band(v29hi + 0 + (v29lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v35 = (v34lo == v28lo and v34hi == v28hi)
				if v35 then
					v36 = v21
					break
				end
				v29lo, v29hi = v34lo, v34hi
			end
		else
			v36 = v21
		end
	end
	llvm_lifetime_end_p0(v0)
	return v36
end
_functab[509] = str_byte
mwrite("u32", _mfunctab + 1672, 509)

-- i32 (ptr)
function str_char(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: number, v5lo: number, v5hi: number, v6: number, v7lo: number, v7hi: number, v8: boolean, v9: number, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: number, v17: boolean
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8216
	v1 = lua_gettop(a0)
	llvm_lifetime_start_p0(v0)
	luaL_buffinit(a0, v0)
	v2 = ((bit32.bxor(v1, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
	if v2 then
	else
		v3 = (v0 + 8216)
		v4 = 1
		repeat
			v5lo, v5hi = luaL_checkinteger(a0, v4)
			v6 = bit32.band(v5lo, 255)
			v7lo, v7hi = bit32.band(v5lo, 4294967040), bit32.band(v5hi, 0)
			v8 = (v7lo == 0 and v7hi == 0)
			if v8 then
			else
				v9 = luaL_argerror(a0, v4, _str_17)
			end
			v10 = mread("ptr", v0)
			v11 = (v10 < v3)
			if v11 then
				v14 = v10
			else
				v12 = luaL_prepbuffer(v0)
				v13 = mread("ptr", v0)
				v14 = v13
			end
			v15 = (v14 + 1)
			mwrite("ptr", v0, v15)
			mwrite("u8", v14, v6)
			v16 = bit32.band((v4 + 1), 4294967295)
			v17 = (v4 == v1)
			if not (v17) then
				v4 = v16
			else
			end
		until v17
	end
	luaL_pushresult(v0)
	llvm_lifetime_end_p0(v0)
	return 1
end
_functab[510] = str_char
mwrite("u32", _mfunctab + 1676, 510)

-- i32 (ptr)
function str_dump(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8216
	llvm_lifetime_start_p0(v0)
	luaL_checktype(a0, 1, 6)
	lua_settop(a0, 1)
	luaL_buffinit(a0, v0)
	v1 = lua_dump(a0, 524, v0)
	v2 = (v1 == 0)
	if v2 then
	else
		v3 = luaL_error(a0, _str_18)
	end
	luaL_pushresult(v0)
	llvm_lifetime_end_p0(v0)
	return 1
end
_functab[511] = str_dump
mwrite("u32", _mfunctab + 1680, 511)

-- i32 (ptr)
function str_find(a0: ptr): number
	local v0: number
	v0 = str_find_aux(a0, 1)
	return v0
end
_functab[512] = str_find
mwrite("u32", _mfunctab + 1684, 512)

-- i32 (ptr)
function str_format(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: ptr, v8lo: number, v8hi: number, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13: number, v14: ptr, v15: number, v16: boolean, v17: ptr, v18: boolean, v19: ptr, v20: number, v21: ptr, v22: ptr, v23: number, v24: ptr, v25: ptr, v26: ptr, v27: number, v28: boolean, v29: ptr, v30: boolean, v31: ptr, v32: number, v33: ptr, v34: ptr, v35: number, v36: ptr, v37: ptr, v38: number, v39: boolean, v40: number, v41: number, v42: number, v43: boolean, v44: number, v45: ptr, v46lo: number, v46hi: number, v47: boolean, v48lo: number, v48hi: number, v49lo: number, v49hi: number, v50: boolean, v51: boolean, v52: ptr, v53: number, v54: boolean, v55: number, v56: ptr, v57lo: number, v57hi: number, v58lo: number, v58hi: number, v59lo: number, v59hi: number, v60: boolean, v61: number, v62: number, v63: number, v64: ptr, v65: ptr, v66lo: number, v66hi: number, v67: ptr, v68: number, v69: number, v70: number, v71lo: number, v71hi: number, v72: ptr, v73: number, v74lo: number, v74hi: number, v75: ptr, v76: number, v77: number, v78: number, v79lo: number, v79hi: number, v80: ptr, v81: number, v82: boolean, v83: ptr, v84: number, v85lo: number, v85hi: number, v86: ptr, v87: number, v88: number, v89: boolean, v90: ptr, v91: ptr, v92: number, v93lo: number, v93hi: number, v94: ptr, v95: number, v96: number, v97: number, v98lo: number, v98hi: number, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v1 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v2 = _msp
			_msp += 8216
			_msp += (-_msp) % 16
			v3 = _msp
			_msp += 18
			_msp += (-_msp) % 16
			v4 = _msp
			_msp += 512
			_msp += (-_msp) % 8
			v5 = _msp
			_msp += 8
			v6 = lua_gettop(a0)
			llvm_lifetime_start_p0(v1)
			v7 = luaL_checklstring(a0, 1, v1)
			v8lo, v8hi = mread("u32", v1), mread("u32", (v1 + 4))
			v9 = (v7 + (bit32.bxor(v8lo, 2147483648) - 2147483648))
			llvm_lifetime_start_p0(v2)
			luaL_buffinit(a0, v2)
			v10 = (v8lo == 0 and v8hi == 0)
			if v10 then
				_dispatchPc = 51
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v11 = (v2 + 8216)
			v12 = (v3 + 1)
			v13, v14 = 1, v7
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v15 = mread("u8", v14)
			v16 = (v15 == 37)
			if v16 then
				_dispatchPc = 6
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v17 = mread("ptr", v2)
			v18 = (v17 < v11)
			if v18 then
				v22, v23 = v17, v15
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v19 = luaL_prepbuffer(v2)
			v20 = mread("u8", v14)
			v21 = mread("ptr", v2)
			v22, v23 = v21, v20
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v24 = (v14 + 1)
			v25 = (v22 + 1)
			mwrite("ptr", v2, v25)
			mwrite("u8", v22, v23)
			__v[380], __v[382] = v24, v13
			_dispatchPc = 50
		elseif _dispatchPc == 6 then
			v26 = (v14 + 1)
			v27 = mread("u8", v26)
			v28 = (v27 == 37)
			if v28 then
				_dispatchPc = 47
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			llvm_lifetime_start_p0(v3)
			llvm_lifetime_start_p0(v4)
			v38 = bit32.band((v13 + 1), 4294967295)
			v39 = ((bit32.bxor(v13, 2147483648) - 2147483648) < (bit32.bxor(v6, 2147483648) - 2147483648))
			if v39 then
				v42 = v27
				_dispatchPc = 9
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v40 = luaL_argerror(a0, v38, _str_28)
			v41 = mread("u8", v26)
			v42 = v41
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v43 = (v42 == 0)
			if v43 then
				v55, v56 = 0, v26
				_dispatchPc = 12
			else
				v44, v45 = v42, v26
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v46lo, v46hi = v44, 0
			v47 = (v44 > 63)
			v48lo, v48hi = _i64_shl(1, 0, v46lo)
			v49lo, v49hi = bit32.band(v48lo, 1), bit32.band(v48hi, 75785)
			v50 = (v49lo == 0 and v49hi == 0)
			v51 = (if v47 then true else v50)
			if v51 then
				v55, v56 = v44, v45
				_dispatchPc = 12
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v52 = (v45 + 1)
			v53 = mread("u8", v52)
			v54 = (v53 == 0)
			if v54 then
				v55, v56 = 0, v52
				_dispatchPc = 12
			else
				v44, v45 = v53, v52
				_dispatchPc = 10
			end
		elseif _dispatchPc == 12 then
			v57lo, v57hi = v56, 0
			v58lo, v58hi = v26, 0
			v59lo, v59hi = bit32.band(v57lo - v58lo, 0xFFFFFFFF), bit32.band(v57hi - v58hi - (v57lo < v58lo and 1 or 0), 0xFFFFFFFF)
			v60 = (v59hi > 0 or (v59hi == 0 and v59lo > 5))
			if v60 then
				_dispatchPc = 13
			else
				v63 = v55
				_dispatchPc = 14
			end
		elseif _dispatchPc == 13 then
			v61 = luaL_error(a0, _str_31)
			v62 = mread("u8", v56)
			v63 = v62
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			v64 = __ctype_b_loc()
			v65 = mread("ptr", v64)
			v66lo, v66hi = v63, 0
			v67 = (v65 + (bit32.bxor(v66lo, 2147483648) - 2147483648) * 2)
			v68 = mread("u16", v67)
			v69 = bit32.rshift(v68, 11)
			v70 = bit32.band(v69, 1)
			v71lo, v71hi = v70, 0
			v72 = (v56 + (bit32.bxor(v71lo, 2147483648) - 2147483648))
			v73 = mread("u8", v72)
			v74lo, v74hi = v73, 0
			v75 = (v65 + (bit32.bxor(v74lo, 2147483648) - 2147483648) * 2)
			v76 = mread("u16", v75)
			v77 = bit32.rshift(v76, 11)
			v78 = bit32.band(v77, 1)
			v79lo, v79hi = v78, 0
			v80 = (v72 + (bit32.bxor(v79lo, 2147483648) - 2147483648))
			v81 = mread("u8", v80)
			v82 = (v81 == 46)
			if v82 then
				_dispatchPc = 15
			else
				__v[202], __v[204] = v81, v80
				_dispatchPc = 16
			end
		elseif _dispatchPc == 15 then
			v83 = (v80 + 1)
			v84 = mread("u8", v83)
			v85lo, v85hi = v84, 0
			v86 = (v65 + (bit32.bxor(v85lo, 2147483648) - 2147483648) * 2)
			v87 = mread("u16", v86)
			v88 = bit32.band(v87, 2048)
			v89 = (v88 == 0)
			v90 = (v80 + 2)
			v91 = (if v89 then v83 else v90)
			v92 = mread("u8", v91)
			v93lo, v93hi = v92, 0
			v94 = (v65 + (bit32.bxor(v93lo, 2147483648) - 2147483648) * 2)
			v95 = mread("u16", v94)
			v96 = bit32.rshift(v95, 11)
			v97 = bit32.band(v96, 1)
			v98lo, v98hi = v97, 0
			v99 = (v91 + (bit32.bxor(v98lo, 2147483648) - 2147483648))
			__v[200] = mread("u8", v99)
			__v[202], __v[204] = __v[200], v99
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			__v[206], __v[207] = __v[202], 0
			__v[208] = (v65 + (bit32.bxor(__v[206], 2147483648) - 2147483648) * 2)
			__v[210] = mread("u16", __v[208])
			__v[212] = bit32.band(__v[210], 2048)
			__v[214] = (__v[212] == 0)
			if __v[214] then
				_dispatchPc = 18
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			__v[216] = luaL_error(a0, _str_32)
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			mwrite("u8", v3, 37)
			__v[218], __v[219] = __v[204], 0
			__v[220], __v[221] = bit32.band(__v[218] - v58lo, 0xFFFFFFFF), bit32.band(__v[219] - v58hi - (__v[218] < v58lo and 1 or 0), 0xFFFFFFFF)
			__v[222], __v[223] = bit32.band(__v[220] + 1, 0xFFFFFFFF), bit32.band(__v[221] + 0 + (__v[220] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[224] = strncpy(v12, v26, __v[222], __v[223])
			__v[226] = (v12 + (bit32.bxor(__v[222], 2147483648) - 2147483648))
			mwrite("u8", __v[226], 0)
			__v[228] = (__v[204] + 1)
			__v[230] = mread("u8", __v[204])
			if __v[230] == 99 then
				_dispatchPc = 44
			elseif __v[230] == 100 or __v[230] == 105 then
				_dispatchPc = 43
			elseif __v[230] == 111 or __v[230] == 117 or __v[230] == 120 or __v[230] == 88 then
				_dispatchPc = 42
			elseif __v[230] == 101 or __v[230] == 69 or __v[230] == 102 or __v[230] == 103 or __v[230] == 71 then
				_dispatchPc = 41
			elseif __v[230] == 113 then
				_dispatchPc = 22
			elseif __v[230] == 115 then
				_dispatchPc = 19
			else
				_dispatchPc = 46
			end
		elseif _dispatchPc == 19 then
			llvm_lifetime_start_p0(v5)
			__v[360] = luaL_checklstring(a0, v38, v5)
			__v[362] = strchr(v3, 46)
			__v[364] = (__v[362] ~= 0)
			__v[366], __v[367] = mread("u32", v5), mread("u32", (v5 + 4))
			__v[368] = (__v[367] < 0 or (__v[367] == 0 and __v[366] < 100))
			__v[370] = (if __v[364] then true else __v[368])
			if __v[370] then
				_dispatchPc = 21
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 20 then
			lua_pushvalue(a0, v38)
			luaL_addvalue(v2)
			llvm_lifetime_end_p0(v5)
			_dispatchPc = 40
		elseif _dispatchPc == 21 then
			__v[372] = sprintf(v4, v3, __v[360])
			llvm_lifetime_end_p0(v5)
			_dispatchPc = 45
		elseif _dispatchPc == 22 then
			llvm_lifetime_start_p0(v0)
			__v[274] = luaL_checklstring(a0, v38, v0)
			__v[276] = mread("ptr", v2)
			__v[278] = (__v[276] < v11)
			if __v[278] then
				__v[284] = __v[276]
				_dispatchPc = 24
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			__v[280] = luaL_prepbuffer(v2)
			__v[282] = mread("ptr", v2)
			__v[284] = __v[282]
			_dispatchPc = 24
		elseif _dispatchPc == 24 then
			__v[286] = (__v[284] + 1)
			mwrite("ptr", v2, __v[286])
			mwrite("u8", __v[284], 34)
			__v[288], __v[289] = mread("u32", v0), mread("u32", (v0 + 4))
			__v[290], __v[291] = bit32.band(__v[288] + 4294967295, 0xFFFFFFFF), bit32.band(__v[289] + 4294967295 + (__v[288] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v0, __v[290])
			mwrite("u32", (v0 + 4), __v[291])
			__v[292] = (__v[288] == 0 and __v[289] == 0)
			if __v[292] then
				_dispatchPc = 37
			else
				__v[294] = __v[274]
				_dispatchPc = 25
			end
		elseif _dispatchPc == 25 then
			__v[296] = mread("u8", __v[294])
			if __v[296] == 34 or __v[296] == 92 or __v[296] == 10 then
				_dispatchPc = 28
			elseif __v[296] == 13 then
				_dispatchPc = 27
			elseif __v[296] == 0 then
				_dispatchPc = 26
			else
				_dispatchPc = 33
			end
		elseif _dispatchPc == 26 then
			luaL_addlstring(v2, _str_35, 4, 0)
			_dispatchPc = 36
		elseif _dispatchPc == 27 then
			luaL_addlstring(v2, _str_34, 2, 0)
			_dispatchPc = 36
		elseif _dispatchPc == 28 then
			__v[298] = mread("ptr", v2)
			__v[300] = (__v[298] < v11)
			if __v[300] then
				__v[306] = __v[298]
				_dispatchPc = 30
			else
				_dispatchPc = 29
			end
		elseif _dispatchPc == 29 then
			__v[302] = luaL_prepbuffer(v2)
			__v[304] = mread("ptr", v2)
			__v[306] = __v[304]
			_dispatchPc = 30
		elseif _dispatchPc == 30 then
			__v[308] = (__v[306] + 1)
			mwrite("ptr", v2, __v[308])
			mwrite("u8", __v[306], 92)
			__v[310] = mread("ptr", v2)
			__v[312] = (__v[310] < v11)
			if __v[312] then
				__v[318] = __v[310]
				_dispatchPc = 32
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 31 then
			__v[314] = luaL_prepbuffer(v2)
			__v[316] = mread("ptr", v2)
			__v[318] = __v[316]
			_dispatchPc = 32
		elseif _dispatchPc == 32 then
			__v[320] = mread("u8", __v[294])
			__v[322] = (__v[318] + 1)
			mwrite("ptr", v2, __v[322])
			mwrite("u8", __v[318], __v[320])
			_dispatchPc = 36
		elseif _dispatchPc == 33 then
			__v[324] = mread("ptr", v2)
			__v[326] = (__v[324] < v11)
			if __v[326] then
				__v[334], __v[336] = __v[324], __v[296]
				_dispatchPc = 35
			else
				_dispatchPc = 34
			end
		elseif _dispatchPc == 34 then
			__v[328] = luaL_prepbuffer(v2)
			__v[330] = mread("u8", __v[294])
			__v[332] = mread("ptr", v2)
			__v[334], __v[336] = __v[332], __v[330]
			_dispatchPc = 35
		elseif _dispatchPc == 35 then
			__v[338] = (__v[334] + 1)
			mwrite("ptr", v2, __v[338])
			mwrite("u8", __v[334], __v[336])
			_dispatchPc = 36
		elseif _dispatchPc == 36 then
			__v[340] = (__v[294] + 1)
			__v[342], __v[343] = mread("u32", v0), mread("u32", (v0 + 4))
			__v[344], __v[345] = bit32.band(__v[342] + 4294967295, 0xFFFFFFFF), bit32.band(__v[343] + 4294967295 + (__v[342] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v0, __v[344])
			mwrite("u32", (v0 + 4), __v[345])
			__v[346] = (__v[342] == 0 and __v[343] == 0)
			if __v[346] then
				_dispatchPc = 37
			else
				__v[294] = __v[340]
				_dispatchPc = 25
			end
		elseif _dispatchPc == 37 then
			__v[348] = mread("ptr", v2)
			__v[350] = (__v[348] < v11)
			if __v[350] then
				__v[356] = __v[348]
				_dispatchPc = 39
			else
				_dispatchPc = 38
			end
		elseif _dispatchPc == 38 then
			__v[352] = luaL_prepbuffer(v2)
			__v[354] = mread("ptr", v2)
			__v[356] = __v[354]
			_dispatchPc = 39
		elseif _dispatchPc == 39 then
			__v[358] = (__v[356] + 1)
			mwrite("ptr", v2, __v[358])
			mwrite("u8", __v[356], 34)
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 40
		elseif _dispatchPc == 40 then
			llvm_lifetime_end_p0(v4)
			llvm_lifetime_end_p0(v3)
			__v[380], __v[382] = __v[228], v38
			_dispatchPc = 50
		elseif _dispatchPc == 41 then
			__v[270] = luaL_checknumber(a0, v38)
			__v[272] = sprintf(v4, v3, __v[270])
			_dispatchPc = 45
		elseif _dispatchPc == 42 then
			__v[254], __v[255] = strlen(v3)
			__v[256] = (v3 + (bit32.bxor(__v[254], 2147483648) - 2147483648))
			__v[258] = (__v[256] - 1)
			__v[260] = mread("u8", __v[258])
			mwrite("u16", __v[258], 108)
			mwrite("u8", __v[256], __v[260])
			__v[262] = (__v[256] + 1)
			mwrite("u8", __v[262], 0)
			__v[264] = luaL_checknumber(a0, v38)
			__v[266], __v[267] = _i64_fptoui(__v[264])
			__v[268] = sprintf(v4, v3, __v[266], __v[267])
			_dispatchPc = 45
		elseif _dispatchPc == 43 then
			__v[238], __v[239] = strlen(v3)
			__v[240] = (v3 + (bit32.bxor(__v[238], 2147483648) - 2147483648))
			__v[242] = (__v[240] - 1)
			__v[244] = mread("u8", __v[242])
			mwrite("u16", __v[242], 108)
			mwrite("u8", __v[240], __v[244])
			__v[246] = (__v[240] + 1)
			mwrite("u8", __v[246], 0)
			__v[248] = luaL_checknumber(a0, v38)
			__v[250], __v[251] = _i64_fptosi(__v[248])
			__v[252] = sprintf(v4, v3, __v[250], __v[251])
			_dispatchPc = 45
		elseif _dispatchPc == 44 then
			__v[232] = luaL_checknumber(a0, v38)
			__v[234] = bit32.band(bit32.band(__v[232]), 4294967295)
			__v[236] = sprintf(v4, v3, __v[234])
			_dispatchPc = 45
		elseif _dispatchPc == 45 then
			__v[378], __v[379] = strlen(v4)
			luaL_addlstring(v2, v4, __v[378], __v[379])
			llvm_lifetime_end_p0(v4)
			llvm_lifetime_end_p0(v3)
			__v[380], __v[382] = __v[228], v38
			_dispatchPc = 50
		elseif _dispatchPc == 46 then
			__v[374] = bit32.band(bit32.arshift(bit32.lshift(__v[230], 24), 24), 4294967295)
			__v[376] = luaL_error(a0, _str_29, __v[374])
			llvm_lifetime_end_p0(v4)
			llvm_lifetime_end_p0(v3)
			__v[386] = __v[376]
			_dispatchPc = 52
		elseif _dispatchPc == 47 then
			v29 = mread("ptr", v2)
			v30 = (v29 < v11)
			if v30 then
				v34, v35 = v29, 37
				_dispatchPc = 49
			else
				_dispatchPc = 48
			end
		elseif _dispatchPc == 48 then
			v31 = luaL_prepbuffer(v2)
			v32 = mread("u8", v26)
			v33 = mread("ptr", v2)
			v34, v35 = v33, v32
			_dispatchPc = 49
		elseif _dispatchPc == 49 then
			v36 = (v14 + 2)
			v37 = (v34 + 1)
			mwrite("ptr", v2, v37)
			mwrite("u8", v34, v35)
			__v[380], __v[382] = v36, v13
			_dispatchPc = 50
		elseif _dispatchPc == 50 then
			__v[384] = (__v[380] < v9)
			if __v[384] then
				v13, v14 = __v[382], __v[380]
				_dispatchPc = 2
			else
				_dispatchPc = 51
			end
		elseif _dispatchPc == 51 then
			luaL_pushresult(v2)
			__v[386] = 1
			_dispatchPc = 52
		elseif _dispatchPc == 52 then
			llvm_lifetime_end_p0(v2)
			llvm_lifetime_end_p0(v1)
			return __v[386]
		end
	end
end
_functab[513] = str_format
mwrite("u32", _mfunctab + 1688, 513)

-- i32 (ptr)
function gfind_nodef(a0: ptr): number
	local v0: number
	v0 = luaL_error(a0, _str_36)
	return v0
end
_functab[514] = gfind_nodef
mwrite("u32", _mfunctab + 1692, 514)

-- i32 (ptr)
function gmatch(a0: ptr): number
	local v0: ptr, v1: ptr
	v0 = luaL_checklstring(a0, 1, 0)
	v1 = luaL_checklstring(a0, 2, 0)
	lua_settop(a0, 2)
	lua_pushinteger(a0, 0, 0)
	lua_pushcclosure(a0, 532, 3)
	return 1
end
_functab[515] = gmatch
mwrite("u32", _mfunctab + 1696, 515)

-- i32 (ptr)
function str_gsub(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10: number, v11: number, v12: boolean, v13lo: number, v13hi: number, v14: ptr, v15: number, v16: boolean, v17: number, v18: ptr, v19lo: number, v19hi: number, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: number, v27: ptr, v28: boolean, v29: ptr, v30: boolean, v31: number, v32: ptr, v33: number, v34: ptr, v35: ptr, v36lo: number, v36hi: number, v37: boolean, v38lo: number, v38hi: number, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41lo: number, v41hi: number, v42: ptr, v43: number, v44: boolean, v45: ptr, v46: boolean, v47: ptr, v48: number, v49: ptr, v50: ptr, v51: number, v52: ptr, v53lo: number, v53hi: number, v54: ptr, v55: ptr, v56: ptr, v57: number, v58lo: number, v58hi: number, v59: ptr, v60: number, v61: number, v62: boolean, v63: ptr, v64: boolean, v65: ptr, v66: number, v67: ptr, v68: ptr, v69: number, v70: ptr, v71: boolean, v72: number, v73: number, v74lo: number, v74hi: number, v75lo: number, v75hi: number, v76lo: number, v76hi: number, v77: boolean, v78: number, v79: boolean, v80: boolean, v81: boolean, v82: number, v83: ptr, v84: boolean, v85: number, v86: number, v87: boolean, v88: number, v89: boolean, v90: ptr, v91lo: number, v91hi: number, v92lo: number, v92hi: number, v93lo: number, v93hi: number, v94lo: number, v94hi: number, v95: ptr, v96: number, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v1 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v2 = _msp
			_msp += 544
			_msp += (-_msp) % 8
			v3 = _msp
			_msp += 8216
			llvm_lifetime_start_p0(v1)
			v4 = luaL_checklstring(a0, 1, v1)
			v5 = luaL_checklstring(a0, 2, 0)
			v6 = lua_type(a0, 3)
			v7lo, v7hi = mread("u32", v1), mread("u32", (v1 + 4))
			v8lo, v8hi = bit32.band(v7lo + 1, 0xFFFFFFFF), bit32.band(v7hi + 0 + (v7lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v9lo, v9hi = luaL_optinteger(a0, 4, v8lo, v8hi)
			v10 = bit32.band(v9lo, 4294967295)
			v11 = mread("u8", v5)
			v12 = (v11 == 94)
			v13lo, v13hi = (v12 and 1 or 0), 0
			v14 = (v5 + (bit32.bxor(v13lo, 2147483648) - 2147483648))
			llvm_lifetime_start_p0(v2)
			llvm_lifetime_start_p0(v3)
			v15 = bit32.band((v6 + 4294967293), 4294967295)
			v16 = (v15 < 4)
			if v16 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v17 = luaL_argerror(a0, 3, _str_37)
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			luaL_buffinit(a0, v3)
			v18 = (v2 + 16)
			mwrite("ptr", v18, a0)
			mwrite("ptr", v2, v4)
			v19lo, v19hi = mread("u32", v1), mread("u32", (v1 + 4))
			v20 = (v4 + (bit32.bxor(v19lo, 2147483648) - 2147483648))
			v21 = (v2 + 8)
			mwrite("ptr", v21, v20)
			v22 = (v2 + 24)
			v23 = (v2 + 32)
			v24 = (v2 + 40)
			v25 = (v3 + 8216)
			v26, v27 = 0, v4
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v28 = ((bit32.bxor(v26, 2147483648) - 2147483648) < (bit32.bxor(v10, 2147483648) - 2147483648))
			if v28 then
				_dispatchPc = 4
			else
				__v[260], __v[262] = v26, v27
				_dispatchPc = 42
			end
		elseif _dispatchPc == 4 then
			mwrite("u32", v22, 0)
			v29 = match(v2, v27, v14)
			v30 = (v29 == 0)
			if v30 then
				__v[234] = v26
				_dispatchPc = 37
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v31 = bit32.band((v26 + 1), 4294967295)
			v32 = mread("ptr", v18)
			v33 = lua_type(v32, 3)
			if v33 == 3 or v33 == 4 then
				_dispatchPc = 16
			elseif v33 == 6 then
				_dispatchPc = 13
			elseif v33 == 5 then
				_dispatchPc = 6
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 6 then
			v88 = mread("u32", v22)
			v89 = ((bit32.bxor(v88, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v89 then
				_dispatchPc = 8
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v90 = mread("ptr", v18)
			v91lo, v91hi = v29, 0
			v92lo, v92hi = v27, 0
			v93lo, v93hi = bit32.band(v91lo - v92lo, 0xFFFFFFFF), bit32.band(v91hi - v92hi - (v91lo < v92lo and 1 or 0), 0xFFFFFFFF)
			lua_pushlstring(v90, v27, v93lo, v93hi)
			_dispatchPc = 12
		elseif _dispatchPc == 8 then
			v94lo, v94hi = mread("u32", v24), mread("u32", (v24 + 4))
			if v94lo == 4294967295 and v94hi == 4294967295 then
				_dispatchPc = 10
			elseif v94lo == 4294967294 and v94hi == 4294967295 then
				_dispatchPc = 9
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 9 then
			v97 = mread("ptr", v18)
			v98 = mread("ptr", v23)
			v99 = mread("ptr", v2)
			__v[200], __v[201] = v98, 0
			__v[202], __v[203] = v99, 0
			__v[204], __v[205] = bit32.band(__v[200] + 1, 0xFFFFFFFF), bit32.band(__v[201] + 0 + (__v[200] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[206], __v[207] = bit32.band(__v[204] - __v[202], 0xFFFFFFFF), bit32.band(__v[205] - __v[203] - (__v[204] < __v[202] and 1 or 0), 0xFFFFFFFF)
			lua_pushinteger(v97, __v[206], __v[207])
			_dispatchPc = 12
		elseif _dispatchPc == 10 then
			v95 = mread("ptr", v18)
			v96 = luaL_error(v95, _str_27)
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			__v[208] = mread("ptr", v18)
			__v[210] = mread("ptr", v23)
			lua_pushlstring(__v[208], __v[210], v94lo, v94hi)
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			lua_gettable(v32, 3)
			_dispatchPc = 31
		elseif _dispatchPc == 13 then
			lua_pushvalue(v32, 3)
			v78 = mread("u32", v22)
			v79 = (v78 == 0)
			v80 = (v27 ~= 0)
			v81 = (v80 and v79)
			v82 = (if v81 then 1 else v78)
			v83 = mread("ptr", v18)
			luaL_checkstack(v83, v82, _str_21)
			v84 = ((bit32.bxor(v82, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v84 then
				v85 = 0
				_dispatchPc = 14
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 14 then
			push_onecapture(v2, v85, v27, v29)
			v86 = bit32.band((v85 + 1), 4294967295)
			v87 = (v86 == v82)
			if v87 then
				_dispatchPc = 15
			else
				v85 = v86
				_dispatchPc = 14
			end
		elseif _dispatchPc == 15 then
			lua_call(v32, v82, 1)
			_dispatchPc = 31
		elseif _dispatchPc == 16 then
			llvm_lifetime_start_p0(v0)
			v34 = mread("ptr", v18)
			v35 = lua_tolstring(v34, 3, v0)
			v36lo, v36hi = mread("u32", v0), mread("u32", (v0 + 4))
			v37 = (v36lo == 0 and v36hi == 0)
			if v37 then
				_dispatchPc = 30
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			v38lo, v38hi = v29, 0
			v39lo, v39hi = v27, 0
			v40lo, v40hi = bit32.band(v38lo - v39lo, 0xFFFFFFFF), bit32.band(v38hi - v39hi - (v38lo < v39lo and 1 or 0), 0xFFFFFFFF)
			v41lo, v41hi = 0, 0
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			v42 = (v35 + (bit32.bxor(v41lo, 2147483648) - 2147483648))
			v43 = mread("u8", v42)
			v44 = (v43 == 37)
			if v44 then
				_dispatchPc = 22
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 19 then
			v45 = mread("ptr", v3)
			v46 = (v45 < v25)
			if v46 then
				v50, v51 = v45, v43
				_dispatchPc = 21
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 20 then
			v47 = luaL_prepbuffer(v3)
			v48 = mread("u8", v42)
			v49 = mread("ptr", v3)
			v50, v51 = v49, v48
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			v52 = (v50 + 1)
			mwrite("ptr", v3, v52)
			mwrite("u8", v50, v51)
			v74lo, v74hi = v41lo, v41hi
			_dispatchPc = 29
		elseif _dispatchPc == 22 then
			v53lo, v53hi = bit32.band(v41lo + 1, 0xFFFFFFFF), bit32.band(v41hi + 0 + (v41lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v54 = __ctype_b_loc()
			v55 = mread("ptr", v54)
			v56 = (v35 + (bit32.bxor(v53lo, 2147483648) - 2147483648))
			v57 = mread("u8", v56)
			v58lo, v58hi = v57, 0
			v59 = (v55 + (bit32.bxor(v58lo, 2147483648) - 2147483648) * 2)
			v60 = mread("u16", v59)
			v61 = bit32.band(v60, 2048)
			v62 = (v61 == 0)
			if v62 then
				_dispatchPc = 26
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			v71 = (v57 == 48)
			if v71 then
				_dispatchPc = 25
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			v72 = bit32.band(bit32.arshift(bit32.lshift(v57, 24), 24), 4294967295)
			v73 = bit32.band((v72 + 4294967247), 4294967295)
			push_onecapture(v2, v73, v27, v29)
			luaL_addvalue(v3)
			v74lo, v74hi = v53lo, v53hi
			_dispatchPc = 29
		elseif _dispatchPc == 25 then
			luaL_addlstring(v3, v27, v40lo, v40hi)
			v74lo, v74hi = v53lo, v53hi
			_dispatchPc = 29
		elseif _dispatchPc == 26 then
			v63 = mread("ptr", v3)
			v64 = (v63 < v25)
			if v64 then
				v68, v69 = v63, v57
				_dispatchPc = 28
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 27 then
			v65 = luaL_prepbuffer(v3)
			v66 = mread("u8", v56)
			v67 = mread("ptr", v3)
			v68, v69 = v67, v66
			_dispatchPc = 28
		elseif _dispatchPc == 28 then
			v70 = (v68 + 1)
			mwrite("ptr", v3, v70)
			mwrite("u8", v68, v69)
			v74lo, v74hi = v53lo, v53hi
			_dispatchPc = 29
		elseif _dispatchPc == 29 then
			v75lo, v75hi = bit32.band(v74lo + 1, 0xFFFFFFFF), bit32.band(v74hi + 0 + (v74lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v76lo, v76hi = mread("u32", v0), mread("u32", (v0 + 4))
			v77 = (v75hi < v76hi or (v75hi == v76hi and v75lo < v76lo))
			if v77 then
				v41lo, v41hi = v75lo, v75hi
				_dispatchPc = 18
			else
				_dispatchPc = 30
			end
		elseif _dispatchPc == 30 then
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 36
		elseif _dispatchPc == 31 then
			__v[212] = lua_toboolean(v32, 4294967295)
			__v[214] = (__v[212] == 0)
			if __v[214] then
				_dispatchPc = 34
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 32 then
			__v[222] = lua_isstring(v32, 4294967295)
			__v[224] = (__v[222] == 0)
			if __v[224] then
				_dispatchPc = 33
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 33 then
			__v[226] = lua_type(v32, 4294967295)
			__v[228] = lua_typename(v32, __v[226])
			__v[230] = luaL_error(v32, _str_38, __v[228])
			_dispatchPc = 35
		elseif _dispatchPc == 34 then
			lua_settop(v32, 4294967294)
			__v[216], __v[217] = v29, 0
			__v[218], __v[219] = v27, 0
			__v[220], __v[221] = bit32.band(__v[216] - __v[218], 0xFFFFFFFF), bit32.band(__v[217] - __v[219] - (__v[216] < __v[218] and 1 or 0), 0xFFFFFFFF)
			lua_pushlstring(v32, v27, __v[220], __v[221])
			_dispatchPc = 35
		elseif _dispatchPc == 35 then
			luaL_addvalue(v3)
			_dispatchPc = 36
		elseif _dispatchPc == 36 then
			__v[232] = (v29 > v27)
			if __v[232] then
				__v[256], __v[258] = v31, v29
				_dispatchPc = 41
			else
				__v[234] = v31
				_dispatchPc = 37
			end
		elseif _dispatchPc == 37 then
			__v[236] = mread("ptr", v21)
			__v[238] = (v27 < __v[236])
			if __v[238] then
				_dispatchPc = 38
			else
				__v[260], __v[262] = __v[234], v27
				_dispatchPc = 42
			end
		elseif _dispatchPc == 38 then
			__v[240] = mread("ptr", v3)
			__v[242] = (__v[240] < v25)
			if __v[242] then
				__v[248] = __v[240]
				_dispatchPc = 40
			else
				_dispatchPc = 39
			end
		elseif _dispatchPc == 39 then
			__v[244] = luaL_prepbuffer(v3)
			__v[246] = mread("ptr", v3)
			__v[248] = __v[246]
			_dispatchPc = 40
		elseif _dispatchPc == 40 then
			__v[250] = (v27 + 1)
			__v[252] = mread("u8", v27)
			__v[254] = (__v[248] + 1)
			mwrite("ptr", v3, __v[254])
			mwrite("u8", __v[248], __v[252])
			__v[256], __v[258] = __v[234], __v[250]
			_dispatchPc = 41
		elseif _dispatchPc == 41 then
			if v12 then
				__v[260], __v[262] = __v[256], __v[258]
				_dispatchPc = 42
			else
				v26, v27 = __v[256], __v[258]
				_dispatchPc = 3
			end
		elseif _dispatchPc == 42 then
			__v[264] = mread("ptr", v21)
			__v[266], __v[267] = __v[264], 0
			__v[268], __v[269] = __v[262], 0
			__v[270], __v[271] = bit32.band(__v[266] - __v[268], 0xFFFFFFFF), bit32.band(__v[267] - __v[269] - (__v[266] < __v[268] and 1 or 0), 0xFFFFFFFF)
			luaL_addlstring(v3, __v[262], __v[270], __v[271])
			luaL_pushresult(v3)
			__v[272], __v[273] = __v[260], bit32.arshift(__v[260], 31)
			lua_pushinteger(a0, __v[272], __v[273])
			llvm_lifetime_end_p0(v3)
			llvm_lifetime_end_p0(v2)
			llvm_lifetime_end_p0(v1)
			return 2
		end
	end
end
_functab[516] = str_gsub
mwrite("u32", _mfunctab + 1700, 516)

-- i32 (ptr)
function str_len(a0: ptr): number
	local v0: ptr, v1: ptr, v2lo: number, v2hi: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	llvm_lifetime_start_p0(v0)
	v1 = luaL_checklstring(a0, 1, v0)
	v2lo, v2hi = mread("u32", v0), mread("u32", (v0 + 4))
	lua_pushinteger(a0, v2lo, v2hi)
	llvm_lifetime_end_p0(v0)
	return 1
end
_functab[517] = str_len
mwrite("u32", _mfunctab + 1704, 517)

-- i32 (ptr)
function str_lower(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: boolean, v5: ptr, v6lo: number, v6hi: number, v7: ptr, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: number, v16lo: number, v16hi: number, v17: ptr, v18: number, v19: number, v20: ptr, v21lo: number, v21hi: number, v22lo: number, v22hi: number, v23: boolean
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 8216
	llvm_lifetime_start_p0(v0)
	llvm_lifetime_start_p0(v1)
	v2 = luaL_checklstring(a0, 1, v0)
	luaL_buffinit(a0, v1)
	v3lo, v3hi = mread("u32", v0), mread("u32", (v0 + 4))
	v4 = (v3lo == 0 and v3hi == 0)
	if v4 then
	else
		v5 = (v1 + 8216)
		v6lo, v6hi = 0, 0
		repeat
			v7 = mread("ptr", v1)
			v8 = (v7 < v5)
			if v8 then
				v11 = v7
			else
				v9 = luaL_prepbuffer(v1)
				v10 = mread("ptr", v1)
				v11 = v10
			end
			v12 = __ctype_tolower_loc()
			v13 = mread("ptr", v12)
			v14 = (v2 + (bit32.bxor(v6lo, 2147483648) - 2147483648))
			v15 = mread("u8", v14)
			v16lo, v16hi = v15, 0
			v17 = (v13 + (bit32.bxor(v16lo, 2147483648) - 2147483648) * 4)
			v18 = mread("u32", v17)
			v19 = bit32.band(v18, 255)
			v20 = (v11 + 1)
			mwrite("ptr", v1, v20)
			mwrite("u8", v11, v19)
			v21lo, v21hi = bit32.band(v6lo + 1, 0xFFFFFFFF), bit32.band(v6hi + 0 + (v6lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v22lo, v22hi = mread("u32", v0), mread("u32", (v0 + 4))
			v23 = (v21hi < v22hi or (v21hi == v22hi and v21lo < v22lo))
			if v23 then
				v6lo, v6hi = v21lo, v21hi
			else
			end
		until not (v23)
	end
	luaL_pushresult(v1)
	llvm_lifetime_end_p0(v1)
	llvm_lifetime_end_p0(v0)
	return 1
end
_functab[518] = str_lower
mwrite("u32", _mfunctab + 1708, 518)

-- i32 (ptr)
function str_match(a0: ptr): number
	local v0: number
	v0 = str_find_aux(a0, 0)
	return v0
end
_functab[519] = str_match
mwrite("u32", _mfunctab + 1712, 519)

-- i32 (ptr)
function str_rep(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: number, v5: boolean, v6: number, v7: number, v8lo: number, v8hi: number, v9: boolean
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 8216
	llvm_lifetime_start_p0(v0)
	llvm_lifetime_start_p0(v1)
	v2 = luaL_checklstring(a0, 1, v0)
	v3lo, v3hi = luaL_checkinteger(a0, 2)
	v4 = bit32.band(v3lo, 4294967295)
	luaL_buffinit(a0, v1)
	v5 = ((bit32.bxor(v4, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
	if v5 then
		v6 = v4
		while true do
			v7 = bit32.band((v6 + 4294967295), 4294967295)
			v8lo, v8hi = mread("u32", v0), mread("u32", (v0 + 4))
			luaL_addlstring(v1, v2, v8lo, v8hi)
			v9 = (v6 > 1)
			if not (v9) then
				break
			end
			v6 = v7
		end
	end
	luaL_pushresult(v1)
	llvm_lifetime_end_p0(v1)
	llvm_lifetime_end_p0(v0)
	return 1
end
_functab[520] = str_rep
mwrite("u32", _mfunctab + 1716, 520)

-- i32 (ptr)
function str_reverse(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4lo: number, v4hi: number, v5: boolean, v6: ptr, v7lo: number, v7hi: number, v8: ptr, v9: boolean, v10: ptr, v11lo: number, v11hi: number, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16: number, v17: ptr, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20: boolean
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 8216
	llvm_lifetime_start_p0(v0)
	llvm_lifetime_start_p0(v1)
	v2 = luaL_checklstring(a0, 1, v0)
	luaL_buffinit(a0, v1)
	v3lo, v3hi = mread("u32", v0), mread("u32", (v0 + 4))
	v4lo, v4hi = bit32.band(v3lo + 4294967295, 0xFFFFFFFF), bit32.band(v3hi + 4294967295 + (v3lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	mwrite("u32", v0, v4lo)
	mwrite("u32", (v0 + 4), v4hi)
	v5 = (v3lo == 0 and v3hi == 0)
	if v5 then
	else
		v6 = (v1 + 8216)
		v7lo, v7hi = v4lo, v4hi
		repeat
			v8 = mread("ptr", v1)
			v9 = (v8 < v6)
			if v9 then
				v13, v14lo, v14hi = v8, v7lo, v7hi
			else
				v10 = luaL_prepbuffer(v1)
				v11lo, v11hi = mread("u32", v0), mread("u32", (v0 + 4))
				v12 = mread("ptr", v1)
				v13, v14lo, v14hi = v12, v11lo, v11hi
			end
			v15 = (v2 + (bit32.bxor(v14lo, 2147483648) - 2147483648))
			v16 = mread("u8", v15)
			v17 = (v13 + 1)
			mwrite("ptr", v1, v17)
			mwrite("u8", v13, v16)
			v18lo, v18hi = mread("u32", v0), mread("u32", (v0 + 4))
			v19lo, v19hi = bit32.band(v18lo + 4294967295, 0xFFFFFFFF), bit32.band(v18hi + 4294967295 + (v18lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v0, v19lo)
			mwrite("u32", (v0 + 4), v19hi)
			v20 = (v18lo == 0 and v18hi == 0)
			if not (v20) then
				v7lo, v7hi = v19lo, v19hi
			else
			end
		until v20
	end
	luaL_pushresult(v1)
	llvm_lifetime_end_p0(v1)
	llvm_lifetime_end_p0(v0)
	return 1
end
_functab[521] = str_reverse
mwrite("u32", _mfunctab + 1720, 521)

-- i32 (ptr)
function str_sub(a0: ptr): number
	local v0: ptr, v1: ptr, v2lo: number, v2hi: number, v3lo: number, v3hi: number, v4: boolean, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10: boolean, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17: boolean, v18: ptr, v19: ptr, v20lo: number, v20hi: number, v21lo: number, v21hi: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	llvm_lifetime_start_p0(v0)
	v1 = luaL_checklstring(a0, 1, v0)
	v2lo, v2hi = luaL_checkinteger(a0, 2)
	v3lo, v3hi = mread("u32", v0), mread("u32", (v0 + 4))
	v4 = (bit32.bxor(v2hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v2hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v2lo < 0))
	v5lo, v5hi = bit32.band(v3lo + 1, 0xFFFFFFFF), bit32.band(v3hi + 0 + (v3lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	v6lo, v6hi = (if v4 then v5lo else 0), (if v4 then v5hi else 0)
	v7lo, v7hi = bit32.band(v6lo + v2lo, 0xFFFFFFFF), bit32.band(v6hi + v2hi + (v6lo + v2lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	v8lo, v8hi = luaL_optinteger(a0, 3, 4294967295, 4294967295)
	v9lo, v9hi = mread("u32", v0), mread("u32", (v0 + 4))
	v10 = (bit32.bxor(v8hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v8hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v8lo < 0))
	v11lo, v11hi = bit32.band(v9lo + 1, 0xFFFFFFFF), bit32.band(v9hi + 0 + (v9lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	v12lo, v12hi = (if v10 then v11lo else 0), (if v10 then v11hi else 0)
	v13lo, v13hi = bit32.band(v12lo + v8lo, 0xFFFFFFFF), bit32.band(v12hi + v8hi + (v12lo + v8lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	v14lo, v14hi = llvm_smax_i64(v13lo, v13hi, 0, 0)
	v15lo, v15hi = llvm_smax_i64(v7lo, v7hi, 1, 0)
	v16lo, v16hi = llvm_smin_i64(v14lo, v14hi, v9lo, v9hi)
	v17 = (bit32.bxor(v15hi, 0x80000000) > bit32.bxor(v16hi, 0x80000000) or (bit32.bxor(v15hi, 0x80000000) == bit32.bxor(v16hi, 0x80000000) and v15lo > v16lo))
	if v17 then
		lua_pushlstring(a0, _str_39, 0, 0)
	else
		v18 = (v1 + (bit32.bxor(v15lo, 2147483648) - 2147483648))
		v19 = (v18 - 1)
		v20lo, v20hi = bit32.band(v16lo - v15lo, 0xFFFFFFFF), bit32.band(v16hi - v15hi - (v16lo < v15lo and 1 or 0), 0xFFFFFFFF)
		v21lo, v21hi = bit32.band(v20lo + 1, 0xFFFFFFFF), bit32.band(v20hi + 0 + (v20lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
		lua_pushlstring(a0, v19, v21lo, v21hi)
	end
	llvm_lifetime_end_p0(v0)
	return 1
end
_functab[522] = str_sub
mwrite("u32", _mfunctab + 1724, 522)

-- i32 (ptr)
function str_upper(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: boolean, v5: ptr, v6lo: number, v6hi: number, v7: ptr, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: number, v16lo: number, v16hi: number, v17: ptr, v18: number, v19: number, v20: ptr, v21lo: number, v21hi: number, v22lo: number, v22hi: number, v23: boolean
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 8216
	llvm_lifetime_start_p0(v0)
	llvm_lifetime_start_p0(v1)
	v2 = luaL_checklstring(a0, 1, v0)
	luaL_buffinit(a0, v1)
	v3lo, v3hi = mread("u32", v0), mread("u32", (v0 + 4))
	v4 = (v3lo == 0 and v3hi == 0)
	if v4 then
	else
		v5 = (v1 + 8216)
		v6lo, v6hi = 0, 0
		repeat
			v7 = mread("ptr", v1)
			v8 = (v7 < v5)
			if v8 then
				v11 = v7
			else
				v9 = luaL_prepbuffer(v1)
				v10 = mread("ptr", v1)
				v11 = v10
			end
			v12 = __ctype_toupper_loc()
			v13 = mread("ptr", v12)
			v14 = (v2 + (bit32.bxor(v6lo, 2147483648) - 2147483648))
			v15 = mread("u8", v14)
			v16lo, v16hi = v15, 0
			v17 = (v13 + (bit32.bxor(v16lo, 2147483648) - 2147483648) * 4)
			v18 = mread("u32", v17)
			v19 = bit32.band(v18, 255)
			v20 = (v11 + 1)
			mwrite("ptr", v1, v20)
			mwrite("u8", v11, v19)
			v21lo, v21hi = bit32.band(v6lo + 1, 0xFFFFFFFF), bit32.band(v6hi + 0 + (v6lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v22lo, v22hi = mread("u32", v0), mread("u32", (v0 + 4))
			v23 = (v21hi < v22hi or (v21hi == v22hi and v21lo < v22lo))
			if v23 then
				v6lo, v6hi = v21lo, v21hi
			else
			end
		until not (v23)
	end
	luaL_pushresult(v1)
	llvm_lifetime_end_p0(v1)
	llvm_lifetime_end_p0(v0)
	return 1
end
_functab[523] = str_upper
mwrite("u32", _mfunctab + 1728, 523)

-- i32 (ptr, ptr, i64, ptr)
function writer(a0: ptr, a1: ptr, loa2: number, hia2: number, a3: ptr): number
	luaL_addlstring(a3, a1, loa2, hia2)
	return 0
end
_functab[524] = writer
mwrite("u32", _mfunctab + 1732, 524)

-- i32 (ptr, i32)
function str_find_aux(a0: ptr, a1: number): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7: boolean, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10lo: number, v10hi: number, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14: boolean, v15lo: number, v15hi: number, v16: boolean, v17: number, v18: boolean, v19: ptr, v20: boolean, v21lo: number, v21hi: number, v22: ptr, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25lo: number, v25hi: number, v26: boolean, v27: boolean, v28lo: number, v28hi: number, v29lo: number, v29hi: number, v30: boolean, v31: number, v32: number, v33: ptr, v34lo: number, v34hi: number, v35: ptr, v36: ptr, v37: boolean, v38: ptr, v39: number, v40: boolean, v41lo: number, v41hi: number, v42lo: number, v42hi: number, v43lo: number, v43hi: number, v44lo: number, v44hi: number, v45: boolean, v46: boolean, v47: ptr, v48lo: number, v48hi: number, v49lo: number, v49hi: number, v50lo: number, v50hi: number, v51lo: number, v51hi: number, v52lo: number, v52hi: number, v53lo: number, v53hi: number, v54lo: number, v54hi: number, v55: number, v56: boolean, v57lo: number, v57hi: number, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: ptr, v65: ptr, v66: boolean, v67lo: number, v67hi: number, v68lo: number, v68hi: number, v69lo: number, v69hi: number, v70lo: number, v70hi: number, v71lo: number, v71hi: number, v72lo: number, v72hi: number, v73: number, v74: ptr, v75: boolean, v76: number, v77: number, v78: boolean, v79: number, v80: number, v81: boolean, v82: boolean, v83: boolean, v84: number, v85: ptr, v86: boolean, v87: number, v88: number, v89: boolean, v90: ptr, v91: boolean, v92: ptr, v93: number, v94: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v1 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v2 = _msp
			_msp += 544
			llvm_lifetime_start_p0(v0)
			llvm_lifetime_start_p0(v1)
			v3 = luaL_checklstring(a0, 1, v0)
			v4 = luaL_checklstring(a0, 2, v1)
			v5lo, v5hi = luaL_optinteger(a0, 3, 1, 0)
			v6lo, v6hi = mread("u32", v0), mread("u32", (v0 + 4))
			v7 = (bit32.bxor(v5hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v5hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v5lo < 0))
			v8lo, v8hi = bit32.band(v6lo + 1, 0xFFFFFFFF), bit32.band(v6hi + 0 + (v6lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v9lo, v9hi = (if v7 then v8lo else 0), (if v7 then v8hi else 0)
			v10lo, v10hi = bit32.band(v9lo + v5lo, 0xFFFFFFFF), bit32.band(v9hi + v5hi + (v9lo + v5lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v11lo, v11hi = llvm_smax_i64(v10lo, v10hi, 0, 0)
			v12lo, v12hi = bit32.band(v11lo + 4294967295, 0xFFFFFFFF), bit32.band(v11hi + 4294967295 + (v11lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v13lo, v13hi = llvm_umin_i64(v12lo, v12hi, v6lo, v6hi)
			v14 = (bit32.bxor(v10hi, 0x80000000) > bit32.bxor(0, 0x80000000) or (bit32.bxor(v10hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v10lo > 0))
			v15lo, v15hi = (if v14 then v13lo else 0), (if v14 then v13hi else 0)
			v16 = (a1 == 0)
			if v16 then
				v54lo, v54hi = v6lo, v6hi
				_dispatchPc = 13
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v17 = lua_toboolean(a0, 4)
			v18 = (v17 == 0)
			if v18 then
				_dispatchPc = 2
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 2 then
			v19 = strpbrk(v4, _str_19)
			v20 = (v19 == 0)
			if v20 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v21lo, v21hi = mread("u32", v0), mread("u32", (v0 + 4))
			v54lo, v54hi = v21lo, v21hi
			_dispatchPc = 13
		elseif _dispatchPc == 4 then
			v22 = (v3 + (bit32.bxor(v15lo, 2147483648) - 2147483648))
			v23lo, v23hi = mread("u32", v0), mread("u32", (v0 + 4))
			v24lo, v24hi = bit32.band(v23lo - v15lo, 0xFFFFFFFF), bit32.band(v23hi - v15hi - (v23lo < v15lo and 1 or 0), 0xFFFFFFFF)
			v25lo, v25hi = mread("u32", v1), mread("u32", (v1 + 4))
			v26 = (v25lo == 0 and v25hi == 0)
			if v26 then
				_dispatchPc = 11
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v27 = (v25hi > v24hi or (v25hi == v24hi and v25lo > v24lo))
			if v27 then
				_dispatchPc = 25
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v28lo, v28hi = bit32.band(v25lo + 4294967295, 0xFFFFFFFF), bit32.band(v25hi + 4294967295 + (v25lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v29lo, v29hi = bit32.band(v24lo - v28lo, 0xFFFFFFFF), bit32.band(v24hi - v28hi - (v24lo < v28lo and 1 or 0), 0xFFFFFFFF)
			v30 = (v29lo == 0 and v29hi == 0)
			if v30 then
				_dispatchPc = 25
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v31 = mread("u8", v4)
			v32 = bit32.band(bit32.arshift(bit32.lshift(v31, 24), 24), 4294967295)
			v33 = (v4 + 1)
			v34lo, v34hi, v35 = v29lo, v29hi, v22
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			v36 = memchr(v35, v32, v34lo, v34hi)
			v37 = (v36 == 0)
			if v37 then
				_dispatchPc = 25
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v38 = (v36 + 1)
			v39 = bcmp(v38, v33, v28lo, v28hi)
			v40 = (v39 == 0)
			if v40 then
				v47 = v36
				_dispatchPc = 12
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v41lo, v41hi = v38, 0
			v42lo, v42hi = v35, 0
			v43lo, v43hi = bit32.band(v34lo + v42lo, 0xFFFFFFFF), bit32.band(v34hi + v42hi + (v34lo + v42lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v44lo, v44hi = bit32.band(v43lo - v41lo, 0xFFFFFFFF), bit32.band(v43hi - v41hi - (v43lo < v41lo and 1 or 0), 0xFFFFFFFF)
			v45 = (v44lo == 0 and v44hi == 0)
			if v45 then
				_dispatchPc = 25
			else
				v34lo, v34hi, v35 = v44lo, v44hi, v38
				_dispatchPc = 8
			end
		elseif _dispatchPc == 11 then
			v46 = (v3 == 0)
			if v46 then
				_dispatchPc = 25
			else
				v47 = v22
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			v48lo, v48hi = v47, 0
			v49lo, v49hi = v3, 0
			v50lo, v50hi = bit32.band(v48lo - v49lo, 0xFFFFFFFF), bit32.band(v48hi - v49hi - (v48lo < v49lo and 1 or 0), 0xFFFFFFFF)
			v51lo, v51hi = bit32.band(v50lo + 1, 0xFFFFFFFF), bit32.band(v50hi + 0 + (v50lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			lua_pushinteger(a0, v51lo, v51hi)
			v52lo, v52hi = mread("u32", v1), mread("u32", (v1 + 4))
			v53lo, v53hi = bit32.band(v50lo + v52lo, 0xFFFFFFFF), bit32.band(v50hi + v52hi + (v50lo + v52lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			lua_pushinteger(a0, v53lo, v53hi)
			v94 = 2
			_dispatchPc = 26
		elseif _dispatchPc == 13 then
			llvm_lifetime_start_p0(v2)
			v55 = mread("u8", v4)
			v56 = (v55 == 94)
			v57lo, v57hi = (v56 and 1 or 0), 0
			v58 = (v4 + (bit32.bxor(v57lo, 2147483648) - 2147483648))
			v59 = (v3 + (bit32.bxor(v15lo, 2147483648) - 2147483648))
			v60 = (v2 + 16)
			mwrite("ptr", v60, a0)
			mwrite("ptr", v2, v3)
			v61 = (v3 + (bit32.bxor(v54lo, 2147483648) - 2147483648))
			v62 = (v2 + 8)
			mwrite("ptr", v62, v61)
			v63 = (v2 + 24)
			v64 = v59
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			mwrite("u32", v63, 0)
			v65 = match(v2, v64, v58)
			v66 = (v65 == 0)
			if v66 then
				_dispatchPc = 22
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 15 then
			if v16 then
				_dispatchPc = 19
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v67lo, v67hi = v64, 0
			v68lo, v68hi = v3, 0
			v69lo, v69hi = bit32.band(v67lo - v68lo, 0xFFFFFFFF), bit32.band(v67hi - v68hi - (v67lo < v68lo and 1 or 0), 0xFFFFFFFF)
			v70lo, v70hi = bit32.band(v69lo + 1, 0xFFFFFFFF), bit32.band(v69hi + 0 + (v69lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			lua_pushinteger(a0, v70lo, v70hi)
			v71lo, v71hi = v65, 0
			v72lo, v72hi = bit32.band(v71lo - v68lo, 0xFFFFFFFF), bit32.band(v71hi - v68hi - (v71lo < v68lo and 1 or 0), 0xFFFFFFFF)
			lua_pushinteger(a0, v72lo, v72hi)
			v73 = mread("u32", v63)
			v74 = mread("ptr", v60)
			luaL_checkstack(v74, v73, _str_21)
			v75 = ((bit32.bxor(v73, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v75 then
				v76 = 0
				_dispatchPc = 17
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 17 then
			push_onecapture(v2, v76, 0, 0)
			v77 = bit32.band((v76 + 1), 4294967295)
			v78 = (v77 == v73)
			if v78 then
				_dispatchPc = 18
			else
				v76 = v77
				_dispatchPc = 17
			end
		elseif _dispatchPc == 18 then
			v79 = bit32.band((v73 + 2), 4294967295)
			v93 = v79
			_dispatchPc = 21
		elseif _dispatchPc == 19 then
			v80 = mread("u32", v63)
			v81 = (v80 == 0)
			v82 = (v64 ~= 0)
			v83 = (v82 and v81)
			v84 = (if v83 then 1 else v80)
			v85 = mread("ptr", v60)
			luaL_checkstack(v85, v84, _str_21)
			v86 = ((bit32.bxor(v84, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v86 then
				v87 = 0
				_dispatchPc = 20
			else
				v93 = v80
				_dispatchPc = 21
			end
		elseif _dispatchPc == 20 then
			push_onecapture(v2, v87, v64, v65)
			v88 = bit32.band((v87 + 1), 4294967295)
			v89 = (v88 == v84)
			if v89 then
				v93 = v84
				_dispatchPc = 21
			else
				v87 = v88
				_dispatchPc = 20
			end
		elseif _dispatchPc == 21 then
			llvm_lifetime_end_p0(v2)
			v94 = v93
			_dispatchPc = 26
		elseif _dispatchPc == 22 then
			v90 = mread("ptr", v62)
			v91 = (v64 < v90)
			if v91 then
				_dispatchPc = 23
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 23 then
			v92 = (v64 + 1)
			if v56 then
				_dispatchPc = 24
			else
				v64 = v92
				_dispatchPc = 14
			end
		elseif _dispatchPc == 24 then
			llvm_lifetime_end_p0(v2)
			_dispatchPc = 25
		elseif _dispatchPc == 25 then
			lua_pushnil(a0)
			v94 = 1
			_dispatchPc = 26
		elseif _dispatchPc == 26 then
			llvm_lifetime_end_p0(v1)
			llvm_lifetime_end_p0(v0)
			return v94
		end
	end
end
_functab[525] = str_find_aux
mwrite("u32", _mfunctab + 1736, 525)

-- ptr (ptr, ptr, ptr)
function match(a0: ptr, a1: ptr, a2: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: number, v11: ptr, v12: number, v13: boolean, v14: ptr, v15: number, v16: boolean, v17: ptr, v18: number, v19lo: number, v19hi: number, v20: ptr, v21: ptr, v22: number, v23: ptr, v24: boolean, v25: number, v26: number, v27: number, v28: boolean, v29: ptr, v30: number, v31lo: number, v31hi: number, v32: ptr, v33: ptr, v34: number, v35: ptr, v36: boolean, v37: number, v38: number, v39: ptr, v40: number, v41: boolean, v42lo: number, v42hi: number, v43: boolean, v44lo: number, v44hi: number, v45lo: number, v45hi: number, v46: ptr, v47: ptr, v48lo: number, v48hi: number, v49: boolean, v50: number, v51: ptr, v52: number, v53: number, v54lo: number, v54hi: number, v55: ptr, v56: ptr, v57lo: number, v57hi: number, v58lo: number, v58hi: number, v59lo: number, v59hi: number, v60: ptr, v61: ptr, v62: boolean, v63: ptr, v64: number, v65: ptr, v66: number, v67: boolean, v68: ptr, v69: number, v70: boolean, v71: ptr, v72: number, v73: number, v74: number, v75: number, v76: boolean, v77: ptr, v78: number, v79: ptr, v80: ptr, v81: boolean, v82: ptr, v83: number, v84: ptr, v85: number, v86: boolean, v87: number, v88: boolean, v89: boolean, v90: number, v91: number, v92: number, v93: ptr, v94: boolean, v95: ptr, v96: ptr, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 16)
			v1 = (a0 + 8)
			v2 = (a0 + 24)
			v3 = (a0 + 32)
			v4, v5 = a2, a1
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			v6 = (v5 - 1)
			v7 = (v5 + 1)
			v8 = v4
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v9 = v8
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v10 = mread("u8", v9)
			if v10 == 40 then
				_dispatchPc = 71
			elseif v10 == 41 then
				_dispatchPc = 64
			elseif v10 == 37 then
				_dispatchPc = 6
			elseif v10 == 0 then
				__v[918] = v5
				_dispatchPc = 167
			elseif v10 == 36 then
				_dispatchPc = 4
			else
				_dispatchPc = 80
			end
		elseif _dispatchPc == 4 then
			__v[464] = (v9 + 1)
			__v[466] = mread("u8", __v[464])
			__v[468] = (__v[466] == 0)
			if __v[468] then
				_dispatchPc = 5
			else
				__v[530], __v[532] = __v[464], __v[464]
				_dispatchPc = 88
			end
		elseif _dispatchPc == 5 then
			__v[470] = mread("ptr", v1)
			__v[472] = (v5 == __v[470])
			__v[474] = (if __v[472] then v5 else 0)
			__v[918] = __v[474]
			_dispatchPc = 167
		elseif _dispatchPc == 6 then
			v63 = (v9 + 1)
			v64 = mread("u8", v63)
			if v64 == 98 then
				_dispatchPc = 43
			elseif v64 == 102 then
				_dispatchPc = 7
			else
				_dispatchPc = 53
			end
		elseif _dispatchPc == 7 then
			v99 = (v9 + 2)
			__v[200] = mread("u8", v99)
			__v[202] = (__v[200] == 91)
			if __v[202] then
				_dispatchPc = 12
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			__v[206] = mread("ptr", v0)
			__v[208] = luaL_error(__v[206], _str_20)
			__v[210] = mread("u8", v99)
			__v[212] = (v9 + 3)
			if __v[210] == 37 then
				_dispatchPc = 9
			elseif __v[210] == 91 then
				__v[224] = __v[212]
				_dispatchPc = 13
			else
				__v[270], __v[272] = __v[212], __v[212]
				_dispatchPc = 20
			end
		elseif _dispatchPc == 9 then
			__v[214] = mread("u8", __v[212])
			__v[216] = (__v[214] == 0)
			if __v[216] then
				_dispatchPc = 10
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 10 then
			__v[218] = mread("ptr", v0)
			__v[220] = luaL_error(__v[218], _str_24)
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			__v[222] = (v9 + 4)
			__v[270], __v[272] = __v[212], __v[222]
			_dispatchPc = 20
		elseif _dispatchPc == 12 then
			__v[204] = (v9 + 3)
			__v[224] = __v[204]
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			__v[226] = mread("u8", __v[224])
			__v[228] = (__v[226] == 94)
			__v[230] = (v9 + 4)
			__v[232] = (if __v[228] then __v[230] else __v[224])
			__v[234] = mread("u8", __v[232])
			__v[236], __v[238] = __v[234], __v[232]
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			__v[240] = (__v[236] == 0)
			if __v[240] then
				_dispatchPc = 15
			else
				__v[248] = __v[236]
				_dispatchPc = 16
			end
		elseif _dispatchPc == 15 then
			__v[242] = mread("ptr", v0)
			__v[244] = luaL_error(__v[242], _str_25)
			__v[246] = mread("u8", __v[238])
			__v[248] = __v[246]
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			__v[250] = (__v[238] + 1)
			__v[252] = (__v[248] == 37)
			if __v[252] then
				_dispatchPc = 17
			else
				__v[262] = __v[250]
				_dispatchPc = 18
			end
		elseif _dispatchPc == 17 then
			__v[254] = mread("u8", __v[250])
			__v[256] = (__v[254] == 0)
			__v[258] = (__v[238] + 2)
			__v[260] = (if __v[256] then __v[250] else __v[258])
			__v[262] = __v[260]
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			__v[264] = mread("u8", __v[262])
			__v[266] = (__v[264] == 93)
			if __v[266] then
				_dispatchPc = 19
			else
				__v[236], __v[238] = __v[264], __v[262]
				_dispatchPc = 14
			end
		elseif _dispatchPc == 19 then
			__v[268] = (__v[262] + 1)
			__v[270], __v[272] = __v[224], __v[268]
			_dispatchPc = 20
		elseif _dispatchPc == 20 then
			__v[274] = mread("ptr", a0)
			__v[276] = (v5 == __v[274])
			if __v[276] then
				__v[282] = 0
				_dispatchPc = 22
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			__v[278] = mread("u8", v6)
			__v[280] = __v[278]
			__v[282] = __v[280]
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			__v[284] = (__v[272] - 1)
			__v[286] = mread("u8", __v[270])
			__v[288] = (__v[286] == 94)
			__v[290] = (if __v[288] then __v[270] else v99)
			__v[292] = (__v[288] ~= true)
			__v[294] = (__v[290] + 1)
			__v[296] = (__v[294] < __v[284])
			if __v[296] then
				_dispatchPc = 23
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 23 then
			__v[298] = bit32.band(__v[282], 255)
			__v[300], __v[302] = __v[294], __v[290]
			_dispatchPc = 24
		elseif _dispatchPc == 24 then
			__v[304] = mread("u8", __v[300])
			__v[306] = (__v[304] == 37)
			__v[308] = (__v[302] + 2)
			__v[310] = mread("u8", __v[308])
			if __v[306] then
				_dispatchPc = 30
			else
				_dispatchPc = 25
			end
		elseif _dispatchPc == 25 then
			__v[318] = (__v[310] == 45)
			if __v[318] then
				_dispatchPc = 26
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 26 then
			__v[320] = (__v[302] + 3)
			__v[322] = (__v[320] < __v[284])
			if __v[322] then
				_dispatchPc = 28
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 27 then
			__v[332] = __v[304]
			__v[334] = (__v[282] == __v[332])
			if __v[334] then
				__v[342] = __v[292]
				_dispatchPc = 32
			else
				__v[336] = __v[300]
				_dispatchPc = 31
			end
		elseif _dispatchPc == 28 then
			__v[324] = __v[304]
			__v[326] = (__v[282] < __v[324])
			if __v[326] then
				__v[336] = __v[320]
				_dispatchPc = 31
			else
				_dispatchPc = 29
			end
		elseif _dispatchPc == 29 then
			__v[328] = mread("u8", __v[320])
			__v[330] = (__v[328] < __v[298])
			if __v[330] then
				__v[336] = __v[320]
				_dispatchPc = 31
			else
				__v[342] = __v[292]
				_dispatchPc = 32
			end
		elseif _dispatchPc == 30 then
			__v[312] = __v[310]
			__v[314] = match_class(__v[282], __v[312])
			__v[316] = (__v[314] == 0)
			if __v[316] then
				__v[336] = __v[308]
				_dispatchPc = 31
			else
				__v[342] = __v[292]
				_dispatchPc = 32
			end
		elseif _dispatchPc == 31 then
			__v[338] = (__v[336] + 1)
			__v[340] = (__v[338] < __v[284])
			if __v[340] then
				__v[300], __v[302] = __v[338], __v[336]
				_dispatchPc = 24
			else
				__v[342] = __v[288]
				_dispatchPc = 32
			end
		elseif _dispatchPc == 32 then
			if __v[342] then
				__v[918] = 0
				_dispatchPc = 167
			else
				_dispatchPc = 33
			end
		elseif _dispatchPc == 33 then
			__v[344] = mread("u8", v5)
			__v[346] = __v[344]
			__v[348], __v[350] = __v[294], __v[290]
			_dispatchPc = 34
		elseif _dispatchPc == 34 then
			__v[352] = mread("u8", __v[348])
			__v[354] = (__v[352] == 37)
			__v[356] = (__v[350] + 2)
			__v[358] = mread("u8", __v[356])
			if __v[354] then
				_dispatchPc = 40
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			__v[366] = (__v[358] == 45)
			if __v[366] then
				_dispatchPc = 36
			else
				_dispatchPc = 37
			end
		elseif _dispatchPc == 36 then
			__v[368] = (__v[350] + 3)
			__v[370] = (__v[368] < __v[284])
			if __v[370] then
				_dispatchPc = 38
			else
				_dispatchPc = 37
			end
		elseif _dispatchPc == 37 then
			__v[378] = (__v[344] == __v[352])
			if __v[378] then
				__v[386] = __v[292]
				_dispatchPc = 42
			else
				__v[380] = __v[348]
				_dispatchPc = 41
			end
		elseif _dispatchPc == 38 then
			__v[372] = (__v[344] < __v[352])
			if __v[372] then
				__v[380] = __v[368]
				_dispatchPc = 41
			else
				_dispatchPc = 39
			end
		elseif _dispatchPc == 39 then
			__v[374] = mread("u8", __v[368])
			__v[376] = (__v[374] < __v[344])
			if __v[376] then
				__v[380] = __v[368]
				_dispatchPc = 41
			else
				__v[386] = __v[292]
				_dispatchPc = 42
			end
		elseif _dispatchPc == 40 then
			__v[360] = __v[358]
			__v[362] = match_class(__v[346], __v[360])
			__v[364] = (__v[362] == 0)
			if __v[364] then
				__v[380] = __v[356]
				_dispatchPc = 41
			else
				__v[386] = __v[292]
				_dispatchPc = 42
			end
		elseif _dispatchPc == 41 then
			__v[382] = (__v[380] + 1)
			__v[384] = (__v[382] < __v[284])
			if __v[384] then
				__v[348], __v[350] = __v[382], __v[380]
				_dispatchPc = 34
			else
				__v[386] = __v[288]
				_dispatchPc = 42
			end
		elseif _dispatchPc == 42 then
			if __v[386] then
				v9 = __v[272]
				_dispatchPc = 3
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 43 then
			v65 = (v9 + 2)
			v66 = mread("u8", v65)
			v67 = (v66 == 0)
			if v67 then
				_dispatchPc = 45
			else
				_dispatchPc = 44
			end
		elseif _dispatchPc == 44 then
			v68 = (v9 + 3)
			v69 = mread("u8", v68)
			v70 = (v69 == 0)
			if v70 then
				_dispatchPc = 45
			else
				v74 = v66
				_dispatchPc = 46
			end
		elseif _dispatchPc == 45 then
			v71 = mread("ptr", v0)
			v72 = luaL_error(v71, _str_23)
			v73 = mread("u8", v65)
			v74 = v73
			_dispatchPc = 46
		elseif _dispatchPc == 46 then
			v75 = mread("u8", v5)
			v76 = (v75 == v74)
			if v76 then
				_dispatchPc = 47
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 47 then
			v77 = (v9 + 3)
			v78 = mread("u8", v77)
			v79 = mread("ptr", v1)
			v80 = (v5 + 1)
			v81 = (v80 < v79)
			if v81 then
				v82, v83, v84 = v80, 1, v5
				_dispatchPc = 48
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 48 then
			v85 = mread("u8", v82)
			v86 = (v85 == v78)
			if v86 then
				_dispatchPc = 50
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 49 then
			v89 = (v85 == v74)
			v90 = (v89 and 1 or 0)
			v91 = bit32.band((v83 + v90), 4294967295)
			v92 = v91
			_dispatchPc = 51
		elseif _dispatchPc == 50 then
			v87 = bit32.band((v83 + 4294967295), 4294967295)
			v88 = (v87 == 0)
			if v88 then
				_dispatchPc = 52
			else
				v92 = v87
				_dispatchPc = 51
			end
		elseif _dispatchPc == 51 then
			v93 = (v82 + 1)
			v94 = (v93 == v79)
			if v94 then
				__v[918] = 0
				_dispatchPc = 167
			else
				v82, v83, v84 = v93, v92, v82
				_dispatchPc = 48
			end
		elseif _dispatchPc == 52 then
			v95 = (v84 + 2)
			v96 = (v9 + 4)
			v97, v98 = v96, v95
			_dispatchPc = 169
		elseif _dispatchPc == 53 then
			__v[388] = (v9 + 1)
			__v[390] = __ctype_b_loc()
			__v[392] = mread("ptr", __v[390])
			__v[394], __v[395] = v64, 0
			__v[396] = (__v[392] + (bit32.bxor(__v[394], 2147483648) - 2147483648) * 2)
			__v[398] = mread("u16", __v[396])
			__v[400] = bit32.band(__v[398], 2048)
			__v[402] = (__v[400] == 0)
			if __v[402] then
				_dispatchPc = 61
			else
				_dispatchPc = 54
			end
		elseif _dispatchPc == 54 then
			__v[406] = v64
			__v[408] = bit32.band((__v[406] + 4294967247), 4294967295)
			__v[410] = (v64 < 49)
			if __v[410] then
				_dispatchPc = 57
			else
				_dispatchPc = 55
			end
		elseif _dispatchPc == 55 then
			__v[412] = mread("u32", v2)
			__v[414] = ((bit32.bxor(__v[408], 2147483648) - 2147483648) < (bit32.bxor(__v[412], 2147483648) - 2147483648))
			if __v[414] then
				_dispatchPc = 56
			else
				_dispatchPc = 57
			end
		elseif _dispatchPc == 56 then
			__v[416], __v[417] = __v[408], 0
			__v[418] = (a0 + (bit32.bxor(__v[416], 2147483648) - 2147483648) * 16)
			__v[420] = (__v[418] + 40)
			__v[422], __v[423] = mread("u32", __v[420]), mread("u32", (__v[420] + 4))
			__v[424] = (__v[422] == 4294967295 and __v[423] == 4294967295)
			if __v[424] then
				_dispatchPc = 57
			else
				__v[430] = __v[408]
				_dispatchPc = 58
			end
		elseif _dispatchPc == 57 then
			__v[426] = mread("ptr", v0)
			__v[428] = luaL_error(__v[426], _str_26)
			__v[430] = __v[428]
			_dispatchPc = 58
		elseif _dispatchPc == 58 then
			__v[432], __v[433] = __v[430], bit32.arshift(__v[430], 31)
			__v[434] = (v3 + (bit32.bxor(__v[432], 2147483648) - 2147483648) * 16)
			__v[436] = (__v[434] + 8)
			__v[438], __v[439] = mread("u32", __v[436]), mread("u32", (__v[436] + 4))
			__v[440] = mread("ptr", v1)
			__v[442], __v[443] = __v[440], 0
			__v[444], __v[445] = v5, 0
			__v[446], __v[447] = bit32.band(__v[442] - __v[444], 0xFFFFFFFF), bit32.band(__v[443] - __v[445] - (__v[442] < __v[444] and 1 or 0), 0xFFFFFFFF)
			__v[448] = (__v[447] < __v[439] or (__v[447] == __v[439] and __v[446] < __v[438]))
			if __v[448] then
				__v[918] = 0
				_dispatchPc = 167
			else
				_dispatchPc = 59
			end
		elseif _dispatchPc == 59 then
			__v[450] = mread("ptr", __v[434])
			__v[452] = bcmp(__v[450], v5, __v[438], __v[439])
			__v[454] = (__v[452] ~= 0)
			__v[456] = (v5 == 0)
			__v[458] = (if __v[454] then true else __v[456])
			if __v[458] then
				__v[918] = 0
				_dispatchPc = 167
			else
				_dispatchPc = 60
			end
		elseif _dispatchPc == 60 then
			__v[460] = (v5 + (bit32.bxor(__v[438], 2147483648) - 2147483648))
			__v[462] = (v9 + 2)
			v97, v98 = __v[462], __v[460]
			_dispatchPc = 169
		elseif _dispatchPc == 61 then
			__v[404] = (v64 == 0)
			if __v[404] then
				_dispatchPc = 62
			else
				_dispatchPc = 63
			end
		elseif _dispatchPc == 62 then
			__v[480] = mread("ptr", v0)
			__v[482] = luaL_error(__v[480], _str_24)
			_dispatchPc = 63
		elseif _dispatchPc == 63 then
			__v[484] = (v9 + 2)
			__v[530], __v[532] = __v[388], __v[484]
			_dispatchPc = 88
		elseif _dispatchPc == 64 then
			v39 = (v9 + 1)
			v40 = mread("u32", v2)
			v41 = ((bit32.bxor(v40, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v41 then
				_dispatchPc = 65
			else
				_dispatchPc = 68
			end
		elseif _dispatchPc == 65 then
			v42lo, v42hi = v40, 0
			v44lo, v44hi = v42lo, v42hi
			_dispatchPc = 66
		elseif _dispatchPc == 66 then
			v45lo, v45hi = bit32.band(v44lo + 4294967295, 0xFFFFFFFF), bit32.band(v44hi + 4294967295 + (v44lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v46 = (a0 + (bit32.bxor(v45lo, 2147483648) - 2147483648) * 16)
			v47 = (v46 + 40)
			v48lo, v48hi = mread("u32", v47), mread("u32", (v47 + 4))
			v49 = (v48lo == 4294967295 and v48hi == 4294967295)
			v50 = bit32.band(v45lo, 4294967295)
			if v49 then
				v53 = v50
				_dispatchPc = 69
			else
				_dispatchPc = 67
			end
		elseif _dispatchPc == 67 then
			v43 = ((bit32.bxor(v50, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v43 then
				v44lo, v44hi = v45lo, v45hi
				_dispatchPc = 66
			else
				_dispatchPc = 68
			end
		elseif _dispatchPc == 68 then
			v51 = mread("ptr", v0)
			v52 = luaL_error(v51, _str_22)
			v53 = v52
			_dispatchPc = 69
		elseif _dispatchPc == 69 then
			v54lo, v54hi = v53, bit32.arshift(v53, 31)
			v55 = (v3 + (bit32.bxor(v54lo, 2147483648) - 2147483648) * 16)
			v56 = mread("ptr", v55)
			v57lo, v57hi = v5, 0
			v58lo, v58hi = v56, 0
			v59lo, v59hi = bit32.band(v57lo - v58lo, 0xFFFFFFFF), bit32.band(v57hi - v58hi - (v57lo < v58lo and 1 or 0), 0xFFFFFFFF)
			v60 = (v55 + 8)
			mwrite("u32", v60, v59lo)
			mwrite("u32", (v60 + 4), v59hi)
			v61 = match(a0, v5, v39)
			v62 = (v61 == 0)
			if v62 then
				_dispatchPc = 70
			else
				__v[918] = v61
				_dispatchPc = 167
			end
		elseif _dispatchPc == 70 then
			mwrite("u32", v60, 4294967295)
			mwrite("u32", (v60 + 4), 4294967295)
			__v[918] = 0
			_dispatchPc = 167
		elseif _dispatchPc == 71 then
			v11 = (v9 + 1)
			v12 = mread("u8", v11)
			v13 = (v12 == 41)
			if v13 then
				_dispatchPc = 76
			else
				_dispatchPc = 72
			end
		elseif _dispatchPc == 72 then
			v27 = mread("u32", v2)
			v28 = ((bit32.bxor(v27, 2147483648) - 2147483648) > (bit32.bxor(31, 2147483648) - 2147483648))
			if v28 then
				_dispatchPc = 73
			else
				_dispatchPc = 74
			end
		elseif _dispatchPc == 73 then
			v29 = mread("ptr", v0)
			v30 = luaL_error(v29, _str_21)
			_dispatchPc = 74
		elseif _dispatchPc == 74 then
			v31lo, v31hi = v27, bit32.arshift(v27, 31)
			v32 = (v3 + (bit32.bxor(v31lo, 2147483648) - 2147483648) * 16)
			mwrite("ptr", v32, v5)
			v33 = (v32 + 8)
			mwrite("u32", v33, 4294967295)
			mwrite("u32", (v33 + 4), 4294967295)
			v34 = bit32.band((v27 + 1), 4294967295)
			mwrite("u32", v2, v34)
			v35 = match(a0, v5, v11)
			v36 = (v35 == 0)
			if v36 then
				_dispatchPc = 75
			else
				__v[918] = v35
				_dispatchPc = 167
			end
		elseif _dispatchPc == 75 then
			v37 = mread("u32", v2)
			v38 = bit32.band((v37 + 4294967295), 4294967295)
			mwrite("u32", v2, v38)
			__v[918] = 0
			_dispatchPc = 167
		elseif _dispatchPc == 76 then
			v14 = (v9 + 2)
			v15 = mread("u32", v2)
			v16 = ((bit32.bxor(v15, 2147483648) - 2147483648) > (bit32.bxor(31, 2147483648) - 2147483648))
			if v16 then
				_dispatchPc = 77
			else
				_dispatchPc = 78
			end
		elseif _dispatchPc == 77 then
			v17 = mread("ptr", v0)
			v18 = luaL_error(v17, _str_21)
			_dispatchPc = 78
		elseif _dispatchPc == 78 then
			v19lo, v19hi = v15, bit32.arshift(v15, 31)
			v20 = (v3 + (bit32.bxor(v19lo, 2147483648) - 2147483648) * 16)
			mwrite("ptr", v20, v5)
			v21 = (v20 + 8)
			mwrite("u32", v21, 4294967294)
			mwrite("u32", (v21 + 4), 4294967295)
			v22 = bit32.band((v15 + 1), 4294967295)
			mwrite("u32", v2, v22)
			v23 = match(a0, v5, v14)
			v24 = (v23 == 0)
			if v24 then
				_dispatchPc = 79
			else
				__v[918] = v23
				_dispatchPc = 167
			end
		elseif _dispatchPc == 79 then
			v25 = mread("u32", v2)
			v26 = bit32.band((v25 + 4294967295), 4294967295)
			mwrite("u32", v2, v26)
			__v[918] = 0
			_dispatchPc = 167
		elseif _dispatchPc == 80 then
			__v[476] = (v9 + 1)
			__v[478] = (v10 == 91)
			if __v[478] then
				_dispatchPc = 81
			else
				__v[530], __v[532] = __v[476], __v[476]
				_dispatchPc = 88
			end
		elseif _dispatchPc == 81 then
			__v[486] = mread("u8", __v[476])
			__v[488] = (__v[486] == 94)
			__v[490] = (v9 + 2)
			__v[492] = (if __v[488] then __v[490] else __v[476])
			__v[494] = mread("u8", __v[492])
			__v[496], __v[498] = __v[494], __v[492]
			_dispatchPc = 82
		elseif _dispatchPc == 82 then
			__v[500] = (__v[496] == 0)
			if __v[500] then
				_dispatchPc = 83
			else
				__v[508] = __v[496]
				_dispatchPc = 84
			end
		elseif _dispatchPc == 83 then
			__v[502] = mread("ptr", v0)
			__v[504] = luaL_error(__v[502], _str_25)
			__v[506] = mread("u8", __v[498])
			__v[508] = __v[506]
			_dispatchPc = 84
		elseif _dispatchPc == 84 then
			__v[510] = (__v[498] + 1)
			__v[512] = (__v[508] == 37)
			if __v[512] then
				_dispatchPc = 85
			else
				__v[522] = __v[510]
				_dispatchPc = 86
			end
		elseif _dispatchPc == 85 then
			__v[514] = mread("u8", __v[510])
			__v[516] = (__v[514] == 0)
			__v[518] = (__v[498] + 2)
			__v[520] = (if __v[516] then __v[510] else __v[518])
			__v[522] = __v[520]
			_dispatchPc = 86
		elseif _dispatchPc == 86 then
			__v[524] = mread("u8", __v[522])
			__v[526] = (__v[524] == 93)
			if __v[526] then
				_dispatchPc = 87
			else
				__v[496], __v[498] = __v[524], __v[522]
				_dispatchPc = 82
			end
		elseif _dispatchPc == 87 then
			__v[528] = (__v[522] + 1)
			__v[530], __v[532] = __v[476], __v[528]
			_dispatchPc = 88
		elseif _dispatchPc == 88 then
			__v[534] = mread("ptr", v1)
			__v[536] = (v5 < __v[534])
			if __v[536] then
				_dispatchPc = 89
			else
				__v[606] = false
				_dispatchPc = 101
			end
		elseif _dispatchPc == 89 then
			__v[538] = mread("u8", v5)
			__v[540] = __v[538]
			__v[542] = mread("u8", v9)
			if __v[542] == 46 then
				__v[606] = true
				_dispatchPc = 101
			elseif __v[542] == 37 then
				_dispatchPc = 99
			elseif __v[542] == 91 then
				_dispatchPc = 90
			else
				_dispatchPc = 100
			end
		elseif _dispatchPc == 90 then
			__v[552] = (__v[532] - 1)
			__v[554] = mread("u8", __v[530])
			__v[556] = (__v[554] == 94)
			__v[558] = (if __v[556] then __v[530] else v9)
			__v[560] = (__v[556] ~= true)
			__v[562] = (__v[558] + 1)
			__v[564] = (__v[562] < __v[552])
			if __v[564] then
				__v[566], __v[568] = __v[562], __v[558]
				_dispatchPc = 91
			else
				__v[606] = __v[556]
				_dispatchPc = 101
			end
		elseif _dispatchPc == 91 then
			__v[570] = mread("u8", __v[566])
			__v[572] = (__v[570] == 37)
			__v[574] = (__v[568] + 2)
			__v[576] = mread("u8", __v[574])
			if __v[572] then
				_dispatchPc = 97
			else
				_dispatchPc = 92
			end
		elseif _dispatchPc == 92 then
			__v[584] = (__v[576] == 45)
			if __v[584] then
				_dispatchPc = 93
			else
				_dispatchPc = 94
			end
		elseif _dispatchPc == 93 then
			__v[586] = (__v[568] + 3)
			__v[588] = (__v[586] < __v[552])
			if __v[588] then
				_dispatchPc = 95
			else
				_dispatchPc = 94
			end
		elseif _dispatchPc == 94 then
			__v[596] = (__v[538] == __v[570])
			if __v[596] then
				__v[606] = __v[560]
				_dispatchPc = 101
			else
				__v[598] = __v[566]
				_dispatchPc = 98
			end
		elseif _dispatchPc == 95 then
			__v[590] = (__v[538] < __v[570])
			if __v[590] then
				__v[598] = __v[586]
				_dispatchPc = 98
			else
				_dispatchPc = 96
			end
		elseif _dispatchPc == 96 then
			__v[592] = mread("u8", __v[586])
			__v[594] = (__v[592] < __v[538])
			if __v[594] then
				__v[598] = __v[586]
				_dispatchPc = 98
			else
				__v[606] = __v[560]
				_dispatchPc = 101
			end
		elseif _dispatchPc == 97 then
			__v[578] = __v[576]
			__v[580] = match_class(__v[540], __v[578])
			__v[582] = (__v[580] == 0)
			if __v[582] then
				__v[598] = __v[574]
				_dispatchPc = 98
			else
				__v[606] = __v[560]
				_dispatchPc = 101
			end
		elseif _dispatchPc == 98 then
			__v[600] = (__v[598] + 1)
			__v[602] = (__v[600] < __v[552])
			if __v[602] then
				__v[566], __v[568] = __v[600], __v[598]
				_dispatchPc = 91
			else
				__v[606] = __v[556]
				_dispatchPc = 101
			end
		elseif _dispatchPc == 99 then
			__v[544] = mread("u8", __v[530])
			__v[546] = __v[544]
			__v[548] = match_class(__v[540], __v[546])
			__v[550] = (__v[548] ~= 0)
			__v[606] = __v[550]
			_dispatchPc = 101
		elseif _dispatchPc == 100 then
			__v[604] = (__v[538] == __v[542])
			__v[606] = __v[604]
			_dispatchPc = 101
		elseif _dispatchPc == 101 then
			__v[608] = mread("u8", __v[532])
			if __v[608] == 63 then
				_dispatchPc = 163
			elseif __v[608] == 42 then
				_dispatchPc = 142
			elseif __v[608] == 43 then
				_dispatchPc = 120
			elseif __v[608] == 45 then
				_dispatchPc = 102
			else
				_dispatchPc = 166
			end
		elseif _dispatchPc == 102 then
			__v[610] = (__v[532] + 1)
			__v[612] = match(a0, v5, __v[610])
			__v[614] = (__v[612] == 0)
			if __v[614] then
				_dispatchPc = 103
			else
				__v[918] = __v[612]
				_dispatchPc = 167
			end
		elseif _dispatchPc == 103 then
			__v[616] = (__v[532] - 1)
			__v[836] = v5
			_dispatchPc = 104
		elseif _dispatchPc == 104 then
			__v[838] = mread("ptr", v1)
			__v[840] = (__v[836] < __v[838])
			if __v[840] then
				_dispatchPc = 105
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 105 then
			__v[842] = mread("u8", __v[836])
			__v[844] = __v[842]
			__v[846] = mread("u8", v9)
			if __v[846] == 46 then
				_dispatchPc = 119
			elseif __v[846] == 37 then
				_dispatchPc = 117
			elseif __v[846] == 91 then
				_dispatchPc = 106
			else
				_dispatchPc = 118
			end
		elseif _dispatchPc == 106 then
			__v[856] = mread("u8", __v[530])
			__v[858] = (__v[856] == 94)
			__v[860] = (if __v[858] then __v[530] else v9)
			__v[862] = (__v[858] ~= true)
			__v[864] = (__v[860] + 1)
			__v[866] = (__v[864] < __v[616])
			if __v[866] then
				__v[868], __v[870] = __v[864], __v[860]
				_dispatchPc = 108
			else
				_dispatchPc = 107
			end
		elseif _dispatchPc == 107 then
			if __v[858] then
				_dispatchPc = 119
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 108 then
			__v[872] = mread("u8", __v[868])
			__v[874] = (__v[872] == 37)
			__v[876] = (__v[870] + 2)
			__v[878] = mread("u8", __v[876])
			if __v[874] then
				_dispatchPc = 114
			else
				_dispatchPc = 109
			end
		elseif _dispatchPc == 109 then
			__v[886] = (__v[878] == 45)
			if __v[886] then
				_dispatchPc = 110
			else
				_dispatchPc = 111
			end
		elseif _dispatchPc == 110 then
			__v[888] = (__v[870] + 3)
			__v[890] = (__v[888] < __v[616])
			if __v[890] then
				_dispatchPc = 112
			else
				_dispatchPc = 111
			end
		elseif _dispatchPc == 111 then
			__v[898] = (__v[842] == __v[872])
			if __v[898] then
				__v[906] = __v[862]
				_dispatchPc = 116
			else
				__v[900] = __v[868]
				_dispatchPc = 115
			end
		elseif _dispatchPc == 112 then
			__v[892] = (__v[842] < __v[872])
			if __v[892] then
				__v[900] = __v[888]
				_dispatchPc = 115
			else
				_dispatchPc = 113
			end
		elseif _dispatchPc == 113 then
			__v[894] = mread("u8", __v[888])
			__v[896] = (__v[894] < __v[842])
			if __v[896] then
				__v[900] = __v[888]
				_dispatchPc = 115
			else
				__v[906] = __v[862]
				_dispatchPc = 116
			end
		elseif _dispatchPc == 114 then
			__v[880] = __v[878]
			__v[882] = match_class(__v[844], __v[880])
			__v[884] = (__v[882] == 0)
			if __v[884] then
				__v[900] = __v[876]
				_dispatchPc = 115
			else
				__v[906] = __v[862]
				_dispatchPc = 116
			end
		elseif _dispatchPc == 115 then
			__v[902] = (__v[900] + 1)
			__v[904] = (__v[902] < __v[616])
			if __v[904] then
				__v[868], __v[870] = __v[902], __v[900]
				_dispatchPc = 108
			else
				__v[906] = __v[858]
				_dispatchPc = 116
			end
		elseif _dispatchPc == 116 then
			if __v[906] then
				_dispatchPc = 119
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 117 then
			__v[848] = mread("u8", __v[530])
			__v[850] = __v[848]
			__v[852] = match_class(__v[844], __v[850])
			__v[854] = (__v[852] == 0)
			if __v[854] then
				__v[918] = 0
				_dispatchPc = 167
			else
				_dispatchPc = 119
			end
		elseif _dispatchPc == 118 then
			__v[908] = (__v[842] == __v[846])
			if __v[908] then
				_dispatchPc = 119
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 119 then
			__v[910] = (__v[836] + 1)
			__v[912] = match(a0, __v[910], __v[610])
			__v[914] = (__v[912] == 0)
			if __v[914] then
				__v[836] = __v[910]
				_dispatchPc = 104
			else
				__v[918] = __v[912]
				_dispatchPc = 167
			end
		elseif _dispatchPc == 120 then
			__v[728], __v[729] = __v[534], 0
			__v[730], __v[731] = v5, 0
			if __v[606] then
				_dispatchPc = 121
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 121 then
			__v[732] = (v5 + 1)
			__v[734] = (__v[732] < __v[534])
			if __v[734] then
				_dispatchPc = 122
			else
				__v[818], __v[819] = 0, 0
				_dispatchPc = 138
			end
		elseif _dispatchPc == 122 then
			__v[736] = mread("u8", v9)
			__v[738] = (__v[532] - 1)
			__v[740], __v[741] = bit32.bxor(__v[730], 4294967295), bit32.bxor(__v[731], 4294967295)
			__v[742], __v[743] = bit32.band(__v[740] + __v[728], 0xFFFFFFFF), bit32.band(__v[741] + __v[729] + (__v[740] + __v[728] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[744], __v[745] = 0, 0
			_dispatchPc = 123
		elseif _dispatchPc == 123 then
			__v[746] = (__v[732] + (bit32.bxor(__v[744], 2147483648) - 2147483648))
			__v[748] = mread("u8", __v[746])
			__v[750] = __v[748]
			if __v[736] == 46 then
				_dispatchPc = 137
			elseif __v[736] == 37 then
				_dispatchPc = 135
			elseif __v[736] == 91 then
				_dispatchPc = 124
			else
				_dispatchPc = 136
			end
		elseif _dispatchPc == 124 then
			__v[760] = mread("u8", __v[530])
			__v[762] = (__v[760] == 94)
			__v[764] = (if __v[762] then __v[530] else v9)
			__v[766] = (__v[762] ~= true)
			__v[768] = (__v[764] + 1)
			__v[770] = (__v[768] < __v[738])
			if __v[770] then
				__v[772], __v[774] = __v[768], __v[764]
				_dispatchPc = 126
			else
				_dispatchPc = 125
			end
		elseif _dispatchPc == 125 then
			if __v[762] then
				_dispatchPc = 137
			else
				__v[818], __v[819] = __v[744], __v[745]
				_dispatchPc = 138
			end
		elseif _dispatchPc == 126 then
			__v[776] = mread("u8", __v[772])
			__v[778] = (__v[776] == 37)
			__v[780] = (__v[774] + 2)
			__v[782] = mread("u8", __v[780])
			if __v[778] then
				_dispatchPc = 132
			else
				_dispatchPc = 127
			end
		elseif _dispatchPc == 127 then
			__v[790] = (__v[782] == 45)
			if __v[790] then
				_dispatchPc = 128
			else
				_dispatchPc = 129
			end
		elseif _dispatchPc == 128 then
			__v[792] = (__v[774] + 3)
			__v[794] = (__v[792] < __v[738])
			if __v[794] then
				_dispatchPc = 130
			else
				_dispatchPc = 129
			end
		elseif _dispatchPc == 129 then
			__v[802] = (__v[748] == __v[776])
			if __v[802] then
				__v[810] = __v[766]
				_dispatchPc = 134
			else
				__v[804] = __v[772]
				_dispatchPc = 133
			end
		elseif _dispatchPc == 130 then
			__v[796] = (__v[748] < __v[776])
			if __v[796] then
				__v[804] = __v[792]
				_dispatchPc = 133
			else
				_dispatchPc = 131
			end
		elseif _dispatchPc == 131 then
			__v[798] = mread("u8", __v[792])
			__v[800] = (__v[798] < __v[748])
			if __v[800] then
				__v[804] = __v[792]
				_dispatchPc = 133
			else
				__v[810] = __v[766]
				_dispatchPc = 134
			end
		elseif _dispatchPc == 132 then
			__v[784] = __v[782]
			__v[786] = match_class(__v[750], __v[784])
			__v[788] = (__v[786] == 0)
			if __v[788] then
				__v[804] = __v[780]
				_dispatchPc = 133
			else
				__v[810] = __v[766]
				_dispatchPc = 134
			end
		elseif _dispatchPc == 133 then
			__v[806] = (__v[804] + 1)
			__v[808] = (__v[806] < __v[738])
			if __v[808] then
				__v[772], __v[774] = __v[806], __v[804]
				_dispatchPc = 126
			else
				__v[810] = __v[762]
				_dispatchPc = 134
			end
		elseif _dispatchPc == 134 then
			if __v[810] then
				_dispatchPc = 137
			else
				__v[818], __v[819] = __v[744], __v[745]
				_dispatchPc = 138
			end
		elseif _dispatchPc == 135 then
			__v[752] = mread("u8", __v[530])
			__v[754] = __v[752]
			__v[756] = match_class(__v[750], __v[754])
			__v[758] = (__v[756] == 0)
			if __v[758] then
				__v[818], __v[819] = __v[744], __v[745]
				_dispatchPc = 138
			else
				_dispatchPc = 137
			end
		elseif _dispatchPc == 136 then
			__v[812] = (__v[748] == __v[736])
			if __v[812] then
				_dispatchPc = 137
			else
				__v[818], __v[819] = __v[744], __v[745]
				_dispatchPc = 138
			end
		elseif _dispatchPc == 137 then
			__v[814], __v[815] = bit32.band(__v[744] + 1, 0xFFFFFFFF), bit32.band(__v[745] + 0 + (__v[744] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[816] = (__v[814] == __v[742] and __v[815] == __v[743])
			if __v[816] then
				__v[818], __v[819] = __v[742], __v[743]
				_dispatchPc = 138
			else
				__v[744], __v[745] = __v[814], __v[815]
				_dispatchPc = 123
			end
		elseif _dispatchPc == 138 then
			__v[820] = (__v[532] + 1)
			__v[822] = (bit32.bxor(__v[819], 0x80000000) > bit32.bxor(4294967295, 0x80000000) or (bit32.bxor(__v[819], 0x80000000) == bit32.bxor(4294967295, 0x80000000) and __v[818] > 4294967295))
			if __v[822] then
				__v[828], __v[829] = __v[818], __v[819]
				_dispatchPc = 139
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 139 then
			__v[830] = (__v[732] + (bit32.bxor(__v[828], 2147483648) - 2147483648))
			__v[832] = match(a0, __v[830], __v[820])
			__v[834] = (__v[832] == 0)
			if __v[834] then
				_dispatchPc = 141
			else
				_dispatchPc = 140
			end
		elseif _dispatchPc == 140 then
			__v[918] = __v[832]
			_dispatchPc = 167
		elseif _dispatchPc == 141 then
			__v[824], __v[825] = bit32.band(__v[828] + 4294967295, 0xFFFFFFFF), bit32.band(__v[829] + 4294967295 + (__v[828] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[826] = (bit32.bxor(__v[829], 0x80000000) > bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[829], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[828] > 0))
			if __v[826] then
				__v[828], __v[829] = __v[824], __v[825]
				_dispatchPc = 139
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 142 then
			if __v[536] then
				_dispatchPc = 143
			else
				__v[710], __v[711] = 0, 0
				_dispatchPc = 159
			end
		elseif _dispatchPc == 143 then
			__v[618], __v[619] = v5, 0
			__v[620], __v[621] = __v[534], 0
			__v[622] = mread("u8", v9)
			__v[624] = (__v[532] - 1)
			__v[626], __v[627] = bit32.band(__v[620] - __v[618], 0xFFFFFFFF), bit32.band(__v[621] - __v[619] - (__v[620] < __v[618] and 1 or 0), 0xFFFFFFFF)
			__v[636], __v[637] = 0, 0
			_dispatchPc = 144
		elseif _dispatchPc == 144 then
			__v[638] = (v5 + (bit32.bxor(__v[636], 2147483648) - 2147483648))
			__v[640] = mread("u8", __v[638])
			__v[642] = __v[640]
			if __v[622] == 46 then
				_dispatchPc = 158
			elseif __v[622] == 37 then
				_dispatchPc = 156
			elseif __v[622] == 91 then
				_dispatchPc = 145
			else
				_dispatchPc = 157
			end
		elseif _dispatchPc == 145 then
			__v[652] = mread("u8", __v[530])
			__v[654] = (__v[652] == 94)
			__v[656] = (if __v[654] then __v[530] else v9)
			__v[658] = (__v[654] ~= true)
			__v[660] = (__v[656] + 1)
			__v[662] = (__v[660] < __v[624])
			if __v[662] then
				__v[664], __v[666] = __v[660], __v[656]
				_dispatchPc = 147
			else
				_dispatchPc = 146
			end
		elseif _dispatchPc == 146 then
			if __v[654] then
				_dispatchPc = 158
			else
				__v[710], __v[711] = __v[636], __v[637]
				_dispatchPc = 159
			end
		elseif _dispatchPc == 147 then
			__v[668] = mread("u8", __v[664])
			__v[670] = (__v[668] == 37)
			__v[672] = (__v[666] + 2)
			__v[674] = mread("u8", __v[672])
			if __v[670] then
				_dispatchPc = 153
			else
				_dispatchPc = 148
			end
		elseif _dispatchPc == 148 then
			__v[682] = (__v[674] == 45)
			if __v[682] then
				_dispatchPc = 149
			else
				_dispatchPc = 150
			end
		elseif _dispatchPc == 149 then
			__v[684] = (__v[666] + 3)
			__v[686] = (__v[684] < __v[624])
			if __v[686] then
				_dispatchPc = 151
			else
				_dispatchPc = 150
			end
		elseif _dispatchPc == 150 then
			__v[694] = (__v[640] == __v[668])
			if __v[694] then
				__v[702] = __v[658]
				_dispatchPc = 155
			else
				__v[696] = __v[664]
				_dispatchPc = 154
			end
		elseif _dispatchPc == 151 then
			__v[688] = (__v[640] < __v[668])
			if __v[688] then
				__v[696] = __v[684]
				_dispatchPc = 154
			else
				_dispatchPc = 152
			end
		elseif _dispatchPc == 152 then
			__v[690] = mread("u8", __v[684])
			__v[692] = (__v[690] < __v[640])
			if __v[692] then
				__v[696] = __v[684]
				_dispatchPc = 154
			else
				__v[702] = __v[658]
				_dispatchPc = 155
			end
		elseif _dispatchPc == 153 then
			__v[676] = __v[674]
			__v[678] = match_class(__v[642], __v[676])
			__v[680] = (__v[678] == 0)
			if __v[680] then
				__v[696] = __v[672]
				_dispatchPc = 154
			else
				__v[702] = __v[658]
				_dispatchPc = 155
			end
		elseif _dispatchPc == 154 then
			__v[698] = (__v[696] + 1)
			__v[700] = (__v[698] < __v[624])
			if __v[700] then
				__v[664], __v[666] = __v[698], __v[696]
				_dispatchPc = 147
			else
				__v[702] = __v[654]
				_dispatchPc = 155
			end
		elseif _dispatchPc == 155 then
			if __v[702] then
				_dispatchPc = 158
			else
				__v[710], __v[711] = __v[636], __v[637]
				_dispatchPc = 159
			end
		elseif _dispatchPc == 156 then
			__v[644] = mread("u8", __v[530])
			__v[646] = __v[644]
			__v[648] = match_class(__v[642], __v[646])
			__v[650] = (__v[648] == 0)
			if __v[650] then
				__v[710], __v[711] = __v[636], __v[637]
				_dispatchPc = 159
			else
				_dispatchPc = 158
			end
		elseif _dispatchPc == 157 then
			__v[704] = (__v[640] == __v[622])
			if __v[704] then
				_dispatchPc = 158
			else
				__v[710], __v[711] = __v[636], __v[637]
				_dispatchPc = 159
			end
		elseif _dispatchPc == 158 then
			__v[706], __v[707] = bit32.band(__v[636] + 1, 0xFFFFFFFF), bit32.band(__v[637] + 0 + (__v[636] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[708] = (__v[706] == __v[626] and __v[707] == __v[627])
			if __v[708] then
				__v[710], __v[711] = __v[626], __v[627]
				_dispatchPc = 159
			else
				__v[636], __v[637] = __v[706], __v[707]
				_dispatchPc = 144
			end
		elseif _dispatchPc == 159 then
			__v[712] = (__v[532] + 1)
			__v[714] = (bit32.bxor(__v[711], 0x80000000) > bit32.bxor(4294967295, 0x80000000) or (bit32.bxor(__v[711], 0x80000000) == bit32.bxor(4294967295, 0x80000000) and __v[710] > 4294967295))
			if __v[714] then
				__v[720], __v[721] = __v[710], __v[711]
				_dispatchPc = 160
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 160 then
			__v[722] = (v5 + (bit32.bxor(__v[720], 2147483648) - 2147483648))
			__v[724] = match(a0, __v[722], __v[712])
			__v[726] = (__v[724] == 0)
			if __v[726] then
				_dispatchPc = 162
			else
				_dispatchPc = 161
			end
		elseif _dispatchPc == 161 then
			__v[918] = __v[724]
			_dispatchPc = 167
		elseif _dispatchPc == 162 then
			__v[716], __v[717] = bit32.band(__v[720] + 4294967295, 0xFFFFFFFF), bit32.band(__v[721] + 4294967295 + (__v[720] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[718] = (bit32.bxor(__v[721], 0x80000000) > bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[721], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[720] > 0))
			if __v[718] then
				__v[720], __v[721] = __v[716], __v[717]
				_dispatchPc = 160
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 163 then
			if __v[606] then
				_dispatchPc = 164
			else
				_dispatchPc = 165
			end
		elseif _dispatchPc == 164 then
			__v[628] = (__v[532] + 1)
			__v[630] = match(a0, v7, __v[628])
			__v[632] = (__v[630] == 0)
			if __v[632] then
				_dispatchPc = 165
			else
				__v[918] = __v[630]
				_dispatchPc = 167
			end
		elseif _dispatchPc == 165 then
			__v[634] = (__v[532] + 1)
			v8 = __v[634]
			_dispatchPc = 2
		elseif _dispatchPc == 166 then
			if __v[606] then
				_dispatchPc = 168
			else
				__v[918] = 0
				_dispatchPc = 167
			end
		elseif _dispatchPc == 167 then
			return __v[918]
		elseif _dispatchPc == 168 then
			__v[916] = (v5 + 1)
			v97, v98 = __v[532], __v[916]
			_dispatchPc = 169
		elseif _dispatchPc == 169 then
			v4, v5 = v97, v98
			_dispatchPc = 1
		end
	end
end
_functab[527] = match
mwrite("u32", _mfunctab + 1740, 527)

-- i32 (i32, i32)
function match_class(a0: number, a1: number): number
	local v0: ptr, v1: ptr, v2lo: number, v2hi: number, v3: ptr, v4: number, v5: ptr, v6: ptr, v7lo: number, v7hi: number, v8: ptr, v9: number, v10: number, v11: number, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16: number, v17: number, v18: number, v19: ptr, v20: ptr, v21lo: number, v21hi: number, v22: ptr, v23: number, v24: number, v25: number, v26: ptr, v27: ptr, v28lo: number, v28hi: number, v29: ptr, v30: number, v31: number, v32: number, v33: ptr, v34: ptr, v35lo: number, v35hi: number, v36: ptr, v37: number, v38: number, v39: number, v40: ptr, v41: ptr, v42lo: number, v42hi: number, v43: ptr, v44: number, v45: number, v46: number, v47: ptr, v48: ptr, v49lo: number, v49hi: number, v50: ptr, v51: number, v52: number, v53: number, v54: ptr, v55: ptr, v56lo: number, v56hi: number, v57: ptr, v58: number, v59: number, v60: number, v61: ptr, v62: ptr, v63lo: number, v63hi: number, v64: ptr, v65: number, v66: number, v67: number, v68: boolean, v69: number, v70: ptr, v71: boolean, v72: number, v73: ptr, v74: number, v75: ptr, v76lo: number, v76hi: number, v77: ptr, v78: number, v79: number, v80: boolean, v81: boolean, v82: number, v83: number, v84: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = __ctype_tolower_loc()
			v1 = mread("ptr", v0)
			v2lo, v2hi = a1, 0
			v3 = (v1 + (bit32.bxor(v2lo, 2147483648) - 2147483648) * 4)
			v4 = mread("u32", v3)
			if v4 == 97 then
				_dispatchPc = 10
			elseif v4 == 99 then
				_dispatchPc = 9
			elseif v4 == 100 then
				_dispatchPc = 8
			elseif v4 == 108 then
				_dispatchPc = 7
			elseif v4 == 112 then
				_dispatchPc = 6
			elseif v4 == 115 then
				_dispatchPc = 5
			elseif v4 == 117 then
				_dispatchPc = 4
			elseif v4 == 119 then
				_dispatchPc = 3
			elseif v4 == 120 then
				_dispatchPc = 2
			elseif v4 == 122 then
				_dispatchPc = 1
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 1 then
			v68 = (a0 == 0)
			v69 = (v68 and 1 or 0)
			v70 = __ctype_b_loc()
			v73, v74 = v70, v69
			_dispatchPc = 11
		elseif _dispatchPc == 2 then
			v61 = __ctype_b_loc()
			v62 = mread("ptr", v61)
			v63lo, v63hi = a0, 0
			v64 = (v62 + (bit32.bxor(v63lo, 2147483648) - 2147483648) * 2)
			v65 = mread("u16", v64)
			v66 = bit32.band(v65, 4096)
			v67 = v66
			v73, v74 = v61, v67
			_dispatchPc = 11
		elseif _dispatchPc == 3 then
			v54 = __ctype_b_loc()
			v55 = mread("ptr", v54)
			v56lo, v56hi = a0, 0
			v57 = (v55 + (bit32.bxor(v56lo, 2147483648) - 2147483648) * 2)
			v58 = mread("u16", v57)
			v59 = bit32.band(v58, 8)
			v60 = v59
			v73, v74 = v54, v60
			_dispatchPc = 11
		elseif _dispatchPc == 4 then
			v47 = __ctype_b_loc()
			v48 = mread("ptr", v47)
			v49lo, v49hi = a0, 0
			v50 = (v48 + (bit32.bxor(v49lo, 2147483648) - 2147483648) * 2)
			v51 = mread("u16", v50)
			v52 = bit32.band(v51, 256)
			v53 = v52
			v73, v74 = v47, v53
			_dispatchPc = 11
		elseif _dispatchPc == 5 then
			v40 = __ctype_b_loc()
			v41 = mread("ptr", v40)
			v42lo, v42hi = a0, 0
			v43 = (v41 + (bit32.bxor(v42lo, 2147483648) - 2147483648) * 2)
			v44 = mread("u16", v43)
			v45 = bit32.band(v44, 8192)
			v46 = v45
			v73, v74 = v40, v46
			_dispatchPc = 11
		elseif _dispatchPc == 6 then
			v33 = __ctype_b_loc()
			v34 = mread("ptr", v33)
			v35lo, v35hi = a0, 0
			v36 = (v34 + (bit32.bxor(v35lo, 2147483648) - 2147483648) * 2)
			v37 = mread("u16", v36)
			v38 = bit32.band(v37, 4)
			v39 = v38
			v73, v74 = v33, v39
			_dispatchPc = 11
		elseif _dispatchPc == 7 then
			v26 = __ctype_b_loc()
			v27 = mread("ptr", v26)
			v28lo, v28hi = a0, 0
			v29 = (v27 + (bit32.bxor(v28lo, 2147483648) - 2147483648) * 2)
			v30 = mread("u16", v29)
			v31 = bit32.band(v30, 512)
			v32 = v31
			v73, v74 = v26, v32
			_dispatchPc = 11
		elseif _dispatchPc == 8 then
			v19 = __ctype_b_loc()
			v20 = mread("ptr", v19)
			v21lo, v21hi = a0, 0
			v22 = (v20 + (bit32.bxor(v21lo, 2147483648) - 2147483648) * 2)
			v23 = mread("u16", v22)
			v24 = bit32.band(v23, 2048)
			v25 = v24
			v73, v74 = v19, v25
			_dispatchPc = 11
		elseif _dispatchPc == 9 then
			v12 = __ctype_b_loc()
			v13 = mread("ptr", v12)
			v14lo, v14hi = a0, 0
			v15 = (v13 + (bit32.bxor(v14lo, 2147483648) - 2147483648) * 2)
			v16 = mread("u16", v15)
			v17 = bit32.band(v16, 2)
			v18 = v17
			v73, v74 = v12, v18
			_dispatchPc = 11
		elseif _dispatchPc == 10 then
			v5 = __ctype_b_loc()
			v6 = mread("ptr", v5)
			v7lo, v7hi = a0, 0
			v8 = (v6 + (bit32.bxor(v7lo, 2147483648) - 2147483648) * 2)
			v9 = mread("u16", v8)
			v10 = bit32.band(v9, 1024)
			v11 = v10
			v73, v74 = v5, v11
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v75 = mread("ptr", v73)
			v76lo, v76hi = a1, 0
			v77 = (v75 + (bit32.bxor(v76lo, 2147483648) - 2147483648) * 2)
			v78 = mread("u16", v77)
			v79 = bit32.band(v78, 512)
			v80 = (v79 == 0)
			v81 = (v74 == 0)
			v82 = (v81 and 1 or 0)
			v83 = (if v80 then v82 else v74)
			v84 = v83
			_dispatchPc = 13
		elseif _dispatchPc == 12 then
			v71 = (a1 == a0)
			v72 = (v71 and 1 or 0)
			v84 = v72
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			return v84
		end
	end
end
_functab[529] = match_class
mwrite("u32", _mfunctab + 1744, 529)

-- void (ptr, i32, ptr, ptr)
function push_onecapture(a0: ptr, a1: number, a2: ptr, a3: ptr): unknown
	local v0: ptr, v1: number, v2: boolean, v3: boolean, v4: ptr, v5: ptr, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: number, v10: ptr, v11lo: number, v11hi: number, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: number, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22lo: number, v22hi: number, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25lo: number, v25hi: number, v26: ptr, v27: ptr, v28: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 24)
			v1 = mread("u32", v0)
			v2 = ((bit32.bxor(a1, 2147483648) - 2147483648) < (bit32.bxor(v1, 2147483648) - 2147483648))
			if v2 then
				_dispatchPc = 4
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v3 = (a1 == 0)
			v4 = (a0 + 16)
			v5 = mread("ptr", v4)
			if v3 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v9 = luaL_error(v5, _str_26)
			_dispatchPc = 8
		elseif _dispatchPc == 3 then
			v6lo, v6hi = a3, 0
			v7lo, v7hi = a2, 0
			v8lo, v8hi = bit32.band(v6lo - v7lo, 0xFFFFFFFF), bit32.band(v6hi - v7hi - (v6lo < v7lo and 1 or 0), 0xFFFFFFFF)
			lua_pushlstring(v5, a2, v8lo, v8hi)
			_dispatchPc = 8
		elseif _dispatchPc == 4 then
			v10 = (a0 + 32)
			v11lo, v11hi = a1, bit32.arshift(a1, 31)
			v12 = (v10 + (bit32.bxor(v11lo, 2147483648) - 2147483648) * 16)
			v13 = (v12 + 8)
			v14lo, v14hi = mread("u32", v13), mread("u32", (v13 + 4))
			if v14lo == 4294967295 and v14hi == 4294967295 then
				_dispatchPc = 6
			elseif v14lo == 4294967294 and v14hi == 4294967295 then
				_dispatchPc = 5
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 5 then
			v18 = (a0 + 16)
			v19 = mread("ptr", v18)
			v20 = mread("ptr", v12)
			v21 = mread("ptr", a0)
			v22lo, v22hi = v20, 0
			v23lo, v23hi = v21, 0
			v24lo, v24hi = bit32.band(v22lo + 1, 0xFFFFFFFF), bit32.band(v22hi + 0 + (v22lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v25lo, v25hi = bit32.band(v24lo - v23lo, 0xFFFFFFFF), bit32.band(v24hi - v23hi - (v24lo < v23lo and 1 or 0), 0xFFFFFFFF)
			lua_pushinteger(v19, v25lo, v25hi)
			_dispatchPc = 8
		elseif _dispatchPc == 6 then
			v15 = (a0 + 16)
			v16 = mread("ptr", v15)
			v17 = luaL_error(v16, _str_27)
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v26 = (a0 + 16)
			v27 = mread("ptr", v26)
			v28 = mread("ptr", v12)
			lua_pushlstring(v27, v28, v14lo, v14hi)
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			return
		end
	end
end
_functab[531] = push_onecapture
mwrite("u32", _mfunctab + 1748, 531)

-- i32 (ptr)
function gmatch_aux(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5lo: number, v5hi: number, v6: ptr, v7: ptr, v8lo: number, v8hi: number, v9: boolean, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: boolean, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17lo: number, v17hi: number, v18: boolean, v19lo: number, v19hi: number, v20lo: number, v20hi: number, v21: number, v22: boolean, v23: boolean, v24: boolean, v25: number, v26: ptr, v27: boolean, v28: number, v29: number, v30: boolean, v31: ptr, v32: ptr, v33: boolean, v34: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 544
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 8
	llvm_lifetime_start_p0(v0)
	llvm_lifetime_start_p0(v1)
	v2 = lua_tolstring(a0, 4294957293, v1)
	v3 = lua_tolstring(a0, 4294957292, 0)
	v4 = (v0 + 16)
	mwrite("ptr", v4, a0)
	mwrite("ptr", v0, v2)
	v5lo, v5hi = mread("u32", v1), mread("u32", (v1 + 4))
	v6 = (v2 + (bit32.bxor(v5lo, 2147483648) - 2147483648))
	v7 = (v0 + 8)
	mwrite("ptr", v7, v6)
	v8lo, v8hi = lua_tointeger(a0, 4294957291)
	v9 = (v8hi > v5hi or (v8hi == v5hi and v8lo > v5lo))
	if v9 then
		v34 = 0
	else
		v10 = (v2 + (bit32.bxor(v8lo, 2147483648) - 2147483648))
		v11 = (v0 + 24)
		v12 = v10
		repeat
			mwrite("u32", v11, 0)
			v13 = match(v0, v12, v3)
			v14 = (v13 == 0)
			if v14 then
				v31 = (v12 + 1)
				v32 = mread("ptr", v7)
				v33 = (v31 > v32)
				if not (v33) then
					v12 = v31
				else
					v34 = 0
				end
			else
				v15lo, v15hi = v13, 0
				v16lo, v16hi = v2, 0
				v17lo, v17hi = bit32.band(v15lo - v16lo, 0xFFFFFFFF), bit32.band(v15hi - v16hi - (v15lo < v16lo and 1 or 0), 0xFFFFFFFF)
				v18 = (v13 == v12)
				v19lo, v19hi = (v18 and 1 or 0), 0
				v20lo, v20hi = bit32.band(v17lo + v19lo, 0xFFFFFFFF), bit32.band(v17hi + v19hi + (v17lo + v19lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				lua_pushinteger(a0, v20lo, v20hi)
				lua_replace(a0, 4294957291)
				v21 = mread("u32", v11)
				v22 = (v21 == 0)
				v23 = (v12 ~= 0)
				v24 = (v23 and v22)
				v25 = (if v24 then 1 else v21)
				v26 = mread("ptr", v4)
				luaL_checkstack(v26, v25, _str_21)
				v27 = ((bit32.bxor(v25, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
				if v27 then
					v28 = 0
					while true do
						push_onecapture(v0, v28, v12, v13)
						v29 = bit32.band((v28 + 1), 4294967295)
						v30 = (v29 == v25)
						if v30 then
							v34 = v25
							break
						end
						v28 = v29
					end
					break
				else
					v34 = v21
					break
				end
			end
		until v33
	end
	llvm_lifetime_end_p0(v1)
	llvm_lifetime_end_p0(v0)
	return v34
end
_functab[532] = gmatch_aux
mwrite("u32", _mfunctab + 1752, 532)

mwrite("u8", _str + 0, 115)
mwrite("u8", _str + 1, 116)
mwrite("u8", _str + 2, 114)
mwrite("u8", _str + 3, 105)
mwrite("u8", _str + 4, 110)
mwrite("u8", _str + 5, 103)
mwrite("ptr", strlib + 0, _str_3)
mwrite("ptr", strlib + 8, 509)
mwrite("ptr", strlib + 16, _str_4)
mwrite("ptr", strlib + 24, 510)
mwrite("ptr", strlib + 32, _str_5)
mwrite("ptr", strlib + 40, 511)
mwrite("ptr", strlib + 48, _str_6)
mwrite("ptr", strlib + 56, 512)
mwrite("ptr", strlib + 64, _str_7)
mwrite("ptr", strlib + 72, 513)
mwrite("ptr", strlib + 80, _str_2)
mwrite("ptr", strlib + 88, 514)
mwrite("ptr", strlib + 96, _str_1)
mwrite("ptr", strlib + 104, 515)
mwrite("ptr", strlib + 112, _str_8)
mwrite("ptr", strlib + 120, 516)
mwrite("ptr", strlib + 128, _str_9)
mwrite("ptr", strlib + 136, 517)
mwrite("ptr", strlib + 144, _str_10)
mwrite("ptr", strlib + 152, 518)
mwrite("ptr", strlib + 160, _str_11)
mwrite("ptr", strlib + 168, 519)
mwrite("ptr", strlib + 176, _str_12)
mwrite("ptr", strlib + 184, 520)
mwrite("ptr", strlib + 192, _str_13)
mwrite("ptr", strlib + 200, 521)
mwrite("ptr", strlib + 208, _str_14)
mwrite("ptr", strlib + 216, 522)
mwrite("ptr", strlib + 224, _str_15)
mwrite("ptr", strlib + 232, 523)
mwrite("u8", _str_1 + 0, 103)
mwrite("u8", _str_1 + 1, 109)
mwrite("u8", _str_1 + 2, 97)
mwrite("u8", _str_1 + 3, 116)
mwrite("u8", _str_1 + 4, 99)
mwrite("u8", _str_1 + 5, 104)
mwrite("u8", _str_2 + 0, 103)
mwrite("u8", _str_2 + 1, 102)
mwrite("u8", _str_2 + 2, 105)
mwrite("u8", _str_2 + 3, 110)
mwrite("u8", _str_2 + 4, 100)
mwrite("u8", _str_3 + 0, 98)
mwrite("u8", _str_3 + 1, 121)
mwrite("u8", _str_3 + 2, 116)
mwrite("u8", _str_3 + 3, 101)
mwrite("u8", _str_4 + 0, 99)
mwrite("u8", _str_4 + 1, 104)
mwrite("u8", _str_4 + 2, 97)
mwrite("u8", _str_4 + 3, 114)
mwrite("u8", _str_5 + 0, 100)
mwrite("u8", _str_5 + 1, 117)
mwrite("u8", _str_5 + 2, 109)
mwrite("u8", _str_5 + 3, 112)
mwrite("u8", _str_6 + 0, 102)
mwrite("u8", _str_6 + 1, 105)
mwrite("u8", _str_6 + 2, 110)
mwrite("u8", _str_6 + 3, 100)
mwrite("u8", _str_7 + 0, 102)
mwrite("u8", _str_7 + 1, 111)
mwrite("u8", _str_7 + 2, 114)
mwrite("u8", _str_7 + 3, 109)
mwrite("u8", _str_7 + 4, 97)
mwrite("u8", _str_7 + 5, 116)
mwrite("u8", _str_8 + 0, 103)
mwrite("u8", _str_8 + 1, 115)
mwrite("u8", _str_8 + 2, 117)
mwrite("u8", _str_8 + 3, 98)
mwrite("u8", _str_9 + 0, 108)
mwrite("u8", _str_9 + 1, 101)
mwrite("u8", _str_9 + 2, 110)
mwrite("u8", _str_10 + 0, 108)
mwrite("u8", _str_10 + 1, 111)
mwrite("u8", _str_10 + 2, 119)
mwrite("u8", _str_10 + 3, 101)
mwrite("u8", _str_10 + 4, 114)
mwrite("u8", _str_11 + 0, 109)
mwrite("u8", _str_11 + 1, 97)
mwrite("u8", _str_11 + 2, 116)
mwrite("u8", _str_11 + 3, 99)
mwrite("u8", _str_11 + 4, 104)
mwrite("u8", _str_12 + 0, 114)
mwrite("u8", _str_12 + 1, 101)
mwrite("u8", _str_12 + 2, 112)
mwrite("u8", _str_13 + 0, 114)
mwrite("u8", _str_13 + 1, 101)
mwrite("u8", _str_13 + 2, 118)
mwrite("u8", _str_13 + 3, 101)
mwrite("u8", _str_13 + 4, 114)
mwrite("u8", _str_13 + 5, 115)
mwrite("u8", _str_13 + 6, 101)
mwrite("u8", _str_14 + 0, 115)
mwrite("u8", _str_14 + 1, 117)
mwrite("u8", _str_14 + 2, 98)
mwrite("u8", _str_15 + 0, 117)
mwrite("u8", _str_15 + 1, 112)
mwrite("u8", _str_15 + 2, 112)
mwrite("u8", _str_15 + 3, 101)
mwrite("u8", _str_15 + 4, 114)
mwrite("u8", _str_16 + 0, 115)
mwrite("u8", _str_16 + 1, 116)
mwrite("u8", _str_16 + 2, 114)
mwrite("u8", _str_16 + 3, 105)
mwrite("u8", _str_16 + 4, 110)
mwrite("u8", _str_16 + 5, 103)
mwrite("u8", _str_16 + 6, 32)
mwrite("u8", _str_16 + 7, 115)
mwrite("u8", _str_16 + 8, 108)
mwrite("u8", _str_16 + 9, 105)
mwrite("u8", _str_16 + 10, 99)
mwrite("u8", _str_16 + 11, 101)
mwrite("u8", _str_16 + 12, 32)
mwrite("u8", _str_16 + 13, 116)
mwrite("u8", _str_16 + 14, 111)
mwrite("u8", _str_16 + 15, 111)
mwrite("u8", _str_16 + 16, 32)
mwrite("u8", _str_16 + 17, 108)
mwrite("u8", _str_16 + 18, 111)
mwrite("u8", _str_16 + 19, 110)
mwrite("u8", _str_16 + 20, 103)
mwrite("u8", _str_17 + 0, 105)
mwrite("u8", _str_17 + 1, 110)
mwrite("u8", _str_17 + 2, 118)
mwrite("u8", _str_17 + 3, 97)
mwrite("u8", _str_17 + 4, 108)
mwrite("u8", _str_17 + 5, 105)
mwrite("u8", _str_17 + 6, 100)
mwrite("u8", _str_17 + 7, 32)
mwrite("u8", _str_17 + 8, 118)
mwrite("u8", _str_17 + 9, 97)
mwrite("u8", _str_17 + 10, 108)
mwrite("u8", _str_17 + 11, 117)
mwrite("u8", _str_17 + 12, 101)
mwrite("u8", _str_18 + 0, 117)
mwrite("u8", _str_18 + 1, 110)
mwrite("u8", _str_18 + 2, 97)
mwrite("u8", _str_18 + 3, 98)
mwrite("u8", _str_18 + 4, 108)
mwrite("u8", _str_18 + 5, 101)
mwrite("u8", _str_18 + 6, 32)
mwrite("u8", _str_18 + 7, 116)
mwrite("u8", _str_18 + 8, 111)
mwrite("u8", _str_18 + 9, 32)
mwrite("u8", _str_18 + 10, 100)
mwrite("u8", _str_18 + 11, 117)
mwrite("u8", _str_18 + 12, 109)
mwrite("u8", _str_18 + 13, 112)
mwrite("u8", _str_18 + 14, 32)
mwrite("u8", _str_18 + 15, 103)
mwrite("u8", _str_18 + 16, 105)
mwrite("u8", _str_18 + 17, 118)
mwrite("u8", _str_18 + 18, 101)
mwrite("u8", _str_18 + 19, 110)
mwrite("u8", _str_18 + 20, 32)
mwrite("u8", _str_18 + 21, 102)
mwrite("u8", _str_18 + 22, 117)
mwrite("u8", _str_18 + 23, 110)
mwrite("u8", _str_18 + 24, 99)
mwrite("u8", _str_18 + 25, 116)
mwrite("u8", _str_18 + 26, 105)
mwrite("u8", _str_18 + 27, 111)
mwrite("u8", _str_18 + 28, 110)
mwrite("u8", _str_19 + 0, 94)
mwrite("u8", _str_19 + 1, 36)
mwrite("u8", _str_19 + 2, 42)
mwrite("u8", _str_19 + 3, 43)
mwrite("u8", _str_19 + 4, 63)
mwrite("u8", _str_19 + 5, 46)
mwrite("u8", _str_19 + 6, 40)
mwrite("u8", _str_19 + 7, 91)
mwrite("u8", _str_19 + 8, 37)
mwrite("u8", _str_19 + 9, 45)
mwrite("u8", _str_20 + 0, 109)
mwrite("u8", _str_20 + 1, 105)
mwrite("u8", _str_20 + 2, 115)
mwrite("u8", _str_20 + 3, 115)
mwrite("u8", _str_20 + 4, 105)
mwrite("u8", _str_20 + 5, 110)
mwrite("u8", _str_20 + 6, 103)
mwrite("u8", _str_20 + 7, 32)
mwrite("u8", _str_20 + 8, 39)
mwrite("u8", _str_20 + 9, 91)
mwrite("u8", _str_20 + 10, 39)
mwrite("u8", _str_20 + 11, 32)
mwrite("u8", _str_20 + 12, 97)
mwrite("u8", _str_20 + 13, 102)
mwrite("u8", _str_20 + 14, 116)
mwrite("u8", _str_20 + 15, 101)
mwrite("u8", _str_20 + 16, 114)
mwrite("u8", _str_20 + 17, 32)
mwrite("u8", _str_20 + 18, 39)
mwrite("u8", _str_20 + 19, 37)
mwrite("u8", _str_20 + 20, 37)
mwrite("u8", _str_20 + 21, 102)
mwrite("u8", _str_20 + 22, 39)
mwrite("u8", _str_20 + 23, 32)
mwrite("u8", _str_20 + 24, 105)
mwrite("u8", _str_20 + 25, 110)
mwrite("u8", _str_20 + 26, 32)
mwrite("u8", _str_20 + 27, 112)
mwrite("u8", _str_20 + 28, 97)
mwrite("u8", _str_20 + 29, 116)
mwrite("u8", _str_20 + 30, 116)
mwrite("u8", _str_20 + 31, 101)
mwrite("u8", _str_20 + 32, 114)
mwrite("u8", _str_20 + 33, 110)
mwrite("u8", _str_21 + 0, 116)
mwrite("u8", _str_21 + 1, 111)
mwrite("u8", _str_21 + 2, 111)
mwrite("u8", _str_21 + 3, 32)
mwrite("u8", _str_21 + 4, 109)
mwrite("u8", _str_21 + 5, 97)
mwrite("u8", _str_21 + 6, 110)
mwrite("u8", _str_21 + 7, 121)
mwrite("u8", _str_21 + 8, 32)
mwrite("u8", _str_21 + 9, 99)
mwrite("u8", _str_21 + 10, 97)
mwrite("u8", _str_21 + 11, 112)
mwrite("u8", _str_21 + 12, 116)
mwrite("u8", _str_21 + 13, 117)
mwrite("u8", _str_21 + 14, 114)
mwrite("u8", _str_21 + 15, 101)
mwrite("u8", _str_21 + 16, 115)
mwrite("u8", _str_22 + 0, 105)
mwrite("u8", _str_22 + 1, 110)
mwrite("u8", _str_22 + 2, 118)
mwrite("u8", _str_22 + 3, 97)
mwrite("u8", _str_22 + 4, 108)
mwrite("u8", _str_22 + 5, 105)
mwrite("u8", _str_22 + 6, 100)
mwrite("u8", _str_22 + 7, 32)
mwrite("u8", _str_22 + 8, 112)
mwrite("u8", _str_22 + 9, 97)
mwrite("u8", _str_22 + 10, 116)
mwrite("u8", _str_22 + 11, 116)
mwrite("u8", _str_22 + 12, 101)
mwrite("u8", _str_22 + 13, 114)
mwrite("u8", _str_22 + 14, 110)
mwrite("u8", _str_22 + 15, 32)
mwrite("u8", _str_22 + 16, 99)
mwrite("u8", _str_22 + 17, 97)
mwrite("u8", _str_22 + 18, 112)
mwrite("u8", _str_22 + 19, 116)
mwrite("u8", _str_22 + 20, 117)
mwrite("u8", _str_22 + 21, 114)
mwrite("u8", _str_22 + 22, 101)
mwrite("u8", _str_23 + 0, 117)
mwrite("u8", _str_23 + 1, 110)
mwrite("u8", _str_23 + 2, 98)
mwrite("u8", _str_23 + 3, 97)
mwrite("u8", _str_23 + 4, 108)
mwrite("u8", _str_23 + 5, 97)
mwrite("u8", _str_23 + 6, 110)
mwrite("u8", _str_23 + 7, 99)
mwrite("u8", _str_23 + 8, 101)
mwrite("u8", _str_23 + 9, 100)
mwrite("u8", _str_23 + 10, 32)
mwrite("u8", _str_23 + 11, 112)
mwrite("u8", _str_23 + 12, 97)
mwrite("u8", _str_23 + 13, 116)
mwrite("u8", _str_23 + 14, 116)
mwrite("u8", _str_23 + 15, 101)
mwrite("u8", _str_23 + 16, 114)
mwrite("u8", _str_23 + 17, 110)
mwrite("u8", _str_24 + 0, 109)
mwrite("u8", _str_24 + 1, 97)
mwrite("u8", _str_24 + 2, 108)
mwrite("u8", _str_24 + 3, 102)
mwrite("u8", _str_24 + 4, 111)
mwrite("u8", _str_24 + 5, 114)
mwrite("u8", _str_24 + 6, 109)
mwrite("u8", _str_24 + 7, 101)
mwrite("u8", _str_24 + 8, 100)
mwrite("u8", _str_24 + 9, 32)
mwrite("u8", _str_24 + 10, 112)
mwrite("u8", _str_24 + 11, 97)
mwrite("u8", _str_24 + 12, 116)
mwrite("u8", _str_24 + 13, 116)
mwrite("u8", _str_24 + 14, 101)
mwrite("u8", _str_24 + 15, 114)
mwrite("u8", _str_24 + 16, 110)
mwrite("u8", _str_24 + 17, 32)
mwrite("u8", _str_24 + 18, 40)
mwrite("u8", _str_24 + 19, 101)
mwrite("u8", _str_24 + 20, 110)
mwrite("u8", _str_24 + 21, 100)
mwrite("u8", _str_24 + 22, 115)
mwrite("u8", _str_24 + 23, 32)
mwrite("u8", _str_24 + 24, 119)
mwrite("u8", _str_24 + 25, 105)
mwrite("u8", _str_24 + 26, 116)
mwrite("u8", _str_24 + 27, 104)
mwrite("u8", _str_24 + 28, 32)
mwrite("u8", _str_24 + 29, 39)
mwrite("u8", _str_24 + 30, 37)
mwrite("u8", _str_24 + 31, 37)
mwrite("u8", _str_24 + 32, 39)
mwrite("u8", _str_24 + 33, 41)
mwrite("u8", _str_25 + 0, 109)
mwrite("u8", _str_25 + 1, 97)
mwrite("u8", _str_25 + 2, 108)
mwrite("u8", _str_25 + 3, 102)
mwrite("u8", _str_25 + 4, 111)
mwrite("u8", _str_25 + 5, 114)
mwrite("u8", _str_25 + 6, 109)
mwrite("u8", _str_25 + 7, 101)
mwrite("u8", _str_25 + 8, 100)
mwrite("u8", _str_25 + 9, 32)
mwrite("u8", _str_25 + 10, 112)
mwrite("u8", _str_25 + 11, 97)
mwrite("u8", _str_25 + 12, 116)
mwrite("u8", _str_25 + 13, 116)
mwrite("u8", _str_25 + 14, 101)
mwrite("u8", _str_25 + 15, 114)
mwrite("u8", _str_25 + 16, 110)
mwrite("u8", _str_25 + 17, 32)
mwrite("u8", _str_25 + 18, 40)
mwrite("u8", _str_25 + 19, 109)
mwrite("u8", _str_25 + 20, 105)
mwrite("u8", _str_25 + 21, 115)
mwrite("u8", _str_25 + 22, 115)
mwrite("u8", _str_25 + 23, 105)
mwrite("u8", _str_25 + 24, 110)
mwrite("u8", _str_25 + 25, 103)
mwrite("u8", _str_25 + 26, 32)
mwrite("u8", _str_25 + 27, 39)
mwrite("u8", _str_25 + 28, 93)
mwrite("u8", _str_25 + 29, 39)
mwrite("u8", _str_25 + 30, 41)
mwrite("u8", _str_26 + 0, 105)
mwrite("u8", _str_26 + 1, 110)
mwrite("u8", _str_26 + 2, 118)
mwrite("u8", _str_26 + 3, 97)
mwrite("u8", _str_26 + 4, 108)
mwrite("u8", _str_26 + 5, 105)
mwrite("u8", _str_26 + 6, 100)
mwrite("u8", _str_26 + 7, 32)
mwrite("u8", _str_26 + 8, 99)
mwrite("u8", _str_26 + 9, 97)
mwrite("u8", _str_26 + 10, 112)
mwrite("u8", _str_26 + 11, 116)
mwrite("u8", _str_26 + 12, 117)
mwrite("u8", _str_26 + 13, 114)
mwrite("u8", _str_26 + 14, 101)
mwrite("u8", _str_26 + 15, 32)
mwrite("u8", _str_26 + 16, 105)
mwrite("u8", _str_26 + 17, 110)
mwrite("u8", _str_26 + 18, 100)
mwrite("u8", _str_26 + 19, 101)
mwrite("u8", _str_26 + 20, 120)
mwrite("u8", _str_27 + 0, 117)
mwrite("u8", _str_27 + 1, 110)
mwrite("u8", _str_27 + 2, 102)
mwrite("u8", _str_27 + 3, 105)
mwrite("u8", _str_27 + 4, 110)
mwrite("u8", _str_27 + 5, 105)
mwrite("u8", _str_27 + 6, 115)
mwrite("u8", _str_27 + 7, 104)
mwrite("u8", _str_27 + 8, 101)
mwrite("u8", _str_27 + 9, 100)
mwrite("u8", _str_27 + 10, 32)
mwrite("u8", _str_27 + 11, 99)
mwrite("u8", _str_27 + 12, 97)
mwrite("u8", _str_27 + 13, 112)
mwrite("u8", _str_27 + 14, 116)
mwrite("u8", _str_27 + 15, 117)
mwrite("u8", _str_27 + 16, 114)
mwrite("u8", _str_27 + 17, 101)
mwrite("u8", _str_28 + 0, 110)
mwrite("u8", _str_28 + 1, 111)
mwrite("u8", _str_28 + 2, 32)
mwrite("u8", _str_28 + 3, 118)
mwrite("u8", _str_28 + 4, 97)
mwrite("u8", _str_28 + 5, 108)
mwrite("u8", _str_28 + 6, 117)
mwrite("u8", _str_28 + 7, 101)
mwrite("u8", _str_29 + 0, 105)
mwrite("u8", _str_29 + 1, 110)
mwrite("u8", _str_29 + 2, 118)
mwrite("u8", _str_29 + 3, 97)
mwrite("u8", _str_29 + 4, 108)
mwrite("u8", _str_29 + 5, 105)
mwrite("u8", _str_29 + 6, 100)
mwrite("u8", _str_29 + 7, 32)
mwrite("u8", _str_29 + 8, 111)
mwrite("u8", _str_29 + 9, 112)
mwrite("u8", _str_29 + 10, 116)
mwrite("u8", _str_29 + 11, 105)
mwrite("u8", _str_29 + 12, 111)
mwrite("u8", _str_29 + 13, 110)
mwrite("u8", _str_29 + 14, 32)
mwrite("u8", _str_29 + 15, 39)
mwrite("u8", _str_29 + 16, 37)
mwrite("u8", _str_29 + 17, 37)
mwrite("u8", _str_29 + 18, 37)
mwrite("u8", _str_29 + 19, 99)
mwrite("u8", _str_29 + 20, 39)
mwrite("u8", _str_29 + 21, 32)
mwrite("u8", _str_29 + 22, 116)
mwrite("u8", _str_29 + 23, 111)
mwrite("u8", _str_29 + 24, 32)
mwrite("u8", _str_29 + 25, 39)
mwrite("u8", _str_29 + 26, 102)
mwrite("u8", _str_29 + 27, 111)
mwrite("u8", _str_29 + 28, 114)
mwrite("u8", _str_29 + 29, 109)
mwrite("u8", _str_29 + 30, 97)
mwrite("u8", _str_29 + 31, 116)
mwrite("u8", _str_29 + 32, 39)
mwrite("u8", _str_31 + 0, 105)
mwrite("u8", _str_31 + 1, 110)
mwrite("u8", _str_31 + 2, 118)
mwrite("u8", _str_31 + 3, 97)
mwrite("u8", _str_31 + 4, 108)
mwrite("u8", _str_31 + 5, 105)
mwrite("u8", _str_31 + 6, 100)
mwrite("u8", _str_31 + 7, 32)
mwrite("u8", _str_31 + 8, 102)
mwrite("u8", _str_31 + 9, 111)
mwrite("u8", _str_31 + 10, 114)
mwrite("u8", _str_31 + 11, 109)
mwrite("u8", _str_31 + 12, 97)
mwrite("u8", _str_31 + 13, 116)
mwrite("u8", _str_31 + 14, 32)
mwrite("u8", _str_31 + 15, 40)
mwrite("u8", _str_31 + 16, 114)
mwrite("u8", _str_31 + 17, 101)
mwrite("u8", _str_31 + 18, 112)
mwrite("u8", _str_31 + 19, 101)
mwrite("u8", _str_31 + 20, 97)
mwrite("u8", _str_31 + 21, 116)
mwrite("u8", _str_31 + 22, 101)
mwrite("u8", _str_31 + 23, 100)
mwrite("u8", _str_31 + 24, 32)
mwrite("u8", _str_31 + 25, 102)
mwrite("u8", _str_31 + 26, 108)
mwrite("u8", _str_31 + 27, 97)
mwrite("u8", _str_31 + 28, 103)
mwrite("u8", _str_31 + 29, 115)
mwrite("u8", _str_31 + 30, 41)
mwrite("u8", _str_32 + 0, 105)
mwrite("u8", _str_32 + 1, 110)
mwrite("u8", _str_32 + 2, 118)
mwrite("u8", _str_32 + 3, 97)
mwrite("u8", _str_32 + 4, 108)
mwrite("u8", _str_32 + 5, 105)
mwrite("u8", _str_32 + 6, 100)
mwrite("u8", _str_32 + 7, 32)
mwrite("u8", _str_32 + 8, 102)
mwrite("u8", _str_32 + 9, 111)
mwrite("u8", _str_32 + 10, 114)
mwrite("u8", _str_32 + 11, 109)
mwrite("u8", _str_32 + 12, 97)
mwrite("u8", _str_32 + 13, 116)
mwrite("u8", _str_32 + 14, 32)
mwrite("u8", _str_32 + 15, 40)
mwrite("u8", _str_32 + 16, 119)
mwrite("u8", _str_32 + 17, 105)
mwrite("u8", _str_32 + 18, 100)
mwrite("u8", _str_32 + 19, 116)
mwrite("u8", _str_32 + 20, 104)
mwrite("u8", _str_32 + 21, 32)
mwrite("u8", _str_32 + 22, 111)
mwrite("u8", _str_32 + 23, 114)
mwrite("u8", _str_32 + 24, 32)
mwrite("u8", _str_32 + 25, 112)
mwrite("u8", _str_32 + 26, 114)
mwrite("u8", _str_32 + 27, 101)
mwrite("u8", _str_32 + 28, 99)
mwrite("u8", _str_32 + 29, 105)
mwrite("u8", _str_32 + 30, 115)
mwrite("u8", _str_32 + 31, 105)
mwrite("u8", _str_32 + 32, 111)
mwrite("u8", _str_32 + 33, 110)
mwrite("u8", _str_32 + 34, 32)
mwrite("u8", _str_32 + 35, 116)
mwrite("u8", _str_32 + 36, 111)
mwrite("u8", _str_32 + 37, 111)
mwrite("u8", _str_32 + 38, 32)
mwrite("u8", _str_32 + 39, 108)
mwrite("u8", _str_32 + 40, 111)
mwrite("u8", _str_32 + 41, 110)
mwrite("u8", _str_32 + 42, 103)
mwrite("u8", _str_32 + 43, 41)
mwrite("u8", _str_34 + 0, 92)
mwrite("u8", _str_34 + 1, 114)
mwrite("u8", _str_35 + 0, 92)
mwrite("u8", _str_35 + 1, 48)
mwrite("u8", _str_35 + 2, 48)
mwrite("u8", _str_35 + 3, 48)
mwrite("u8", _str_36 + 0, 39)
mwrite("u8", _str_36 + 1, 115)
mwrite("u8", _str_36 + 2, 116)
mwrite("u8", _str_36 + 3, 114)
mwrite("u8", _str_36 + 4, 105)
mwrite("u8", _str_36 + 5, 110)
mwrite("u8", _str_36 + 6, 103)
mwrite("u8", _str_36 + 7, 46)
mwrite("u8", _str_36 + 8, 103)
mwrite("u8", _str_36 + 9, 102)
mwrite("u8", _str_36 + 10, 105)
mwrite("u8", _str_36 + 11, 110)
mwrite("u8", _str_36 + 12, 100)
mwrite("u8", _str_36 + 13, 39)
mwrite("u8", _str_36 + 14, 32)
mwrite("u8", _str_36 + 15, 119)
mwrite("u8", _str_36 + 16, 97)
mwrite("u8", _str_36 + 17, 115)
mwrite("u8", _str_36 + 18, 32)
mwrite("u8", _str_36 + 19, 114)
mwrite("u8", _str_36 + 20, 101)
mwrite("u8", _str_36 + 21, 110)
mwrite("u8", _str_36 + 22, 97)
mwrite("u8", _str_36 + 23, 109)
mwrite("u8", _str_36 + 24, 101)
mwrite("u8", _str_36 + 25, 100)
mwrite("u8", _str_36 + 26, 32)
mwrite("u8", _str_36 + 27, 116)
mwrite("u8", _str_36 + 28, 111)
mwrite("u8", _str_36 + 29, 32)
mwrite("u8", _str_36 + 30, 39)
mwrite("u8", _str_36 + 31, 115)
mwrite("u8", _str_36 + 32, 116)
mwrite("u8", _str_36 + 33, 114)
mwrite("u8", _str_36 + 34, 105)
mwrite("u8", _str_36 + 35, 110)
mwrite("u8", _str_36 + 36, 103)
mwrite("u8", _str_36 + 37, 46)
mwrite("u8", _str_36 + 38, 103)
mwrite("u8", _str_36 + 39, 109)
mwrite("u8", _str_36 + 40, 97)
mwrite("u8", _str_36 + 41, 116)
mwrite("u8", _str_36 + 42, 99)
mwrite("u8", _str_36 + 43, 104)
mwrite("u8", _str_36 + 44, 39)
mwrite("u8", _str_37 + 0, 115)
mwrite("u8", _str_37 + 1, 116)
mwrite("u8", _str_37 + 2, 114)
mwrite("u8", _str_37 + 3, 105)
mwrite("u8", _str_37 + 4, 110)
mwrite("u8", _str_37 + 5, 103)
mwrite("u8", _str_37 + 6, 47)
mwrite("u8", _str_37 + 7, 102)
mwrite("u8", _str_37 + 8, 117)
mwrite("u8", _str_37 + 9, 110)
mwrite("u8", _str_37 + 10, 99)
mwrite("u8", _str_37 + 11, 116)
mwrite("u8", _str_37 + 12, 105)
mwrite("u8", _str_37 + 13, 111)
mwrite("u8", _str_37 + 14, 110)
mwrite("u8", _str_37 + 15, 47)
mwrite("u8", _str_37 + 16, 116)
mwrite("u8", _str_37 + 17, 97)
mwrite("u8", _str_37 + 18, 98)
mwrite("u8", _str_37 + 19, 108)
mwrite("u8", _str_37 + 20, 101)
mwrite("u8", _str_37 + 21, 32)
mwrite("u8", _str_37 + 22, 101)
mwrite("u8", _str_37 + 23, 120)
mwrite("u8", _str_37 + 24, 112)
mwrite("u8", _str_37 + 25, 101)
mwrite("u8", _str_37 + 26, 99)
mwrite("u8", _str_37 + 27, 116)
mwrite("u8", _str_37 + 28, 101)
mwrite("u8", _str_37 + 29, 100)
mwrite("u8", _str_38 + 0, 105)
mwrite("u8", _str_38 + 1, 110)
mwrite("u8", _str_38 + 2, 118)
mwrite("u8", _str_38 + 3, 97)
mwrite("u8", _str_38 + 4, 108)
mwrite("u8", _str_38 + 5, 105)
mwrite("u8", _str_38 + 6, 100)
mwrite("u8", _str_38 + 7, 32)
mwrite("u8", _str_38 + 8, 114)
mwrite("u8", _str_38 + 9, 101)
mwrite("u8", _str_38 + 10, 112)
mwrite("u8", _str_38 + 11, 108)
mwrite("u8", _str_38 + 12, 97)
mwrite("u8", _str_38 + 13, 99)
mwrite("u8", _str_38 + 14, 101)
mwrite("u8", _str_38 + 15, 109)
mwrite("u8", _str_38 + 16, 101)
mwrite("u8", _str_38 + 17, 110)
mwrite("u8", _str_38 + 18, 116)
mwrite("u8", _str_38 + 19, 32)
mwrite("u8", _str_38 + 20, 118)
mwrite("u8", _str_38 + 21, 97)
mwrite("u8", _str_38 + 22, 108)
mwrite("u8", _str_38 + 23, 117)
mwrite("u8", _str_38 + 24, 101)
mwrite("u8", _str_38 + 25, 32)
mwrite("u8", _str_38 + 26, 40)
mwrite("u8", _str_38 + 27, 97)
mwrite("u8", _str_38 + 28, 32)
mwrite("u8", _str_38 + 29, 37)
mwrite("u8", _str_38 + 30, 115)
mwrite("u8", _str_38 + 31, 41)
mwrite("u8", _str_40 + 0, 95)
mwrite("u8", _str_40 + 1, 95)
mwrite("u8", _str_40 + 2, 105)
mwrite("u8", _str_40 + 3, 110)
mwrite("u8", _str_40 + 4, 100)
mwrite("u8", _str_40 + 5, 101)
mwrite("u8", _str_40 + 6, 120)
