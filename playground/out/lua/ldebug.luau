--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 3055
local _str_1 = _mglobals + 3090
local _str_2 = _mglobals + 3115
local _str_3 = _mglobals + 3127
local _str_4 = _mglobals + 3149
local _str_5 = _mglobals + 3182
local _str_6 = _mglobals + 3212
local _str_7 = _mglobals + 3225
local _str_8 = _mglobals + 3226
local _str_9 = _mglobals + 3231
local _str_10 = _mglobals + 3244
local _str_11 = _mglobals + 3249
local _str_12 = _mglobals + 3251
local _str_13 = _mglobals + 3256
local _str_14 = _mglobals + 3260
local _str_15 = _mglobals + 3266
local _str_16 = _mglobals + 3273
local _str_17 = _mglobals + 3279
local _str_18 = _mglobals + 3281
local _str_19 = _mglobals + 3289
local _str_20 = _mglobals + 3296

-- i32 (ptr, ptr, i32, i32)
function lua_sethook(a0: ptr, a1: ptr, a2: number, a3: number): number
	local v0: boolean, v1: boolean, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: number, v8: ptr
	v0 = (a1 == 0)
	v1 = (a2 == 0)
	v2 = (if v1 then 0 else a1)
	v3 = (a0 + 112)
	mwrite("ptr", v3, v2)
	v4 = (a0 + 104)
	mwrite("u32", v4, a3)
	v5 = (a0 + 108)
	mwrite("u32", v5, a3)
	v6 = bit32.band(a2, 255)
	v7 = (if v0 then 0 else v6)
	v8 = (a0 + 100)
	mwrite("u8", v8, v7)
	return 1
end
_functab[270] = lua_sethook
mwrite("u32", _mfunctab + 812, 270)

-- ptr (ptr)
function lua_gethook(a0: ptr): ptr
	local v0: ptr, v1: ptr
	v0 = (a0 + 112)
	v1 = mread("ptr", v0)
	return v1
end
_functab[264] = lua_gethook
mwrite("u32", _mfunctab + 816, 264)

-- i32 (ptr)
function lua_gethookmask(a0: ptr): number
	local v0: ptr, v1: number, v2: number
	v0 = (a0 + 100)
	v1 = mread("u8", v0)
	v2 = v1
	return v2
end
_functab[263] = lua_gethookmask
mwrite("u32", _mfunctab + 820, 263)

-- i32 (ptr)
function lua_gethookcount(a0: ptr): number
	local v0: ptr, v1: number
	v0 = (a0 + 104)
	v1 = mread("u32", v0)
	return v1
end
_functab[267] = lua_gethookcount
mwrite("u32", _mfunctab + 824, 267)

