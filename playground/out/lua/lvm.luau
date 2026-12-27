--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 12302
local _str_1 = _mglobals + 12308
local _str_2 = _mglobals + 12314
local _str_3 = _mglobals + 12331
local _str_4 = _mglobals + 12348
local _str_5 = _mglobals + 12371
local _str_6 = _mglobals + 12385
local _str_7 = _mglobals + 12422
local _str_8 = _mglobals + 12451

-- ptr (ptr, ptr)
function luaV_tonumber(a0: ptr, a1: ptr): ptr
	local v0: ptr, v1: ptr, v2: number, v3: ptr, v4: ptr, v5: number, v6: boolean, v7: number, v8: ptr, v9: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			llvm_lifetime_start_p0(v0)
			v1 = (a0 + 8)
			v2 = mread("u32", v1)
			if v2 == 3 then
				v9 = a0
				_dispatchPc = 4
			elseif v2 == 4 then
				_dispatchPc = 1
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 1 then
			v3 = mread("ptr", a0)
			v4 = (v3 + 24)
			v5 = luaO_str2d(v4, v0)
			v6 = (v5 == 0)
			if v6 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v7 = mread("f64", v0)
			mwrite("f64", a1, v7)
			v8 = (a1 + 8)
			mwrite("u32", v8, 3)
			v9 = a1
			_dispatchPc = 4
		elseif _dispatchPc == 3 then
			v9 = 0
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			llvm_lifetime_end_p0(v0)
			return v9
		end
	end
end
_functab[22] = luaV_tonumber
mwrite("u32", _mfunctab + 1936, 22)

-- i32 (ptr, ptr)
function luaV_tostring(a0: ptr, a1: ptr): number
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: number, v5: number, v6lo: number, v6hi: number, v7: ptr, v8: number
	_msp += (-_msp) % 16
	v0 = _msp
	_msp += 32
	v1 = (a1 + 8)
	v2 = mread("u32", v1)
	v3 = (v2 == 3)
	if v3 then
		llvm_lifetime_start_p0(v0)
		v4 = mread("f64", a1)
		v5 = sprintf(v0, _str, v4)
		v6lo, v6hi = strlen(v0)
		v7 = luaS_newlstr(a0, v0, v6lo, v6hi)
		mwrite("ptr", a1, v7)
		mwrite("u32", v1, 4)
		llvm_lifetime_end_p0(v0)
		v8 = 1
	else
		v8 = 0
	end
	return v8
end
_functab[35] = luaV_tostring
mwrite("u32", _mfunctab + 1940, 35)

-- void (ptr, ptr, ptr, ptr)
function luaV_gettable(a0: ptr, a1: ptr, a2: ptr, a3: ptr): unknown
	local v0: ptr, v1: ptr, v2: number, v3: number, v4: boolean, v5: number, v6: ptr, v7: number, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12: number, v13: boolean, v14: ptr, v15: ptr, v16: boolean, v17: ptr, v18: number, v19: number, v20: boolean, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: boolean, v26: ptr, v27lo: number, v27hi: number, v28: number, v29: ptr, v30: ptr, v31: ptr, v32: number, v33: boolean, v34: ptr, v35: ptr, v36: number, v37: boolean, v38: ptr, v39: ptr, v40: ptr, v41: ptr, v42: ptr, v43: ptr, v44lo: number, v44hi: number, v45: number, v46: ptr, v47: ptr, v48: ptr, v49lo: number, v49hi: number, v50: number, v51: ptr, v52: ptr, v53: ptr, v54lo: number, v54hi: number, v55: ptr, v56: number, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61lo: number, v61hi: number, v62lo: number, v62hi: number, v63lo: number, v63hi: number, v64: boolean, v65: ptr, v66: ptr, v67lo: number, v67hi: number, v68lo: number, v68hi: number, v69lo: number, v69hi: number, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75lo: number, v75hi: number, v76: ptr, v77: number, v78: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 32)
			v1 = (a1 + 8)
			v2 = mread("u32", v1)
			v5, v6, v7 = v2, a1, 0
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			v8 = (v5 == 5)
			if v8 then
				_dispatchPc = 4
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v30 = luaT_gettmbyobj(a0, v6, 0)
			v31 = (v30 + 8)
			v32 = mread("u32", v31)
			v33 = (v32 == 0)
			if v33 then
				_dispatchPc = 3
			else
				v34 = v30
				_dispatchPc = 8
			end
		elseif _dispatchPc == 3 then
			luaG_typeerror(a0, v6, _str_1)
			v34 = v30
			_dispatchPc = 8
		elseif _dispatchPc == 4 then
			v9 = mread("ptr", v6)
			v10 = luaH_get(v9, a2)
			v11 = (v10 + 8)
			v12 = mread("u32", v11)
			v13 = (v12 == 0)
			if v13 then
				_dispatchPc = 5
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 5 then
			v14 = (v9 + 16)
			v15 = mread("ptr", v14)
			v16 = (v15 == 0)
			if v16 then
				_dispatchPc = 14
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v17 = (v15 + 10)
			v18 = mread("u8", v17)
			v19 = bit32.band(v18, 1)
			v20 = (v19 == 0)
			if v20 then
				_dispatchPc = 7
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 7 then
			v21 = mread("ptr", v0)
			v22 = (v21 + 296)
			v23 = mread("ptr", v22)
			v24 = luaT_gettm(v15, 0, v23)
			v25 = (v24 == 0)
			if v25 then
				_dispatchPc = 14
			else
				v34 = v24
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v35 = (v34 + 8)
			v36 = mread("u32", v35)
			v37 = (v36 == 6)
			if v37 then
				_dispatchPc = 11
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v3 = bit32.band((v7 + 1), 4294967295)
			v4 = (v3 == 100)
			if v4 then
				_dispatchPc = 10
			else
				v5, v6, v7 = v36, v34, v3
				_dispatchPc = 1
			end
		elseif _dispatchPc == 10 then
			luaG_runerror(a0, _str_2)
			_dispatchPc = 15
		elseif _dispatchPc == 11 then
			v38 = (v6 + 8)
			v39 = (v34 + 8)
			v40 = (a0 + 64)
			v41 = mread("ptr", v40)
			v42 = (a0 + 16)
			v43 = mread("ptr", v42)
			v44lo, v44hi = mread("u32", v34), mread("u32", (v34 + 4))
			mwrite("u32", v43, v44lo)
			mwrite("u32", (v43 + 4), v44hi)
			v45 = mread("u32", v39)
			v46 = (v43 + 8)
			mwrite("u32", v46, v45)
			v47 = mread("ptr", v42)
			v48 = (v47 + 16)
			v49lo, v49hi = mread("u32", v6), mread("u32", (v6 + 4))
			mwrite("u32", v48, v49lo)
			mwrite("u32", (v48 + 4), v49hi)
			v50 = mread("u32", v38)
			v51 = (v47 + 24)
			mwrite("u32", v51, v50)
			v52 = mread("ptr", v42)
			v53 = (v52 + 32)
			v54lo, v54hi = mread("u32", a2), mread("u32", (a2 + 4))
			mwrite("u32", v53, v54lo)
			mwrite("u32", (v53 + 4), v54hi)
			v55 = (a2 + 8)
			v56 = mread("u32", v55)
			v57 = (v52 + 40)
			mwrite("u32", v57, v56)
			v58 = (a0 + 56)
			v59 = mread("ptr", v58)
			v60 = mread("ptr", v42)
			v61lo, v61hi = v59, 0
			v62lo, v62hi = v60, 0
			v63lo, v63hi = bit32.band(v61lo - v62lo, 0xFFFFFFFF), bit32.band(v61hi - v62hi - (v61lo < v62lo and 1 or 0), 0xFFFFFFFF)
			v64 = (bit32.bxor(v63hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v63hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v63lo < 49))
			if v64 then
				_dispatchPc = 12
			else
				v66 = v60
				_dispatchPc = 13
			end
		elseif _dispatchPc == 12 then
			luaD_growstack(a0, 3)
			v65 = mread("ptr", v42)
			v66 = v65
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			v67lo, v67hi = a3, 0
			v68lo, v68hi = v41, 0
			v69lo, v69hi = bit32.band(v67lo - v68lo, 0xFFFFFFFF), bit32.band(v67hi - v68hi - (v67lo < v68lo and 1 or 0), 0xFFFFFFFF)
			v70 = (v66 + 48)
			mwrite("ptr", v42, v70)
			luaD_call(a0, v66, 1)
			v71 = mread("ptr", v40)
			v72 = (v71 + (bit32.bxor(v69lo, 2147483648) - 2147483648))
			v73 = mread("ptr", v42)
			v74 = (v73 - 16)
			mwrite("ptr", v42, v74)
			v75lo, v75hi = mread("u32", v74), mread("u32", (v74 + 4))
			mwrite("u32", v72, v75lo)
			mwrite("u32", (v72 + 4), v75hi)
			v76 = (v73 - 8)
			v77 = mread("u32", v76)
			v78 = (v72 + 8)
			mwrite("u32", v78, v77)
			_dispatchPc = 15
		elseif _dispatchPc == 14 then
			v26 = (v10 + 8)
			v27lo, v27hi = mread("u32", v10), mread("u32", (v10 + 4))
			mwrite("u32", a3, v27lo)
			mwrite("u32", (a3 + 4), v27hi)
			v28 = mread("u32", v26)
			v29 = (a3 + 8)
			mwrite("u32", v29, v28)
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			return
		end
	end
end
_functab[58] = luaV_gettable
mwrite("u32", _mfunctab + 1944, 58)