-- i32 (ptr, i32, ptr)
function lua_getstack(a0: ptr, a1: number, a2: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: boolean, v8: number, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: number, v14: boolean, v15: ptr, v16: number, v17: number, v18: number, v19: ptr, v20: boolean, v21: number, v22: ptr, v23: boolean, v24: ptr, v25: ptr, v26: boolean, v27lo: number, v27hi: number, v28lo: number, v28hi: number, v29lo: number, v29hi: number, v30lo: number, v30hi: number, v31: number, v32: number, v33: ptr, v34: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 40)
			v1 = mread("ptr", v0)
			v2 = ((bit32.bxor(a1, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v2 then
				_dispatchPc = 1
			else
				v21, v22 = a1, v1
				_dispatchPc = 6
			end
		elseif _dispatchPc == 1 then
			v3 = (a0 + 80)
			v4 = mread("ptr", v3)
			v5, v6 = v1, a1
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v7 = (v5 > v4)
			if v7 then
				_dispatchPc = 3
			else
				v34 = 0
				_dispatchPc = 10
			end
		elseif _dispatchPc == 3 then
			v8 = bit32.band((v6 + 4294967295), 4294967295)
			v9 = (v5 + 8)
			v10 = mread("ptr", v9)
			v11 = mread("ptr", v10)
			v12 = (v11 + 10)
			v13 = mread("u8", v12)
			v14 = (v13 == 0)
			if v14 then
				_dispatchPc = 4
			else
				v18 = v8
				_dispatchPc = 5
			end
		elseif _dispatchPc == 4 then
			v15 = (v5 + 36)
			v16 = mread("u32", v15)
			v17 = bit32.band((v8 - v16), 4294967295)
			v18 = v17
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v19 = (v5 - 40)
			v20 = ((bit32.bxor(v18, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v20 then
				v5, v6 = v19, v18
				_dispatchPc = 2
			else
				v21, v22 = v18, v19
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v23 = (v21 == 0)
			if v23 then
				_dispatchPc = 7
			else
				v32 = 0
				_dispatchPc = 9
			end
		elseif _dispatchPc == 7 then
			v24 = (a0 + 80)
			v25 = mread("ptr", v24)
			v26 = (v22 > v25)
			if v26 then
				_dispatchPc = 8
			else
				v34 = 0
				_dispatchPc = 10
			end
		elseif _dispatchPc == 8 then
			v27lo, v27hi = v22, 0
			v28lo, v28hi = v25, 0
			v29lo, v29hi = bit32.band(v27lo - v28lo, 0xFFFFFFFF), bit32.band(v27hi - v28hi - (v27lo < v28lo and 1 or 0), 0xFFFFFFFF)
			v30lo, v30hi = _i64_sdiv(v29lo, v29hi, 40, 0)
			v31 = bit32.band(v30lo, 4294967295)
			v32 = v31
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v33 = (a2 + 116)
			mwrite("u32", v33, v32)
			v34 = 1
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			return v34
		end
	end
end
_functab[106] = lua_getstack
mwrite("u32", _mfunctab + 828, 106)

-- ptr (ptr, ptr, i32)
function lua_getlocal(a0: ptr, a1: ptr, a2: number): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: boolean, v11: ptr, v12: ptr, v13: number, v14: boolean, v15: ptr, v16: ptr, v17: boolean, v18: ptr, v19: ptr, v20: boolean, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31lo: number, v31hi: number, v32: ptr, v33: ptr, v34lo: number, v34hi: number, v35lo: number, v35hi: number, v36lo: number, v36hi: number, v37: number, v38: number, v39: ptr, v40: boolean, v41: ptr, v42lo: number, v42hi: number, v43: ptr, v44: ptr, v45: boolean, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51lo: number, v51hi: number, v52lo: number, v52hi: number, v53lo: number, v53hi: number, v54lo: number, v54hi: number, v55lo: number, v55hi: number, v56: boolean, v57: boolean, v58: boolean, v59lo: number, v59hi: number, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 80)
			v1 = mread("ptr", v0)
			v2 = (a1 + 116)
			v3 = mread("u32", v2)
			v4lo, v4hi = v3, bit32.arshift(v3, 31)
			v5 = (v1 + (bit32.bxor(v4lo, 2147483648) - 2147483648) * 40)
			v6 = (v5 + 8)
			v7 = mread("ptr", v6)
			v8 = (v7 + 8)
			v9 = mread("u32", v8)
			v10 = (v9 == 6)
			if v10 then
				_dispatchPc = 1
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 1 then
			v11 = mread("ptr", v7)
			v12 = (v11 + 10)
			v13 = mread("u8", v12)
			v14 = (v13 == 0)
			if v14 then
				_dispatchPc = 2
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 2 then
			v15 = (v11 + 32)
			v16 = mread("ptr", v15)
			v17 = (v16 == 0)
			if v17 then
				_dispatchPc = 8
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v18 = (a0 + 40)
			v19 = mread("ptr", v18)
			v20 = (v5 == v19)
			if v20 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v21 = (v5 + 24)
			v22 = mread("ptr", v21)
			v29, v30 = v16, v22
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			v23 = (a0 + 48)
			v24 = mread("ptr", v23)
			v25 = (v5 + 24)
			mwrite("ptr", v25, v24)
			v26 = mread("ptr", v7)
			v27 = (v26 + 32)
			v28 = mread("ptr", v27)
			v29, v30 = v28, v24
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v31lo, v31hi = v30, 0
			v32 = (v29 + 24)
			v33 = mread("ptr", v32)
			v34lo, v34hi = v33, 0
			v35lo, v35hi = bit32.band(v31lo - v34lo, 0xFFFFFFFF), bit32.band(v31hi - v34hi - (v31lo < v34lo and 1 or 0), 0xFFFFFFFF)
			v36lo, v36hi = _i64_lshr(v35lo, v35hi, 2)
			v37 = bit32.band(v36lo, 4294967295)
			v38 = bit32.band((v37 + 4294967295), 4294967295)
			v39 = luaF_getlocalname(v16, a2, v38)
			v40 = (v39 == 0)
			if v40 then
				_dispatchPc = 8
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v41 = mread("ptr", v5)
			v42lo, v42hi = a2, bit32.arshift(a2, 31)
			v59lo, v59hi, v60, v61 = v42lo, v42hi, v41, v39
			_dispatchPc = 9
		elseif _dispatchPc == 8 then
			v43 = (a0 + 40)
			v44 = mread("ptr", v43)
			v45 = (v5 == v44)
			v46 = (a0 + 16)
			v47 = (v5 + 48)
			v48 = (if v45 then v46 else v47)
			v49 = mread("ptr", v48)
			v50 = mread("ptr", v5)
			v51lo, v51hi = v49, 0
			v52lo, v52hi = v50, 0
			v53lo, v53hi = bit32.band(v51lo - v52lo, 0xFFFFFFFF), bit32.band(v51hi - v52hi - (v51lo < v52lo and 1 or 0), 0xFFFFFFFF)
			v54lo, v54hi = _i64_ashr(v53lo, v53hi, 4)
			v55lo, v55hi = a2, bit32.arshift(a2, 31)
			v56 = (bit32.bxor(v54hi, 0x80000000) > bit32.bxor(v55hi, 0x80000000) or (bit32.bxor(v54hi, 0x80000000) == bit32.bxor(v55hi, 0x80000000) and v54lo >= v55lo))
			v57 = ((bit32.bxor(a2, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			v58 = (v57 and v56)
			if v58 then
				v59lo, v59hi, v60, v61 = v55lo, v55hi, v50, _str_6
				_dispatchPc = 9
			else
				v64 = 0
				_dispatchPc = 10
			end
		elseif _dispatchPc == 9 then
			v62 = (v60 + (bit32.bxor(v59lo, 2147483648) - 2147483648) * 16)
			v63 = (v62 - 16)
			luaA_pushobject(a0, v63)
			v64 = v61
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			return v64
		end
	end
end
_functab[268] = lua_getlocal
mwrite("u32", _mfunctab + 832, 268)

-- ptr (ptr, ptr, i32)
function lua_setlocal(a0: ptr, a1: ptr, a2: number): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: boolean, v11: ptr, v12: ptr, v13: number, v14: boolean, v15: ptr, v16: ptr, v17: boolean, v18: ptr, v19: ptr, v20: boolean, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31lo: number, v31hi: number, v32: ptr, v33: ptr, v34lo: number, v34hi: number, v35lo: number, v35hi: number, v36lo: number, v36hi: number, v37: number, v38: number, v39: ptr, v40: boolean, v41: ptr, v42lo: number, v42hi: number, v43: ptr, v44: ptr, v45: boolean, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51lo: number, v51hi: number, v52lo: number, v52hi: number, v53lo: number, v53hi: number, v54lo: number, v54hi: number, v55lo: number, v55hi: number, v56: boolean, v57: boolean, v58: boolean, v59lo: number, v59hi: number, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: ptr, v65: ptr, v66: ptr, v67lo: number, v67hi: number, v68: ptr, v69: number, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 80)
			v1 = mread("ptr", v0)
			v2 = (a1 + 116)
			v3 = mread("u32", v2)
			v4lo, v4hi = v3, bit32.arshift(v3, 31)
			v5 = (v1 + (bit32.bxor(v4lo, 2147483648) - 2147483648) * 40)
			v6 = (v5 + 8)
			v7 = mread("ptr", v6)
			v8 = (v7 + 8)
			v9 = mread("u32", v8)
			v10 = (v9 == 6)
			if v10 then
				_dispatchPc = 1
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 1 then
			v11 = mread("ptr", v7)
			v12 = (v11 + 10)
			v13 = mread("u8", v12)
			v14 = (v13 == 0)
			if v14 then
				_dispatchPc = 2
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 2 then
			v15 = (v11 + 32)
			v16 = mread("ptr", v15)
			v17 = (v16 == 0)
			if v17 then
				_dispatchPc = 8
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v18 = (a0 + 40)
			v19 = mread("ptr", v18)
			v20 = (v5 == v19)
			if v20 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v21 = (v5 + 24)
			v22 = mread("ptr", v21)
			v29, v30 = v16, v22
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			v23 = (a0 + 48)
			v24 = mread("ptr", v23)
			v25 = (v5 + 24)
			mwrite("ptr", v25, v24)
			v26 = mread("ptr", v7)
			v27 = (v26 + 32)
			v28 = mread("ptr", v27)
			v29, v30 = v28, v24
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v31lo, v31hi = v30, 0
			v32 = (v29 + 24)
			v33 = mread("ptr", v32)
			v34lo, v34hi = v33, 0
			v35lo, v35hi = bit32.band(v31lo - v34lo, 0xFFFFFFFF), bit32.band(v31hi - v34hi - (v31lo < v34lo and 1 or 0), 0xFFFFFFFF)
			v36lo, v36hi = _i64_lshr(v35lo, v35hi, 2)
			v37 = bit32.band(v36lo, 4294967295)
			v38 = bit32.band((v37 + 4294967295), 4294967295)
			v39 = luaF_getlocalname(v16, a2, v38)
			v40 = (v39 == 0)
			if v40 then
				_dispatchPc = 8
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v41 = mread("ptr", v5)
			v42lo, v42hi = a2, bit32.arshift(a2, 31)
			v59lo, v59hi, v60, v61 = v42lo, v42hi, v41, v39
			_dispatchPc = 9
		elseif _dispatchPc == 8 then
			v43 = (a0 + 40)
			v44 = mread("ptr", v43)
			v45 = (v5 == v44)
			v46 = (a0 + 16)
			v47 = (v5 + 48)
			v48 = (if v45 then v46 else v47)
			v49 = mread("ptr", v48)
			v50 = mread("ptr", v5)
			v51lo, v51hi = v49, 0
			v52lo, v52hi = v50, 0
			v53lo, v53hi = bit32.band(v51lo - v52lo, 0xFFFFFFFF), bit32.band(v51hi - v52hi - (v51lo < v52lo and 1 or 0), 0xFFFFFFFF)
			v54lo, v54hi = _i64_ashr(v53lo, v53hi, 4)
			v55lo, v55hi = a2, bit32.arshift(a2, 31)
			v56 = (bit32.bxor(v54hi, 0x80000000) > bit32.bxor(v55hi, 0x80000000) or (bit32.bxor(v54hi, 0x80000000) == bit32.bxor(v55hi, 0x80000000) and v54lo >= v55lo))
			v57 = ((bit32.bxor(a2, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			v58 = (v57 and v56)
			if v58 then
				v59lo, v59hi, v60, v61 = v55lo, v55hi, v50, _str_6
				_dispatchPc = 9
			else
				v71 = 0
				_dispatchPc = 10
			end
		elseif _dispatchPc == 9 then
			v62 = (a0 + 16)
			v63 = mread("ptr", v62)
			v64 = (v63 - 16)
			v65 = (v60 + (bit32.bxor(v59lo, 2147483648) - 2147483648) * 16)
			v66 = (v65 - 16)
			v67lo, v67hi = mread("u32", v64), mread("u32", (v64 + 4))
			mwrite("u32", v66, v67lo)
			mwrite("u32", (v66 + 4), v67hi)
			v68 = (v63 - 8)
			v69 = mread("u32", v68)
			v70 = (v65 - 8)
			mwrite("u32", v70, v69)
			v71 = v61
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			v72 = (a0 + 16)
			v73 = mread("ptr", v72)
			v74 = (v73 - 16)
			mwrite("ptr", v72, v74)
			return v71
		end
	end
end
_functab[271] = lua_setlocal
mwrite("u32", _mfunctab + 836, 271)

-- i32 (ptr, ptr, ptr)
function lua_getinfo(a0: ptr, a1: ptr, a2: ptr): number
	local v0: number, v1: boolean, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: number, v9: boolean, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: boolean, v21: boolean, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: ptr, v40: ptr, v41: ptr, v42: ptr, v43: number, v44: number, v45: number, v46: boolean, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: number, v54: ptr, v55: ptr, v56: number, v57: boolean, v58: ptr, v59: ptr, v60: number, v61: ptr, v62: ptr, v63: ptr, v64: number, v65: boolean, v66: ptr, v67: ptr, v68: number, v69: boolean, v70: ptr, v71: boolean, v72: ptr, v73: ptr, v74: ptr, v75: ptr, v76: ptr, v77: ptr, v78: ptr, v79: ptr, v80: ptr, v81lo: number, v81hi: number, v82lo: number, v82hi: number, v83lo: number, v83hi: number, v84lo: number, v84hi: number, v85: number, v86lo: number, v86hi: number, v87: boolean, v88: ptr, v89: ptr, v90: boolean, v91lo: number, v91hi: number, v92: ptr, v93: number, v94: number, v95: number, v96: number, v97: ptr, v98: ptr, v99: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = mread("u8", a1)
			v1 = (v0 == 62)
			if v1 then
				_dispatchPc = 3
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v7 = (a2 + 116)
			v8 = mread("u32", v7)
			v9 = (v8 == 0)
			if v9 then
				__v[290] = a1
				_dispatchPc = 39
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v10 = (a0 + 80)
			v11 = mread("ptr", v10)
			v12lo, v12hi = v8, bit32.arshift(v8, 31)
			v13 = (v11 + (bit32.bxor(v12lo, 2147483648) - 2147483648) * 40)
			v14 = (v13 + 8)
			v15 = mread("ptr", v14)
			v16 = mread("ptr", v15)
			v17, v18, v19 = v13, v16, a1
			_dispatchPc = 4
		elseif _dispatchPc == 3 then
			v2 = (a0 + 16)
			v3 = mread("ptr", v2)
			v4 = (v3 - 16)
			v5 = (a1 + 1)
			v6 = mread("ptr", v4)
			mwrite("ptr", v2, v4)
			v17, v18, v19 = 0, v6, v5
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v20 = (v18 == 0)
			if v20 then
				__v[290] = v19
				_dispatchPc = 39
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v21 = (v17 == 0)
			v22 = (a2 + 8)
			v23 = (v17 + 8)
			v24 = (v17 + 36)
			v25 = (v17 - 40)
			v26 = (v17 - 32)
			v27 = (a0 + 40)
			v28 = (v17 - 16)
			v29 = (a0 + 48)
			v30 = (a2 + 16)
			v31 = (v18 + 11)
			v32 = (a2 + 44)
			v33 = (v17 + 24)
			v34 = (a2 + 40)
			v35 = (v18 + 10)
			v36 = (a2 + 32)
			v37 = (a2 + 48)
			v38 = (v18 + 32)
			v39 = (a2 + 52)
			v40 = (a2 + 24)
			v41 = (a2 + 56)
			v42, v43 = v19, 1
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v44 = mread("u8", v42)
			if v44 == 0 then
				_dispatchPc = 34
			elseif v44 == 83 then
				_dispatchPc = 30
			elseif v44 == 108 then
				_dispatchPc = 20
			elseif v44 == 117 then
				_dispatchPc = 19
			elseif v44 == 110 then
				_dispatchPc = 7
			elseif v44 == 76 or v44 == 102 then
				__v[286] = v43
				_dispatchPc = 38
			else
				_dispatchPc = 37
			end
		elseif _dispatchPc == 7 then
			if v21 then
				_dispatchPc = 18
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v97 = mread("ptr", v23)
			v98 = (v97 + 8)
			v99 = mread("u32", v98)
			__v[200] = (v99 == 6)
			if __v[200] then
				_dispatchPc = 9
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 9 then
			__v[202] = mread("ptr", v97)
			__v[204] = (__v[202] + 10)
			__v[206] = mread("u8", __v[204])
			__v[208] = (__v[206] == 0)
			if __v[208] then
				_dispatchPc = 10
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 10 then
			__v[210] = mread("u32", v24)
			__v[212] = ((bit32.bxor(__v[210], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[212] then
				_dispatchPc = 18
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			__v[214] = mread("ptr", v26)
			__v[216] = (__v[214] + 8)
			__v[218] = mread("u32", __v[216])
			__v[220] = (__v[218] == 6)
			if __v[220] then
				_dispatchPc = 12
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 12 then
			__v[222] = mread("ptr", __v[214])
			__v[224] = (__v[222] + 10)
			__v[226] = mread("u8", __v[224])
			__v[228] = (__v[226] == 0)
			if __v[228] then
				_dispatchPc = 13
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 13 then
			__v[230] = (__v[222] + 32)
			__v[232] = mread("ptr", __v[230])
			__v[234] = (__v[232] + 24)
			__v[236] = mread("ptr", __v[234])
			__v[238] = mread("ptr", v27)
			__v[240] = (v25 == __v[238])
			if __v[240] then
				_dispatchPc = 15
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			__v[242] = mread("ptr", v28)
			__v[256], __v[258] = __v[236], __v[242]
			_dispatchPc = 16
		elseif _dispatchPc == 15 then
			__v[244] = mread("ptr", v29)
			mwrite("ptr", v28, __v[244])
			__v[246] = mread("ptr", __v[214])
			__v[248] = (__v[246] + 32)
			__v[250] = mread("ptr", __v[248])
			__v[252] = (__v[250] + 24)
			__v[254] = mread("ptr", __v[252])
			__v[256], __v[258] = __v[254], __v[244]
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			__v[260], __v[261] = __v[258], 0
			__v[262], __v[263] = __v[256], 0
			__v[264], __v[265] = bit32.band(__v[260] - __v[262], 0xFFFFFFFF), bit32.band(__v[261] - __v[263] - (__v[260] < __v[262] and 1 or 0), 0xFFFFFFFF)
			__v[266], __v[267] = _i64_shl(__v[264], __v[265], 30)
			__v[268], __v[269] = bit32.band(__v[266] + 0, 0xFFFFFFFF), bit32.band(__v[267] + 4294967295 + (__v[266] + 0 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[270], __v[271] = _i64_ashr(__v[268], __v[269], 32)
			__v[272] = (__v[236] + (bit32.bxor(__v[270], 2147483648) - 2147483648) * 4)
			__v[274] = mread("u32", __v[272])
			__v[276] = bit32.band(__v[274], 63)
			if __v[276] == 28 or __v[276] == 29 or __v[276] == 33 then
				_dispatchPc = 17
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 17 then
			__v[278] = bit32.rshift(__v[274], 6)
			__v[280] = bit32.band(__v[278], 255)
			__v[282] = getobjname(a0, v25, __v[280], v22)
			mwrite("ptr", v30, __v[282])
			__v[284] = (__v[282] == 0)
			if __v[284] then
				_dispatchPc = 18
			else
				__v[286] = v43
				_dispatchPc = 38
			end
		elseif _dispatchPc == 18 then
			mwrite("ptr", v30, _str_7)
			mwrite("ptr", v22, 0)
			__v[286] = v43
			_dispatchPc = 38
		elseif _dispatchPc == 19 then
			v95 = mread("u8", v31)
			v96 = v95
			mwrite("u32", v32, v96)
			__v[286] = v43
			_dispatchPc = 38
		elseif _dispatchPc == 20 then
			if v21 then
				v94 = 4294967295
				_dispatchPc = 29
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			v62 = mread("ptr", v23)
			v63 = (v62 + 8)
			v64 = mread("u32", v63)
			v65 = (v64 == 6)
			if v65 then
				_dispatchPc = 22
			else
				v94 = 4294967295
				_dispatchPc = 29
			end
		elseif _dispatchPc == 22 then
			v66 = mread("ptr", v62)
			v67 = (v66 + 10)
			v68 = mread("u8", v67)
			v69 = (v68 == 0)
			if v69 then
				_dispatchPc = 23
			else
				v94 = 4294967295
				_dispatchPc = 29
			end
		elseif _dispatchPc == 23 then
			v70 = mread("ptr", v27)
			v71 = (v17 == v70)
			if v71 then
				_dispatchPc = 25
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			v72 = mread("ptr", v33)
			v75, v76 = v66, v72
			_dispatchPc = 26
		elseif _dispatchPc == 25 then
			v73 = mread("ptr", v29)
			mwrite("ptr", v33, v73)
			v74 = mread("ptr", v62)
			v75, v76 = v74, v73
			_dispatchPc = 26
		elseif _dispatchPc == 26 then
			v77 = (v75 + 32)
			v78 = mread("ptr", v77)
			v79 = (v78 + 24)
			v80 = mread("ptr", v79)
			v81lo, v81hi = v76, 0
			v82lo, v82hi = v80, 0
			v83lo, v83hi = bit32.band(v81lo - v82lo, 0xFFFFFFFF), bit32.band(v81hi - v82hi - (v81lo < v82lo and 1 or 0), 0xFFFFFFFF)
			v84lo, v84hi = _i64_lshr(v83lo, v83hi, 2)
			v85 = bit32.band(v84lo, 4294967295)
			v86lo, v86hi = bit32.band(v84lo + 4294967295, 0xFFFFFFFF), bit32.band(v84hi + 0 + (v84lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v87 = ((bit32.bxor(v85, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
			if v87 then
				v94 = 4294967295
				_dispatchPc = 29
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 27 then
			v88 = (v78 + 40)
			v89 = mread("ptr", v88)
			v90 = (v89 == 0)
			if v90 then
				v94 = 0
				_dispatchPc = 29
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 28 then
			v91lo, v91hi = bit32.band(v86lo, 4294967295), bit32.band(v86hi, 0)
			v92 = (v89 + (bit32.bxor(v91lo, 2147483648) - 2147483648) * 4)
			v93 = mread("u32", v92)
			v94 = v93
			_dispatchPc = 29
		elseif _dispatchPc == 29 then
			mwrite("u32", v34, v94)
			__v[286] = v43
			_dispatchPc = 38
		elseif _dispatchPc == 30 then
			v45 = mread("u8", v35)
			v46 = (v45 == 0)
			if v46 then
				_dispatchPc = 32
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 31 then
			mwrite("ptr", v36, _str_10)
			mwrite("u32", v37, 4294967295)
			v59, v60, v61 = _str_10, 4294967295, _str_11
			_dispatchPc = 33
		elseif _dispatchPc == 32 then
			v47 = mread("ptr", v38)
			v48 = (v47 + 64)
			v49 = mread("ptr", v48)
			v50 = (v49 + 24)
			mwrite("ptr", v36, v50)
			v51 = mread("ptr", v38)
			v52 = (v51 + 96)
			v53 = mread("u32", v52)
			mwrite("u32", v37, v53)
			v54 = mread("ptr", v38)
			v55 = (v54 + 100)
			v56 = mread("u32", v55)
			v57 = (v53 == 0)
			v58 = (if v57 then _str_12 else _str_13)
			v59, v60, v61 = v50, v56, v58
			_dispatchPc = 33
		elseif _dispatchPc == 33 then
			mwrite("u32", v39, v60)
			mwrite("ptr", v40, v61)
			luaO_chunkid(v41, v59, 60, 0)
			__v[286] = v43
			_dispatchPc = 38
		elseif _dispatchPc == 34 then
			__v[314] = strchr(v19, 102)
			__v[316] = (__v[314] == 0)
			if __v[316] then
				_dispatchPc = 36
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			__v[324] = (a0 + 16)
			__v[326] = mread("ptr", __v[324])
			mwrite("ptr", __v[326], v18)
			__v[328] = (__v[326] + 8)
			mwrite("u32", __v[328], 6)
			__v[330] = mread("ptr", __v[324])
			__v[332], __v[334], __v[336], __v[338], __v[340] = false, v19, v18, v43, __v[330]
			_dispatchPc = 41
		elseif _dispatchPc == 36 then
			__v[372] = strchr(v19, 76)
			__v[374] = (__v[372] == 0)
			if __v[374] then
				__v[466] = v43
				_dispatchPc = 54
			else
				__v[376], __v[378] = v43, v18
				_dispatchPc = 46
			end
		elseif _dispatchPc == 37 then
			__v[286] = 0
			_dispatchPc = 38
		elseif _dispatchPc == 38 then
			__v[288] = (v42 + 1)
			v42, v43 = __v[288], __v[286]
			_dispatchPc = 6
		elseif _dispatchPc == 39 then
			__v[292] = (a2 + 16)
			mwrite("ptr", __v[292], _str_7)
			__v[294] = (a2 + 8)
			mwrite("ptr", __v[294], _str_7)
			__v[296] = (a2 + 24)
			mwrite("ptr", __v[296], _str_8)
			__v[298] = (a2 + 40)
			mwrite("u32", __v[298], 4294967295)
			__v[300] = (a2 + 48)
			mwrite("u32", __v[300], 4294967295)
			__v[302] = (a2 + 52)
			mwrite("u32", __v[302], 4294967295)
			__v[304] = (a2 + 32)
			mwrite("ptr", __v[304], _str_9)
			__v[306] = (a2 + 56)
			luaO_chunkid(__v[306], _str_9, 60, 0)
			__v[308] = (a2 + 44)
			mwrite("u32", __v[308], 0)
			__v[310] = strchr(__v[290], 102)
			__v[312] = (__v[310] == 0)
			if __v[312] then
				__v[360], __v[362], __v[364], __v[366] = 1, 0, __v[290], true
				_dispatchPc = 44
			else
				_dispatchPc = 40
			end
		elseif _dispatchPc == 40 then
			__v[318] = (a0 + 16)
			__v[320] = mread("ptr", __v[318])
			__v[322] = (__v[320] + 8)
			mwrite("u32", __v[322], 0)
			__v[332], __v[334], __v[336], __v[338], __v[340] = true, __v[290], 0, 1, __v[320]
			_dispatchPc = 41
		elseif _dispatchPc == 41 then
			__v[342] = (a0 + 56)
			__v[344] = mread("ptr", __v[342])
			__v[346] = (a0 + 16)
			__v[348], __v[349] = __v[344], 0
			__v[350], __v[351] = __v[340], 0
			__v[352], __v[353] = bit32.band(__v[348] - __v[350], 0xFFFFFFFF), bit32.band(__v[349] - __v[351] - (__v[348] < __v[350] and 1 or 0), 0xFFFFFFFF)
			__v[354] = (bit32.bxor(__v[353], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[353], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[352] < 17))
			if __v[354] then
				_dispatchPc = 42
			else
				_dispatchPc = 43
			end
		elseif _dispatchPc == 42 then
			luaD_growstack(a0, 1)
			_dispatchPc = 43
		elseif _dispatchPc == 43 then
			__v[356] = mread("ptr", __v[346])
			__v[358] = (__v[356] + 16)
			mwrite("ptr", __v[346], __v[358])
			__v[360], __v[362], __v[364], __v[366] = __v[338], __v[336], __v[334], __v[332]
			_dispatchPc = 44
		elseif _dispatchPc == 44 then
			__v[368] = strchr(__v[364], 76)
			__v[370] = (__v[368] == 0)
			if __v[370] then
				__v[466] = __v[360]
				_dispatchPc = 54
			else
				_dispatchPc = 45
			end
		elseif _dispatchPc == 45 then
			if __v[366] then
				__v[386] = __v[360]
				_dispatchPc = 50
			else
				__v[376], __v[378] = __v[360], __v[362]
				_dispatchPc = 46
			end
		elseif _dispatchPc == 46 then
			__v[380] = (__v[378] + 10)
			__v[382] = mread("u8", __v[380])
			__v[384] = (__v[382] == 0)
			if __v[384] then
				_dispatchPc = 47
			else
				__v[386] = __v[376]
				_dispatchPc = 50
			end
		elseif _dispatchPc == 47 then
			__v[394] = luaH_new(a0, 0, 0)
			__v[396] = (__v[378] + 32)
			__v[398] = mread("ptr", __v[396])
			__v[400] = (__v[398] + 40)
			__v[402] = mread("ptr", __v[400])
			__v[404] = (__v[398] + 84)
			__v[406] = mread("u32", __v[404])
			__v[408] = ((bit32.bxor(__v[406], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[408] then
				__v[410], __v[411] = 0, 0
				_dispatchPc = 48
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 48 then
			__v[412] = (__v[402] + (bit32.bxor(__v[410], 2147483648) - 2147483648) * 4)
			__v[414] = mread("u32", __v[412])
			__v[416] = luaH_setnum(a0, __v[394], __v[414])
			mwrite("u32", __v[416], 1)
			__v[418] = (__v[416] + 8)
			mwrite("u32", __v[418], 1)
			__v[420], __v[421] = bit32.band(__v[410] + 1, 0xFFFFFFFF), bit32.band(__v[411] + 0 + (__v[410] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[422] = mread("ptr", __v[396])
			__v[424] = (__v[422] + 84)
			__v[426] = mread("u32", __v[424])
			__v[428], __v[429] = __v[426], bit32.arshift(__v[426], 31)
			__v[430] = (bit32.bxor(__v[421], 0x80000000) < bit32.bxor(__v[429], 0x80000000) or (bit32.bxor(__v[421], 0x80000000) == bit32.bxor(__v[429], 0x80000000) and __v[420] < __v[428]))
			if __v[430] then
				__v[410], __v[411] = __v[420], __v[421]
				_dispatchPc = 48
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 49 then
			__v[432] = (a0 + 16)
			__v[434] = mread("ptr", __v[432])
			mwrite("ptr", __v[434], __v[394])
			__v[436] = (__v[434] + 8)
			mwrite("u32", __v[436], 5)
			__v[438] = mread("ptr", __v[432])
			__v[440], __v[442] = __v[376], __v[438]
			_dispatchPc = 51
		elseif _dispatchPc == 50 then
			__v[388] = (a0 + 16)
			__v[390] = mread("ptr", __v[388])
			__v[392] = (__v[390] + 8)
			mwrite("u32", __v[392], 0)
			__v[440], __v[442] = __v[386], __v[390]
			_dispatchPc = 51
		elseif _dispatchPc == 51 then
			__v[444] = (a0 + 56)
			__v[446] = mread("ptr", __v[444])
			__v[448], __v[449] = __v[446], 0
			__v[450], __v[451] = __v[442], 0
			__v[452], __v[453] = bit32.band(__v[448] - __v[450], 0xFFFFFFFF), bit32.band(__v[449] - __v[451] - (__v[448] < __v[450] and 1 or 0), 0xFFFFFFFF)
			__v[454] = (bit32.bxor(__v[453], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[453], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[452] < 17))
			if __v[454] then
				_dispatchPc = 52
			else
				__v[460] = __v[442]
				_dispatchPc = 53
			end
		elseif _dispatchPc == 52 then
			luaD_growstack(a0, 1)
			__v[456] = (a0 + 16)
			__v[458] = mread("ptr", __v[456])
			__v[460] = __v[458]
			_dispatchPc = 53
		elseif _dispatchPc == 53 then
			__v[462] = (a0 + 16)
			__v[464] = (__v[460] + 16)
			mwrite("ptr", __v[462], __v[464])
			__v[466] = __v[440]
			_dispatchPc = 54
		elseif _dispatchPc == 54 then
			return __v[466]
		end
	end
end
_functab[108] = lua_getinfo
mwrite("u32", _mfunctab + 840, 108)

-- i32 (i32)
function luaG_checkopenop(a0: number): number
	local v0: number, v1: boolean, v2: number, v3: number
	v0 = bit32.band(a0, 63)
	if v0 == 28 or v0 == 29 or v0 == 30 or v0 == 34 then
		v1 = (a0 < 8388608)
		v2 = (v1 and 1 or 0)
		v3 = v2
	else
		v3 = 0
	end
	return v3
end
_functab[273] = luaG_checkopenop
mwrite("u32", _mfunctab + 844, 273)

-- i32 (ptr)
function luaG_checkcode(a0: ptr): number
	local v0: ptr, v1: number, v2: number, v3: boolean, v4: number
	v0 = (a0 + 80)
	v1 = mread("u32", v0)
	v2 = symbexec(a0, v1, 255)
	v3 = (v2 ~= 0)
	v4 = (v3 and 1 or 0)
	return v4
end
_functab[274] = luaG_checkcode
mwrite("u32", _mfunctab + 848, 274)

-- i32 (ptr, i32, i32)
function symbexec(a0: ptr, a1: number, a2: number): number
	local v0: ptr, v1: number, v2: ptr, v3: number, v4: boolean, v5: number, v6: ptr, v7: number, v8: number, v9: ptr, v10: number, v11: number, v12: number, v13: number, v14: boolean, v15: number, v16: boolean, v17: boolean, v18: ptr, v19: number, v20: ptr, v21: number, v22: number, v23: boolean, v24: ptr, v25: number, v26: boolean, v27: boolean, v28: boolean, v29: boolean, v30: boolean, v31: ptr, v32: ptr, v33lo: number, v33hi: number, v34: ptr, v35: ptr, v36: number, v37: number, v38: boolean, v39: number, v40: boolean, v41: ptr, v42: ptr, v43: ptr, v44: boolean, v45: ptr, v46: number, v47: boolean, v48: number, v49: number, v50lo: number, v50hi: number, v51: ptr, v52: number, v53: number, v54: number, v55: number, v56: boolean, v57: boolean, v58: boolean, v59lo: number, v59hi: number, v60: ptr, v61: number, v62: number, v63: number, v64: number, v65: number, v66: number, v67: boolean, v68: boolean, v69: boolean, v70: number, v71: number, v72: boolean, v73: boolean, v74: number, v75: number, v76: number, v77: number, v78: boolean, v79: boolean, v80: boolean, v81: number, v82: number, v83: boolean, v84: boolean, v85: number, v86: number, v87: boolean, v88: number, v89: boolean, v90: number, v91: number, v92: number, v93: boolean, v94: number, v95: number, v96: boolean, v97: boolean, v98: boolean, v99: boolean
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 80)
			v1 = mread("u32", v0)
			v2 = (a0 + 115)
			v3 = mread("u8", v2)
			v4 = (v3 < 251)
			if v4 then
				_dispatchPc = 1
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 1 then
			v5 = v3
			v6 = (a0 + 113)
			v7 = mread("u8", v6)
			v8 = v7
			v9 = (a0 + 114)
			v10 = mread("u8", v9)
			v11 = v10
			v12 = bit32.band(v11, 1)
			v13 = bit32.band((v12 + v8), 4294967295)
			v14 = (v13 > v5)
			v15 = bit32.band(v11, 5)
			v16 = (v15 == 4)
			v17 = (v16 or v14)
			if v17 then
				__v[468] = 0
				_dispatchPc = 74
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v18 = (a0 + 72)
			v19 = mread("u32", v18)
			v20 = (a0 + 112)
			v21 = mread("u8", v20)
			v22 = v21
			v23 = ((bit32.bxor(v19, 2147483648) - 2147483648) > (bit32.bxor(v22, 2147483648) - 2147483648))
			if v23 then
				__v[468] = 0
				_dispatchPc = 74
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v24 = (a0 + 84)
			v25 = mread("u32", v24)
			v26 = (v25 == v1)
			v27 = (v25 == 0)
			v28 = (v27 or v26)
			v29 = ((bit32.bxor(v1, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			v30 = (v29 and v28)
			if v30 then
				_dispatchPc = 4
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 4 then
			v31 = (a0 + 24)
			v32 = mread("ptr", v31)
			v33lo, v33hi = v1, 0
			v34 = (v32 + (bit32.bxor(v33lo, 2147483648) - 2147483648) * 4)
			v35 = (v34 - 4)
			v36 = mread("u32", v35)
			v37 = bit32.band(v36, 63)
			v38 = (v37 == 30)
			if v38 then
				_dispatchPc = 5
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 5 then
			v39 = bit32.band((v1 + 4294967295), 4294967295)
			v40 = ((bit32.bxor(a1, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v40 then
				_dispatchPc = 6
			else
				__v[460] = v39
				_dispatchPc = 72
			end
		elseif _dispatchPc == 6 then
			v41 = (a0 + 76)
			v42 = (a0 + 88)
			v43 = (a0 + 32)
			v44 = (a2 == 255)
			v45 = (a0 + 16)
			v46 = bit32.band(v10, 6)
			v47 = (v46 == 2)
			v48, v49 = 0, v39
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v50lo, v50hi = v48, bit32.arshift(v48, 31)
			v51 = (v32 + (bit32.bxor(v50lo, 2147483648) - 2147483648) * 4)
			v52 = mread("u32", v51)
			v53 = bit32.band(v52, 63)
			v54 = bit32.rshift(v52, 6)
			v55 = bit32.band(v54, 255)
			v56 = (v53 < 38)
			v57 = (v55 < v5)
			v58 = (if v56 then v57 else false)
			if v58 then
				_dispatchPc = 8
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 8 then
			v59lo, v59hi = v53, 0
			v60 = (luaP_opmodes + (bit32.bxor(v59lo, 2147483648) - 2147483648))
			v61 = mread("u8", v60)
			v62 = v61
			v63 = bit32.band(v62, 3)
			if v63 == 0 then
				_dispatchPc = 18
			elseif v63 == 1 then
				_dispatchPc = 16
			elseif v63 == 2 then
				_dispatchPc = 9
			elseif v63 == 3 then
				__v[230], __v[232] = 0, 0
				_dispatchPc = 30
			else
				_dispatchPc = 73
			end
		elseif _dispatchPc == 9 then
			v90 = bit32.rshift(v52, 14)
			v91 = bit32.band((v90 + 4294836225), 4294967295)
			v92 = bit32.band(v62, 48)
			v93 = (v92 == 32)
			if v93 then
				_dispatchPc = 10
			else
				__v[230], __v[232] = 0, v91
				_dispatchPc = 30
			end
		elseif _dispatchPc == 10 then
			v94 = bit32.band((v48 + 1), 4294967295)
			v95 = bit32.band((v94 + v91), 4294967295)
			v96 = ((bit32.bxor(v95, 2147483648) - 2147483648) > (bit32.bxor(4294967295, 2147483648) - 2147483648))
			v97 = ((bit32.bxor(v95, 2147483648) - 2147483648) < (bit32.bxor(v1, 2147483648) - 2147483648))
			v98 = (if v96 then v97 else false)
			if v98 then
				_dispatchPc = 11
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 11 then
			v99 = (v95 == 0)
			if v99 then
				__v[230], __v[232] = 0, v91
				_dispatchPc = 30
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			__v[200] = bit32.band((v91 + v48), 4294967295)
			__v[202], __v[203] = v95, 0
			__v[204], __v[205] = 0, 0
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			__v[206] = bit32.band(__v[204], 4294967295)
			__v[208] = bit32.band((__v[200] - __v[206]), 4294967295)
			__v[210], __v[211] = __v[208], bit32.arshift(__v[208], 31)
			__v[212] = (v32 + (bit32.bxor(__v[210], 2147483648) - 2147483648) * 4)
			__v[214] = mread("u32", __v[212])
			__v[216] = bit32.band(__v[214], 8372287)
			__v[218] = (__v[216] == 34)
			if __v[218] then
				_dispatchPc = 14
			else
				__v[224] = __v[206]
				_dispatchPc = 15
			end
		elseif _dispatchPc == 14 then
			__v[220], __v[221] = bit32.band(__v[204] + 1, 0xFFFFFFFF), bit32.band(__v[205] + 0 + (__v[204] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[222] = (__v[220] == __v[202] and __v[221] == __v[203])
			if __v[222] then
				__v[224] = v95
				_dispatchPc = 15
			else
				__v[204], __v[205] = __v[220], __v[221]
				_dispatchPc = 13
			end
		elseif _dispatchPc == 15 then
			__v[226] = bit32.band(__v[224], 1)
			__v[228] = (__v[226] == 0)
			if __v[228] then
				__v[230], __v[232] = 0, v91
				_dispatchPc = 30
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 16 then
			v85 = bit32.rshift(v52, 14)
			v86 = bit32.band(v62, 48)
			v87 = (v86 == 48)
			if v87 then
				_dispatchPc = 17
			else
				__v[230], __v[232] = 0, v85
				_dispatchPc = 30
			end
		elseif _dispatchPc == 17 then
			v88 = mread("u32", v41)
			v89 = ((bit32.bxor(v85, 2147483648) - 2147483648) < (bit32.bxor(v88, 2147483648) - 2147483648))
			if v89 then
				__v[230], __v[232] = 0, v85
				_dispatchPc = 30
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 18 then
			v64 = bit32.rshift(v52, 23)
			v65 = bit32.rshift(v62, 4)
			v66 = bit32.band(v65, 3)
			if v66 == 0 then
				_dispatchPc = 23
			elseif v66 == 3 then
				_dispatchPc = 20
			elseif v66 == 2 then
				_dispatchPc = 19
			elseif v66 == 1 then
				_dispatchPc = 24
			else
				_dispatchPc = 73
			end
		elseif _dispatchPc == 19 then
			v68 = (v64 < v5)
			if v68 then
				_dispatchPc = 24
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 20 then
			v69 = ((bit32.bxor(v52, 2147483648) - 2147483648) > (bit32.bxor(4294967295, 2147483648) - 2147483648))
			if v69 then
				_dispatchPc = 22
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			v70 = bit32.band(v64, 255)
			v71 = mread("u32", v41)
			v72 = ((bit32.bxor(v70, 2147483648) - 2147483648) < (bit32.bxor(v71, 2147483648) - 2147483648))
			if v72 then
				_dispatchPc = 24
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 22 then
			v73 = (v64 < v5)
			if v73 then
				_dispatchPc = 24
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 23 then
			v67 = (v64 == 0)
			if v67 then
				_dispatchPc = 24
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 24 then
			v74 = bit32.rshift(v52, 14)
			v75 = bit32.band(v74, 511)
			v76 = bit32.rshift(v61, 2)
			v77 = bit32.band(v76, 3)
			if v77 == 0 then
				_dispatchPc = 29
			elseif v77 == 3 then
				_dispatchPc = 26
			elseif v77 == 2 then
				_dispatchPc = 25
			elseif v77 == 1 then
				__v[230], __v[232] = v75, v64
				_dispatchPc = 30
			else
				_dispatchPc = 73
			end
		elseif _dispatchPc == 25 then
			v79 = (v75 < v5)
			if v79 then
				__v[230], __v[232] = v75, v64
				_dispatchPc = 30
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 26 then
			v80 = (v75 < 256)
			if v80 then
				_dispatchPc = 28
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 27 then
			v81 = bit32.band(v74, 255)
			v82 = mread("u32", v41)
			v83 = ((bit32.bxor(v81, 2147483648) - 2147483648) < (bit32.bxor(v82, 2147483648) - 2147483648))
			if v83 then
				__v[230], __v[232] = v75, v64
				_dispatchPc = 30
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 28 then
			v84 = (v75 < v5)
			if v84 then
				__v[230], __v[232] = v75, v64
				_dispatchPc = 30
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 29 then
			v78 = (v75 == 0)
			if v78 then
				__v[230], __v[232] = 0, v64
				_dispatchPc = 30
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 30 then
			__v[234] = bit32.band(v61, 64)
			__v[236] = (__v[234] ~= 0)
			__v[238] = (v55 == a2)
			__v[240] = (__v[238] and __v[236])
			__v[242] = (if __v[240] then v48 else v49)
			__v[244] = ((bit32.bxor(bit32.band(v61, 255), 128) - 128) > (bit32.bxor(bit32.band(255, 255), 128) - 128))
			if __v[244] then
				_dispatchPc = 33
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 31 then
			__v[246] = bit32.band((v48 + 2), 4294967295)
			__v[248] = ((bit32.bxor(__v[246], 2147483648) - 2147483648) < (bit32.bxor(v1, 2147483648) - 2147483648))
			if __v[248] then
				_dispatchPc = 32
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 32 then
			__v[250] = (v51 + 4)
			__v[252] = mread("u32", __v[250])
			__v[254] = bit32.band(__v[252], 63)
			__v[256] = (__v[254] == 22)
			if __v[256] then
				_dispatchPc = 33
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 33 then
			if v53 == 2 then
				_dispatchPc = 68
			elseif v53 == 3 then
				_dispatchPc = 67
			elseif v53 == 4 or v53 == 8 then
				_dispatchPc = 66
			elseif v53 == 5 or v53 == 7 then
				_dispatchPc = 65
			elseif v53 == 11 then
				_dispatchPc = 63
			elseif v53 == 21 then
				_dispatchPc = 62
			elseif v53 == 33 then
				_dispatchPc = 59
			elseif v53 == 31 or v53 == 32 then
				_dispatchPc = 57
			elseif v53 == 22 then
				_dispatchPc = 58
			elseif v53 == 28 or v53 == 29 then
				_dispatchPc = 51
			elseif v53 == 30 then
				_dispatchPc = 49
			elseif v53 == 34 then
				_dispatchPc = 46
			elseif v53 == 36 then
				_dispatchPc = 39
			elseif v53 == 37 then
				_dispatchPc = 34
			else
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			end
		elseif _dispatchPc == 34 then
			if v47 then
				_dispatchPc = 35
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 35 then
			__v[436] = (__v[232] == 0)
			if __v[436] then
				_dispatchPc = 37
			else
				_dispatchPc = 36
			end
		elseif _dispatchPc == 36 then
			__v[446] = bit32.band((__v[232] + 4294967295), 4294967295)
			__v[448] = bit32.band((__v[446] + v55), 4294967295)
			__v[450] = ((bit32.bxor(__v[448], 2147483648) - 2147483648) > (bit32.bxor(v5, 2147483648) - 2147483648))
			if __v[450] then
				__v[468] = 0
				_dispatchPc = 74
			else
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			end
		elseif _dispatchPc == 37 then
			__v[438] = (v51 + 4)
			__v[440] = mread("u32", __v[438])
			__v[442] = bit32.band(__v[440], 63)
			if __v[442] == 28 or __v[442] == 29 or __v[442] == 30 or __v[442] == 34 then
				_dispatchPc = 38
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 38 then
			__v[444] = (__v[440] > 8388607)
			if __v[444] then
				__v[468] = 0
				_dispatchPc = 74
			else
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			end
		elseif _dispatchPc == 39 then
			__v[390] = mread("u32", v42)
			__v[392] = ((bit32.bxor(__v[232], 2147483648) - 2147483648) < (bit32.bxor(__v[390], 2147483648) - 2147483648))
			if __v[392] then
				_dispatchPc = 40
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 40 then
			__v[394] = mread("ptr", v43)
			__v[396], __v[397] = __v[232], bit32.arshift(__v[232], 31)
			__v[398] = (__v[394] + (bit32.bxor(__v[396], 2147483648) - 2147483648) * 8)
			__v[400] = mread("ptr", __v[398])
			__v[402] = (__v[400] + 112)
			__v[404] = mread("u8", __v[402])
			__v[406] = __v[404]
			__v[408] = bit32.band((v48 + __v[406]), 4294967295)
			__v[410] = ((bit32.bxor(__v[408], 2147483648) - 2147483648) < (bit32.bxor(v1, 2147483648) - 2147483648))
			if __v[410] then
				_dispatchPc = 41
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 41 then
			__v[412] = (__v[404] == 0)
			if __v[412] then
				_dispatchPc = 45
			else
				_dispatchPc = 42
			end
		elseif _dispatchPc == 42 then
			__v[414] = bit32.band((__v[406] + 1), 4294967295)
			__v[416], __v[417] = __v[414], 0
			__v[418] = (v32 + (bit32.bxor(v50lo, 2147483648) - 2147483648) * 4)
			__v[424], __v[425] = 1, 0
			_dispatchPc = 43
		elseif _dispatchPc == 43 then
			__v[426] = (__v[418] + (bit32.bxor(__v[424], 2147483648) - 2147483648) * 4)
			__v[428] = mread("u32", __v[426])
			__v[430] = bit32.band(__v[428], 59)
			__v[432] = (__v[430] == 0)
			if __v[432] then
				_dispatchPc = 44
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 44 then
			__v[420], __v[421] = bit32.band(__v[424] + 1, 0xFFFFFFFF), bit32.band(__v[425] + 0 + (__v[424] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[422] = (__v[420] == __v[416] and __v[421] == __v[417])
			if __v[422] then
				_dispatchPc = 45
			else
				__v[424], __v[425] = __v[420], __v[421]
				_dispatchPc = 43
			end
		elseif _dispatchPc == 45 then
			__v[434] = (if v44 then v48 else __v[408])
			__v[452], __v[454] = __v[242], __v[434]
			_dispatchPc = 71
		elseif _dispatchPc == 46 then
			__v[376] = ((bit32.bxor(__v[232], 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
			__v[378] = bit32.band((__v[232] + v55), 4294967295)
			__v[380] = ((bit32.bxor(__v[378], 2147483648) - 2147483648) < (bit32.bxor(v5, 2147483648) - 2147483648))
			__v[382] = (if __v[376] then true else __v[380])
			if __v[382] then
				_dispatchPc = 47
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 47 then
			__v[384] = (__v[230] == 0)
			if __v[384] then
				_dispatchPc = 48
			else
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			end
		elseif _dispatchPc == 48 then
			__v[386] = bit32.band((v48 + 1), 4294967295)
			__v[388] = ((bit32.bxor(__v[386], 2147483648) - 2147483648) < (bit32.bxor(v39, 2147483648) - 2147483648))
			if __v[388] then
				__v[452], __v[454] = __v[242], __v[386]
				_dispatchPc = 71
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 49 then
			__v[368] = ((bit32.bxor(__v[232], 2147483648) - 2147483648) > (bit32.bxor(1, 2147483648) - 2147483648))
			if __v[368] then
				_dispatchPc = 50
			else
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			end
		elseif _dispatchPc == 50 then
			__v[370] = bit32.band((v55 + 4294967295), 4294967295)
			__v[372] = bit32.band((__v[370] + __v[232]), 4294967295)
			__v[374] = ((bit32.bxor(__v[372], 2147483648) - 2147483648) > (bit32.bxor(v5, 2147483648) - 2147483648))
			if __v[374] then
				__v[468] = 0
				_dispatchPc = 74
			else
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			end
		elseif _dispatchPc == 51 then
			__v[336] = (__v[232] ~= 0)
			__v[338] = bit32.band((__v[232] + v55), 4294967295)
			__v[340] = ((bit32.bxor(__v[338], 2147483648) - 2147483648) > (bit32.bxor(v5, 2147483648) - 2147483648))
			__v[342] = (if __v[336] then __v[340] else false)
			if __v[342] then
				__v[468] = 0
				_dispatchPc = 74
			else
				_dispatchPc = 52
			end
		elseif _dispatchPc == 52 then
			__v[344] = (__v[230] == 0)
			if __v[344] then
				_dispatchPc = 54
			else
				_dispatchPc = 53
			end
		elseif _dispatchPc == 53 then
			__v[354] = bit32.band((__v[230] + 4294967295), 4294967295)
			__v[356] = (__v[354] ~= 0)
			__v[358] = bit32.band((__v[354] + v55), 4294967295)
			__v[360] = ((bit32.bxor(__v[358], 2147483648) - 2147483648) > (bit32.bxor(v5, 2147483648) - 2147483648))
			__v[362] = (if __v[356] then __v[360] else false)
			if __v[362] then
				__v[468] = 0
				_dispatchPc = 74
			else
				_dispatchPc = 56
			end
		elseif _dispatchPc == 54 then
			__v[346] = (v51 + 4)
			__v[348] = mread("u32", __v[346])
			__v[350] = bit32.band(__v[348], 63)
			if __v[350] == 28 or __v[350] == 29 or __v[350] == 30 or __v[350] == 34 then
				_dispatchPc = 55
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 55 then
			__v[352] = (__v[348] > 8388607)
			if __v[352] then
				__v[468] = 0
				_dispatchPc = 74
			else
				_dispatchPc = 56
			end
		elseif _dispatchPc == 56 then
			__v[364] = ((bit32.bxor(a2, 2147483648) - 2147483648) < (bit32.bxor(v55, 2147483648) - 2147483648))
			__v[366] = (if __v[364] then v49 else v48)
			__v[452], __v[454] = __v[366], v48
			_dispatchPc = 71
		elseif _dispatchPc == 57 then
			__v[316] = bit32.band((v55 + 3), 4294967295)
			__v[318] = (__v[316] < v5)
			if __v[318] then
				_dispatchPc = 58
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 58 then
			__v[320] = bit32.band((v48 + 1), 4294967295)
			__v[322] = bit32.band((__v[320] + __v[232]), 4294967295)
			__v[324] = ((bit32.bxor(v48, 2147483648) - 2147483648) >= (bit32.bxor(__v[322], 2147483648) - 2147483648))
			__v[326] = ((bit32.bxor(__v[322], 2147483648) - 2147483648) > (bit32.bxor(a1, 2147483648) - 2147483648))
			__v[328] = (__v[324] or __v[326])
			__v[330] = (if v44 then true else __v[328])
			__v[332] = (if __v[330] then 0 else __v[232])
			__v[334] = bit32.band((__v[332] + v48), 4294967295)
			__v[452], __v[454] = __v[242], __v[334]
			_dispatchPc = 71
		elseif _dispatchPc == 59 then
			__v[304] = (__v[230] == 0)
			if __v[304] then
				__v[468] = 0
				_dispatchPc = 74
			else
				_dispatchPc = 60
			end
		elseif _dispatchPc == 60 then
			__v[306] = bit32.band((v55 + 2), 4294967295)
			__v[308] = bit32.band((__v[230] + __v[306]), 4294967295)
			__v[310] = (__v[308] < v5)
			if __v[310] then
				_dispatchPc = 61
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 61 then
			__v[312] = ((bit32.bxor(a2, 2147483648) - 2147483648) < (bit32.bxor(__v[306], 2147483648) - 2147483648))
			__v[314] = (if __v[312] then __v[242] else v48)
			__v[452], __v[454] = __v[314], v48
			_dispatchPc = 71
		elseif _dispatchPc == 62 then
			__v[302] = ((bit32.bxor(__v[232], 2147483648) - 2147483648) < (bit32.bxor(__v[230], 2147483648) - 2147483648))
			if __v[302] then
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 63 then
			__v[294] = bit32.band((v55 + 1), 4294967295)
			__v[296] = (__v[294] < v5)
			if __v[296] then
				_dispatchPc = 64
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 64 then
			__v[298] = (a2 == __v[294])
			__v[300] = (if __v[298] then v48 else __v[242])
			__v[452], __v[454] = __v[300], v48
			_dispatchPc = 71
		elseif _dispatchPc == 65 then
			__v[282] = mread("ptr", v45)
			__v[284], __v[285] = __v[232], bit32.arshift(__v[232], 31)
			__v[286] = (__v[282] + (bit32.bxor(__v[284], 2147483648) - 2147483648) * 16)
			__v[288] = (__v[286] + 8)
			__v[290] = mread("u32", __v[288])
			__v[292] = (__v[290] == 4)
			if __v[292] then
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 66 then
			__v[280] = ((bit32.bxor(__v[232], 2147483648) - 2147483648) < (bit32.bxor(v22, 2147483648) - 2147483648))
			if __v[280] then
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 67 then
			__v[272] = ((bit32.bxor(v55, 2147483648) - 2147483648) > (bit32.bxor(a2, 2147483648) - 2147483648))
			__v[274] = ((bit32.bxor(a2, 2147483648) - 2147483648) > (bit32.bxor(__v[232], 2147483648) - 2147483648))
			__v[276] = (if __v[272] then true else __v[274])
			__v[278] = (if __v[276] then __v[242] else v48)
			__v[452], __v[454] = __v[278], v48
			_dispatchPc = 71
		elseif _dispatchPc == 68 then
			__v[258] = (__v[230] == 1)
			if __v[258] then
				_dispatchPc = 69
			else
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			end
		elseif _dispatchPc == 69 then
			__v[260] = bit32.band((v48 + 2), 4294967295)
			__v[262] = ((bit32.bxor(__v[260], 2147483648) - 2147483648) < (bit32.bxor(v1, 2147483648) - 2147483648))
			if __v[262] then
				_dispatchPc = 70
			else
				__v[468] = 0
				_dispatchPc = 74
			end
		elseif _dispatchPc == 70 then
			__v[264] = (v51 + 4)
			__v[266] = mread("u32", __v[264])
			__v[268] = bit32.band(__v[266], 8372287)
			__v[270] = (__v[268] == 34)
			if __v[270] then
				__v[468] = 0
				_dispatchPc = 74
			else
				__v[452], __v[454] = __v[242], v48
				_dispatchPc = 71
			end
		elseif _dispatchPc == 71 then
			__v[456] = bit32.band((__v[454] + 1), 4294967295)
			__v[458] = ((bit32.bxor(__v[456], 2147483648) - 2147483648) < (bit32.bxor(a1, 2147483648) - 2147483648))
			if __v[458] then
				v48, v49 = __v[456], __v[452]
				_dispatchPc = 7
			else
				__v[460] = __v[452]
				_dispatchPc = 72
			end
		elseif _dispatchPc == 72 then
			__v[462], __v[463] = __v[460], bit32.arshift(__v[460], 31)
			__v[464] = (v32 + (bit32.bxor(__v[462], 2147483648) - 2147483648) * 4)
			__v[466] = mread("u32", __v[464])
			__v[468] = __v[466]
			_dispatchPc = 74
		elseif _dispatchPc == 73 then
			--   unreachable
		elseif _dispatchPc == 74 then
			return __v[468]
		end
	end
end
_functab[275] = symbexec
mwrite("u32", _mfunctab + 852, 275)

-- void (ptr, ptr, ptr)
function luaG_typeerror(a0: ptr, a1: ptr, a2: ptr): unknown
	local v0: ptr, v1: ptr, v2: number, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: boolean, v12: ptr, v13: boolean, v14: ptr, v15: boolean, v16: ptr, v17: ptr, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20lo: number, v20hi: number, v21lo: number, v21hi: number, v22: number, v23: ptr, v24: boolean, v25: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			llvm_lifetime_start_p0(v0)
			mwrite("ptr", v0, 0)
			v1 = (a1 + 8)
			v2 = mread("u32", v1)
			v3lo, v3hi = v2, bit32.arshift(v2, 31)
			v4 = (luaT_typenames + (bit32.bxor(v3lo, 2147483648) - 2147483648) * 8)
			v5 = mread("ptr", v4)
			v6 = (a0 + 40)
			v7 = mread("ptr", v6)
			v8 = mread("ptr", v7)
			v9 = (v7 + 16)
			v10 = mread("ptr", v9)
			v11 = (v8 < v10)
			if v11 then
				v14 = v8
				_dispatchPc = 1
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 1 then
			v15 = (a1 == v14)
			if v15 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v12 = (v14 + 16)
			v13 = (v12 < v10)
			if v13 then
				v14 = v12
				_dispatchPc = 1
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 3 then
			v16 = (a0 + 24)
			v17 = mread("ptr", v16)
			v18lo, v18hi = a1, 0
			v19lo, v19hi = v17, 0
			v20lo, v20hi = bit32.band(v18lo - v19lo, 0xFFFFFFFF), bit32.band(v18hi - v19hi - (v18lo < v19lo and 1 or 0), 0xFFFFFFFF)
			v21lo, v21hi = _i64_lshr(v20lo, v20hi, 4)
			v22 = bit32.band(v21lo, 4294967295)
			v23 = getobjname(a0, v7, v22, v0)
			v24 = (v23 == 0)
			if v24 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v25 = mread("ptr", v0)
			luaG_runerror(a0, _str, a2, v23, v25, v5)
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			luaG_runerror(a0, _str_1, a2, v5)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			llvm_lifetime_end_p0(v0)
			return
		end
	end
end
_functab[276] = luaG_typeerror
mwrite("u32", _mfunctab + 856, 276)

-- ptr (ptr, ptr, i32, ptr)
function getobjname(a0: ptr, a1: ptr, a2: number, a3: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: ptr, v6: ptr, v7: number, v8: boolean, v9: ptr, v10: ptr, v11: number, v12: boolean, v13: ptr, v14: ptr, v15: ptr, v16: boolean, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26lo: number, v26hi: number, v27lo: number, v27hi: number, v28lo: number, v28hi: number, v29lo: number, v29hi: number, v30: number, v31: number, v32: number, v33: ptr, v34: boolean, v35: number, v36: number, v37: number, v38: ptr, v39: ptr, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: number, v45: number, v46: number, v47: boolean, v48: number, v49: boolean, v50: number, v51: ptr, v52: ptr, v53: number, v54lo: number, v54hi: number, v55: ptr, v56: ptr, v57: number, v58: boolean, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: boolean, v64: number, v65lo: number, v65hi: number, v66: ptr, v67: ptr, v68: ptr, v69: number, v70: boolean, v71: number, v72: ptr, v73: ptr, v74: number, v75lo: number, v75hi: number, v76: ptr, v77: ptr, v78: number, v79: boolean, v80: ptr, v81: ptr, v82: ptr, v83: ptr, v84: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a1 + 8)
			v1 = (a0 + 40)
			v2 = (a1 + 24)
			v3 = (a0 + 48)
			v4 = a2
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			v5 = mread("ptr", v0)
			v6 = (v5 + 8)
			v7 = mread("u32", v6)
			v8 = (v7 == 6)
			if v8 then
				_dispatchPc = 2
			else
				v84 = 0
				_dispatchPc = 19
			end
		elseif _dispatchPc == 2 then
			v9 = mread("ptr", v5)
			v10 = (v9 + 10)
			v11 = mread("u8", v10)
			v12 = (v11 == 0)
			if v12 then
				_dispatchPc = 3
			else
				v84 = 0
				_dispatchPc = 19
			end
		elseif _dispatchPc == 3 then
			v13 = (v9 + 32)
			v14 = mread("ptr", v13)
			v15 = mread("ptr", v1)
			v16 = (a1 == v15)
			if v16 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v17 = mread("ptr", v2)
			v22, v23 = v14, v17
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			v18 = mread("ptr", v3)
			mwrite("ptr", v2, v18)
			v19 = mread("ptr", v5)
			v20 = (v19 + 32)
			v21 = mread("ptr", v20)
			v22, v23 = v21, v18
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v24 = (v22 + 24)
			v25 = mread("ptr", v24)
			v26lo, v26hi = v23, 0
			v27lo, v27hi = v25, 0
			v28lo, v28hi = bit32.band(v26lo - v27lo, 0xFFFFFFFF), bit32.band(v26hi - v27hi - (v26lo < v27lo and 1 or 0), 0xFFFFFFFF)
			v29lo, v29hi = _i64_lshr(v28lo, v28hi, 2)
			v30 = bit32.band(v29lo, 4294967295)
			v31 = bit32.band((v30 + 4294967295), 4294967295)
			v32 = bit32.band((v4 + 1), 4294967295)
			v33 = luaF_getlocalname(v14, v32, v31)
			mwrite("ptr", a3, v33)
			v34 = (v33 == 0)
			if v34 then
				_dispatchPc = 7
			else
				v84 = _str_14
				_dispatchPc = 19
			end
		elseif _dispatchPc == 7 then
			v35 = symbexec(v14, v31, v4)
			v36 = bit32.band(v35, 63)
			if v36 == 5 then
				_dispatchPc = 17
			elseif v36 == 0 then
				_dispatchPc = 16
			elseif v36 == 6 then
				_dispatchPc = 13
			elseif v36 == 4 then
				_dispatchPc = 11
			elseif v36 == 11 then
				_dispatchPc = 8
			else
				v84 = 0
				_dispatchPc = 19
			end
		elseif _dispatchPc == 8 then
			v69 = bit32.band(v35, 4194304)
			v70 = (v69 == 0)
			if v70 then
				v82, v83 = _str_17, _str_19
				_dispatchPc = 18
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v71 = bit32.rshift(v35, 14)
			v72 = (v14 + 16)
			v73 = mread("ptr", v72)
			v74 = bit32.band(v71, 255)
			v75lo, v75hi = v74, 0
			v76 = (v73 + (bit32.bxor(v75lo, 2147483648) - 2147483648) * 16)
			v77 = (v76 + 8)
			v78 = mread("u32", v77)
			v79 = (v78 == 4)
			if v79 then
				_dispatchPc = 10
			else
				v82, v83 = _str_17, _str_19
				_dispatchPc = 18
			end
		elseif _dispatchPc == 10 then
			v80 = mread("ptr", v76)
			v81 = (v80 + 24)
			v82, v83 = v81, _str_19
			_dispatchPc = 18
		elseif _dispatchPc == 11 then
			v61 = (v14 + 56)
			v62 = mread("ptr", v61)
			v63 = (v62 == 0)
			if v63 then
				v82, v83 = _str_17, _str_18
				_dispatchPc = 18
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			v64 = bit32.rshift(v35, 23)
			v65lo, v65hi = v64, 0
			v66 = (v62 + (bit32.bxor(v65lo, 2147483648) - 2147483648) * 8)
			v67 = mread("ptr", v66)
			v68 = (v67 + 24)
			v82, v83 = v68, _str_18
			_dispatchPc = 18
		elseif _dispatchPc == 13 then
			v48 = bit32.band(v35, 4194304)
			v49 = (v48 == 0)
			if v49 then
				v82, v83 = _str_17, _str_16
				_dispatchPc = 18
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			v50 = bit32.rshift(v35, 14)
			v51 = (v14 + 16)
			v52 = mread("ptr", v51)
			v53 = bit32.band(v50, 255)
			v54lo, v54hi = v53, 0
			v55 = (v52 + (bit32.bxor(v54lo, 2147483648) - 2147483648) * 16)
			v56 = (v55 + 8)
			v57 = mread("u32", v56)
			v58 = (v57 == 4)
			if v58 then
				_dispatchPc = 15
			else
				v82, v83 = _str_17, _str_16
				_dispatchPc = 18
			end
		elseif _dispatchPc == 15 then
			v59 = mread("ptr", v55)
			v60 = (v59 + 24)
			v82, v83 = v60, _str_16
			_dispatchPc = 18
		elseif _dispatchPc == 16 then
			v44 = bit32.rshift(v35, 6)
			v45 = bit32.band(v44, 255)
			v46 = bit32.rshift(v35, 23)
			v47 = (v46 < v45)
			if v47 then
				v4 = v46
				_dispatchPc = 1
			else
				v84 = 0
				_dispatchPc = 19
			end
		elseif _dispatchPc == 17 then
			v37 = bit32.rshift(v35, 14)
			v38 = (v14 + 16)
			v39 = mread("ptr", v38)
			v40lo, v40hi = v37, 0
			v41 = (v39 + (bit32.bxor(v40lo, 2147483648) - 2147483648) * 16)
			v42 = mread("ptr", v41)
			v43 = (v42 + 24)
			v82, v83 = v43, _str_15
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			mwrite("ptr", a3, v82)
			v84 = v83
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			return v84
		end
	end
end
_functab[277] = getobjname
mwrite("u32", _mfunctab + 860, 277)

-- void (ptr, ptr, ...)
function luaG_runerror(a0: ptr, a1: ptr, ...): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: number, v9: boolean, v10: ptr, v11: ptr, v12: number, v13: boolean, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22lo: number, v22hi: number, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25lo: number, v25hi: number, v26: number, v27lo: number, v27hi: number, v28: boolean, v29: ptr, v30: ptr, v31: boolean, v32lo: number, v32hi: number, v33: ptr, v34: number, v35: number, v36: ptr, v37: ptr, v38: ptr, v39: ptr
	_msp += (-_msp) % 16
	v0 = _msp
	_msp += 60
	_msp += (-_msp) % 16
	v1 = _msp
	_msp += 24
	llvm_lifetime_start_p0(v1)
	llvm_va_start_p0(v1, _msp, 2, ...)
	v2 = luaO_pushvfstring(a0, a1, v1)
	v3 = (a0 + 40)
	v4 = mread("ptr", v3)
	v5 = (v4 + 8)
	v6 = mread("ptr", v5)
	v7 = (v6 + 8)
	v8 = mread("u32", v7)
	v9 = (v8 == 6)
	if v9 then
		v10 = mread("ptr", v6)
		v11 = (v10 + 10)
		v12 = mread("u8", v11)
		v13 = (v12 == 0)
		if v13 then
			llvm_lifetime_start_p0(v0)
			v14 = (a0 + 48)
			v15 = mread("ptr", v14)
			v16 = (v4 + 24)
			mwrite("ptr", v16, v15)
			v17 = mread("ptr", v6)
			v18 = (v17 + 32)
			v19 = mread("ptr", v18)
			v20 = (v19 + 24)
			v21 = mread("ptr", v20)
			v22lo, v22hi = v15, 0
			v23lo, v23hi = v21, 0
			v24lo, v24hi = bit32.band(v22lo - v23lo, 0xFFFFFFFF), bit32.band(v22hi - v23hi - (v22lo < v23lo and 1 or 0), 0xFFFFFFFF)
			v25lo, v25hi = _i64_lshr(v24lo, v24hi, 2)
			v26 = bit32.band(v25lo, 4294967295)
			v27lo, v27hi = bit32.band(v25lo + 4294967295, 0xFFFFFFFF), bit32.band(v25hi + 0 + (v25lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v28 = ((bit32.bxor(v26, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
			if v28 then
				v35 = 4294967295
			else
				v29 = (v19 + 40)
				v30 = mread("ptr", v29)
				v31 = (v30 == 0)
				if v31 then
					v35 = 0
				else
					v32lo, v32hi = bit32.band(v27lo, 4294967295), bit32.band(v27hi, 0)
					v33 = (v30 + (bit32.bxor(v32lo, 2147483648) - 2147483648) * 4)
					v34 = mread("u32", v33)
					v35 = v34
				end
			end
			v36 = (v19 + 64)
			v37 = mread("ptr", v36)
			v38 = (v37 + 24)
			luaO_chunkid(v0, v38, 60, 0)
			v39 = luaO_pushfstring(a0, _str_20, v0, v35, v2)
			llvm_lifetime_end_p0(v0)
		end
	end
	llvm_va_end_p0(v1)
	luaG_errormsg(a0)
	llvm_lifetime_end_p0(v1)
	return
end
_functab[15] = luaG_runerror
mwrite("u32", _mfunctab + 864, 15)

-- void (ptr, ptr, ptr)
function luaG_concaterror(a0: ptr, a1: ptr, a2: ptr): unknown
	local v0: ptr, v1: ptr, v2: number, v3: number, v4: boolean, v5: ptr, v6: ptr, v7: number, v8lo: number, v8hi: number, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: boolean, v17: ptr, v18: boolean, v19: ptr, v20: boolean, v21: ptr, v22: ptr, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25lo: number, v25hi: number, v26lo: number, v26hi: number, v27: number, v28: ptr, v29: boolean, v30: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			v1 = (a1 + 8)
			v2 = mread("u32", v1)
			v3 = bit32.band((v2 + 4294967293), 4294967295)
			v4 = (v3 < 2)
			v5 = (if v4 then a2 else a1)
			llvm_lifetime_start_p0(v0)
			mwrite("ptr", v0, 0)
			v6 = (v5 + 8)
			v7 = mread("u32", v6)
			v8lo, v8hi = v7, bit32.arshift(v7, 31)
			v9 = (luaT_typenames + (bit32.bxor(v8lo, 2147483648) - 2147483648) * 8)
			v10 = mread("ptr", v9)
			v11 = (a0 + 40)
			v12 = mread("ptr", v11)
			v13 = mread("ptr", v12)
			v14 = (v12 + 16)
			v15 = mread("ptr", v14)
			v16 = (v13 < v15)
			if v16 then
				v19 = v13
				_dispatchPc = 1
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 1 then
			v20 = (v5 == v19)
			if v20 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v17 = (v19 + 16)
			v18 = (v17 < v15)
			if v18 then
				v19 = v17
				_dispatchPc = 1
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 3 then
			v21 = (a0 + 24)
			v22 = mread("ptr", v21)
			v23lo, v23hi = v5, 0
			v24lo, v24hi = v22, 0
			v25lo, v25hi = bit32.band(v23lo - v24lo, 0xFFFFFFFF), bit32.band(v23hi - v24hi - (v23lo < v24lo and 1 or 0), 0xFFFFFFFF)
			v26lo, v26hi = _i64_lshr(v25lo, v25hi, 4)
			v27 = bit32.band(v26lo, 4294967295)
			v28 = getobjname(a0, v12, v27, v0)
			v29 = (v28 == 0)
			if v29 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v30 = mread("ptr", v0)
			luaG_runerror(a0, _str, _str_2, v28, v30, v10)
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			luaG_runerror(a0, _str_1, _str_2, v10)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			llvm_lifetime_end_p0(v0)
			return
		end
	end
end
_functab[278] = luaG_concaterror
mwrite("u32", _mfunctab + 868, 278)

-- void (ptr, ptr, ptr)
function luaG_aritherror(a0: ptr, a1: ptr, a2: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: boolean, v4: ptr, v5: ptr, v6: number, v7lo: number, v7hi: number, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: boolean, v16: ptr, v17: boolean, v18: ptr, v19: boolean, v20: ptr, v21: ptr, v22lo: number, v22hi: number, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25lo: number, v25hi: number, v26: number, v27: ptr, v28: boolean, v29: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v1 = _msp
			_msp += 16
			llvm_lifetime_start_p0(v1)
			v2 = luaV_tonumber(a1, v1)
			v3 = (v2 == 0)
			v4 = (if v3 then a1 else a2)
			llvm_lifetime_start_p0(v0)
			mwrite("ptr", v0, 0)
			v5 = (v4 + 8)
			v6 = mread("u32", v5)
			v7lo, v7hi = v6, bit32.arshift(v6, 31)
			v8 = (luaT_typenames + (bit32.bxor(v7lo, 2147483648) - 2147483648) * 8)
			v9 = mread("ptr", v8)
			v10 = (a0 + 40)
			v11 = mread("ptr", v10)
			v12 = mread("ptr", v11)
			v13 = (v11 + 16)
			v14 = mread("ptr", v13)
			v15 = (v12 < v14)
			if v15 then
				v18 = v12
				_dispatchPc = 1
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 1 then
			v19 = (v4 == v18)
			if v19 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v16 = (v18 + 16)
			v17 = (v16 < v14)
			if v17 then
				v18 = v16
				_dispatchPc = 1
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 3 then
			v20 = (a0 + 24)
			v21 = mread("ptr", v20)
			v22lo, v22hi = v4, 0
			v23lo, v23hi = v21, 0
			v24lo, v24hi = bit32.band(v22lo - v23lo, 0xFFFFFFFF), bit32.band(v22hi - v23hi - (v22lo < v23lo and 1 or 0), 0xFFFFFFFF)
			v25lo, v25hi = _i64_lshr(v24lo, v24hi, 4)
			v26 = bit32.band(v25lo, 4294967295)
			v27 = getobjname(a0, v11, v26, v0)
			v28 = (v27 == 0)
			if v28 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v29 = mread("ptr", v0)
			luaG_runerror(a0, _str, _str_3, v27, v29, v9)
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			luaG_runerror(a0, _str_1, _str_3, v9)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			llvm_lifetime_end_p0(v0)
			llvm_lifetime_end_p0(v1)
			return
		end
	end
end
_functab[279] = luaG_aritherror
mwrite("u32", _mfunctab + 872, 279)

-- i32 (ptr, ptr, ptr)
function luaG_ordererror(a0: ptr, a1: ptr, a2: ptr): number
	local v0: ptr, v1: number, v2lo: number, v2hi: number, v3: ptr, v4: ptr, v5: ptr, v6: number, v7lo: number, v7hi: number, v8: ptr, v9: ptr, v10: ptr, v11: number, v12: ptr, v13: number, v14: boolean
	v0 = (a1 + 8)
	v1 = mread("u32", v0)
	v2lo, v2hi = v1, bit32.arshift(v1, 31)
	v3 = (luaT_typenames + (bit32.bxor(v2lo, 2147483648) - 2147483648) * 8)
	v4 = mread("ptr", v3)
	v5 = (a2 + 8)
	v6 = mread("u32", v5)
	v7lo, v7hi = v6, bit32.arshift(v6, 31)
	v8 = (luaT_typenames + (bit32.bxor(v7lo, 2147483648) - 2147483648) * 8)
	v9 = mread("ptr", v8)
	v10 = (v4 + 2)
	v11 = mread("u8", v10)
	v12 = (v9 + 2)
	v13 = mread("u8", v12)
	v14 = (v11 == v13)
	if v14 then
		luaG_runerror(a0, _str_4, v4)
	else
		luaG_runerror(a0, _str_5, v4, v9)
	end
	return 0
end
_functab[280] = luaG_ordererror
mwrite("u32", _mfunctab + 876, 280)

-- void (ptr)
function luaG_errormsg(a0: ptr): unknown
	local v0: ptr, v1lo: number, v1hi: number, v2: boolean, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: number, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13: ptr, v14: number, v15: ptr, v16: ptr, v17: ptr, v18lo: number, v18hi: number, v19: number, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24lo: number, v24hi: number, v25lo: number, v25hi: number, v26lo: number, v26hi: number, v27: boolean, v28: ptr, v29: ptr, v30: ptr, v31: ptr
	v0 = (a0 + 176)
	v1lo, v1hi = mread("u32", v0), mread("u32", (v0 + 4))
	v2 = (v1lo == 0 and v1hi == 0)
	if v2 then
	else
		v3 = (a0 + 64)
		v4 = mread("ptr", v3)
		v5 = (v4 + (bit32.bxor(v1lo, 2147483648) - 2147483648))
		v6 = (v5 + 8)
		v7 = mread("u32", v6)
		v8 = (v7 == 6)
		if v8 then
		else
			luaD_throw(a0, 5)
		end
		v9 = (a0 + 16)
		v10 = mread("ptr", v9)
		v11 = (v10 - 16)
		v12lo, v12hi = mread("u32", v11), mread("u32", (v11 + 4))
		mwrite("u32", v10, v12lo)
		mwrite("u32", (v10 + 4), v12hi)
		v13 = (v10 - 8)
		v14 = mread("u32", v13)
		v15 = (v10 + 8)
		mwrite("u32", v15, v14)
		v16 = mread("ptr", v9)
		v17 = (v16 - 16)
		v18lo, v18hi = mread("u32", v5), mread("u32", (v5 + 4))
		mwrite("u32", v17, v18lo)
		mwrite("u32", (v17 + 4), v18hi)
		v19 = mread("u32", v6)
		v20 = (v16 - 8)
		mwrite("u32", v20, v19)
		v21 = (a0 + 56)
		v22 = mread("ptr", v21)
		v23 = mread("ptr", v9)
		v24lo, v24hi = v22, 0
		v25lo, v25hi = v23, 0
		v26lo, v26hi = bit32.band(v24lo - v25lo, 0xFFFFFFFF), bit32.band(v24hi - v25hi - (v24lo < v25lo and 1 or 0), 0xFFFFFFFF)
		v27 = (bit32.bxor(v26hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v26hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v26lo < 17))
		if v27 then
			luaD_growstack(a0, 1)
			v28 = mread("ptr", v9)
			v29 = v28
		else
			v29 = v23
		end
		v30 = (v29 + 16)
		mwrite("ptr", v9, v30)
		v31 = (v29 - 16)
		luaD_call(a0, v31, 1)
	end
	luaD_throw(a0, 2)
	return
end
_functab[94] = luaG_errormsg
mwrite("u32", _mfunctab + 880, 94)

mwrite("u8", _str + 0, 97)
mwrite("u8", _str + 1, 116)
mwrite("u8", _str + 2, 116)
mwrite("u8", _str + 3, 101)
mwrite("u8", _str + 4, 109)
mwrite("u8", _str + 5, 112)
mwrite("u8", _str + 6, 116)
mwrite("u8", _str + 7, 32)
mwrite("u8", _str + 8, 116)
mwrite("u8", _str + 9, 111)
mwrite("u8", _str + 10, 32)
mwrite("u8", _str + 11, 37)
mwrite("u8", _str + 12, 115)
mwrite("u8", _str + 13, 32)
mwrite("u8", _str + 14, 37)
mwrite("u8", _str + 15, 115)
mwrite("u8", _str + 16, 32)
mwrite("u8", _str + 17, 39)
mwrite("u8", _str + 18, 37)
mwrite("u8", _str + 19, 115)
mwrite("u8", _str + 20, 39)
mwrite("u8", _str + 21, 32)
mwrite("u8", _str + 22, 40)
mwrite("u8", _str + 23, 97)
mwrite("u8", _str + 24, 32)
mwrite("u8", _str + 25, 37)
mwrite("u8", _str + 26, 115)
mwrite("u8", _str + 27, 32)
mwrite("u8", _str + 28, 118)
mwrite("u8", _str + 29, 97)
mwrite("u8", _str + 30, 108)
mwrite("u8", _str + 31, 117)
mwrite("u8", _str + 32, 101)
mwrite("u8", _str + 33, 41)
mwrite("u8", _str_1 + 0, 97)
mwrite("u8", _str_1 + 1, 116)
mwrite("u8", _str_1 + 2, 116)
mwrite("u8", _str_1 + 3, 101)
mwrite("u8", _str_1 + 4, 109)
mwrite("u8", _str_1 + 5, 112)
mwrite("u8", _str_1 + 6, 116)
mwrite("u8", _str_1 + 7, 32)
mwrite("u8", _str_1 + 8, 116)
mwrite("u8", _str_1 + 9, 111)
mwrite("u8", _str_1 + 10, 32)
mwrite("u8", _str_1 + 11, 37)
mwrite("u8", _str_1 + 12, 115)
mwrite("u8", _str_1 + 13, 32)
mwrite("u8", _str_1 + 14, 97)
mwrite("u8", _str_1 + 15, 32)
mwrite("u8", _str_1 + 16, 37)
mwrite("u8", _str_1 + 17, 115)
mwrite("u8", _str_1 + 18, 32)
mwrite("u8", _str_1 + 19, 118)
mwrite("u8", _str_1 + 20, 97)
mwrite("u8", _str_1 + 21, 108)
mwrite("u8", _str_1 + 22, 117)
mwrite("u8", _str_1 + 23, 101)
mwrite("u8", _str_2 + 0, 99)
mwrite("u8", _str_2 + 1, 111)
mwrite("u8", _str_2 + 2, 110)
mwrite("u8", _str_2 + 3, 99)
mwrite("u8", _str_2 + 4, 97)
mwrite("u8", _str_2 + 5, 116)
mwrite("u8", _str_2 + 6, 101)
mwrite("u8", _str_2 + 7, 110)
mwrite("u8", _str_2 + 8, 97)
mwrite("u8", _str_2 + 9, 116)
mwrite("u8", _str_2 + 10, 101)
mwrite("u8", _str_3 + 0, 112)
mwrite("u8", _str_3 + 1, 101)
mwrite("u8", _str_3 + 2, 114)
mwrite("u8", _str_3 + 3, 102)
mwrite("u8", _str_3 + 4, 111)
mwrite("u8", _str_3 + 5, 114)
mwrite("u8", _str_3 + 6, 109)
mwrite("u8", _str_3 + 7, 32)
mwrite("u8", _str_3 + 8, 97)
mwrite("u8", _str_3 + 9, 114)
mwrite("u8", _str_3 + 10, 105)
mwrite("u8", _str_3 + 11, 116)
mwrite("u8", _str_3 + 12, 104)
mwrite("u8", _str_3 + 13, 109)
mwrite("u8", _str_3 + 14, 101)
mwrite("u8", _str_3 + 15, 116)
mwrite("u8", _str_3 + 16, 105)
mwrite("u8", _str_3 + 17, 99)
mwrite("u8", _str_3 + 18, 32)
mwrite("u8", _str_3 + 19, 111)
mwrite("u8", _str_3 + 20, 110)
mwrite("u8", _str_4 + 0, 97)
mwrite("u8", _str_4 + 1, 116)
mwrite("u8", _str_4 + 2, 116)
mwrite("u8", _str_4 + 3, 101)
mwrite("u8", _str_4 + 4, 109)
mwrite("u8", _str_4 + 5, 112)
mwrite("u8", _str_4 + 6, 116)
mwrite("u8", _str_4 + 7, 32)
mwrite("u8", _str_4 + 8, 116)
mwrite("u8", _str_4 + 9, 111)
mwrite("u8", _str_4 + 10, 32)
mwrite("u8", _str_4 + 11, 99)
mwrite("u8", _str_4 + 12, 111)
mwrite("u8", _str_4 + 13, 109)
mwrite("u8", _str_4 + 14, 112)
mwrite("u8", _str_4 + 15, 97)
mwrite("u8", _str_4 + 16, 114)
mwrite("u8", _str_4 + 17, 101)
mwrite("u8", _str_4 + 18, 32)
mwrite("u8", _str_4 + 19, 116)
mwrite("u8", _str_4 + 20, 119)
mwrite("u8", _str_4 + 21, 111)
mwrite("u8", _str_4 + 22, 32)
mwrite("u8", _str_4 + 23, 37)
mwrite("u8", _str_4 + 24, 115)
mwrite("u8", _str_4 + 25, 32)
mwrite("u8", _str_4 + 26, 118)
mwrite("u8", _str_4 + 27, 97)
mwrite("u8", _str_4 + 28, 108)
mwrite("u8", _str_4 + 29, 117)
mwrite("u8", _str_4 + 30, 101)
mwrite("u8", _str_4 + 31, 115)
mwrite("u8", _str_5 + 0, 97)
mwrite("u8", _str_5 + 1, 116)
mwrite("u8", _str_5 + 2, 116)
mwrite("u8", _str_5 + 3, 101)
mwrite("u8", _str_5 + 4, 109)
mwrite("u8", _str_5 + 5, 112)
mwrite("u8", _str_5 + 6, 116)
mwrite("u8", _str_5 + 7, 32)
mwrite("u8", _str_5 + 8, 116)
mwrite("u8", _str_5 + 9, 111)
mwrite("u8", _str_5 + 10, 32)
mwrite("u8", _str_5 + 11, 99)
mwrite("u8", _str_5 + 12, 111)
mwrite("u8", _str_5 + 13, 109)
mwrite("u8", _str_5 + 14, 112)
mwrite("u8", _str_5 + 15, 97)
mwrite("u8", _str_5 + 16, 114)
mwrite("u8", _str_5 + 17, 101)
mwrite("u8", _str_5 + 18, 32)
mwrite("u8", _str_5 + 19, 37)
mwrite("u8", _str_5 + 20, 115)
mwrite("u8", _str_5 + 21, 32)
mwrite("u8", _str_5 + 22, 119)
mwrite("u8", _str_5 + 23, 105)
mwrite("u8", _str_5 + 24, 116)
mwrite("u8", _str_5 + 25, 104)
mwrite("u8", _str_5 + 26, 32)
mwrite("u8", _str_5 + 27, 37)
mwrite("u8", _str_5 + 28, 115)
mwrite("u8", _str_6 + 0, 40)
mwrite("u8", _str_6 + 1, 42)
mwrite("u8", _str_6 + 2, 116)
mwrite("u8", _str_6 + 3, 101)
mwrite("u8", _str_6 + 4, 109)
mwrite("u8", _str_6 + 5, 112)
mwrite("u8", _str_6 + 6, 111)
mwrite("u8", _str_6 + 7, 114)
mwrite("u8", _str_6 + 8, 97)
mwrite("u8", _str_6 + 9, 114)
mwrite("u8", _str_6 + 10, 121)
mwrite("u8", _str_6 + 11, 41)
mwrite("u8", _str_8 + 0, 116)
mwrite("u8", _str_8 + 1, 97)
mwrite("u8", _str_8 + 2, 105)
mwrite("u8", _str_8 + 3, 108)
mwrite("u8", _str_9 + 0, 61)
mwrite("u8", _str_9 + 1, 40)
mwrite("u8", _str_9 + 2, 116)
mwrite("u8", _str_9 + 3, 97)
mwrite("u8", _str_9 + 4, 105)
mwrite("u8", _str_9 + 5, 108)
mwrite("u8", _str_9 + 6, 32)
mwrite("u8", _str_9 + 7, 99)
mwrite("u8", _str_9 + 8, 97)
mwrite("u8", _str_9 + 9, 108)
mwrite("u8", _str_9 + 10, 108)
mwrite("u8", _str_9 + 11, 41)
mwrite("u8", _str_10 + 0, 61)
mwrite("u8", _str_10 + 1, 91)
mwrite("u8", _str_10 + 2, 67)
mwrite("u8", _str_10 + 3, 93)
mwrite("u8", _str_11 + 0, 67)
mwrite("u8", _str_12 + 0, 109)
mwrite("u8", _str_12 + 1, 97)
mwrite("u8", _str_12 + 2, 105)
mwrite("u8", _str_12 + 3, 110)
mwrite("u8", _str_13 + 0, 76)
mwrite("u8", _str_13 + 1, 117)
mwrite("u8", _str_13 + 2, 97)
mwrite("u8", _str_14 + 0, 108)
mwrite("u8", _str_14 + 1, 111)
mwrite("u8", _str_14 + 2, 99)
mwrite("u8", _str_14 + 3, 97)
mwrite("u8", _str_14 + 4, 108)
mwrite("u8", _str_15 + 0, 103)
mwrite("u8", _str_15 + 1, 108)
mwrite("u8", _str_15 + 2, 111)
mwrite("u8", _str_15 + 3, 98)
mwrite("u8", _str_15 + 4, 97)
mwrite("u8", _str_15 + 5, 108)
mwrite("u8", _str_16 + 0, 102)
mwrite("u8", _str_16 + 1, 105)
mwrite("u8", _str_16 + 2, 101)
mwrite("u8", _str_16 + 3, 108)
mwrite("u8", _str_16 + 4, 100)
mwrite("u8", _str_17 + 0, 63)
mwrite("u8", _str_18 + 0, 117)
mwrite("u8", _str_18 + 1, 112)
mwrite("u8", _str_18 + 2, 118)
mwrite("u8", _str_18 + 3, 97)
mwrite("u8", _str_18 + 4, 108)
mwrite("u8", _str_18 + 5, 117)
mwrite("u8", _str_18 + 6, 101)
mwrite("u8", _str_19 + 0, 109)
mwrite("u8", _str_19 + 1, 101)
mwrite("u8", _str_19 + 2, 116)
mwrite("u8", _str_19 + 3, 104)
mwrite("u8", _str_19 + 4, 111)
mwrite("u8", _str_19 + 5, 100)
mwrite("u8", _str_20 + 0, 37)
mwrite("u8", _str_20 + 1, 115)
mwrite("u8", _str_20 + 2, 58)
mwrite("u8", _str_20 + 3, 37)
mwrite("u8", _str_20 + 4, 100)
mwrite("u8", _str_20 + 5, 58)
mwrite("u8", _str_20 + 6, 32)
mwrite("u8", _str_20 + 7, 37)
mwrite("u8", _str_20 + 8, 115)