-- void (ptr, ptr, ptr, ptr)
function luaV_settable(a0: ptr, a1: ptr, a2: ptr, a3: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: boolean, v6: ptr, v7: ptr, v8: number, v9: boolean, v10: ptr, v11: ptr, v12: ptr, v13: number, v14: boolean, v15: ptr, v16: ptr, v17: boolean, v18: ptr, v19: number, v20: number, v21: boolean, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: boolean, v27: ptr, v28: ptr, v29: number, v30: boolean, v31lo: number, v31hi: number, v32lo: number, v32hi: number, v33: number, v34: number, v35: ptr, v36: boolean, v37: ptr, v38: ptr, v39: number, v40: boolean, v41: ptr, v42: ptr, v43: boolean, v44: ptr, v45: number, v46: number, v47: boolean, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: boolean, v53: ptr, v54: ptr, v55: ptr, v56lo: number, v56hi: number, v57: ptr, v58: number, v59: ptr, v60: boolean, v61: ptr, v62: ptr, v63: number, v64: number, v65: boolean, v66: ptr, v67: number, v68: number, v69: boolean, v70: ptr, v71: ptr, v72: number, v73: boolean, v74: ptr, v75: ptr, v76: number, v77: boolean, v78: ptr, v79: ptr, v80: ptr, v81: ptr, v82: ptr, v83: ptr, v84lo: number, v84hi: number, v85: number, v86: ptr, v87: ptr, v88: ptr, v89lo: number, v89hi: number, v90: number, v91: ptr, v92: ptr, v93: ptr, v94lo: number, v94hi: number, v95: ptr, v96: number, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 16
			llvm_lifetime_start_p0(v0)
			v1 = (a1 + 8)
			v2 = (v0 + 8)
			v3 = (a0 + 32)
			v4 = mread("u32", v1)
			v5 = (v4 == 5)
			if v5 then
				_dispatchPc = 3
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v6 = luaT_gettmbyobj(a0, a1, 1)
			v7 = (v6 + 8)
			v8 = mread("u32", v7)
			v9 = (v8 == 0)
			if v9 then
				_dispatchPc = 2
			else
				v27 = v6
				_dispatchPc = 7
			end
		elseif _dispatchPc == 2 then
			luaG_typeerror(a0, a1, _str_1)
			v27 = v6
			_dispatchPc = 7
		elseif _dispatchPc == 3 then
			v10 = mread("ptr", a1)
			v11 = luaH_set(a0, v10, a2)
			v12 = (v11 + 8)
			v13 = mread("u32", v12)
			v14 = (v13 == 0)
			if v14 then
				_dispatchPc = 4
			else
				v53, v54 = v10, v11
				_dispatchPc = 22
			end
		elseif _dispatchPc == 4 then
			v15 = (v10 + 16)
			v16 = mread("ptr", v15)
			v17 = (v16 == 0)
			if v17 then
				v53, v54 = v10, v11
				_dispatchPc = 22
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v18 = (v16 + 10)
			v19 = mread("u8", v18)
			v20 = bit32.band(v19, 2)
			v21 = (v20 == 0)
			if v21 then
				_dispatchPc = 6
			else
				v53, v54 = v10, v11
				_dispatchPc = 22
			end
		elseif _dispatchPc == 6 then
			v22 = mread("ptr", v3)
			v23 = (v22 + 304)
			v24 = mread("ptr", v23)
			v25 = luaT_gettm(v16, 1, v24)
			v26 = (v25 == 0)
			if v26 then
				v53, v54 = v10, v11
				_dispatchPc = 22
			else
				v27 = v25
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v28 = (v27 + 8)
			v29 = mread("u32", v28)
			v30 = (v29 == 6)
			if v30 then
				v78, v79, v80 = v27, a1, v1
				_dispatchPc = 19
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v31lo, v31hi = mread("u32", v27), mread("u32", (v27 + 4))
			mwrite("u32", v0, v31lo)
			mwrite("u32", (v0 + 4), v31hi)
			mwrite("u32", v2, v29)
			v32lo, v32hi, v33, v34 = v31lo, v31hi, v29, 1
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v35 = v32lo
			v36 = (v33 == 5)
			if v36 then
				_dispatchPc = 12
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v70 = luaT_gettmbyobj(a0, v0, 1)
			v71 = (v70 + 8)
			v72 = mread("u32", v71)
			v73 = (v72 == 0)
			if v73 then
				_dispatchPc = 11
			else
				v74 = v70
				_dispatchPc = 16
			end
		elseif _dispatchPc == 11 then
			luaG_typeerror(a0, v0, _str_1)
			v74 = v70
			_dispatchPc = 16
		elseif _dispatchPc == 12 then
			v37 = luaH_set(a0, v35, a2)
			v38 = (v37 + 8)
			v39 = mread("u32", v38)
			v40 = (v39 == 0)
			if v40 then
				_dispatchPc = 13
			else
				v53, v54 = v35, v37
				_dispatchPc = 22
			end
		elseif _dispatchPc == 13 then
			v41 = (v35 + 16)
			v42 = mread("ptr", v41)
			v43 = (v42 == 0)
			if v43 then
				v53, v54 = v35, v37
				_dispatchPc = 22
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			v44 = (v42 + 10)
			v45 = mread("u8", v44)
			v46 = bit32.band(v45, 2)
			v47 = (v46 == 0)
			if v47 then
				_dispatchPc = 15
			else
				v53, v54 = v35, v37
				_dispatchPc = 22
			end
		elseif _dispatchPc == 15 then
			v48 = mread("ptr", v3)
			v49 = (v48 + 304)
			v50 = mread("ptr", v49)
			v51 = luaT_gettm(v42, 1, v50)
			v52 = (v51 == 0)
			if v52 then
				v53, v54 = v35, v37
				_dispatchPc = 22
			else
				v74 = v51
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v75 = (v74 + 8)
			v76 = mread("u32", v75)
			v77 = (v76 == 6)
			if v77 then
				v78, v79, v80 = v74, v0, v2
				_dispatchPc = 19
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			__v[228], __v[229] = mread("u32", v74), mread("u32", (v74 + 4))
			mwrite("u32", v0, __v[228])
			mwrite("u32", (v0 + 4), __v[229])
			mwrite("u32", v2, v76)
			__v[230] = bit32.band((v34 + 1), 4294967295)
			__v[232] = (__v[230] == 100)
			if __v[232] then
				_dispatchPc = 18
			else
				v32lo, v32hi, v33, v34 = __v[228], __v[229], v76, __v[230]
				_dispatchPc = 9
			end
		elseif _dispatchPc == 18 then
			luaG_runerror(a0, _str_3)
			_dispatchPc = 26
		elseif _dispatchPc == 19 then
			v81 = (v78 + 8)
			v82 = (a0 + 16)
			v83 = mread("ptr", v82)
			v84lo, v84hi = mread("u32", v78), mread("u32", (v78 + 4))
			mwrite("u32", v83, v84lo)
			mwrite("u32", (v83 + 4), v84hi)
			v85 = mread("u32", v81)
			v86 = (v83 + 8)
			mwrite("u32", v86, v85)
			v87 = mread("ptr", v82)
			v88 = (v87 + 16)
			v89lo, v89hi = mread("u32", v79), mread("u32", (v79 + 4))
			mwrite("u32", v88, v89lo)
			mwrite("u32", (v88 + 4), v89hi)
			v90 = mread("u32", v80)
			v91 = (v87 + 24)
			mwrite("u32", v91, v90)
			v92 = mread("ptr", v82)
			v93 = (v92 + 32)
			v94lo, v94hi = mread("u32", a2), mread("u32", (a2 + 4))
			mwrite("u32", v93, v94lo)
			mwrite("u32", (v93 + 4), v94hi)
			v95 = (a2 + 8)
			v96 = mread("u32", v95)
			v97 = (v92 + 40)
			mwrite("u32", v97, v96)
			v98 = mread("ptr", v82)
			v99 = (v98 + 48)
			__v[200], __v[201] = mread("u32", a3), mread("u32", (a3 + 4))
			mwrite("u32", v99, __v[200])
			mwrite("u32", (v99 + 4), __v[201])
			__v[202] = (a3 + 8)
			__v[204] = mread("u32", __v[202])
			__v[206] = (v98 + 56)
			mwrite("u32", __v[206], __v[204])
			__v[208] = (a0 + 56)
			__v[210] = mread("ptr", __v[208])
			__v[212] = mread("ptr", v82)
			__v[214], __v[215] = __v[210], 0
			__v[216], __v[217] = __v[212], 0
			__v[218], __v[219] = bit32.band(__v[214] - __v[216], 0xFFFFFFFF), bit32.band(__v[215] - __v[217] - (__v[214] < __v[216] and 1 or 0), 0xFFFFFFFF)
			__v[220] = (bit32.bxor(__v[219], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[219], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[218] < 65))
			if __v[220] then
				_dispatchPc = 20
			else
				__v[224] = __v[212]
				_dispatchPc = 21
			end
		elseif _dispatchPc == 20 then
			luaD_growstack(a0, 4)
			__v[222] = mread("ptr", v82)
			__v[224] = __v[222]
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			__v[226] = (__v[224] + 64)
			mwrite("ptr", v82, __v[226])
			luaD_call(a0, __v[224], 0)
			_dispatchPc = 26
		elseif _dispatchPc == 22 then
			v55 = (v54 + 8)
			v56lo, v56hi = mread("u32", a3), mread("u32", (a3 + 4))
			mwrite("u32", v54, v56lo)
			mwrite("u32", (v54 + 4), v56hi)
			v57 = (a3 + 8)
			v58 = mread("u32", v57)
			mwrite("u32", v55, v58)
			v59 = (v53 + 10)
			mwrite("u8", v59, 0)
			v60 = ((bit32.bxor(v58, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if v60 then
				_dispatchPc = 23
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 23 then
			v61 = mread("ptr", a3)
			v62 = (v61 + 9)
			v63 = mread("u8", v62)
			v64 = bit32.band(v63, 3)
			v65 = (v64 == 0)
			if v65 then
				_dispatchPc = 26
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			v66 = (v53 + 9)
			v67 = mread("u8", v66)
			v68 = bit32.band(v67, 4)
			v69 = (v68 == 0)
			if v69 then
				_dispatchPc = 26
			else
				_dispatchPc = 25
			end
		elseif _dispatchPc == 25 then
			luaC_barrierback(a0, v53)
			_dispatchPc = 26
		elseif _dispatchPc == 26 then
			llvm_lifetime_end_p0(v0)
			return
		end
	end
end
_functab[69] = luaV_settable
mwrite("u32", _mfunctab + 1948, 69)

-- i32 (ptr, ptr, ptr)
function luaV_lessthan(a0: ptr, a1: ptr, a2: ptr): number
	local v0: ptr, v1: number, v2: ptr, v3: number, v4: boolean, v5: number, v6: number, v7: number, v8: boolean, v9: number, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: number, v15: boolean, v16: ptr, v17lo: number, v17hi: number, v18: ptr, v19lo: number, v19hi: number, v20lo: number, v20hi: number, v21: ptr, v22lo: number, v22hi: number, v23: ptr, v24lo: number, v24hi: number, v25: boolean, v26: boolean, v27lo: number, v27hi: number, v28: ptr, v29lo: number, v29hi: number, v30: ptr, v31lo: number, v31hi: number, v32: number, v33: boolean, v34: number, v35: number, v36: number, v37: boolean, v38: number, v39: number
	v0 = (a1 + 8)
	v1 = mread("u32", v0)
	v2 = (a2 + 8)
	v3 = mread("u32", v2)
	v4 = (v1 == v3)
	if v4 then
		if v1 == 3 then
			v6 = mread("f64", a1)
			v7 = mread("f64", a2)
			v8 = (v6 < v7)
			v9 = (v8 and 1 or 0)
			v39 = v9
		elseif v1 == 4 then
			v10 = mread("ptr", a1)
			v11 = mread("ptr", a2)
			v12 = (v10 + 24)
			v13 = (v11 + 24)
			v14 = strcoll(v12, v13)
			v15 = (v14 == 0)
			if v15 then
				v16 = (v11 + 16)
				v17lo, v17hi = mread("u32", v16), mread("u32", (v16 + 4))
				v18 = (v10 + 16)
				v19lo, v19hi = mread("u32", v18), mread("u32", (v18 + 4))
				v20lo, v20hi, v21, v22lo, v22hi, v23 = v17lo, v17hi, v13, v19lo, v19hi, v12
				while true do
					v24lo, v24hi = strlen(v23)
					v25 = (v24lo == v20lo and v24hi == v20hi)
					if v25 then
						v34 = 0
						break
					end
					v26 = (v24lo == v22lo and v24hi == v22hi)
					if v26 then
						v34 = 4294967295
						break
					else
						v27lo, v27hi = bit32.band(v24lo + 1, 0xFFFFFFFF), bit32.band(v24hi + 0 + (v24lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
						v28 = (v23 + (bit32.bxor(v27lo, 2147483648) - 2147483648))
						v29lo, v29hi = bit32.band(v22lo - v27lo, 0xFFFFFFFF), bit32.band(v22hi - v27hi - (v22lo < v27lo and 1 or 0), 0xFFFFFFFF)
						v30 = (v21 + (bit32.bxor(v27lo, 2147483648) - 2147483648))
						v31lo, v31hi = bit32.band(v20lo - v27lo, 0xFFFFFFFF), bit32.band(v20hi - v27hi - (v20lo < v27lo and 1 or 0), 0xFFFFFFFF)
						v32 = strcoll(v28, v30)
						v33 = (v32 == 0)
						if v33 then
							v20lo, v20hi, v21, v22lo, v22hi, v23 = v31lo, v31hi, v30, v29lo, v29hi, v28
						else
							v34 = v32
							break
						end
					end
				end
			else
				v34 = v14
			end
			v35 = bit32.rshift(v34, 31)
			v39 = v35
		else
			v36 = call_orderTM(a0, a1, a2, 13)
			v37 = (v36 == 4294967295)
			if v37 then
				v38 = luaG_ordererror(a0, a1, a2)
				v39 = v38
			else
				v39 = v36
			end
		end
	else
		v5 = luaG_ordererror(a0, a1, a2)
		v39 = v5
	end
	return v39
end
_functab[30] = luaV_lessthan
mwrite("u32", _mfunctab + 1952, 30)

-- i32 (ptr, ptr, ptr, i32)
function call_orderTM(a0: ptr, a1: ptr, a2: ptr, a3: number): number
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: ptr, v5: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11lo: number, v11hi: number, v12: number, v13: ptr, v14: ptr, v15: ptr, v16lo: number, v16hi: number, v17: ptr, v18: number, v19: ptr, v20: ptr, v21: ptr, v22lo: number, v22hi: number, v23: ptr, v24: number, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29lo: number, v29hi: number, v30lo: number, v30hi: number, v31lo: number, v31hi: number, v32: boolean, v33: ptr, v34: ptr, v35lo: number, v35hi: number, v36lo: number, v36hi: number, v37lo: number, v37hi: number, v38: ptr, v39: ptr, v40: ptr, v41: ptr, v42: ptr, v43lo: number, v43hi: number, v44: ptr, v45: number, v46: ptr, v47: ptr, v48: ptr, v49: number, v50: number, v51: boolean, v52: number, v53: number
	v0 = luaT_gettmbyobj(a0, a1, a3)
	v1 = (v0 + 8)
	v2 = mread("u32", v1)
	v3 = (v2 == 0)
	if v3 then
		v53 = 4294967295
	else
		v4 = luaT_gettmbyobj(a0, a2, a3)
		v5 = luaO_rawequalObj(v0, v4)
		v6 = (v5 == 0)
		if v6 then
			v53 = 4294967295
		else
			v7 = (a0 + 16)
			v8 = mread("ptr", v7)
			v9 = (a0 + 64)
			v10 = mread("ptr", v9)
			v11lo, v11hi = mread("u32", v0), mread("u32", (v0 + 4))
			mwrite("u32", v8, v11lo)
			mwrite("u32", (v8 + 4), v11hi)
			v12 = mread("u32", v1)
			v13 = (v8 + 8)
			mwrite("u32", v13, v12)
			v14 = mread("ptr", v7)
			v15 = (v14 + 16)
			v16lo, v16hi = mread("u32", a1), mread("u32", (a1 + 4))
			mwrite("u32", v15, v16lo)
			mwrite("u32", (v15 + 4), v16hi)
			v17 = (a1 + 8)
			v18 = mread("u32", v17)
			v19 = (v14 + 24)
			mwrite("u32", v19, v18)
			v20 = mread("ptr", v7)
			v21 = (v20 + 32)
			v22lo, v22hi = mread("u32", a2), mread("u32", (a2 + 4))
			mwrite("u32", v21, v22lo)
			mwrite("u32", (v21 + 4), v22hi)
			v23 = (a2 + 8)
			v24 = mread("u32", v23)
			v25 = (v20 + 40)
			mwrite("u32", v25, v24)
			v26 = (a0 + 56)
			v27 = mread("ptr", v26)
			v28 = mread("ptr", v7)
			v29lo, v29hi = v27, 0
			v30lo, v30hi = v28, 0
			v31lo, v31hi = bit32.band(v29lo - v30lo, 0xFFFFFFFF), bit32.band(v29hi - v30hi - (v29lo < v30lo and 1 or 0), 0xFFFFFFFF)
			v32 = (bit32.bxor(v31hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v31hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v31lo < 49))
			if v32 then
				luaD_growstack(a0, 3)
				v33 = mread("ptr", v7)
				v34 = v33
			else
				v34 = v28
			end
			v35lo, v35hi = v8, 0
			v36lo, v36hi = v10, 0
			v37lo, v37hi = bit32.band(v35lo - v36lo, 0xFFFFFFFF), bit32.band(v35hi - v36hi - (v35lo < v36lo and 1 or 0), 0xFFFFFFFF)
			v38 = (v34 + 48)
			mwrite("ptr", v7, v38)
			luaD_call(a0, v34, 1)
			v39 = mread("ptr", v9)
			v40 = (v39 + (bit32.bxor(v37lo, 2147483648) - 2147483648))
			v41 = mread("ptr", v7)
			v42 = (v41 - 16)
			mwrite("ptr", v7, v42)
			v43lo, v43hi = mread("u32", v42), mread("u32", (v42 + 4))
			mwrite("u32", v40, v43lo)
			mwrite("u32", (v40 + 4), v43hi)
			v44 = (v41 - 8)
			v45 = mread("u32", v44)
			v46 = (v40 + 8)
			mwrite("u32", v46, v45)
			v47 = mread("ptr", v7)
			v48 = (v47 + 8)
			v49 = mread("u32", v48)
			if v49 == 0 then
				v53 = v49
			elseif v49 == 1 then
				v50 = mread("u32", v47)
				v51 = (v50 ~= 0)
				v52 = (v51 and 1 or 0)
				v53 = v52
			else
				v53 = 1
			end
		end
	end
	return v53
end
_functab[567] = call_orderTM
mwrite("u32", _mfunctab + 1956, 567)

-- i32 (ptr, ptr, ptr)
function luaV_equalval(a0: ptr, a1: ptr, a2: ptr): number
	local v0: ptr, v1: number, v2: number, v3: number, v4: boolean, v5: number, v6: number, v7: boolean, v8: ptr, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13: boolean, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: boolean, v19: ptr, v20: number, v21: number, v22: boolean, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: boolean, v29: boolean, v30: boolean, v31: ptr, v32: number, v33: number, v34: boolean, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: boolean, v40: number, v41: boolean, v42: ptr, v43: ptr, v44: boolean, v45: ptr, v46: ptr, v47: ptr, v48: ptr, v49: boolean, v50: ptr, v51: number, v52: number, v53: boolean, v54: ptr, v55: ptr, v56: ptr, v57: ptr, v58: ptr, v59: boolean, v60: boolean, v61: boolean, v62: ptr, v63: number, v64: number, v65: boolean, v66: ptr, v67: ptr, v68: ptr, v69: ptr, v70: boolean, v71: number, v72: boolean, v73: ptr, v74: ptr, v75: boolean, v76: ptr, v77: ptr, v78: ptr, v79: ptr, v80: ptr, v81lo: number, v81hi: number, v82: ptr, v83: number, v84: ptr, v85: ptr, v86: ptr, v87lo: number, v87hi: number, v88: number, v89: ptr, v90: ptr, v91: ptr, v92lo: number, v92hi: number, v93: ptr, v94: number, v95: ptr, v96: ptr, v97: ptr, v98: ptr, v99lo: number, v99hi: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a1 + 8)
			v1 = mread("u32", v0)
			if v1 == 0 then
				__v[244] = true
				_dispatchPc = 28
			elseif v1 == 3 then
				_dispatchPc = 26
			elseif v1 == 1 then
				_dispatchPc = 25
			elseif v1 == 2 then
				_dispatchPc = 24
			elseif v1 == 7 then
				_dispatchPc = 10
			elseif v1 == 5 then
				_dispatchPc = 1
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 1 then
			v42 = mread("ptr", a1)
			v43 = mread("ptr", a2)
			v44 = (v42 == v43)
			if v44 then
				__v[244] = true
				_dispatchPc = 28
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v45 = (v42 + 16)
			v46 = mread("ptr", v45)
			v47 = (v43 + 16)
			v48 = mread("ptr", v47)
			v49 = (v46 == 0)
			if v49 then
				__v[244] = false
				_dispatchPc = 28
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v50 = (v46 + 10)
			v51 = mread("u8", v50)
			v52 = bit32.band(v51, 16)
			v53 = (v52 == 0)
			if v53 then
				_dispatchPc = 4
			else
				__v[244] = false
				_dispatchPc = 28
			end
		elseif _dispatchPc == 4 then
			v54 = (a0 + 32)
			v55 = mread("ptr", v54)
			v56 = (v55 + 328)
			v57 = mread("ptr", v56)
			v58 = luaT_gettm(v46, 4, v57)
			v59 = (v58 == 0)
			if v59 then
				__v[244] = false
				_dispatchPc = 28
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v60 = (v46 == v48)
			if v60 then
				v76 = v58
				_dispatchPc = 19
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v61 = (v48 == 0)
			if v61 then
				__v[244] = false
				_dispatchPc = 28
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v62 = (v48 + 10)
			v63 = mread("u8", v62)
			v64 = bit32.band(v63, 16)
			v65 = (v64 == 0)
			if v65 then
				_dispatchPc = 8
			else
				__v[244] = false
				_dispatchPc = 28
			end
		elseif _dispatchPc == 8 then
			v66 = mread("ptr", v54)
			v67 = (v66 + 328)
			v68 = mread("ptr", v67)
			v69 = luaT_gettm(v48, 4, v68)
			v70 = (v69 == 0)
			if v70 then
				__v[244] = false
				_dispatchPc = 28
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v71 = luaO_rawequalObj(v58, v69)
			v72 = (v71 == 0)
			if v72 then
				__v[244] = false
				_dispatchPc = 28
			else
				v76 = v58
				_dispatchPc = 19
			end
		elseif _dispatchPc == 10 then
			v11 = mread("ptr", a1)
			v12 = mread("ptr", a2)
			v13 = (v11 == v12)
			if v13 then
				__v[244] = true
				_dispatchPc = 28
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v14 = (v11 + 16)
			v15 = mread("ptr", v14)
			v16 = (v12 + 16)
			v17 = mread("ptr", v16)
			v18 = (v15 == 0)
			if v18 then
				__v[244] = false
				_dispatchPc = 28
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			v19 = (v15 + 10)
			v20 = mread("u8", v19)
			v21 = bit32.band(v20, 16)
			v22 = (v21 == 0)
			if v22 then
				_dispatchPc = 13
			else
				__v[244] = false
				_dispatchPc = 28
			end
		elseif _dispatchPc == 13 then
			v23 = (a0 + 32)
			v24 = mread("ptr", v23)
			v25 = (v24 + 328)
			v26 = mread("ptr", v25)
			v27 = luaT_gettm(v15, 4, v26)
			v28 = (v27 == 0)
			if v28 then
				__v[244] = false
				_dispatchPc = 28
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			v29 = (v15 == v17)
			if v29 then
				v76 = v27
				_dispatchPc = 19
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 15 then
			v30 = (v17 == 0)
			if v30 then
				__v[244] = false
				_dispatchPc = 28
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v31 = (v17 + 10)
			v32 = mread("u8", v31)
			v33 = bit32.band(v32, 16)
			v34 = (v33 == 0)
			if v34 then
				_dispatchPc = 17
			else
				__v[244] = false
				_dispatchPc = 28
			end
		elseif _dispatchPc == 17 then
			v35 = mread("ptr", v23)
			v36 = (v35 + 328)
			v37 = mread("ptr", v36)
			v38 = luaT_gettm(v17, 4, v37)
			v39 = (v38 == 0)
			if v39 then
				__v[244] = false
				_dispatchPc = 28
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			v40 = luaO_rawequalObj(v27, v38)
			v41 = (v40 == 0)
			if v41 then
				__v[244] = false
				_dispatchPc = 28
			else
				v76 = v27
				_dispatchPc = 19
			end
		elseif _dispatchPc == 19 then
			v77 = (a0 + 16)
			v78 = mread("ptr", v77)
			v79 = (a0 + 64)
			v80 = mread("ptr", v79)
			v81lo, v81hi = mread("u32", v76), mread("u32", (v76 + 4))
			mwrite("u32", v78, v81lo)
			mwrite("u32", (v78 + 4), v81hi)
			v82 = (v76 + 8)
			v83 = mread("u32", v82)
			v84 = (v78 + 8)
			mwrite("u32", v84, v83)
			v85 = mread("ptr", v77)
			v86 = (v85 + 16)
			v87lo, v87hi = mread("u32", a1), mread("u32", (a1 + 4))
			mwrite("u32", v86, v87lo)
			mwrite("u32", (v86 + 4), v87hi)
			v88 = mread("u32", v0)
			v89 = (v85 + 24)
			mwrite("u32", v89, v88)
			v90 = mread("ptr", v77)
			v91 = (v90 + 32)
			v92lo, v92hi = mread("u32", a2), mread("u32", (a2 + 4))
			mwrite("u32", v91, v92lo)
			mwrite("u32", (v91 + 4), v92hi)
			v93 = (a2 + 8)
			v94 = mread("u32", v93)
			v95 = (v90 + 40)
			mwrite("u32", v95, v94)
			v96 = (a0 + 56)
			v97 = mread("ptr", v96)
			v98 = mread("ptr", v77)
			v99lo, v99hi = v97, 0
			__v[200], __v[201] = v98, 0
			__v[202], __v[203] = bit32.band(v99lo - __v[200], 0xFFFFFFFF), bit32.band(v99hi - __v[201] - (v99lo < __v[200] and 1 or 0), 0xFFFFFFFF)
			__v[204] = (bit32.bxor(__v[203], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[203], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[202] < 49))
			if __v[204] then
				_dispatchPc = 20
			else
				__v[208] = v98
				_dispatchPc = 21
			end
		elseif _dispatchPc == 20 then
			luaD_growstack(a0, 3)
			__v[206] = mread("ptr", v77)
			__v[208] = __v[206]
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			__v[210], __v[211] = v78, 0
			__v[212], __v[213] = v80, 0
			__v[214], __v[215] = bit32.band(__v[210] - __v[212], 0xFFFFFFFF), bit32.band(__v[211] - __v[213] - (__v[210] < __v[212] and 1 or 0), 0xFFFFFFFF)
			__v[216] = (__v[208] + 48)
			mwrite("ptr", v77, __v[216])
			luaD_call(a0, __v[208], 1)
			__v[218] = mread("ptr", v79)
			__v[220] = (__v[218] + (bit32.bxor(__v[214], 2147483648) - 2147483648))
			__v[222] = mread("ptr", v77)
			__v[224] = (__v[222] - 16)
			mwrite("ptr", v77, __v[224])
			__v[226], __v[227] = mread("u32", __v[224]), mread("u32", (__v[224] + 4))
			mwrite("u32", __v[220], __v[226])
			mwrite("u32", (__v[220] + 4), __v[227])
			__v[228] = (__v[222] - 8)
			__v[230] = mread("u32", __v[228])
			__v[232] = (__v[220] + 8)
			mwrite("u32", __v[232], __v[230])
			__v[234] = mread("ptr", v77)
			__v[236] = (__v[234] + 8)
			__v[238] = mread("u32", __v[236])
			if __v[238] == 0 then
				__v[244] = false
				_dispatchPc = 28
			elseif __v[238] == 1 then
				_dispatchPc = 22
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 22 then
			__v[240] = mread("u32", __v[234])
			__v[242] = (__v[240] ~= 0)
			__v[244] = __v[242]
			_dispatchPc = 28
		elseif _dispatchPc == 23 then
			__v[244] = true
			_dispatchPc = 28
		elseif _dispatchPc == 24 then
			v8 = mread("ptr", a1)
			v9 = mread("ptr", a2)
			v10 = (v8 == v9)
			__v[244] = v10
			_dispatchPc = 28
		elseif _dispatchPc == 25 then
			v5 = mread("u32", a1)
			v6 = mread("u32", a2)
			v7 = (v5 == v6)
			__v[244] = v7
			_dispatchPc = 28
		elseif _dispatchPc == 26 then
			v2 = mread("f64", a1)
			v3 = mread("f64", a2)
			v4 = (v2 == v3)
			__v[244] = v4
			_dispatchPc = 28
		elseif _dispatchPc == 27 then
			v73 = mread("ptr", a1)
			v74 = mread("ptr", a2)
			v75 = (v73 == v74)
			__v[244] = v75
			_dispatchPc = 28
		elseif _dispatchPc == 28 then
			__v[246] = (__v[244] and 1 or 0)
			return __v[246]
		end
	end
end
_functab[28] = luaV_equalval
mwrite("u32", _mfunctab + 1960, 28)

-- void (ptr, i32, i32)
function luaV_concat(a0: ptr, a1: number, a2: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: number, v7: ptr, v8lo: number, v8hi: number, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: number, v14: number, v15: boolean, v16: ptr, v17: number, v18: number, v19: number, v20lo: number, v20hi: number, v21: ptr, v22: number, v23: boolean, v24: ptr, v25: ptr, v26lo: number, v26hi: number, v27: boolean, v28: boolean, v29lo: number, v29hi: number, v30: number, v31: boolean, v32: number, v33: number, v34lo: number, v34hi: number, v35: ptr, v36lo: number, v36hi: number, v37lo: number, v37hi: number, v38lo: number, v38hi: number, v39: ptr, v40: ptr, v41: ptr, v42: number, v43: number, v44: number, v45lo: number, v45hi: number, v46: ptr, v47: ptr, v48: ptr, v49lo: number, v49hi: number, v50lo: number, v50hi: number, v51: boolean, v52lo: number, v52hi: number, v53lo: number, v53hi: number, v54: boolean, v55: number, v56lo: number, v56hi: number, v57: number, v58: ptr, v59: ptr, v60: ptr, v61lo: number, v61hi: number, v62lo: number, v62hi: number, v63lo: number, v63hi: number, v64lo: number, v64hi: number, v65: ptr, v66: ptr, v67: ptr, v68lo: number, v68hi: number, v69: ptr, v70: ptr, v71lo: number, v71hi: number, v72lo: number, v72hi: number, v73: number, v74: boolean, v75lo: number, v75hi: number, v76: ptr, v77: ptr, v78: ptr, v79: number, v80: number, v81: number, v82: number, v83: boolean
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 16
			v0 = _msp
			_msp += 32
			_msp += (-_msp) % 16
			v1 = _msp
			_msp += 32
			_msp += (-_msp) % 16
			v2 = _msp
			_msp += 32
			v3 = (a0 + 24)
			v4 = (a0 + 32)
			v5, v6 = a2, a1
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			v7 = mread("ptr", v3)
			v8lo, v8hi = v5, bit32.arshift(v5, 31)
			v9 = (v7 + (bit32.bxor(v8lo, 2147483648) - 2147483648) * 16)
			v10 = (v9 + 16)
			v11 = (v9 - 16)
			v12 = (v9 - 8)
			v13 = mread("u32", v12)
			v14 = bit32.band((v13 + 4294967293), 4294967295)
			v15 = (v14 < 2)
			if v15 then
				_dispatchPc = 2
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 2 then
			v16 = (v9 + 8)
			v17 = mread("u32", v16)
			if v17 == 4 then
				_dispatchPc = 4
			elseif v17 == 3 then
				_dispatchPc = 3
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 3 then
			llvm_lifetime_start_p0(v2)
			v18 = mread("f64", v9)
			v19 = sprintf(v2, _str, v18)
			v20lo, v20hi = strlen(v2)
			v21 = luaS_newlstr(a0, v2, v20lo, v20hi)
			mwrite("ptr", v9, v21)
			mwrite("u32", v16, 4)
			llvm_lifetime_end_p0(v2)
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v24 = mread("ptr", v9)
			v25 = (v24 + 16)
			v26lo, v26hi = mread("u32", v25), mread("u32", (v25 + 4))
			v27 = (v26lo == 0 and v26hi == 0)
			if v27 then
				_dispatchPc = 16
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v28 = ((bit32.bxor(v6, 2147483648) - 2147483648) > (bit32.bxor(1, 2147483648) - 2147483648))
			if v28 then
				_dispatchPc = 6
			else
				v56lo, v56hi, v57 = v26lo, v26hi, 1
				_dispatchPc = 13
			end
		elseif _dispatchPc == 6 then
			v29lo, v29hi = v6, 0
			v36lo, v36hi, v37lo, v37hi = 1, 0, v26lo, v26hi
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v38lo, v38hi = bit32.band(0 - v36lo, 0xFFFFFFFF), bit32.band(0 - v36hi - (0 < v36lo and 1 or 0), 0xFFFFFFFF)
			v39 = (v10 + (bit32.bxor(v38lo, 2147483648) - 2147483648) * 16)
			v40 = (v39 - 16)
			v41 = (v39 - 8)
			v42 = mread("u32", v41)
			if v42 == 4 then
				_dispatchPc = 9
			elseif v42 == 3 then
				_dispatchPc = 8
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 8 then
			llvm_lifetime_start_p0(v0)
			v43 = mread("f64", v40)
			v44 = sprintf(v0, _str, v43)
			v45lo, v45hi = strlen(v0)
			v46 = luaS_newlstr(a0, v0, v45lo, v45hi)
			mwrite("ptr", v40, v46)
			mwrite("u32", v41, 4)
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v47 = mread("ptr", v40)
			v48 = (v47 + 16)
			v49lo, v49hi = mread("u32", v48), mread("u32", (v48 + 4))
			v50lo, v50hi = bit32.band(4294967293 - v37lo, 0xFFFFFFFF), bit32.band(4294967295 - v37hi - (4294967293 < v37lo and 1 or 0), 0xFFFFFFFF)
			v51 = (v49hi < v50hi or (v49hi == v50hi and v49lo < v50lo))
			if v51 then
				_dispatchPc = 11
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			luaG_runerror(a0, _str_4)
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v52lo, v52hi = bit32.band(v49lo + v37lo, 0xFFFFFFFF), bit32.band(v49hi + v37hi + (v49lo + v37lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v53lo, v53hi = bit32.band(v36lo + 1, 0xFFFFFFFF), bit32.band(v36hi + 0 + (v36lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v54 = (v53lo == v29lo and v53hi == v29hi)
			if v54 then
				v56lo, v56hi, v57 = v52lo, v52hi, v6
				_dispatchPc = 13
			else
				v36lo, v36hi, v37lo, v37hi = v53lo, v53hi, v52lo, v52hi
				_dispatchPc = 7
			end
		elseif _dispatchPc == 12 then
			v55 = bit32.band(v36lo, 4294967295)
			v56lo, v56hi, v57 = v37lo, v37hi, v55
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			v58 = mread("ptr", v4)
			v59 = (v58 + 88)
			v60 = luaZ_openspace(a0, v59, v56lo, v56hi)
			v61lo, v61hi = v57, 0
			v62lo, v62hi, v63lo, v63hi = v61lo, v61hi, 0, 0
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			v64lo, v64hi = bit32.band(0 - v62lo, 0xFFFFFFFF), bit32.band(0 - v62hi - (0 < v62lo and 1 or 0), 0xFFFFFFFF)
			v65 = (v10 + (bit32.bxor(v64lo, 2147483648) - 2147483648) * 16)
			v66 = mread("ptr", v65)
			v67 = (v66 + 16)
			v68lo, v68hi = mread("u32", v67), mread("u32", (v67 + 4))
			v69 = (v60 + (bit32.bxor(v63lo, 2147483648) - 2147483648))
			v70 = (v66 + 24)
			llvm_memcpy_p0_p0_i64(v69, v70, v68lo, v68hi, false)
			v71lo, v71hi = bit32.band(v68lo + v63lo, 0xFFFFFFFF), bit32.band(v68hi + v63hi + (v68lo + v63lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v72lo, v72hi = bit32.band(v62lo + 4294967295, 0xFFFFFFFF), bit32.band(v62hi + 4294967295 + (v62lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v73 = bit32.band(v62lo, 4294967295)
			v74 = ((bit32.bxor(v73, 2147483648) - 2147483648) > (bit32.bxor(1, 2147483648) - 2147483648))
			if v74 then
				v62lo, v62hi, v63lo, v63hi = v72lo, v72hi, v71lo, v71hi
				_dispatchPc = 14
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 15 then
			v75lo, v75hi = bit32.band(0 - v61lo, 0xFFFFFFFF), bit32.band(0 - v61hi - (0 < v61lo and 1 or 0), 0xFFFFFFFF)
			v76 = (v10 + (bit32.bxor(v75lo, 2147483648) - 2147483648) * 16)
			v77 = luaS_newlstr(a0, v60, v71lo, v71hi)
			mwrite("ptr", v76, v77)
			v78 = (v76 + 8)
			mwrite("u32", v78, 4)
			v79 = bit32.band((v57 + 4294967295), 4294967295)
			v80 = v79
			_dispatchPc = 20
		elseif _dispatchPc == 16 then
			v30 = mread("u32", v12)
			v31 = (v30 == 3)
			if v31 then
				_dispatchPc = 17
			else
				v80 = 1
				_dispatchPc = 20
			end
		elseif _dispatchPc == 17 then
			llvm_lifetime_start_p0(v1)
			v32 = mread("f64", v11)
			v33 = sprintf(v1, _str, v32)
			v34lo, v34hi = strlen(v1)
			v35 = luaS_newlstr(a0, v1, v34lo, v34hi)
			mwrite("ptr", v11, v35)
			mwrite("u32", v12, 4)
			llvm_lifetime_end_p0(v1)
			v80 = 1
			_dispatchPc = 20
		elseif _dispatchPc == 18 then
			v22 = call_binTM(a0, v11, v9, v11, 15)
			v23 = (v22 == 0)
			if v23 then
				_dispatchPc = 19
			else
				v80 = 1
				_dispatchPc = 20
			end
		elseif _dispatchPc == 19 then
			luaG_concaterror(a0, v11, v9)
			v80 = 1
			_dispatchPc = 20
		elseif _dispatchPc == 20 then
			v81 = bit32.band((v6 - v80), 4294967295)
			v82 = bit32.band((v5 - v80), 4294967295)
			v83 = ((bit32.bxor(v81, 2147483648) - 2147483648) > (bit32.bxor(1, 2147483648) - 2147483648))
			if v83 then
				v5, v6 = v82, v81
				_dispatchPc = 1
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			return
		end
	end
end
_functab[98] = luaV_concat
mwrite("u32", _mfunctab + 1964, 98)

-- i32 (ptr, ptr, ptr, ptr, i32)
function call_binTM(a0: ptr, a1: ptr, a2: ptr, a3: ptr, a4: number): number
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: ptr, v5: ptr, v6: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: number, v16: ptr, v17: ptr, v18: ptr, v19lo: number, v19hi: number, v20: ptr, v21: number, v22: ptr, v23: ptr, v24: ptr, v25lo: number, v25hi: number, v26: ptr, v27: number, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32lo: number, v32hi: number, v33lo: number, v33hi: number, v34lo: number, v34hi: number, v35: boolean, v36: ptr, v37: ptr, v38lo: number, v38hi: number, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46lo: number, v46hi: number, v47: ptr, v48: number, v49: ptr, v50: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = luaT_gettmbyobj(a0, a1, a4)
			v1 = (v0 + 8)
			v2 = mread("u32", v1)
			v3 = (v2 == 0)
			if v3 then
				_dispatchPc = 1
			else
				v8 = v0
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			v4 = luaT_gettmbyobj(a0, a2, a4)
			v5 = (v4 + 8)
			v6 = mread("u32", v5)
			v7 = (v6 == 0)
			if v7 then
				v50 = 0
				_dispatchPc = 5
			else
				v8 = v4
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v9 = (v8 + 8)
			v10 = (a0 + 64)
			v11 = mread("ptr", v10)
			v12 = (a0 + 16)
			v13 = mread("ptr", v12)
			v14lo, v14hi = mread("u32", v8), mread("u32", (v8 + 4))
			mwrite("u32", v13, v14lo)
			mwrite("u32", (v13 + 4), v14hi)
			v15 = mread("u32", v9)
			v16 = (v13 + 8)
			mwrite("u32", v16, v15)
			v17 = mread("ptr", v12)
			v18 = (v17 + 16)
			v19lo, v19hi = mread("u32", a1), mread("u32", (a1 + 4))
			mwrite("u32", v18, v19lo)
			mwrite("u32", (v18 + 4), v19hi)
			v20 = (a1 + 8)
			v21 = mread("u32", v20)
			v22 = (v17 + 24)
			mwrite("u32", v22, v21)
			v23 = mread("ptr", v12)
			v24 = (v23 + 32)
			v25lo, v25hi = mread("u32", a2), mread("u32", (a2 + 4))
			mwrite("u32", v24, v25lo)
			mwrite("u32", (v24 + 4), v25hi)
			v26 = (a2 + 8)
			v27 = mread("u32", v26)
			v28 = (v23 + 40)
			mwrite("u32", v28, v27)
			v29 = (a0 + 56)
			v30 = mread("ptr", v29)
			v31 = mread("ptr", v12)
			v32lo, v32hi = v30, 0
			v33lo, v33hi = v31, 0
			v34lo, v34hi = bit32.band(v32lo - v33lo, 0xFFFFFFFF), bit32.band(v32hi - v33hi - (v32lo < v33lo and 1 or 0), 0xFFFFFFFF)
			v35 = (bit32.bxor(v34hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v34hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v34lo < 49))
			if v35 then
				_dispatchPc = 3
			else
				v37 = v31
				_dispatchPc = 4
			end
		elseif _dispatchPc == 3 then
			luaD_growstack(a0, 3)
			v36 = mread("ptr", v12)
			v37 = v36
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v38lo, v38hi = a3, 0
			v39lo, v39hi = v11, 0
			v40lo, v40hi = bit32.band(v38lo - v39lo, 0xFFFFFFFF), bit32.band(v38hi - v39hi - (v38lo < v39lo and 1 or 0), 0xFFFFFFFF)
			v41 = (v37 + 48)
			mwrite("ptr", v12, v41)
			luaD_call(a0, v37, 1)
			v42 = mread("ptr", v10)
			v43 = (v42 + (bit32.bxor(v40lo, 2147483648) - 2147483648))
			v44 = mread("ptr", v12)
			v45 = (v44 - 16)
			mwrite("ptr", v12, v45)
			v46lo, v46hi = mread("u32", v45), mread("u32", (v45 + 4))
			mwrite("u32", v43, v46lo)
			mwrite("u32", (v43 + 4), v46hi)
			v47 = (v44 - 8)
			v48 = mread("u32", v47)
			v49 = (v43 + 8)
			mwrite("u32", v49, v48)
			v50 = 1
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			return v50
		end
	end
end
_functab[568] = call_binTM
mwrite("u32", _mfunctab + 1968, 568)

-- void (ptr, i32)
function luaV_execute(a0: ptr, a1: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: number, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: number, v35: number, v36: number, v37: boolean, v38: number, v39: number, v40: boolean, v41: number, v42: boolean, v43: ptr, v44: number, v45: number, v46: boolean, v47: ptr, v48: number, v49: number, v50: number, v51: ptr, v52: number, v53: boolean, v54: ptr, v55: ptr, v56: ptr, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62lo: number, v62hi: number, v63lo: number, v63hi: number, v64lo: number, v64hi: number, v65lo: number, v65hi: number, v66: number, v67: number, v68: ptr, v69: ptr, v70: boolean, v71: boolean, v72: boolean, v73: boolean, v74lo: number, v74hi: number, v75: ptr, v76: number, v77: boolean, v78: boolean, v79: boolean, v80lo: number, v80hi: number, v81lo: number, v81hi: number, v82lo: number, v82hi: number, v83lo: number, v83hi: number, v84lo: number, v84hi: number, v85: ptr, v86: number, v87: boolean, v88: number, v89: number, v90: boolean, v91: ptr, v92: ptr, v93: number, v94: number, v95lo: number, v95hi: number, v96: ptr, v97: number, v98: number, v99lo: number, v99hi: number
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
			_msp += 8
			_msp += (-_msp) % 8
			v3 = _msp
			_msp += 16
			_msp += (-_msp) % 8
			v4 = _msp
			_msp += 16
			v5 = (a0 + 48)
			v6 = (a0 + 40)
			v7 = (a0 + 24)
			v8 = (a0 + 100)
			v9 = (a0 + 108)
			v10 = (a0 + 104)
			v11 = (a0 + 10)
			v12 = (a0 + 56)
			v13 = (a0 + 16)
			v14 = (a0 + 32)
			v15 = (a0 + 152)
			v16 = (v4 + 8)
			v17 = (v3 + 8)
			v18 = a1
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v19 = mread("ptr", v5)
			v20 = mread("ptr", v6)
			v21 = (v20 + 8)
			v22 = mread("ptr", v21)
			v23 = mread("ptr", v22)
			v24 = mread("ptr", v7)
			v25 = (v23 + 32)
			v26 = mread("ptr", v25)
			v27 = (v26 + 16)
			v28 = mread("ptr", v27)
			v29 = (v23 + 24)
			v30 = (v23 + 40)
			v31, v32 = v19, v24
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v33 = (v31 + 4)
			v34 = mread("u32", v31)
			v35 = mread("u8", v8)
			v36 = bit32.band(v35, 12)
			v37 = (v36 == 0)
			if v37 then
				v92 = v32
				_dispatchPc = 18
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v38 = mread("u32", v9)
			v39 = bit32.band((v38 + 4294967295), 4294967295)
			mwrite("u32", v9, v39)
			v40 = (v39 == 0)
			if v40 then
				_dispatchPc = 7
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v41 = bit32.band(v35, 4)
			v42 = (v41 == 0)
			if v42 then
				v92 = v32
				_dispatchPc = 18
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v47 = mread("ptr", v5)
			mwrite("ptr", v5, v33)
			v48 = v35
			v50, v51 = v48, v47
			_dispatchPc = 9
		elseif _dispatchPc == 7 then
			v43 = mread("ptr", v5)
			mwrite("ptr", v5, v33)
			v44 = v35
			v45 = bit32.band(v44, 8)
			v46 = (v45 == 0)
			if v46 then
				v50, v51 = v44, v43
				_dispatchPc = 9
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v49 = mread("u32", v10)
			mwrite("u32", v9, v49)
			luaD_callhook(a0, 3, 4294967295)
			v50, v51 = v44, v43
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v52 = bit32.band(v50, 4)
			v53 = (v52 == 0)
			if v53 then
				_dispatchPc = 15
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v54 = mread("ptr", v6)
			v55 = (v54 + 8)
			v56 = mread("ptr", v55)
			v57 = mread("ptr", v56)
			v58 = (v57 + 32)
			v59 = mread("ptr", v58)
			v60 = (v59 + 24)
			v61 = mread("ptr", v60)
			v62lo, v62hi = v33, 0
			v63lo, v63hi = v61, 0
			v64lo, v64hi = bit32.band(v62lo - v63lo, 0xFFFFFFFF), bit32.band(v62hi - v63hi - (v62lo < v63lo and 1 or 0), 0xFFFFFFFF)
			v65lo, v65hi = _i64_lshr(v64lo, v64hi, 2)
			v66 = bit32.band(v65lo, 4294967295)
			v67 = bit32.band((v66 + 4294967295), 4294967295)
			v68 = (v59 + 40)
			v69 = mread("ptr", v68)
			v70 = (v69 == 0)
			if v70 then
				_dispatchPc = 13
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v74lo, v74hi = v67, bit32.arshift(v67, 31)
			v75 = (v69 + (bit32.bxor(v74lo, 2147483648) - 2147483648) * 4)
			v76 = mread("u32", v75)
			v77 = (v67 ~= 0)
			v78 = (v33 > v51)
			v79 = (if v77 then v78 else false)
			if v79 then
				_dispatchPc = 12
			else
				v88 = v76
				_dispatchPc = 14
			end
		elseif _dispatchPc == 12 then
			v80lo, v80hi = v51, 0
			v81lo, v81hi = bit32.band(v80lo - v63lo, 0xFFFFFFFF), bit32.band(v80hi - v63hi - (v80lo < v63lo and 1 or 0), 0xFFFFFFFF)
			v82lo, v82hi = _i64_shl(v81lo, v81hi, 30)
			v83lo, v83hi = bit32.band(v82lo + 0, 0xFFFFFFFF), bit32.band(v82hi + 4294967295 + (v82lo + 0 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v84lo, v84hi = _i64_ashr(v83lo, v83hi, 32)
			v85 = (v69 + (bit32.bxor(v84lo, 2147483648) - 2147483648) * 4)
			v86 = mread("u32", v85)
			v87 = (v76 == v86)
			if v87 then
				_dispatchPc = 15
			else
				v88 = v76
				_dispatchPc = 14
			end
		elseif _dispatchPc == 13 then
			v71 = (v67 ~= 0)
			v72 = (v33 > v51)
			v73 = (if v71 then v72 else false)
			if v73 then
				_dispatchPc = 15
			else
				v88 = 0
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			luaD_callhook(a0, 2, v88)
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v89 = mread("u8", v11)
			v90 = (v89 == 1)
			if v90 then
				_dispatchPc = 17
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v91 = mread("ptr", v7)
			v92 = v91
			_dispatchPc = 18
		elseif _dispatchPc == 17 then
			mwrite("ptr", v5, v31)
			_dispatchPc = 99
		elseif _dispatchPc == 18 then
			v93 = bit32.rshift(v34, 6)
			v94 = bit32.band(v93, 255)
			v95lo, v95hi = v94, 0
			v96 = (v92 + (bit32.bxor(v95lo, 2147483648) - 2147483648) * 16)
			v97 = bit32.band(v34, 63)
			if v97 == 0 then
				_dispatchPc = 196
			elseif v97 == 1 then
				_dispatchPc = 195
			elseif v97 == 2 then
				_dispatchPc = 194
			elseif v97 == 3 then
				_dispatchPc = 192
			elseif v97 == 4 then
				_dispatchPc = 191
			elseif v97 == 5 then
				_dispatchPc = 190
			elseif v97 == 6 then
				_dispatchPc = 189
			elseif v97 == 7 then
				_dispatchPc = 188
			elseif v97 == 8 then
				_dispatchPc = 184
			elseif v97 == 9 then
				_dispatchPc = 183
			elseif v97 == 10 then
				_dispatchPc = 180
			elseif v97 == 11 then
				_dispatchPc = 179
			elseif v97 == 12 then
				_dispatchPc = 175
			elseif v97 == 13 then
				_dispatchPc = 171
			elseif v97 == 14 then
				_dispatchPc = 167
			elseif v97 == 15 then
				_dispatchPc = 163
			elseif v97 == 16 then
				_dispatchPc = 159
			elseif v97 == 17 then
				_dispatchPc = 155
			elseif v97 == 18 then
				_dispatchPc = 152
			elseif v97 == 19 then
				_dispatchPc = 148
			elseif v97 == 20 then
				_dispatchPc = 142
			elseif v97 == 21 then
				_dispatchPc = 139
			elseif v97 == 22 then
				_dispatchPc = 138
			elseif v97 == 23 then
				_dispatchPc = 133
			elseif v97 == 24 then
				_dispatchPc = 130
			elseif v97 == 25 then
				_dispatchPc = 112
			elseif v97 == 26 then
				_dispatchPc = 106
			elseif v97 == 27 then
				_dispatchPc = 100
			elseif v97 == 28 then
				_dispatchPc = 91
			elseif v97 == 29 then
				_dispatchPc = 82
			elseif v97 == 30 then
				_dispatchPc = 75
			elseif v97 == 31 then
				_dispatchPc = 71
			elseif v97 == 32 then
				_dispatchPc = 55
			elseif v97 == 33 then
				_dispatchPc = 52
			elseif v97 == 34 then
				_dispatchPc = 38
			elseif v97 == 35 then
				_dispatchPc = 37
			elseif v97 == 36 then
				_dispatchPc = 28
			elseif v97 == 37 then
				_dispatchPc = 19
			else
				__v[1796], __v[1798] = v33, v92
				_dispatchPc = 197
			end
		elseif _dispatchPc == 19 then
			__v[1728] = bit32.rshift(v34, 23)
			__v[1730] = bit32.band((__v[1728] + 4294967295), 4294967295)
			__v[1732] = mread("ptr", v6)
			__v[1734] = mread("ptr", __v[1732])
			__v[1736] = (__v[1732] + 8)
			__v[1738] = mread("ptr", __v[1736])
			__v[1740], __v[1741] = __v[1734], 0
			__v[1742], __v[1743] = __v[1738], 0
			__v[1744], __v[1745] = bit32.band(__v[1740] - __v[1742], 0xFFFFFFFF), bit32.band(__v[1741] - __v[1743] - (__v[1740] < __v[1742] and 1 or 0), 0xFFFFFFFF)
			__v[1746], __v[1747] = _i64_lshr(__v[1744], __v[1745], 4)
			__v[1748] = bit32.band(__v[1746], 4294967295)
			__v[1750] = mread("ptr", v25)
			__v[1752] = (__v[1750] + 113)
			__v[1754] = mread("u8", __v[1752])
			__v[1756] = __v[1754]
			__v[1758] = bit32.bxor(__v[1756], 4294967295)
			__v[1760] = bit32.band((__v[1748] + __v[1758]), 4294967295)
			__v[1762] = (__v[1728] == 0)
			if __v[1762] then
				_dispatchPc = 20
			else
				__v[1788], __v[1790], __v[1792] = __v[1730], v96, v92
				_dispatchPc = 23
			end
		elseif _dispatchPc == 20 then
			mwrite("ptr", v5, v33)
			__v[1764] = mread("ptr", v12)
			__v[1766] = mread("ptr", v13)
			__v[1768], __v[1769] = __v[1764], 0
			__v[1770], __v[1771] = __v[1766], 0
			__v[1772], __v[1773] = bit32.band(__v[1768] - __v[1770], 0xFFFFFFFF), bit32.band(__v[1769] - __v[1771] - (__v[1768] < __v[1770] and 1 or 0), 0xFFFFFFFF)
			__v[1774] = bit32.band(bit32.lshift(__v[1760], 4), 4294967295)
			__v[1776], __v[1777] = __v[1774], bit32.arshift(__v[1774], 31)
			__v[1778] = (bit32.bxor(__v[1773], 0x80000000) > bit32.bxor(__v[1777], 0x80000000) or (bit32.bxor(__v[1773], 0x80000000) == bit32.bxor(__v[1777], 0x80000000) and __v[1772] > __v[1776]))
			if __v[1778] then
				_dispatchPc = 22
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			luaD_growstack(a0, __v[1760])
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			__v[1780] = mread("ptr", v7)
			__v[1782] = (__v[1780] + (bit32.bxor(v95lo, 2147483648) - 2147483648) * 16)
			__v[1784], __v[1785] = __v[1760], bit32.arshift(__v[1760], 31)
			__v[1786] = (__v[1782] + (bit32.bxor(__v[1784], 2147483648) - 2147483648) * 16)
			mwrite("ptr", v13, __v[1786])
			__v[1788], __v[1790], __v[1792] = __v[1760], __v[1782], __v[1780]
			_dispatchPc = 23
		elseif _dispatchPc == 23 then
			__v[1794] = ((bit32.bxor(__v[1788], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[1794] then
				_dispatchPc = 24
			else
				__v[1796], __v[1798] = v33, __v[1792]
				_dispatchPc = 197
			end
		elseif _dispatchPc == 24 then
			__v[1800], __v[1801] = __v[1760], bit32.arshift(__v[1760], 31)
			__v[1802], __v[1803] = bit32.band(0 - __v[1800], 0xFFFFFFFF), bit32.band(0 - __v[1801] - (0 < __v[1800] and 1 or 0), 0xFFFFFFFF)
			__v[1804], __v[1805] = __v[1788], 0
			__v[1806], __v[1807] = 0, 0
			_dispatchPc = 25
		elseif _dispatchPc == 25 then
			__v[1808] = (bit32.bxor(__v[1807], 0x80000000) < bit32.bxor(__v[1801], 0x80000000) or (bit32.bxor(__v[1807], 0x80000000) == bit32.bxor(__v[1801], 0x80000000) and __v[1806] < __v[1800]))
			if __v[1808] then
				_dispatchPc = 26
			else
				__v[1824] = 0
				_dispatchPc = 27
			end
		elseif _dispatchPc == 26 then
			__v[1810] = mread("ptr", __v[1732])
			__v[1812] = (__v[1810] + (bit32.bxor(__v[1802], 2147483648) - 2147483648) * 16)
			__v[1814] = (__v[1812] + (bit32.bxor(__v[1806], 2147483648) - 2147483648) * 16)
			__v[1816] = (__v[1790] + (bit32.bxor(__v[1806], 2147483648) - 2147483648) * 16)
			__v[1818], __v[1819] = mread("u32", __v[1814]), mread("u32", (__v[1814] + 4))
			mwrite("u32", __v[1816], __v[1818])
			mwrite("u32", (__v[1816] + 4), __v[1819])
			__v[1820] = (__v[1814] + 8)
			__v[1822] = mread("u32", __v[1820])
			__v[1824] = __v[1822]
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			__v[1826] = (__v[1790] + (bit32.bxor(__v[1806], 2147483648) - 2147483648) * 16)
			__v[1828] = (__v[1826] + 8)
			mwrite("u32", __v[1828], __v[1824])
			__v[1830], __v[1831] = bit32.band(__v[1806] + 1, 0xFFFFFFFF), bit32.band(__v[1807] + 0 + (__v[1806] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1832] = (__v[1830] == __v[1804] and __v[1831] == __v[1805])
			if __v[1832] then
				__v[1796], __v[1798] = v33, __v[1792]
				_dispatchPc = 197
			else
				__v[1806], __v[1807] = __v[1830], __v[1831]
				_dispatchPc = 25
			end
		elseif _dispatchPc == 28 then
			__v[1646] = mread("ptr", v25)
			__v[1648] = (__v[1646] + 32)
			__v[1650] = mread("ptr", __v[1648])
			__v[1652] = bit32.rshift(v34, 14)
			__v[1654], __v[1655] = __v[1652], 0
			__v[1656] = (__v[1650] + (bit32.bxor(__v[1654], 2147483648) - 2147483648) * 8)
			__v[1658] = mread("ptr", __v[1656])
			__v[1660] = (__v[1658] + 112)
			__v[1662] = mread("u8", __v[1660])
			__v[1664] = __v[1662]
			__v[1666] = mread("ptr", v29)
			__v[1668] = luaF_newLclosure(a0, __v[1664], __v[1666])
			__v[1670] = (__v[1668] + 32)
			mwrite("ptr", __v[1670], __v[1658])
			__v[1672] = (__v[1662] == 0)
			if __v[1672] then
				__v[1710] = v33
				_dispatchPc = 34
			else
				_dispatchPc = 29
			end
		elseif _dispatchPc == 29 then
			__v[1674] = (__v[1668] + 40)
			__v[1676], __v[1677] = __v[1662], 0
			__v[1678], __v[1679], __v[1680] = 0, 0, v33
			_dispatchPc = 30
		elseif _dispatchPc == 30 then
			__v[1682] = mread("u32", __v[1680])
			__v[1684] = bit32.band(__v[1682], 63)
			__v[1686] = (__v[1684] == 4)
			__v[1688] = bit32.rshift(__v[1682], 23)
			__v[1690], __v[1691] = __v[1688], 0
			__v[1692] = (__v[1674] + (bit32.bxor(__v[1678], 2147483648) - 2147483648) * 8)
			if __v[1686] then
				_dispatchPc = 32
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 31 then
			__v[1698] = (v92 + (bit32.bxor(__v[1690], 2147483648) - 2147483648) * 16)
			__v[1700] = luaF_findupval(a0, __v[1698])
			__v[1702] = __v[1700]
			_dispatchPc = 33
		elseif _dispatchPc == 32 then
			__v[1694] = (v30 + (bit32.bxor(__v[1690], 2147483648) - 2147483648) * 8)
			__v[1696] = mread("ptr", __v[1694])
			__v[1702] = __v[1696]
			_dispatchPc = 33
		elseif _dispatchPc == 33 then
			mwrite("ptr", __v[1692], __v[1702])
			__v[1704], __v[1705] = bit32.band(__v[1678] + 1, 0xFFFFFFFF), bit32.band(__v[1679] + 0 + (__v[1678] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1706] = (__v[1680] + 4)
			__v[1708] = (__v[1704] == __v[1676] and __v[1705] == __v[1677])
			if __v[1708] then
				__v[1710] = __v[1706]
				_dispatchPc = 34
			else
				__v[1678], __v[1679], __v[1680] = __v[1704], __v[1705], __v[1706]
				_dispatchPc = 30
			end
		elseif _dispatchPc == 34 then
			mwrite("ptr", v96, __v[1668])
			__v[1712] = (v96 + 8)
			mwrite("u32", __v[1712], 6)
			mwrite("ptr", v5, __v[1710])
			__v[1714] = mread("ptr", v14)
			__v[1716] = (__v[1714] + 120)
			__v[1718], __v[1719] = mread("u32", __v[1716]), mread("u32", (__v[1716] + 4))
			__v[1720] = (__v[1714] + 112)
			__v[1722], __v[1723] = mread("u32", __v[1720]), mread("u32", (__v[1720] + 4))
			__v[1724] = (__v[1719] < __v[1723] or (__v[1719] == __v[1723] and __v[1718] < __v[1722]))
			if __v[1724] then
				_dispatchPc = 36
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			luaC_step(a0)
			_dispatchPc = 36
		elseif _dispatchPc == 36 then
			__v[1726] = mread("ptr", v7)
			__v[1796], __v[1798] = __v[1710], __v[1726]
			_dispatchPc = 197
		elseif _dispatchPc == 37 then
			luaF_close(a0, v96)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 38 then
			__v[1540] = bit32.rshift(v34, 23)
			__v[1542] = bit32.rshift(v34, 14)
			__v[1544] = bit32.band(__v[1542], 511)
			__v[1546] = (__v[1540] == 0)
			if __v[1546] then
				_dispatchPc = 39
			else
				__v[1568] = __v[1540]
				_dispatchPc = 40
			end
		elseif _dispatchPc == 39 then
			__v[1548] = mread("ptr", v13)
			__v[1550], __v[1551] = __v[1548], 0
			__v[1552], __v[1553] = v96, 0
			__v[1554], __v[1555] = bit32.band(__v[1550] - __v[1552], 0xFFFFFFFF), bit32.band(__v[1551] - __v[1553] - (__v[1550] < __v[1552] and 1 or 0), 0xFFFFFFFF)
			__v[1556], __v[1557] = _i64_lshr(__v[1554], __v[1555], 4)
			__v[1558] = bit32.band(__v[1556], 4294967295)
			__v[1560] = bit32.band((__v[1558] + 4294967295), 4294967295)
			__v[1562] = mread("ptr", v6)
			__v[1564] = (__v[1562] + 16)
			__v[1566] = mread("ptr", __v[1564])
			mwrite("ptr", v13, __v[1566])
			__v[1568] = __v[1560]
			_dispatchPc = 40
		elseif _dispatchPc == 40 then
			__v[1570] = (__v[1544] == 0)
			if __v[1570] then
				_dispatchPc = 41
			else
				__v[1576], __v[1578] = __v[1544], v33
				_dispatchPc = 42
			end
		elseif _dispatchPc == 41 then
			__v[1572] = (v31 + 8)
			__v[1574] = mread("u32", v33)
			__v[1576], __v[1578] = __v[1574], __v[1572]
			_dispatchPc = 42
		elseif _dispatchPc == 42 then
			__v[1580] = (v96 + 8)
			__v[1582] = mread("u32", __v[1580])
			__v[1584] = (__v[1582] == 5)
			if __v[1584] then
				_dispatchPc = 43
			else
				__v[1796], __v[1798] = __v[1578], v92
				_dispatchPc = 197
			end
		elseif _dispatchPc == 43 then
			__v[1586] = mread("ptr", v96)
			__v[1588] = bit32.band(((__v[1576] * bit32.rshift(50, 16)) % 65536 * 65536 + __v[1576] * bit32.band(50, 65535)), 4294967295)
			__v[1590] = bit32.band((__v[1568] + 4294967246), 4294967295)
			__v[1592] = bit32.band((__v[1590] + __v[1588]), 4294967295)
			__v[1594] = (__v[1586] + 56)
			__v[1596] = mread("u32", __v[1594])
			__v[1598] = ((bit32.bxor(__v[1592], 2147483648) - 2147483648) > (bit32.bxor(__v[1596], 2147483648) - 2147483648))
			if __v[1598] then
				_dispatchPc = 44
			else
				_dispatchPc = 45
			end
		elseif _dispatchPc == 44 then
			luaH_resizearray(a0, __v[1586], __v[1592])
			_dispatchPc = 45
		elseif _dispatchPc == 45 then
			__v[1600] = ((bit32.bxor(__v[1568], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[1600] then
				_dispatchPc = 46
			else
				__v[1796], __v[1798] = __v[1578], v92
				_dispatchPc = 197
			end
		elseif _dispatchPc == 46 then
			__v[1602] = (__v[1586] + 9)
			__v[1604], __v[1605] = __v[1568], 0
			__v[1606], __v[1607], __v[1608] = __v[1604], __v[1605], __v[1592]
			_dispatchPc = 47
		elseif _dispatchPc == 47 then
			__v[1610] = (v96 + (bit32.bxor(__v[1606], 2147483648) - 2147483648) * 16)
			__v[1612] = bit32.band((__v[1608] + 4294967295), 4294967295)
			__v[1614] = luaH_setnum(a0, __v[1586], __v[1608])
			__v[1616], __v[1617] = mread("u32", __v[1610]), mread("u32", (__v[1610] + 4))
			mwrite("u32", __v[1614], __v[1616])
			mwrite("u32", (__v[1614] + 4), __v[1617])
			__v[1618] = (__v[1610] + 8)
			__v[1620] = mread("u32", __v[1618])
			__v[1622] = (__v[1614] + 8)
			mwrite("u32", __v[1622], __v[1620])
			__v[1624] = ((bit32.bxor(__v[1620], 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if __v[1624] then
				_dispatchPc = 48
			else
				_dispatchPc = 51
			end
		elseif _dispatchPc == 48 then
			__v[1626] = mread("ptr", __v[1610])
			__v[1628] = (__v[1626] + 9)
			__v[1630] = mread("u8", __v[1628])
			__v[1632] = bit32.band(__v[1630], 3)
			__v[1634] = (__v[1632] == 0)
			if __v[1634] then
				_dispatchPc = 51
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 49 then
			__v[1636] = mread("u8", __v[1602])
			__v[1638] = bit32.band(__v[1636], 4)
			__v[1640] = (__v[1638] == 0)
			if __v[1640] then
				_dispatchPc = 51
			else
				_dispatchPc = 50
			end
		elseif _dispatchPc == 50 then
			luaC_barrierback(a0, __v[1586])
			_dispatchPc = 51
		elseif _dispatchPc == 51 then
			__v[1642], __v[1643] = bit32.band(__v[1606] + 4294967295, 0xFFFFFFFF), bit32.band(__v[1607] + 4294967295 + (__v[1606] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1644] = (bit32.bxor(__v[1607], 0x80000000) > bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[1607], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[1606] > 1))
			if __v[1644] then
				__v[1606], __v[1607], __v[1608] = __v[1642], __v[1643], __v[1612]
				_dispatchPc = 47
			else
				__v[1796], __v[1798] = __v[1578], v92
				_dispatchPc = 197
			end
		elseif _dispatchPc == 52 then
			__v[1462] = (v96 + 48)
			__v[1464] = (v96 + 32)
			__v[1466] = (v96 + 80)
			__v[1468], __v[1469] = mread("u32", __v[1464]), mread("u32", (__v[1464] + 4))
			mwrite("u32", __v[1466], __v[1468])
			mwrite("u32", (__v[1466] + 4), __v[1469])
			__v[1470] = (v96 + 40)
			__v[1472] = mread("u32", __v[1470])
			__v[1474] = (v96 + 88)
			mwrite("u32", __v[1474], __v[1472])
			__v[1476] = (v96 + 16)
			__v[1478] = (v96 + 64)
			__v[1480], __v[1481] = mread("u32", __v[1476]), mread("u32", (__v[1476] + 4))
			mwrite("u32", __v[1478], __v[1480])
			mwrite("u32", (__v[1478] + 4), __v[1481])
			__v[1482] = (v96 + 24)
			__v[1484] = mread("u32", __v[1482])
			__v[1486] = (v96 + 72)
			mwrite("u32", __v[1486], __v[1484])
			__v[1488], __v[1489] = mread("u32", v96), mread("u32", (v96 + 4))
			mwrite("u32", __v[1462], __v[1488])
			mwrite("u32", (__v[1462] + 4), __v[1489])
			__v[1490] = (v96 + 8)
			__v[1492] = mread("u32", __v[1490])
			__v[1494] = (v96 + 56)
			mwrite("u32", __v[1494], __v[1492])
			__v[1496] = (v96 + 96)
			mwrite("ptr", v13, __v[1496])
			mwrite("ptr", v5, v33)
			__v[1498] = bit32.rshift(v34, 14)
			__v[1500] = bit32.band(__v[1498], 511)
			luaD_call(a0, __v[1462], __v[1500])
			__v[1502] = mread("ptr", v7)
			__v[1504] = mread("ptr", v6)
			__v[1506] = (__v[1504] + 16)
			__v[1508] = mread("ptr", __v[1506])
			mwrite("ptr", v13, __v[1508])
			__v[1510] = (__v[1502] + (bit32.bxor(v95lo, 2147483648) - 2147483648) * 16)
			__v[1512] = (__v[1510] + 56)
			__v[1514] = mread("u32", __v[1512])
			__v[1516] = (__v[1514] == 0)
			if __v[1516] then
				__v[1536] = v33
				_dispatchPc = 54
			else
				_dispatchPc = 53
			end
		elseif _dispatchPc == 53 then
			__v[1518] = (__v[1510] + 48)
			__v[1520] = (__v[1510] + 32)
			__v[1522], __v[1523] = mread("u32", __v[1518]), mread("u32", (__v[1518] + 4))
			mwrite("u32", __v[1520], __v[1522])
			mwrite("u32", (__v[1520] + 4), __v[1523])
			__v[1524] = (__v[1510] + 40)
			mwrite("u32", __v[1524], __v[1514])
			__v[1526] = mread("u32", v33)
			__v[1528] = bit32.rshift(__v[1526], 14)
			__v[1530], __v[1531] = __v[1528], 0
			__v[1532] = (v33 + (bit32.bxor(__v[1530], 2147483648) - 2147483648) * 4)
			__v[1534] = (__v[1532] - 524284)
			__v[1536] = __v[1534]
			_dispatchPc = 54
		elseif _dispatchPc == 54 then
			__v[1538] = (__v[1536] + 4)
			__v[1796], __v[1798] = __v[1538], __v[1502]
			_dispatchPc = 197
		elseif _dispatchPc == 55 then
			__v[1390] = (v96 + 16)
			__v[1392] = (v96 + 32)
			mwrite("ptr", v5, v33)
			__v[1394] = (v96 + 8)
			__v[1396] = mread("u32", __v[1394])
			__v[1398] = (__v[1396] == 3)
			if __v[1398] then
				_dispatchPc = 60
			else
				_dispatchPc = 56
			end
		elseif _dispatchPc == 56 then
			llvm_lifetime_start_p0(v2)
			__v[1400] = (__v[1396] == 4)
			if __v[1400] then
				_dispatchPc = 57
			else
				_dispatchPc = 59
			end
		elseif _dispatchPc == 57 then
			__v[1402] = mread("ptr", v96)
			__v[1404] = (__v[1402] + 24)
			__v[1406] = luaO_str2d(__v[1404], v2)
			__v[1408] = (__v[1406] == 0)
			if __v[1408] then
				_dispatchPc = 59
			else
				_dispatchPc = 58
			end
		elseif _dispatchPc == 58 then
			__v[1410] = mread("f64", v2)
			mwrite("f64", v96, __v[1410])
			mwrite("u32", __v[1394], 3)
			llvm_lifetime_end_p0(v2)
			_dispatchPc = 60
		elseif _dispatchPc == 59 then
			llvm_lifetime_end_p0(v2)
			luaG_runerror(a0, _str_6)
			_dispatchPc = 70
		elseif _dispatchPc == 60 then
			__v[1412] = (v96 + 24)
			__v[1414] = mread("u32", __v[1412])
			__v[1416] = (__v[1414] == 3)
			if __v[1416] then
				_dispatchPc = 65
			else
				_dispatchPc = 61
			end
		elseif _dispatchPc == 61 then
			llvm_lifetime_start_p0(v1)
			__v[1418] = (__v[1414] == 4)
			if __v[1418] then
				_dispatchPc = 62
			else
				_dispatchPc = 64
			end
		elseif _dispatchPc == 62 then
			__v[1420] = mread("ptr", __v[1390])
			__v[1422] = (__v[1420] + 24)
			__v[1424] = luaO_str2d(__v[1422], v1)
			__v[1426] = (__v[1424] == 0)
			if __v[1426] then
				_dispatchPc = 64
			else
				_dispatchPc = 63
			end
		elseif _dispatchPc == 63 then
			__v[1428] = mread("f64", v1)
			mwrite("f64", __v[1390], __v[1428])
			mwrite("u32", __v[1412], 3)
			llvm_lifetime_end_p0(v1)
			_dispatchPc = 65
		elseif _dispatchPc == 64 then
			llvm_lifetime_end_p0(v1)
			luaG_runerror(a0, _str_7)
			_dispatchPc = 70
		elseif _dispatchPc == 65 then
			__v[1430] = (v96 + 40)
			__v[1432] = mread("u32", __v[1430])
			__v[1434] = (__v[1432] == 3)
			if __v[1434] then
				_dispatchPc = 70
			else
				_dispatchPc = 66
			end
		elseif _dispatchPc == 66 then
			llvm_lifetime_start_p0(v0)
			__v[1436] = (__v[1432] == 4)
			if __v[1436] then
				_dispatchPc = 67
			else
				_dispatchPc = 69
			end
		elseif _dispatchPc == 67 then
			__v[1438] = mread("ptr", __v[1392])
			__v[1440] = (__v[1438] + 24)
			__v[1442] = luaO_str2d(__v[1440], v0)
			__v[1444] = (__v[1442] == 0)
			if __v[1444] then
				_dispatchPc = 69
			else
				_dispatchPc = 68
			end
		elseif _dispatchPc == 68 then
			__v[1446] = mread("f64", v0)
			mwrite("f64", __v[1392], __v[1446])
			mwrite("u32", __v[1430], 3)
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 70
		elseif _dispatchPc == 69 then
			llvm_lifetime_end_p0(v0)
			luaG_runerror(a0, _str_8)
			--   unreachable
		elseif _dispatchPc == 70 then
			__v[1448] = mread("f64", v96)
			__v[1450] = mread("f64", __v[1392])
			__v[1452] = (__v[1448] - __v[1450])
			mwrite("f64", v96, __v[1452])
			mwrite("u32", __v[1394], 3)
			__v[1454] = bit32.rshift(v34, 14)
			__v[1456], __v[1457] = __v[1454], 0
			__v[1458] = (v33 + (bit32.bxor(__v[1456], 2147483648) - 2147483648) * 4)
			__v[1460] = (__v[1458] - 524284)
			__v[1796], __v[1798] = __v[1460], v92
			_dispatchPc = 197
		elseif _dispatchPc == 71 then
			__v[1358] = (v96 + 32)
			__v[1360] = mread("f64", __v[1358])
			__v[1362] = mread("f64", v96)
			__v[1364] = (__v[1360] + __v[1362])
			__v[1366] = (v96 + 16)
			__v[1368] = mread("f64", __v[1366])
			__v[1370] = (__v[1360] > 0.0)
			if __v[1370] then
				_dispatchPc = 73
			else
				_dispatchPc = 72
			end
		elseif _dispatchPc == 72 then
			__v[1374] = (not (__v[1368] <= __v[1364]))
			if __v[1374] then
				__v[1796], __v[1798] = v33, v92
				_dispatchPc = 197
			else
				_dispatchPc = 74
			end
		elseif _dispatchPc == 73 then
			__v[1372] = (not (__v[1364] <= __v[1368]))
			if __v[1372] then
				__v[1796], __v[1798] = v33, v92
				_dispatchPc = 197
			else
				_dispatchPc = 74
			end
		elseif _dispatchPc == 74 then
			__v[1376] = bit32.rshift(v34, 14)
			__v[1378], __v[1379] = __v[1376], 0
			__v[1380] = (v33 + (bit32.bxor(__v[1378], 2147483648) - 2147483648) * 4)
			__v[1382] = (__v[1380] - 524284)
			mwrite("f64", v96, __v[1364])
			__v[1384] = (v96 + 8)
			mwrite("u32", __v[1384], 3)
			__v[1386] = (v96 + 48)
			mwrite("f64", __v[1386], __v[1364])
			__v[1388] = (v96 + 56)
			mwrite("u32", __v[1388], 3)
			__v[1796], __v[1798] = __v[1382], v92
			_dispatchPc = 197
		elseif _dispatchPc == 75 then
			__v[1330] = bit32.rshift(v34, 23)
			__v[1332] = (__v[1330] == 0)
			if __v[1332] then
				_dispatchPc = 77
			else
				_dispatchPc = 76
			end
		elseif _dispatchPc == 76 then
			__v[1334], __v[1335] = __v[1330], 0
			__v[1336] = (v96 + (bit32.bxor(__v[1334], 2147483648) - 2147483648) * 16)
			__v[1338] = (__v[1336] - 16)
			mwrite("ptr", v13, __v[1338])
			_dispatchPc = 77
		elseif _dispatchPc == 77 then
			__v[1340] = mread("ptr", v15)
			__v[1342] = (__v[1340] == 0)
			if __v[1342] then
				_dispatchPc = 79
			else
				_dispatchPc = 78
			end
		elseif _dispatchPc == 78 then
			luaF_close(a0, v92)
			_dispatchPc = 79
		elseif _dispatchPc == 79 then
			mwrite("ptr", v5, v33)
			__v[1344] = luaD_poscall(a0, v96)
			__v[1346] = bit32.band((v18 + 4294967295), 4294967295)
			__v[1348] = (__v[1346] == 0)
			if __v[1348] then
				_dispatchPc = 99
			else
				_dispatchPc = 80
			end
		elseif _dispatchPc == 80 then
			__v[1350] = (__v[1344] == 0)
			if __v[1350] then
				__v[1228] = __v[1346]
				_dispatchPc = 98
			else
				_dispatchPc = 81
			end
		elseif _dispatchPc == 81 then
			__v[1352] = mread("ptr", v6)
			__v[1354] = (__v[1352] + 16)
			__v[1356] = mread("ptr", __v[1354])
			mwrite("ptr", v13, __v[1356])
			__v[1228] = __v[1346]
			_dispatchPc = 98
		elseif _dispatchPc == 82 then
			__v[1240] = bit32.rshift(v34, 23)
			__v[1242] = (__v[1240] == 0)
			if __v[1242] then
				_dispatchPc = 84
			else
				_dispatchPc = 83
			end
		elseif _dispatchPc == 83 then
			__v[1244], __v[1245] = __v[1240], 0
			__v[1246] = (v96 + (bit32.bxor(__v[1244], 2147483648) - 2147483648) * 16)
			mwrite("ptr", v13, __v[1246])
			_dispatchPc = 84
		elseif _dispatchPc == 84 then
			mwrite("ptr", v5, v33)
			__v[1248] = luaD_precall(a0, v96, 4294967295)
			if __v[1248] == 0 then
				_dispatchPc = 86
			elseif __v[1248] == 1 then
				_dispatchPc = 85
			else
				_dispatchPc = 99
			end
		elseif _dispatchPc == 85 then
			__v[1328] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[1328]
			_dispatchPc = 197
		elseif _dispatchPc == 86 then
			__v[1250] = mread("ptr", v6)
			__v[1252] = (__v[1250] - 40)
			__v[1254] = (__v[1250] - 32)
			__v[1256] = mread("ptr", __v[1254])
			__v[1258] = (__v[1250] + 8)
			__v[1260] = mread("ptr", __v[1258])
			__v[1262] = mread("ptr", v15)
			__v[1264] = (__v[1262] == 0)
			if __v[1264] then
				__v[1270] = __v[1256]
				_dispatchPc = 88
			else
				_dispatchPc = 87
			end
		elseif _dispatchPc == 87 then
			__v[1266] = mread("ptr", __v[1252])
			luaF_close(a0, __v[1266])
			__v[1268] = mread("ptr", __v[1254])
			__v[1270] = __v[1268]
			_dispatchPc = 88
		elseif _dispatchPc == 88 then
			__v[1272] = mread("ptr", __v[1250])
			__v[1274], __v[1275] = __v[1272], 0
			__v[1276], __v[1277] = __v[1260], 0
			__v[1278], __v[1279] = bit32.band(__v[1274] - __v[1276], 0xFFFFFFFF), bit32.band(__v[1275] - __v[1277] - (__v[1274] < __v[1276] and 1 or 0), 0xFFFFFFFF)
			__v[1280] = (__v[1270] + (bit32.bxor(__v[1278], 2147483648) - 2147483648))
			mwrite("ptr", __v[1252], __v[1280])
			mwrite("ptr", v7, __v[1280])
			__v[1282] = mread("ptr", v13)
			__v[1284] = (__v[1260] < __v[1282])
			if __v[1284] then
				__v[1286], __v[1287] = 0, 0
				_dispatchPc = 89
			else
				__v[1308], __v[1309] = 0, 0
				_dispatchPc = 90
			end
		elseif _dispatchPc == 89 then
			__v[1288] = (__v[1260] + (bit32.bxor(__v[1286], 2147483648) - 2147483648) * 16)
			__v[1290] = (__v[1256] + (bit32.bxor(__v[1286], 2147483648) - 2147483648) * 16)
			__v[1292], __v[1293] = mread("u32", __v[1288]), mread("u32", (__v[1288] + 4))
			mwrite("u32", __v[1290], __v[1292])
			mwrite("u32", (__v[1290] + 4), __v[1293])
			__v[1294] = (__v[1288] + 8)
			__v[1296] = mread("u32", __v[1294])
			__v[1298] = (__v[1290] + 8)
			mwrite("u32", __v[1298], __v[1296])
			__v[1300], __v[1301] = bit32.band(__v[1286] + 1, 0xFFFFFFFF), bit32.band(__v[1287] + 0 + (__v[1286] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1302] = (__v[1260] + (bit32.bxor(__v[1300], 2147483648) - 2147483648) * 16)
			__v[1304] = mread("ptr", v13)
			__v[1306] = (__v[1302] < __v[1304])
			if __v[1306] then
				__v[1286], __v[1287] = __v[1300], __v[1301]
				_dispatchPc = 89
			else
				__v[1308], __v[1309] = __v[1300], __v[1301]
				_dispatchPc = 90
			end
		elseif _dispatchPc == 90 then
			__v[1310] = (__v[1256] + (bit32.bxor(__v[1308], 2147483648) - 2147483648) * 16)
			mwrite("ptr", v13, __v[1310])
			__v[1312] = (__v[1250] - 24)
			mwrite("ptr", __v[1312], __v[1310])
			__v[1314] = mread("ptr", v5)
			__v[1316] = (__v[1250] - 16)
			mwrite("ptr", __v[1316], __v[1314])
			__v[1318] = (__v[1250] - 4)
			__v[1320] = mread("u32", __v[1318])
			__v[1322] = bit32.band((__v[1320] + 1), 4294967295)
			mwrite("u32", __v[1318], __v[1322])
			__v[1324] = mread("ptr", v6)
			__v[1326] = (__v[1324] - 40)
			mwrite("ptr", v6, __v[1326])
			_dispatchPc = 2
		elseif _dispatchPc == 91 then
			__v[1210] = bit32.rshift(v34, 23)
			__v[1212] = bit32.rshift(v34, 14)
			__v[1214] = bit32.band(__v[1212], 511)
			__v[1216] = bit32.band((__v[1214] + 4294967295), 4294967295)
			__v[1218] = (__v[1210] == 0)
			if __v[1218] then
				_dispatchPc = 93
			else
				_dispatchPc = 92
			end
		elseif _dispatchPc == 92 then
			__v[1220], __v[1221] = __v[1210], 0
			__v[1222] = (v96 + (bit32.bxor(__v[1220], 2147483648) - 2147483648) * 16)
			mwrite("ptr", v13, __v[1222])
			_dispatchPc = 93
		elseif _dispatchPc == 93 then
			mwrite("ptr", v5, v33)
			__v[1224] = luaD_precall(a0, v96, __v[1216])
			if __v[1224] == 0 then
				_dispatchPc = 97
			elseif __v[1224] == 1 then
				_dispatchPc = 94
			else
				_dispatchPc = 99
			end
		elseif _dispatchPc == 94 then
			__v[1230] = (__v[1214] == 0)
			if __v[1230] then
				_dispatchPc = 96
			else
				_dispatchPc = 95
			end
		elseif _dispatchPc == 95 then
			__v[1232] = mread("ptr", v6)
			__v[1234] = (__v[1232] + 16)
			__v[1236] = mread("ptr", __v[1234])
			mwrite("ptr", v13, __v[1236])
			_dispatchPc = 96
		elseif _dispatchPc == 96 then
			__v[1238] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[1238]
			_dispatchPc = 197
		elseif _dispatchPc == 97 then
			__v[1226] = bit32.band((v18 + 1), 4294967295)
			__v[1228] = __v[1226]
			_dispatchPc = 98
		elseif _dispatchPc == 98 then
			v18 = __v[1228]
			_dispatchPc = 1
		elseif _dispatchPc == 99 then
			return
		elseif _dispatchPc == 100 then
			__v[1168] = bit32.rshift(v34, 23)
			__v[1170], __v[1171] = __v[1168], 0
			__v[1172] = (v92 + (bit32.bxor(__v[1170], 2147483648) - 2147483648) * 16)
			__v[1174] = (__v[1172] + 8)
			__v[1176] = mread("u32", __v[1174])
			if __v[1176] == 0 then
				__v[1184] = 1
				_dispatchPc = 103
			elseif __v[1176] == 1 then
				_dispatchPc = 101
			else
				_dispatchPc = 102
			end
		elseif _dispatchPc == 101 then
			__v[1178] = mread("u32", __v[1172])
			__v[1180] = (__v[1178] == 0)
			__v[1182] = (__v[1180] and 1 or 0)
			__v[1184] = __v[1182]
			_dispatchPc = 103
		elseif _dispatchPc == 102 then
			__v[1184] = 0
			_dispatchPc = 103
		elseif _dispatchPc == 103 then
			__v[1186] = bit32.rshift(v34, 14)
			__v[1188] = bit32.band(__v[1186], 511)
			__v[1190] = (__v[1184] == __v[1188])
			if __v[1190] then
				__v[1206] = v33
				_dispatchPc = 105
			else
				_dispatchPc = 104
			end
		elseif _dispatchPc == 104 then
			__v[1192], __v[1193] = mread("u32", __v[1172]), mread("u32", (__v[1172] + 4))
			mwrite("u32", v96, __v[1192])
			mwrite("u32", (v96 + 4), __v[1193])
			__v[1194] = (v96 + 8)
			mwrite("u32", __v[1194], __v[1176])
			__v[1196] = mread("u32", v33)
			__v[1198] = bit32.rshift(__v[1196], 14)
			__v[1200], __v[1201] = __v[1198], 0
			__v[1202] = (v33 + (bit32.bxor(__v[1200], 2147483648) - 2147483648) * 4)
			__v[1204] = (__v[1202] - 524284)
			__v[1206] = __v[1204]
			_dispatchPc = 105
		elseif _dispatchPc == 105 then
			__v[1208] = (__v[1206] + 4)
			__v[1796], __v[1798] = __v[1208], v92
			_dispatchPc = 197
		elseif _dispatchPc == 106 then
			__v[1136] = (v96 + 8)
			__v[1138] = mread("u32", __v[1136])
			if __v[1138] == 0 then
				__v[1146] = 1
				_dispatchPc = 109
			elseif __v[1138] == 1 then
				_dispatchPc = 107
			else
				_dispatchPc = 108
			end
		elseif _dispatchPc == 107 then
			__v[1140] = mread("u32", v96)
			__v[1142] = (__v[1140] == 0)
			__v[1144] = (__v[1142] and 1 or 0)
			__v[1146] = __v[1144]
			_dispatchPc = 109
		elseif _dispatchPc == 108 then
			__v[1146] = 0
			_dispatchPc = 109
		elseif _dispatchPc == 109 then
			__v[1148] = bit32.rshift(v34, 14)
			__v[1150] = bit32.band(__v[1148], 511)
			__v[1152] = (__v[1146] == __v[1150])
			if __v[1152] then
				__v[1164] = v33
				_dispatchPc = 111
			else
				_dispatchPc = 110
			end
		elseif _dispatchPc == 110 then
			__v[1154] = mread("u32", v33)
			__v[1156] = bit32.rshift(__v[1154], 14)
			__v[1158], __v[1159] = __v[1156], 0
			__v[1160] = (v33 + (bit32.bxor(__v[1158], 2147483648) - 2147483648) * 4)
			__v[1162] = (__v[1160] - 524284)
			__v[1164] = __v[1162]
			_dispatchPc = 111
		elseif _dispatchPc == 111 then
			__v[1166] = (__v[1164] + 4)
			__v[1796], __v[1798] = __v[1166], v92
			_dispatchPc = 197
		elseif _dispatchPc == 112 then
			mwrite("ptr", v5, v33)
			__v[994] = bit32.rshift(v34, 23)
			__v[996] = bit32.band(__v[994], 255)
			__v[998], __v[999] = __v[996], 0
			__v[1000] = (v28 + (bit32.bxor(__v[998], 2147483648) - 2147483648) * 16)
			__v[1002], __v[1003] = __v[994], 0
			__v[1004] = (v92 + (bit32.bxor(__v[1002], 2147483648) - 2147483648) * 16)
			__v[1006] = ((bit32.bxor(v34, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			__v[1008] = (if __v[1006] then __v[1000] else __v[1004])
			__v[1010] = bit32.rshift(v34, 14)
			__v[1012] = bit32.band(v34, 4194304)
			__v[1014] = (__v[1012] == 0)
			__v[1016] = bit32.band(__v[1010], 255)
			__v[1018], __v[1019] = __v[1016], 0
			__v[1020] = (if __v[1014] then v92 else v28)
			__v[1022] = (__v[1020] + (bit32.bxor(__v[1018], 2147483648) - 2147483648) * 16)
			__v[1024] = (__v[1008] + 8)
			__v[1026] = mread("u32", __v[1024])
			__v[1028] = (__v[1022] + 8)
			__v[1030] = mread("u32", __v[1028])
			__v[1032] = (__v[1026] == __v[1030])
			if __v[1032] then
				_dispatchPc = 114
			else
				_dispatchPc = 113
			end
		elseif _dispatchPc == 113 then
			__v[1034] = luaG_ordererror(a0, __v[1008], __v[1022])
			__v[1116] = __v[1034]
			_dispatchPc = 127
		elseif _dispatchPc == 114 then
			if __v[1026] == 3 then
				_dispatchPc = 122
			elseif __v[1026] == 4 then
				_dispatchPc = 115
			else
				_dispatchPc = 123
			end
		elseif _dispatchPc == 115 then
			__v[1044] = mread("ptr", __v[1008])
			__v[1046] = mread("ptr", __v[1022])
			__v[1048] = (__v[1044] + 24)
			__v[1050] = (__v[1046] + 24)
			__v[1052] = strcoll(__v[1048], __v[1050])
			__v[1054] = (__v[1052] == 0)
			if __v[1054] then
				_dispatchPc = 116
			else
				__v[1096] = __v[1052]
				_dispatchPc = 121
			end
		elseif _dispatchPc == 116 then
			__v[1056] = (__v[1046] + 16)
			__v[1058], __v[1059] = mread("u32", __v[1056]), mread("u32", (__v[1056] + 4))
			__v[1060] = (__v[1044] + 16)
			__v[1062], __v[1063] = mread("u32", __v[1060]), mread("u32", (__v[1060] + 4))
			__v[1064], __v[1065], __v[1066], __v[1068], __v[1069], __v[1070] = __v[1058], __v[1059], __v[1050], __v[1062], __v[1063], __v[1048]
			_dispatchPc = 117
		elseif _dispatchPc == 117 then
			__v[1072], __v[1073] = strlen(__v[1070])
			__v[1074] = (__v[1072] == __v[1064] and __v[1073] == __v[1065])
			if __v[1074] then
				_dispatchPc = 120
			else
				_dispatchPc = 118
			end
		elseif _dispatchPc == 118 then
			__v[1080] = (__v[1072] == __v[1068] and __v[1073] == __v[1069])
			if __v[1080] then
				__v[1096] = 4294967295
				_dispatchPc = 121
			else
				_dispatchPc = 119
			end
		elseif _dispatchPc == 119 then
			__v[1082], __v[1083] = bit32.band(__v[1072] + 1, 0xFFFFFFFF), bit32.band(__v[1073] + 0 + (__v[1072] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1084] = (__v[1070] + (bit32.bxor(__v[1082], 2147483648) - 2147483648))
			__v[1086], __v[1087] = bit32.band(__v[1068] - __v[1082], 0xFFFFFFFF), bit32.band(__v[1069] - __v[1083] - (__v[1068] < __v[1082] and 1 or 0), 0xFFFFFFFF)
			__v[1088] = (__v[1066] + (bit32.bxor(__v[1082], 2147483648) - 2147483648))
			__v[1090], __v[1091] = bit32.band(__v[1064] - __v[1082], 0xFFFFFFFF), bit32.band(__v[1065] - __v[1083] - (__v[1064] < __v[1082] and 1 or 0), 0xFFFFFFFF)
			__v[1092] = strcoll(__v[1084], __v[1088])
			__v[1094] = (__v[1092] == 0)
			if __v[1094] then
				__v[1064], __v[1065], __v[1066], __v[1068], __v[1069], __v[1070] = __v[1090], __v[1091], __v[1088], __v[1086], __v[1087], __v[1084]
				_dispatchPc = 117
			else
				__v[1096] = __v[1092]
				_dispatchPc = 121
			end
		elseif _dispatchPc == 120 then
			__v[1076] = (__v[1064] ~= __v[1068] or __v[1065] ~= __v[1069])
			__v[1078] = (__v[1076] and 1 or 0)
			__v[1096] = __v[1078]
			_dispatchPc = 121
		elseif _dispatchPc == 121 then
			__v[1098] = ((bit32.bxor(__v[1096], 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
			__v[1100] = (__v[1098] and 1 or 0)
			__v[1116] = __v[1100]
			_dispatchPc = 127
		elseif _dispatchPc == 122 then
			__v[1036] = mread("f64", __v[1008])
			__v[1038] = mread("f64", __v[1022])
			__v[1040] = (__v[1036] <= __v[1038])
			__v[1042] = (__v[1040] and 1 or 0)
			__v[1116] = __v[1042]
			_dispatchPc = 127
		elseif _dispatchPc == 123 then
			__v[1102] = call_orderTM(a0, __v[1008], __v[1022], 14)
			__v[1104] = (__v[1102] == 4294967295)
			if __v[1104] then
				_dispatchPc = 124
			else
				__v[1116] = __v[1102]
				_dispatchPc = 127
			end
		elseif _dispatchPc == 124 then
			__v[1106] = call_orderTM(a0, __v[1022], __v[1008], 13)
			__v[1108] = (__v[1106] == 4294967295)
			if __v[1108] then
				_dispatchPc = 126
			else
				_dispatchPc = 125
			end
		elseif _dispatchPc == 125 then
			__v[1110] = (__v[1106] == 0)
			__v[1112] = (__v[1110] and 1 or 0)
			__v[1116] = __v[1112]
			_dispatchPc = 127
		elseif _dispatchPc == 126 then
			__v[1114] = luaG_ordererror(a0, __v[1008], __v[1022])
			__v[1116] = __v[1114]
			_dispatchPc = 127
		elseif _dispatchPc == 127 then
			__v[1118] = (__v[1116] == v94)
			if __v[1118] then
				_dispatchPc = 128
			else
				__v[1130] = v33
				_dispatchPc = 129
			end
		elseif _dispatchPc == 128 then
			__v[1120] = mread("u32", v33)
			__v[1122] = bit32.rshift(__v[1120], 14)
			__v[1124], __v[1125] = __v[1122], 0
			__v[1126] = (v33 + (bit32.bxor(__v[1124], 2147483648) - 2147483648) * 4)
			__v[1128] = (__v[1126] - 524284)
			__v[1130] = __v[1128]
			_dispatchPc = 129
		elseif _dispatchPc == 129 then
			__v[1132] = mread("ptr", v7)
			__v[1134] = (__v[1130] + 4)
			__v[1796], __v[1798] = __v[1134], __v[1132]
			_dispatchPc = 197
		elseif _dispatchPc == 130 then
			mwrite("ptr", v5, v33)
			__v[944] = bit32.rshift(v34, 23)
			__v[946] = bit32.band(__v[944], 255)
			__v[948], __v[949] = __v[946], 0
			__v[950] = (v28 + (bit32.bxor(__v[948], 2147483648) - 2147483648) * 16)
			__v[952], __v[953] = __v[944], 0
			__v[954] = (v92 + (bit32.bxor(__v[952], 2147483648) - 2147483648) * 16)
			__v[956] = ((bit32.bxor(v34, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			__v[958] = (if __v[956] then __v[950] else __v[954])
			__v[960] = bit32.rshift(v34, 14)
			__v[962] = bit32.band(v34, 4194304)
			__v[964] = (__v[962] == 0)
			__v[966] = bit32.band(__v[960], 255)
			__v[968], __v[969] = __v[966], 0
			__v[970] = (if __v[964] then v92 else v28)
			__v[972] = (__v[970] + (bit32.bxor(__v[968], 2147483648) - 2147483648) * 16)
			__v[974] = luaV_lessthan(a0, __v[958], __v[972])
			__v[976] = (__v[974] == v94)
			if __v[976] then
				_dispatchPc = 131
			else
				__v[988] = v33
				_dispatchPc = 132
			end
		elseif _dispatchPc == 131 then
			__v[978] = mread("u32", v33)
			__v[980] = bit32.rshift(__v[978], 14)
			__v[982], __v[983] = __v[980], 0
			__v[984] = (v33 + (bit32.bxor(__v[982], 2147483648) - 2147483648) * 4)
			__v[986] = (__v[984] - 524284)
			__v[988] = __v[986]
			_dispatchPc = 132
		elseif _dispatchPc == 132 then
			__v[990] = mread("ptr", v7)
			__v[992] = (__v[988] + 4)
			__v[1796], __v[1798] = __v[992], __v[990]
			_dispatchPc = 197
		elseif _dispatchPc == 133 then
			__v[882] = bit32.rshift(v34, 23)
			__v[884] = bit32.band(__v[882], 255)
			__v[886], __v[887] = __v[884], 0
			__v[888] = (v28 + (bit32.bxor(__v[886], 2147483648) - 2147483648) * 16)
			__v[890], __v[891] = __v[882], 0
			__v[892] = (v92 + (bit32.bxor(__v[890], 2147483648) - 2147483648) * 16)
			__v[894] = ((bit32.bxor(v34, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			__v[896] = (if __v[894] then __v[888] else __v[892])
			__v[898] = bit32.rshift(v34, 14)
			__v[900] = bit32.band(v34, 4194304)
			__v[902] = (__v[900] == 0)
			__v[904] = bit32.band(__v[898], 255)
			__v[906], __v[907] = __v[904], 0
			__v[908] = (if __v[902] then v92 else v28)
			__v[910] = (__v[908] + (bit32.bxor(__v[906], 2147483648) - 2147483648) * 16)
			mwrite("ptr", v5, v33)
			__v[912] = (__v[896] + 8)
			__v[914] = mread("u32", __v[912])
			__v[916] = (__v[910] + 8)
			__v[918] = mread("u32", __v[916])
			__v[920] = (__v[914] == __v[918])
			if __v[920] then
				_dispatchPc = 134
			else
				__v[924] = 0
				_dispatchPc = 135
			end
		elseif _dispatchPc == 134 then
			__v[922] = luaV_equalval(a0, __v[896], __v[910])
			__v[924] = __v[922]
			_dispatchPc = 135
		elseif _dispatchPc == 135 then
			__v[926] = (__v[924] == v94)
			if __v[926] then
				_dispatchPc = 136
			else
				__v[938] = v33
				_dispatchPc = 137
			end
		elseif _dispatchPc == 136 then
			__v[928] = mread("u32", v33)
			__v[930] = bit32.rshift(__v[928], 14)
			__v[932], __v[933] = __v[930], 0
			__v[934] = (v33 + (bit32.bxor(__v[932], 2147483648) - 2147483648) * 4)
			__v[936] = (__v[934] - 524284)
			__v[938] = __v[936]
			_dispatchPc = 137
		elseif _dispatchPc == 137 then
			__v[940] = mread("ptr", v7)
			__v[942] = (__v[938] + 4)
			__v[1796], __v[1798] = __v[942], __v[940]
			_dispatchPc = 197
		elseif _dispatchPc == 138 then
			__v[874] = bit32.rshift(v34, 14)
			__v[876], __v[877] = __v[874], 0
			__v[878] = (v33 + (bit32.bxor(__v[876], 2147483648) - 2147483648) * 4)
			__v[880] = (__v[878] - 524284)
			__v[1796], __v[1798] = __v[880], v92
			_dispatchPc = 197
		elseif _dispatchPc == 139 then
			__v[836] = bit32.rshift(v34, 23)
			__v[838] = bit32.rshift(v34, 14)
			__v[840] = bit32.band(__v[838], 511)
			mwrite("ptr", v5, v33)
			__v[842] = bit32.band((__v[840] - __v[836]), 4294967295)
			__v[844] = bit32.band((__v[842] + 1), 4294967295)
			luaV_concat(a0, __v[844], __v[840])
			__v[846] = mread("ptr", v14)
			__v[848] = (__v[846] + 120)
			__v[850], __v[851] = mread("u32", __v[848]), mread("u32", (__v[848] + 4))
			__v[852] = (__v[846] + 112)
			__v[854], __v[855] = mread("u32", __v[852]), mread("u32", (__v[852] + 4))
			__v[856] = (__v[851] < __v[855] or (__v[851] == __v[855] and __v[850] < __v[854]))
			if __v[856] then
				_dispatchPc = 141
			else
				_dispatchPc = 140
			end
		elseif _dispatchPc == 140 then
			luaC_step(a0)
			_dispatchPc = 141
		elseif _dispatchPc == 141 then
			__v[858] = mread("ptr", v7)
			__v[860], __v[861] = __v[836], 0
			__v[862] = (__v[858] + (bit32.bxor(__v[860], 2147483648) - 2147483648) * 16)
			__v[864] = (__v[858] + (bit32.bxor(v95lo, 2147483648) - 2147483648) * 16)
			__v[866], __v[867] = mread("u32", __v[862]), mread("u32", (__v[862] + 4))
			mwrite("u32", __v[864], __v[866])
			mwrite("u32", (__v[864] + 4), __v[867])
			__v[868] = (__v[862] + 8)
			__v[870] = mread("u32", __v[868])
			__v[872] = (__v[864] + 8)
			mwrite("u32", __v[872], __v[870])
			__v[1796], __v[1798] = v33, __v[858]
			_dispatchPc = 197
		elseif _dispatchPc == 142 then
			__v[802] = bit32.rshift(v34, 23)
			__v[804], __v[805] = __v[802], 0
			__v[806] = (v92 + (bit32.bxor(__v[804], 2147483648) - 2147483648) * 16)
			__v[808] = (__v[806] + 8)
			__v[810] = mread("u32", __v[808])
			if __v[810] == 5 then
				_dispatchPc = 144
			elseif __v[810] == 4 then
				_dispatchPc = 143
			else
				_dispatchPc = 145
			end
		elseif _dispatchPc == 143 then
			__v[820] = mread("ptr", __v[806])
			__v[822] = (__v[820] + 16)
			__v[824], __v[825] = mread("u32", __v[822]), mread("u32", (__v[822] + 4))
			__v[826] = (__v[825] * 0x100000000 + __v[824])
			mwrite("f64", v96, __v[826])
			__v[828] = (v96 + 8)
			mwrite("u32", __v[828], 3)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 144 then
			__v[812] = mread("ptr", __v[806])
			__v[814] = luaH_getn(__v[812])
			__v[816] = (bit32.bxor(__v[814], 2147483648) - 2147483648)
			mwrite("f64", v96, __v[816])
			__v[818] = (v96 + 8)
			mwrite("u32", __v[818], 3)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 145 then
			mwrite("ptr", v5, v33)
			__v[830] = call_binTM(a0, __v[806], luaO_nilobject_, v96, 12)
			__v[832] = (__v[830] == 0)
			if __v[832] then
				_dispatchPc = 146
			else
				_dispatchPc = 147
			end
		elseif _dispatchPc == 146 then
			luaG_typeerror(a0, __v[806], _str_5)
			_dispatchPc = 147
		elseif _dispatchPc == 147 then
			__v[834] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[834]
			_dispatchPc = 197
		elseif _dispatchPc == 148 then
			__v[782] = bit32.rshift(v34, 23)
			__v[784], __v[785] = __v[782], 0
			__v[786] = (v92 + (bit32.bxor(__v[784], 2147483648) - 2147483648) * 16)
			__v[788] = (__v[786] + 8)
			__v[790] = mread("u32", __v[788])
			if __v[790] == 0 then
				__v[798] = 1
				_dispatchPc = 151
			elseif __v[790] == 1 then
				_dispatchPc = 149
			else
				_dispatchPc = 150
			end
		elseif _dispatchPc == 149 then
			__v[792] = mread("u32", __v[786])
			__v[794] = (__v[792] == 0)
			__v[796] = (__v[794] and 1 or 0)
			__v[798] = __v[796]
			_dispatchPc = 151
		elseif _dispatchPc == 150 then
			__v[798] = 0
			_dispatchPc = 151
		elseif _dispatchPc == 151 then
			mwrite("u32", v96, __v[798])
			__v[800] = (v96 + 8)
			mwrite("u32", __v[800], 1)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 152 then
			__v[762] = bit32.rshift(v34, 23)
			__v[764], __v[765] = __v[762], 0
			__v[766] = (v92 + (bit32.bxor(__v[764], 2147483648) - 2147483648) * 16)
			__v[768] = (__v[766] + 8)
			__v[770] = mread("u32", __v[768])
			__v[772] = (__v[770] == 3)
			if __v[772] then
				_dispatchPc = 154
			else
				_dispatchPc = 153
			end
		elseif _dispatchPc == 153 then
			mwrite("ptr", v5, v33)
			Arith(a0, v96, __v[766], __v[766], 11)
			__v[780] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[780]
			_dispatchPc = 197
		elseif _dispatchPc == 154 then
			__v[774] = mread("f64", __v[766])
			__v[776] = (-__v[774])
			mwrite("f64", v96, __v[776])
			__v[778] = (v96 + 8)
			mwrite("u32", __v[778], 3)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 155 then
			__v[710] = bit32.rshift(v34, 23)
			__v[712] = bit32.band(__v[710], 255)
			__v[714], __v[715] = __v[712], 0
			__v[716] = (v28 + (bit32.bxor(__v[714], 2147483648) - 2147483648) * 16)
			__v[718], __v[719] = __v[710], 0
			__v[720] = (v92 + (bit32.bxor(__v[718], 2147483648) - 2147483648) * 16)
			__v[722] = ((bit32.bxor(v34, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			__v[724] = (if __v[722] then __v[716] else __v[720])
			__v[726] = bit32.rshift(v34, 14)
			__v[728] = bit32.band(v34, 4194304)
			__v[730] = (__v[728] == 0)
			__v[732] = bit32.band(__v[726], 255)
			__v[734], __v[735] = __v[732], 0
			__v[736] = (if __v[730] then v92 else v28)
			__v[738] = (__v[736] + (bit32.bxor(__v[734], 2147483648) - 2147483648) * 16)
			__v[740] = (__v[724] + 8)
			__v[742] = mread("u32", __v[740])
			__v[744] = (__v[742] == 3)
			if __v[744] then
				_dispatchPc = 156
			else
				_dispatchPc = 157
			end
		elseif _dispatchPc == 156 then
			__v[746] = (__v[738] + 8)
			__v[748] = mread("u32", __v[746])
			__v[750] = (__v[748] == 3)
			if __v[750] then
				_dispatchPc = 158
			else
				_dispatchPc = 157
			end
		elseif _dispatchPc == 157 then
			mwrite("ptr", v5, v33)
			Arith(a0, v96, __v[724], __v[738], 10)
			__v[760] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[760]
			_dispatchPc = 197
		elseif _dispatchPc == 158 then
			__v[752] = mread("f64", __v[724])
			__v[754] = mread("f64", __v[738])
			__v[756] = pow(__v[752], __v[754])
			mwrite("f64", v96, __v[756])
			__v[758] = (v96 + 8)
			mwrite("u32", __v[758], 3)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 159 then
			__v[652] = bit32.rshift(v34, 23)
			__v[654] = bit32.band(__v[652], 255)
			__v[656], __v[657] = __v[654], 0
			__v[658] = (v28 + (bit32.bxor(__v[656], 2147483648) - 2147483648) * 16)
			__v[660], __v[661] = __v[652], 0
			__v[662] = (v92 + (bit32.bxor(__v[660], 2147483648) - 2147483648) * 16)
			__v[664] = ((bit32.bxor(v34, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			__v[666] = (if __v[664] then __v[658] else __v[662])
			__v[668] = bit32.rshift(v34, 14)
			__v[670] = bit32.band(v34, 4194304)
			__v[672] = (__v[670] == 0)
			__v[674] = bit32.band(__v[668], 255)
			__v[676], __v[677] = __v[674], 0
			__v[678] = (if __v[672] then v92 else v28)
			__v[680] = (__v[678] + (bit32.bxor(__v[676], 2147483648) - 2147483648) * 16)
			__v[682] = (__v[666] + 8)
			__v[684] = mread("u32", __v[682])
			__v[686] = (__v[684] == 3)
			if __v[686] then
				_dispatchPc = 160
			else
				_dispatchPc = 161
			end
		elseif _dispatchPc == 160 then
			__v[688] = (__v[680] + 8)
			__v[690] = mread("u32", __v[688])
			__v[692] = (__v[690] == 3)
			if __v[692] then
				_dispatchPc = 162
			else
				_dispatchPc = 161
			end
		elseif _dispatchPc == 161 then
			mwrite("ptr", v5, v33)
			Arith(a0, v96, __v[666], __v[680], 9)
			__v[708] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[708]
			_dispatchPc = 197
		elseif _dispatchPc == 162 then
			__v[694] = mread("f64", __v[666])
			__v[696] = mread("f64", __v[680])
			__v[698] = (__v[694] / __v[696])
			__v[700] = llvm_floor_f64(__v[698])
			__v[702] = (-__v[700])
			__v[704] = llvm_fmuladd_f64(__v[702], __v[696], __v[694])
			mwrite("f64", v96, __v[704])
			__v[706] = (v96 + 8)
			mwrite("u32", __v[706], 3)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 163 then
			__v[600] = bit32.rshift(v34, 23)
			__v[602] = bit32.band(__v[600], 255)
			__v[604], __v[605] = __v[602], 0
			__v[606] = (v28 + (bit32.bxor(__v[604], 2147483648) - 2147483648) * 16)
			__v[608], __v[609] = __v[600], 0
			__v[610] = (v92 + (bit32.bxor(__v[608], 2147483648) - 2147483648) * 16)
			__v[612] = ((bit32.bxor(v34, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			__v[614] = (if __v[612] then __v[606] else __v[610])
			__v[616] = bit32.rshift(v34, 14)
			__v[618] = bit32.band(v34, 4194304)
			__v[620] = (__v[618] == 0)
			__v[622] = bit32.band(__v[616], 255)
			__v[624], __v[625] = __v[622], 0
			__v[626] = (if __v[620] then v92 else v28)
			__v[628] = (__v[626] + (bit32.bxor(__v[624], 2147483648) - 2147483648) * 16)
			__v[630] = (__v[614] + 8)
			__v[632] = mread("u32", __v[630])
			__v[634] = (__v[632] == 3)
			if __v[634] then
				_dispatchPc = 164
			else
				_dispatchPc = 165
			end
		elseif _dispatchPc == 164 then
			__v[636] = (__v[628] + 8)
			__v[638] = mread("u32", __v[636])
			__v[640] = (__v[638] == 3)
			if __v[640] then
				_dispatchPc = 166
			else
				_dispatchPc = 165
			end
		elseif _dispatchPc == 165 then
			mwrite("ptr", v5, v33)
			Arith(a0, v96, __v[614], __v[628], 8)
			__v[650] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[650]
			_dispatchPc = 197
		elseif _dispatchPc == 166 then
			__v[642] = mread("f64", __v[614])
			__v[644] = mread("f64", __v[628])
			__v[646] = (__v[642] / __v[644])
			mwrite("f64", v96, __v[646])
			__v[648] = (v96 + 8)
			mwrite("u32", __v[648], 3)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 167 then
			__v[548] = bit32.rshift(v34, 23)
			__v[550] = bit32.band(__v[548], 255)
			__v[552], __v[553] = __v[550], 0
			__v[554] = (v28 + (bit32.bxor(__v[552], 2147483648) - 2147483648) * 16)
			__v[556], __v[557] = __v[548], 0
			__v[558] = (v92 + (bit32.bxor(__v[556], 2147483648) - 2147483648) * 16)
			__v[560] = ((bit32.bxor(v34, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			__v[562] = (if __v[560] then __v[554] else __v[558])
			__v[564] = bit32.rshift(v34, 14)
			__v[566] = bit32.band(v34, 4194304)
			__v[568] = (__v[566] == 0)
			__v[570] = bit32.band(__v[564], 255)
			__v[572], __v[573] = __v[570], 0
			__v[574] = (if __v[568] then v92 else v28)
			__v[576] = (__v[574] + (bit32.bxor(__v[572], 2147483648) - 2147483648) * 16)
			__v[578] = (__v[562] + 8)
			__v[580] = mread("u32", __v[578])
			__v[582] = (__v[580] == 3)
			if __v[582] then
				_dispatchPc = 168
			else
				_dispatchPc = 169
			end
		elseif _dispatchPc == 168 then
			__v[584] = (__v[576] + 8)
			__v[586] = mread("u32", __v[584])
			__v[588] = (__v[586] == 3)
			if __v[588] then
				_dispatchPc = 170
			else
				_dispatchPc = 169
			end
		elseif _dispatchPc == 169 then
			mwrite("ptr", v5, v33)
			Arith(a0, v96, __v[562], __v[576], 7)
			__v[598] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[598]
			_dispatchPc = 197
		elseif _dispatchPc == 170 then
			__v[590] = mread("f64", __v[562])
			__v[592] = mread("f64", __v[576])
			__v[594] = (__v[590] * __v[592])
			mwrite("f64", v96, __v[594])
			__v[596] = (v96 + 8)
			mwrite("u32", __v[596], 3)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 171 then
			__v[496] = bit32.rshift(v34, 23)
			__v[498] = bit32.band(__v[496], 255)
			__v[500], __v[501] = __v[498], 0
			__v[502] = (v28 + (bit32.bxor(__v[500], 2147483648) - 2147483648) * 16)
			__v[504], __v[505] = __v[496], 0
			__v[506] = (v92 + (bit32.bxor(__v[504], 2147483648) - 2147483648) * 16)
			__v[508] = ((bit32.bxor(v34, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			__v[510] = (if __v[508] then __v[502] else __v[506])
			__v[512] = bit32.rshift(v34, 14)
			__v[514] = bit32.band(v34, 4194304)
			__v[516] = (__v[514] == 0)
			__v[518] = bit32.band(__v[512], 255)
			__v[520], __v[521] = __v[518], 0
			__v[522] = (if __v[516] then v92 else v28)
			__v[524] = (__v[522] + (bit32.bxor(__v[520], 2147483648) - 2147483648) * 16)
			__v[526] = (__v[510] + 8)
			__v[528] = mread("u32", __v[526])
			__v[530] = (__v[528] == 3)
			if __v[530] then
				_dispatchPc = 172
			else
				_dispatchPc = 173
			end
		elseif _dispatchPc == 172 then
			__v[532] = (__v[524] + 8)
			__v[534] = mread("u32", __v[532])
			__v[536] = (__v[534] == 3)
			if __v[536] then
				_dispatchPc = 174
			else
				_dispatchPc = 173
			end
		elseif _dispatchPc == 173 then
			mwrite("ptr", v5, v33)
			Arith(a0, v96, __v[510], __v[524], 6)
			__v[546] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[546]
			_dispatchPc = 197
		elseif _dispatchPc == 174 then
			__v[538] = mread("f64", __v[510])
			__v[540] = mread("f64", __v[524])
			__v[542] = (__v[538] - __v[540])
			mwrite("f64", v96, __v[542])
			__v[544] = (v96 + 8)
			mwrite("u32", __v[544], 3)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 175 then
			__v[444] = bit32.rshift(v34, 23)
			__v[446] = bit32.band(__v[444], 255)
			__v[448], __v[449] = __v[446], 0
			__v[450] = (v28 + (bit32.bxor(__v[448], 2147483648) - 2147483648) * 16)
			__v[452], __v[453] = __v[444], 0
			__v[454] = (v92 + (bit32.bxor(__v[452], 2147483648) - 2147483648) * 16)
			__v[456] = ((bit32.bxor(v34, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			__v[458] = (if __v[456] then __v[450] else __v[454])
			__v[460] = bit32.rshift(v34, 14)
			__v[462] = bit32.band(v34, 4194304)
			__v[464] = (__v[462] == 0)
			__v[466] = bit32.band(__v[460], 255)
			__v[468], __v[469] = __v[466], 0
			__v[470] = (if __v[464] then v92 else v28)
			__v[472] = (__v[470] + (bit32.bxor(__v[468], 2147483648) - 2147483648) * 16)
			__v[474] = (__v[458] + 8)
			__v[476] = mread("u32", __v[474])
			__v[478] = (__v[476] == 3)
			if __v[478] then
				_dispatchPc = 176
			else
				_dispatchPc = 177
			end
		elseif _dispatchPc == 176 then
			__v[480] = (__v[472] + 8)
			__v[482] = mread("u32", __v[480])
			__v[484] = (__v[482] == 3)
			if __v[484] then
				_dispatchPc = 178
			else
				_dispatchPc = 177
			end
		elseif _dispatchPc == 177 then
			mwrite("ptr", v5, v33)
			Arith(a0, v96, __v[458], __v[472], 5)
			__v[494] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[494]
			_dispatchPc = 197
		elseif _dispatchPc == 178 then
			__v[486] = mread("f64", __v[458])
			__v[488] = mread("f64", __v[472])
			__v[490] = (__v[486] + __v[488])
			mwrite("f64", v96, __v[490])
			__v[492] = (v96 + 8)
			mwrite("u32", __v[492], 3)
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 179 then
			__v[412] = bit32.rshift(v34, 23)
			__v[414], __v[415] = __v[412], 0
			__v[416] = (v92 + (bit32.bxor(__v[414], 2147483648) - 2147483648) * 16)
			__v[418] = (v96 + 16)
			__v[420], __v[421] = mread("u32", __v[416]), mread("u32", (__v[416] + 4))
			mwrite("u32", __v[418], __v[420])
			mwrite("u32", (__v[418] + 4), __v[421])
			__v[422] = (__v[416] + 8)
			__v[424] = mread("u32", __v[422])
			__v[426] = (v96 + 24)
			mwrite("u32", __v[426], __v[424])
			mwrite("ptr", v5, v33)
			__v[428] = bit32.rshift(v34, 14)
			__v[430] = bit32.band(v34, 4194304)
			__v[432] = (__v[430] == 0)
			__v[434] = bit32.band(__v[428], 255)
			__v[436], __v[437] = __v[434], 0
			__v[438] = (if __v[432] then v92 else v28)
			__v[440] = (__v[438] + (bit32.bxor(__v[436], 2147483648) - 2147483648) * 16)
			luaV_gettable(a0, __v[416], __v[440], v96)
			__v[442] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[442]
			_dispatchPc = 197
		elseif _dispatchPc == 180 then
			__v[384] = bit32.rshift(v34, 23)
			__v[386] = bit32.rshift(v34, 14)
			__v[388] = bit32.band(__v[386], 511)
			__v[390] = luaO_fb2int(__v[384])
			__v[392] = luaO_fb2int(__v[388])
			__v[394] = luaH_new(a0, __v[390], __v[392])
			mwrite("ptr", v96, __v[394])
			__v[396] = (v96 + 8)
			mwrite("u32", __v[396], 5)
			mwrite("ptr", v5, v33)
			__v[398] = mread("ptr", v14)
			__v[400] = (__v[398] + 120)
			__v[402], __v[403] = mread("u32", __v[400]), mread("u32", (__v[400] + 4))
			__v[404] = (__v[398] + 112)
			__v[406], __v[407] = mread("u32", __v[404]), mread("u32", (__v[404] + 4))
			__v[408] = (__v[403] < __v[407] or (__v[403] == __v[407] and __v[402] < __v[406]))
			if __v[408] then
				_dispatchPc = 182
			else
				_dispatchPc = 181
			end
		elseif _dispatchPc == 181 then
			luaC_step(a0)
			_dispatchPc = 182
		elseif _dispatchPc == 182 then
			__v[410] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[410]
			_dispatchPc = 197
		elseif _dispatchPc == 183 then
			mwrite("ptr", v5, v33)
			__v[352] = bit32.rshift(v34, 23)
			__v[354] = bit32.band(__v[352], 255)
			__v[356], __v[357] = __v[354], 0
			__v[358] = (v28 + (bit32.bxor(__v[356], 2147483648) - 2147483648) * 16)
			__v[360], __v[361] = __v[352], 0
			__v[362] = (v92 + (bit32.bxor(__v[360], 2147483648) - 2147483648) * 16)
			__v[364] = ((bit32.bxor(v34, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			__v[366] = (if __v[364] then __v[358] else __v[362])
			__v[368] = bit32.rshift(v34, 14)
			__v[370] = bit32.band(v34, 4194304)
			__v[372] = (__v[370] == 0)
			__v[374] = bit32.band(__v[368], 255)
			__v[376], __v[377] = __v[374], 0
			__v[378] = (if __v[372] then v92 else v28)
			__v[380] = (__v[378] + (bit32.bxor(__v[376], 2147483648) - 2147483648) * 16)
			luaV_settable(a0, v96, __v[366], __v[380])
			__v[382] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[382]
			_dispatchPc = 197
		elseif _dispatchPc == 184 then
			__v[312] = bit32.rshift(v34, 23)
			__v[314], __v[315] = __v[312], 0
			__v[316] = (v30 + (bit32.bxor(__v[314], 2147483648) - 2147483648) * 8)
			__v[318] = mread("ptr", __v[316])
			__v[320] = (__v[318] + 16)
			__v[322] = mread("ptr", __v[320])
			__v[324], __v[325] = mread("u32", v96), mread("u32", (v96 + 4))
			mwrite("u32", __v[322], __v[324])
			mwrite("u32", (__v[322] + 4), __v[325])
			__v[326] = (v96 + 8)
			__v[328] = mread("u32", __v[326])
			__v[330] = (__v[322] + 8)
			mwrite("u32", __v[330], __v[328])
			__v[332] = ((bit32.bxor(__v[328], 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if __v[332] then
				_dispatchPc = 185
			else
				__v[1796], __v[1798] = v33, v92
				_dispatchPc = 197
			end
		elseif _dispatchPc == 185 then
			__v[334] = mread("ptr", v96)
			__v[336] = (__v[334] + 9)
			__v[338] = mread("u8", __v[336])
			__v[340] = bit32.band(__v[338], 3)
			__v[342] = (__v[340] == 0)
			if __v[342] then
				__v[1796], __v[1798] = v33, v92
				_dispatchPc = 197
			else
				_dispatchPc = 186
			end
		elseif _dispatchPc == 186 then
			__v[344] = (__v[318] + 9)
			__v[346] = mread("u8", __v[344])
			__v[348] = bit32.band(__v[346], 4)
			__v[350] = (__v[348] == 0)
			if __v[350] then
				__v[1796], __v[1798] = v33, v92
				_dispatchPc = 197
			else
				_dispatchPc = 187
			end
		elseif _dispatchPc == 187 then
			luaC_barrierf(a0, __v[318], __v[334])
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 188 then
			llvm_lifetime_start_p0(v4)
			__v[302] = mread("ptr", v29)
			mwrite("ptr", v4, __v[302])
			mwrite("u32", v16, 5)
			mwrite("ptr", v5, v33)
			__v[304] = bit32.rshift(v34, 14)
			__v[306], __v[307] = __v[304], 0
			__v[308] = (v28 + (bit32.bxor(__v[306], 2147483648) - 2147483648) * 16)
			luaV_settable(a0, v4, __v[308], v96)
			__v[310] = mread("ptr", v7)
			llvm_lifetime_end_p0(v4)
			__v[1796], __v[1798] = v33, __v[310]
			_dispatchPc = 197
		elseif _dispatchPc == 189 then
			mwrite("ptr", v5, v33)
			__v[280] = bit32.rshift(v34, 23)
			__v[282], __v[283] = __v[280], 0
			__v[284] = (v92 + (bit32.bxor(__v[282], 2147483648) - 2147483648) * 16)
			__v[286] = bit32.rshift(v34, 14)
			__v[288] = bit32.band(v34, 4194304)
			__v[290] = (__v[288] == 0)
			__v[292] = bit32.band(__v[286], 255)
			__v[294], __v[295] = __v[292], 0
			__v[296] = (if __v[290] then v92 else v28)
			__v[298] = (__v[296] + (bit32.bxor(__v[294], 2147483648) - 2147483648) * 16)
			luaV_gettable(a0, __v[284], __v[298], v96)
			__v[300] = mread("ptr", v7)
			__v[1796], __v[1798] = v33, __v[300]
			_dispatchPc = 197
		elseif _dispatchPc == 190 then
			llvm_lifetime_start_p0(v3)
			__v[270] = bit32.rshift(v34, 14)
			__v[272], __v[273] = __v[270], 0
			__v[274] = (v28 + (bit32.bxor(__v[272], 2147483648) - 2147483648) * 16)
			__v[276] = mread("ptr", v29)
			mwrite("ptr", v3, __v[276])
			mwrite("u32", v17, 5)
			mwrite("ptr", v5, v33)
			luaV_gettable(a0, v3, __v[274], v96)
			__v[278] = mread("ptr", v7)
			llvm_lifetime_end_p0(v3)
			__v[1796], __v[1798] = v33, __v[278]
			_dispatchPc = 197
		elseif _dispatchPc == 191 then
			__v[250] = bit32.rshift(v34, 23)
			__v[252], __v[253] = __v[250], 0
			__v[254] = (v30 + (bit32.bxor(__v[252], 2147483648) - 2147483648) * 8)
			__v[256] = mread("ptr", __v[254])
			__v[258] = (__v[256] + 16)
			__v[260] = mread("ptr", __v[258])
			__v[262], __v[263] = mread("u32", __v[260]), mread("u32", (__v[260] + 4))
			mwrite("u32", v96, __v[262])
			mwrite("u32", (v96 + 4), __v[263])
			__v[264] = (__v[260] + 8)
			__v[266] = mread("u32", __v[264])
			__v[268] = (v96 + 8)
			mwrite("u32", __v[268], __v[266])
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 192 then
			__v[236] = bit32.rshift(v34, 23)
			__v[238], __v[239] = __v[236], 0
			__v[240] = (v92 + (bit32.bxor(__v[238], 2147483648) - 2147483648) * 16)
			__v[242] = __v[240]
			_dispatchPc = 193
		elseif _dispatchPc == 193 then
			__v[244] = (__v[242] - 16)
			__v[246] = (__v[242] + 8)
			mwrite("u32", __v[246], 0)
			__v[248] = (__v[244] < v96)
			if __v[248] then
				__v[1796], __v[1798] = v33, v92
				_dispatchPc = 197
			else
				__v[242] = __v[244]
				_dispatchPc = 193
			end
		elseif _dispatchPc == 194 then
			__v[224] = bit32.rshift(v34, 23)
			mwrite("u32", v96, __v[224])
			__v[226] = (v96 + 8)
			mwrite("u32", __v[226], 1)
			__v[228] = bit32.band(v34, 8372224)
			__v[230] = (__v[228] == 0)
			__v[232] = (v31 + 8)
			__v[234] = (if __v[230] then v33 else __v[232])
			__v[1796], __v[1798] = __v[234], v92
			_dispatchPc = 197
		elseif _dispatchPc == 195 then
			__v[210] = bit32.rshift(v34, 14)
			__v[212], __v[213] = __v[210], 0
			__v[214] = (v28 + (bit32.bxor(__v[212], 2147483648) - 2147483648) * 16)
			__v[216], __v[217] = mread("u32", __v[214]), mread("u32", (__v[214] + 4))
			mwrite("u32", v96, __v[216])
			mwrite("u32", (v96 + 4), __v[217])
			__v[218] = (__v[214] + 8)
			__v[220] = mread("u32", __v[218])
			__v[222] = (v96 + 8)
			mwrite("u32", __v[222], __v[220])
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 196 then
			v98 = bit32.rshift(v34, 23)
			v99lo, v99hi = v98, 0
			__v[200] = (v92 + (bit32.bxor(v99lo, 2147483648) - 2147483648) * 16)
			__v[202], __v[203] = mread("u32", __v[200]), mread("u32", (__v[200] + 4))
			mwrite("u32", v96, __v[202])
			mwrite("u32", (v96 + 4), __v[203])
			__v[204] = (__v[200] + 8)
			__v[206] = mread("u32", __v[204])
			__v[208] = (v96 + 8)
			mwrite("u32", __v[208], __v[206])
			__v[1796], __v[1798] = v33, v92
			_dispatchPc = 197
		elseif _dispatchPc == 197 then
			v31, v32 = __v[1796], __v[1798]
			_dispatchPc = 3
		end
	end
end
_functab[298] = luaV_execute
mwrite("u32", _mfunctab + 1972, 298)

-- void (ptr, ptr, ptr, ptr, i32)
function Arith(a0: ptr, a1: ptr, a2: ptr, a3: ptr, a4: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: ptr, v6: ptr, v7: number, v8: boolean, v9: number, v10: ptr, v11: ptr, v12: number, v13: ptr, v14: ptr, v15: number, v16: boolean, v17: ptr, v18: number, v19: number, v20: number, v21: ptr, v22: number, v23: ptr, v24: number, v25: ptr, v26: number, v27: ptr, v28: number, v29: number, v30: number, v31: number, v32: ptr, v33: number, v34: ptr, v35: number, v36: ptr, v37: number, v38: boolean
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
			_msp += 8
			llvm_lifetime_start_p0(v2)
			llvm_lifetime_start_p0(v1)
			v3 = (a2 + 8)
			v4 = mread("u32", v3)
			if v4 == 3 then
				v10 = a2
				_dispatchPc = 3
			elseif v4 == 4 then
				_dispatchPc = 1
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 1 then
			v5 = mread("ptr", a2)
			v6 = (v5 + 24)
			v7 = luaO_str2d(v6, v1)
			v8 = (v7 == 0)
			if v8 then
				_dispatchPc = 15
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v9 = mread("f64", v1)
			mwrite("f64", v2, v9)
			v10 = v2
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			llvm_lifetime_end_p0(v1)
			llvm_lifetime_start_p0(v0)
			v11 = (a3 + 8)
			v12 = mread("u32", v11)
			if v12 == 3 then
				v17 = a3
				_dispatchPc = 5
			elseif v12 == 4 then
				_dispatchPc = 4
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 4 then
			v13 = mread("ptr", a3)
			v14 = (v13 + 24)
			v15 = luaO_str2d(v14, v0)
			v16 = (v15 == 0)
			if v16 then
				_dispatchPc = 14
			else
				v17 = v0
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v18 = mread("f64", v17)
			llvm_lifetime_end_p0(v0)
			v19 = mread("f64", v10)
			if a4 == 5 then
				_dispatchPc = 12
			elseif a4 == 6 then
				_dispatchPc = 11
			elseif a4 == 7 then
				_dispatchPc = 10
			elseif a4 == 8 then
				_dispatchPc = 9
			elseif a4 == 9 then
				_dispatchPc = 8
			elseif a4 == 10 then
				_dispatchPc = 7
			elseif a4 == 11 then
				_dispatchPc = 6
			else
				_dispatchPc = 13
			end
		elseif _dispatchPc == 6 then
			v35 = (-v19)
			mwrite("f64", a1, v35)
			v36 = (a1 + 8)
			mwrite("u32", v36, 3)
			_dispatchPc = 18
		elseif _dispatchPc == 7 then
			v33 = pow(v19, v18)
			mwrite("f64", a1, v33)
			v34 = (a1 + 8)
			mwrite("u32", v34, 3)
			_dispatchPc = 18
		elseif _dispatchPc == 8 then
			v28 = (v19 / v18)
			v29 = llvm_floor_f64(v28)
			v30 = (-v29)
			v31 = llvm_fmuladd_f64(v30, v18, v19)
			mwrite("f64", a1, v31)
			v32 = (a1 + 8)
			mwrite("u32", v32, 3)
			_dispatchPc = 18
		elseif _dispatchPc == 9 then
			v26 = (v19 / v18)
			mwrite("f64", a1, v26)
			v27 = (a1 + 8)
			mwrite("u32", v27, 3)
			_dispatchPc = 18
		elseif _dispatchPc == 10 then
			v24 = (v19 * v18)
			mwrite("f64", a1, v24)
			v25 = (a1 + 8)
			mwrite("u32", v25, 3)
			_dispatchPc = 18
		elseif _dispatchPc == 11 then
			v22 = (v19 - v18)
			mwrite("f64", a1, v22)
			v23 = (a1 + 8)
			mwrite("u32", v23, 3)
			_dispatchPc = 18
		elseif _dispatchPc == 12 then
			v20 = (v19 + v18)
			mwrite("f64", a1, v20)
			v21 = (a1 + 8)
			mwrite("u32", v21, 3)
			_dispatchPc = 18
		elseif _dispatchPc == 13 then
			--   unreachable
		elseif _dispatchPc == 14 then
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 16
		elseif _dispatchPc == 15 then
			llvm_lifetime_end_p0(v1)
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			v37 = call_binTM(a0, a2, a3, a1, a4)
			v38 = (v37 == 0)
			if v38 then
				_dispatchPc = 17
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 17 then
			luaG_aritherror(a0, a2, a3)
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			llvm_lifetime_end_p0(v2)
			return
		end
	end
end
_functab[569] = Arith
mwrite("u32", _mfunctab + 1976, 569)

mwrite("u8", _str + 0, 37)
mwrite("u8", _str + 1, 46)
mwrite("u8", _str + 2, 49)
mwrite("u8", _str + 3, 52)
mwrite("u8", _str + 4, 103)
mwrite("u8", _str_1 + 0, 105)
mwrite("u8", _str_1 + 1, 110)
mwrite("u8", _str_1 + 2, 100)
mwrite("u8", _str_1 + 3, 101)
mwrite("u8", _str_1 + 4, 120)
mwrite("u8", _str_2 + 0, 108)
mwrite("u8", _str_2 + 1, 111)
mwrite("u8", _str_2 + 2, 111)
mwrite("u8", _str_2 + 3, 112)
mwrite("u8", _str_2 + 4, 32)
mwrite("u8", _str_2 + 5, 105)
mwrite("u8", _str_2 + 6, 110)
mwrite("u8", _str_2 + 7, 32)
mwrite("u8", _str_2 + 8, 103)
mwrite("u8", _str_2 + 9, 101)
mwrite("u8", _str_2 + 10, 116)
mwrite("u8", _str_2 + 11, 116)
mwrite("u8", _str_2 + 12, 97)
mwrite("u8", _str_2 + 13, 98)
mwrite("u8", _str_2 + 14, 108)
mwrite("u8", _str_2 + 15, 101)
mwrite("u8", _str_3 + 0, 108)
mwrite("u8", _str_3 + 1, 111)
mwrite("u8", _str_3 + 2, 111)
mwrite("u8", _str_3 + 3, 112)
mwrite("u8", _str_3 + 4, 32)
mwrite("u8", _str_3 + 5, 105)
mwrite("u8", _str_3 + 6, 110)
mwrite("u8", _str_3 + 7, 32)
mwrite("u8", _str_3 + 8, 115)
mwrite("u8", _str_3 + 9, 101)
mwrite("u8", _str_3 + 10, 116)
mwrite("u8", _str_3 + 11, 116)
mwrite("u8", _str_3 + 12, 97)
mwrite("u8", _str_3 + 13, 98)
mwrite("u8", _str_3 + 14, 108)
mwrite("u8", _str_3 + 15, 101)
mwrite("u8", _str_4 + 0, 115)
mwrite("u8", _str_4 + 1, 116)
mwrite("u8", _str_4 + 2, 114)
mwrite("u8", _str_4 + 3, 105)
mwrite("u8", _str_4 + 4, 110)
mwrite("u8", _str_4 + 5, 103)
mwrite("u8", _str_4 + 6, 32)
mwrite("u8", _str_4 + 7, 108)
mwrite("u8", _str_4 + 8, 101)
mwrite("u8", _str_4 + 9, 110)
mwrite("u8", _str_4 + 10, 103)
mwrite("u8", _str_4 + 11, 116)
mwrite("u8", _str_4 + 12, 104)
mwrite("u8", _str_4 + 13, 32)
mwrite("u8", _str_4 + 14, 111)
mwrite("u8", _str_4 + 15, 118)
mwrite("u8", _str_4 + 16, 101)
mwrite("u8", _str_4 + 17, 114)
mwrite("u8", _str_4 + 18, 102)
mwrite("u8", _str_4 + 19, 108)
mwrite("u8", _str_4 + 20, 111)
mwrite("u8", _str_4 + 21, 119)
mwrite("u8", _str_5 + 0, 103)
mwrite("u8", _str_5 + 1, 101)
mwrite("u8", _str_5 + 2, 116)
mwrite("u8", _str_5 + 3, 32)
mwrite("u8", _str_5 + 4, 108)
mwrite("u8", _str_5 + 5, 101)
mwrite("u8", _str_5 + 6, 110)
mwrite("u8", _str_5 + 7, 103)
mwrite("u8", _str_5 + 8, 116)
mwrite("u8", _str_5 + 9, 104)
mwrite("u8", _str_5 + 10, 32)
mwrite("u8", _str_5 + 11, 111)
mwrite("u8", _str_5 + 12, 102)
mwrite("u8", _str_6 + 0, 39)
mwrite("u8", _str_6 + 1, 102)
mwrite("u8", _str_6 + 2, 111)
mwrite("u8", _str_6 + 3, 114)
mwrite("u8", _str_6 + 4, 39)
mwrite("u8", _str_6 + 5, 32)
mwrite("u8", _str_6 + 6, 105)
mwrite("u8", _str_6 + 7, 110)
mwrite("u8", _str_6 + 8, 105)
mwrite("u8", _str_6 + 9, 116)
mwrite("u8", _str_6 + 10, 105)
mwrite("u8", _str_6 + 11, 97)
mwrite("u8", _str_6 + 12, 108)
mwrite("u8", _str_6 + 13, 32)
mwrite("u8", _str_6 + 14, 118)
mwrite("u8", _str_6 + 15, 97)
mwrite("u8", _str_6 + 16, 108)
mwrite("u8", _str_6 + 17, 117)
mwrite("u8", _str_6 + 18, 101)
mwrite("u8", _str_6 + 19, 32)
mwrite("u8", _str_6 + 20, 109)
mwrite("u8", _str_6 + 21, 117)
mwrite("u8", _str_6 + 22, 115)
mwrite("u8", _str_6 + 23, 116)
mwrite("u8", _str_6 + 24, 32)
mwrite("u8", _str_6 + 25, 98)
mwrite("u8", _str_6 + 26, 101)
mwrite("u8", _str_6 + 27, 32)
mwrite("u8", _str_6 + 28, 97)
mwrite("u8", _str_6 + 29, 32)
mwrite("u8", _str_6 + 30, 110)
mwrite("u8", _str_6 + 31, 117)
mwrite("u8", _str_6 + 32, 109)
mwrite("u8", _str_6 + 33, 98)
mwrite("u8", _str_6 + 34, 101)
mwrite("u8", _str_6 + 35, 114)
mwrite("u8", _str_7 + 0, 39)
mwrite("u8", _str_7 + 1, 102)
mwrite("u8", _str_7 + 2, 111)
mwrite("u8", _str_7 + 3, 114)
mwrite("u8", _str_7 + 4, 39)
mwrite("u8", _str_7 + 5, 32)
mwrite("u8", _str_7 + 6, 108)
mwrite("u8", _str_7 + 7, 105)
mwrite("u8", _str_7 + 8, 109)
mwrite("u8", _str_7 + 9, 105)
mwrite("u8", _str_7 + 10, 116)
mwrite("u8", _str_7 + 11, 32)
mwrite("u8", _str_7 + 12, 109)
mwrite("u8", _str_7 + 13, 117)
mwrite("u8", _str_7 + 14, 115)
mwrite("u8", _str_7 + 15, 116)
mwrite("u8", _str_7 + 16, 32)
mwrite("u8", _str_7 + 17, 98)
mwrite("u8", _str_7 + 18, 101)
mwrite("u8", _str_7 + 19, 32)
mwrite("u8", _str_7 + 20, 97)
mwrite("u8", _str_7 + 21, 32)
mwrite("u8", _str_7 + 22, 110)
mwrite("u8", _str_7 + 23, 117)
mwrite("u8", _str_7 + 24, 109)
mwrite("u8", _str_7 + 25, 98)
mwrite("u8", _str_7 + 26, 101)
mwrite("u8", _str_7 + 27, 114)
mwrite("u8", _str_8 + 0, 39)
mwrite("u8", _str_8 + 1, 102)
mwrite("u8", _str_8 + 2, 111)
mwrite("u8", _str_8 + 3, 114)
mwrite("u8", _str_8 + 4, 39)
mwrite("u8", _str_8 + 5, 32)
mwrite("u8", _str_8 + 6, 115)
mwrite("u8", _str_8 + 7, 116)
mwrite("u8", _str_8 + 8, 101)
mwrite("u8", _str_8 + 9, 112)
mwrite("u8", _str_8 + 10, 32)
mwrite("u8", _str_8 + 11, 109)
mwrite("u8", _str_8 + 12, 117)
mwrite("u8", _str_8 + 13, 115)
mwrite("u8", _str_8 + 14, 116)
mwrite("u8", _str_8 + 15, 32)
mwrite("u8", _str_8 + 16, 98)
mwrite("u8", _str_8 + 17, 101)
mwrite("u8", _str_8 + 18, 32)
mwrite("u8", _str_8 + 19, 97)
mwrite("u8", _str_8 + 20, 32)
mwrite("u8", _str_8 + 21, 110)
mwrite("u8", _str_8 + 22, 117)
mwrite("u8", _str_8 + 23, 109)
mwrite("u8", _str_8 + 24, 98)
mwrite("u8", _str_8 + 25, 101)
mwrite("u8", _str_8 + 26, 114)
