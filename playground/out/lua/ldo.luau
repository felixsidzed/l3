--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 3306
local _str_1 = _mglobals + 3324
local _str_2 = _mglobals + 3348
local _str_3 = _mglobals + 3365
local _str_4 = _mglobals + 3403
local _str_5 = _mglobals + 3454
local _str_6 = _mglobals + 3459
local _str_7 = _mglobals + 3461

-- void (ptr, i32, ptr)
function luaD_seterrorobj(a0: ptr, a1: number, a2: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5lo: number, v5hi: number, v6: ptr, v7: number, v8: number, v9: ptr, v10: ptr, v11: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			if a1 == 4 then
				_dispatchPc = 3
			elseif a1 == 5 then
				_dispatchPc = 2
			elseif a1 == 3 or a1 == 2 then
				_dispatchPc = 1
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 1 then
			v2 = (a0 + 16)
			v3 = mread("ptr", v2)
			v4 = (v3 - 16)
			v5lo, v5hi = mread("u32", v4), mread("u32", (v4 + 4))
			mwrite("u32", a2, v5lo)
			mwrite("u32", (a2 + 4), v5hi)
			v6 = (v3 - 8)
			v7 = mread("u32", v6)
			v8 = v7
			_dispatchPc = 4
		elseif _dispatchPc == 2 then
			v1 = luaS_newlstr(a0, _str_1, 23, 0)
			mwrite("ptr", a2, v1)
			v8 = 4
			_dispatchPc = 4
		elseif _dispatchPc == 3 then
			v0 = luaS_newlstr(a0, _str, 17, 0)
			mwrite("ptr", a2, v0)
			v8 = 4
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v9 = (a2 + 8)
			mwrite("u32", v9, v8)
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v10 = (a2 + 16)
			v11 = (a0 + 16)
			mwrite("ptr", v11, v10)
			return
		end
	end
end
_functab[285] = luaD_seterrorobj
mwrite("u32", _mfunctab + 884, 285)

-- void (ptr, i32)
function luaD_throw(a0: ptr, a1: number): unknown
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: ptr, v5: number, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23lo: number, v23hi: number, v24: ptr, v25: number, v26: number, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: number, v32: ptr, v33: ptr, v34: ptr, v35: number, v36: boolean, v37: ptr, v38: ptr, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41lo: number, v41hi: number, v42lo: number, v42hi: number, v43: number, v44: boolean, v45lo: number, v45hi: number, v46lo: number, v46hi: number, v47: ptr, v48: ptr, v49lo: number, v49hi: number, v50lo: number, v50hi: number, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: ptr, v57: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 168)
			v1 = mread("ptr", v0)
			v2 = (v1 == 0)
			if v2 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v3 = (v1 + 208)
			mwrite("u32", v3, a1)
			v4 = (v1 + 8)
			longjmp(v4, 1)
			--   unreachable
		elseif _dispatchPc == 2 then
			v5 = bit32.band(a1, 255)
			v6 = (a0 + 10)
			mwrite("u8", v6, v5)
			v7 = (a0 + 32)
			v8 = mread("ptr", v7)
			v9 = (v8 + 152)
			v10 = mread("ptr", v9)
			v11 = (v10 == 0)
			if v11 then
				_dispatchPc = 12
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v12 = (a0 + 80)
			v13 = mread("ptr", v12)
			v14 = (a0 + 40)
			mwrite("ptr", v14, v13)
			v15 = mread("ptr", v13)
			v16 = (a0 + 24)
			mwrite("ptr", v16, v15)
			luaF_close(a0, v15)
			v17 = mread("ptr", v16)
			if a1 == 4 then
				_dispatchPc = 6
			elseif a1 == 5 then
				_dispatchPc = 5
			elseif a1 == 3 or a1 == 2 then
				_dispatchPc = 4
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 4 then
			v20 = (a0 + 16)
			v21 = mread("ptr", v20)
			v22 = (v21 - 16)
			v23lo, v23hi = mread("u32", v22), mread("u32", (v22 + 4))
			mwrite("u32", v17, v23lo)
			mwrite("u32", (v17 + 4), v23hi)
			v24 = (v21 - 8)
			v25 = mread("u32", v24)
			v26 = v25
			_dispatchPc = 7
		elseif _dispatchPc == 5 then
			v19 = luaS_newlstr(a0, _str_1, 23, 0)
			mwrite("ptr", v17, v19)
			v26 = 4
			_dispatchPc = 7
		elseif _dispatchPc == 6 then
			v18 = luaS_newlstr(a0, _str, 17, 0)
			mwrite("ptr", v17, v18)
			v26 = 4
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v27 = (v17 + 8)
			mwrite("u32", v27, v26)
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			v28 = (v17 + 16)
			v29 = (a0 + 16)
			mwrite("ptr", v29, v28)
			v30 = (a0 + 98)
			v31 = mread("u16", v30)
			v32 = (a0 + 96)
			mwrite("u16", v32, v31)
			v33 = (a0 + 101)
			mwrite("u8", v33, 1)
			v34 = (a0 + 92)
			v35 = mread("u32", v34)
			v36 = ((bit32.bxor(v35, 2147483648) - 2147483648) > (bit32.bxor(20000, 2147483648) - 2147483648))
			if v36 then
				_dispatchPc = 9
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 9 then
			v37 = mread("ptr", v14)
			v38 = mread("ptr", v12)
			v39lo, v39hi = v37, 0
			v40lo, v40hi = v38, 0
			v41lo, v41hi = bit32.band(v39lo - v40lo, 0xFFFFFFFF), bit32.band(v39hi - v40hi - (v39lo < v40lo and 1 or 0), 0xFFFFFFFF)
			v42lo, v42hi = _i64_sdiv(v41lo, v41hi, 40, 0)
			v43 = bit32.band(v42lo, 4294967295)
			v44 = ((bit32.bxor(v43, 2147483648) - 2147483648) < (bit32.bxor(19999, 2147483648) - 2147483648))
			if v44 then
				_dispatchPc = 10
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 10 then
			v45lo, v45hi = v35, 0
			v46lo, v46hi = _i64_mul(v45lo, v45hi, 40, 0)
			v47 = luaM_realloc_(a0, v38, v46lo, v46hi, 800000, 0)
			mwrite("ptr", v12, v47)
			mwrite("u32", v34, 20000)
			v48 = mread("ptr", v14)
			v49lo, v49hi = v48, 0
			v50lo, v50hi = bit32.band(v49lo - v40lo, 0xFFFFFFFF), bit32.band(v49hi - v40hi - (v49lo < v40lo and 1 or 0), 0xFFFFFFFF)
			v51 = (v47 + (bit32.bxor(v50lo, 2147483648) - 2147483648))
			mwrite("ptr", v14, v51)
			v52 = (v47 + 799960)
			v53 = (a0 + 72)
			mwrite("ptr", v53, v52)
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			llvm_memset_p0_i64(v0, 0, 16, 0, false)
			v54 = mread("ptr", v7)
			v55 = (v54 + 152)
			v56 = mread("ptr", v55)
			v57 = _functab[v56](a0)
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			exit(1)
			--   unreachable
		end
	end
end
_functab[281] = luaD_throw
mwrite("u32", _mfunctab + 888, 281)

-- i32 (ptr, ptr, ptr)
function luaD_rawrunprotected(a0: ptr, a1: ptr, a2: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: boolean, v7: ptr, v8: number
	local _dispatchPc = 0
	local _setjmpFrame, _setjmpResume = _setjmpNewFrame(), {}
	local function _setjmpRun()
		while true do
			if _dispatchPc == 0 then
				_msp += (-_msp) % 8
				v0 = _msp
				_msp += 216
				llvm_lifetime_start_p0(v0)
				v1 = (v0 + 208)
				mwrite("u32", v1, 0)
				v2 = (a0 + 168)
				v3 = mread("ptr", v2)
				mwrite("ptr", v0, v3)
				mwrite("ptr", v2, v0)
				v4 = (v0 + 8)
				_setjmpResume[3] = function(x) v5 = x end
				_setjmpSave(v4, _setjmpFrame, 3, _msp)
				v5 = 0
				_dispatchPc = 3
			elseif _dispatchPc == 3 then
				v6 = (v5 == 0)
				if v6 then
					_dispatchPc = 1
				else
					_dispatchPc = 2
				end
			elseif _dispatchPc == 1 then
				_functab[a1](a0, a2)
				_dispatchPc = 2
			elseif _dispatchPc == 2 then
				v7 = mread("ptr", v0)
				mwrite("ptr", v2, v7)
				v8 = mread("u32", v1)
				llvm_lifetime_end_p0(v0)
				return v8
			end
		end
	end
	while true do local r = table.pack(xpcall(_setjmpRun, function(e) if luatype(e) ~= "string" or string.find(e, "setjmp traceback:\n") then return e end return `{e}\nsetjmp traceback:\n{_backtrace(nil, 2)}` end))
	if r[1] then return table.unpack(r,2,r.n) end
	local e = r[2]
	if luatype(e) ~= "table" or e.frame ~= _setjmpFrame then error(e,0) end
	_msp,_dispatchPc = e.sp, e.pc
	_setjmpResume[e.pc](e.val)
end
end
_functab[288] = luaD_rawrunprotected
mwrite("u32", _mfunctab + 892, 288)

-- void (ptr, i32)
function luaD_reallocstack(a0: ptr, a1: number): unknown
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: ptr, v5: number, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19lo: number, v19hi: number, v20lo: number, v20hi: number, v21lo: number, v21hi: number, v22: ptr, v23: ptr, v24: ptr, v25: boolean, v26: ptr, v27: ptr, v28: ptr, v29lo: number, v29hi: number, v30lo: number, v30hi: number, v31: ptr, v32: ptr, v33: ptr, v34: boolean, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: ptr, v40: ptr, v41: boolean, v42: ptr, v43: ptr, v44: ptr, v45lo: number, v45hi: number, v46lo: number, v46hi: number, v47: ptr, v48: ptr, v49lo: number, v49hi: number, v50lo: number, v50hi: number, v51: ptr, v52: ptr, v53: ptr, v54lo: number, v54hi: number, v55lo: number, v55hi: number, v56: ptr, v57: ptr, v58: boolean, v59: ptr, v60: ptr, v61lo: number, v61hi: number, v62lo: number, v62hi: number, v63: ptr
	v0 = (a0 + 64)
	v1 = mread("ptr", v0)
	v2 = bit32.band((a1 + 6), 4294967295)
	v3 = ((bit32.bxor(a1, 2147483648) - 2147483648) > (bit32.bxor(4294967288, 2147483648) - 2147483648))
	if v3 then
		v4 = (a0 + 88)
		v5 = mread("u32", v4)
		v6lo, v6hi = v5, bit32.arshift(v5, 31)
		v7lo, v7hi = _i64_shl(v6lo, v6hi, 4)
		v8lo, v8hi = v2, bit32.arshift(v2, 31)
		v9lo, v9hi = _i64_shl(v8lo, v8hi, 4)
		v10 = luaM_realloc_(a0, v1, v7lo, v7hi, v9lo, v9hi)
		v12 = v10
	else
		v11 = luaM_toobig(a0)
		v12 = v11
	end
	mwrite("ptr", v0, v12)
	v13 = (a0 + 88)
	mwrite("u32", v13, v2)
	v14lo, v14hi = a1, bit32.arshift(a1, 31)
	v15 = (v12 + (bit32.bxor(v14lo, 2147483648) - 2147483648) * 16)
	v16 = (a0 + 56)
	mwrite("ptr", v16, v15)
	v17 = (a0 + 16)
	v18 = mread("ptr", v17)
	v19lo, v19hi = v18, 0
	v20lo, v20hi = v1, 0
	v21lo, v21hi = bit32.band(v19lo - v20lo, 0xFFFFFFFF), bit32.band(v19hi - v20hi - (v19lo < v20lo and 1 or 0), 0xFFFFFFFF)
	v22 = (v12 + (bit32.bxor(v21lo, 2147483648) - 2147483648))
	mwrite("ptr", v17, v22)
	v23 = (a0 + 152)
	v24 = mread("ptr", v23)
	v25 = (v24 == 0)
	if v25 then
		v36 = v12
	else
		v26 = v24
		while true do
			v27 = (v26 + 16)
			v28 = mread("ptr", v27)
			v29lo, v29hi = v28, 0
			v30lo, v30hi = bit32.band(v29lo - v20lo, 0xFFFFFFFF), bit32.band(v29hi - v20hi - (v29lo < v20lo and 1 or 0), 0xFFFFFFFF)
			v31 = mread("ptr", v0)
			v32 = (v31 + (bit32.bxor(v30lo, 2147483648) - 2147483648))
			mwrite("ptr", v27, v32)
			v33 = mread("ptr", v26)
			v34 = (v33 == 0)
			if v34 then
				break
			end
			v26 = v33
		end
		v35 = mread("ptr", v0)
		v36 = v35
	end
	v37 = (a0 + 80)
	v38 = mread("ptr", v37)
	v39 = (a0 + 40)
	v40 = mread("ptr", v39)
	v41 = (v38 > v40)
	if v41 then
	else
		v42 = v38
		while true do
			v43 = (v42 + 16)
			v44 = mread("ptr", v43)
			v45lo, v45hi = v44, 0
			v46lo, v46hi = bit32.band(v45lo - v20lo, 0xFFFFFFFF), bit32.band(v45hi - v20hi - (v45lo < v20lo and 1 or 0), 0xFFFFFFFF)
			v47 = (v36 + (bit32.bxor(v46lo, 2147483648) - 2147483648))
			mwrite("ptr", v43, v47)
			v48 = mread("ptr", v42)
			v49lo, v49hi = v48, 0
			v50lo, v50hi = bit32.band(v49lo - v20lo, 0xFFFFFFFF), bit32.band(v49hi - v20hi - (v49lo < v20lo and 1 or 0), 0xFFFFFFFF)
			v51 = (v36 + (bit32.bxor(v50lo, 2147483648) - 2147483648))
			mwrite("ptr", v42, v51)
			v52 = (v42 + 8)
			v53 = mread("ptr", v52)
			v54lo, v54hi = v53, 0
			v55lo, v55hi = bit32.band(v54lo - v20lo, 0xFFFFFFFF), bit32.band(v54hi - v20hi - (v54lo < v20lo and 1 or 0), 0xFFFFFFFF)
			v56 = (v36 + (bit32.bxor(v55lo, 2147483648) - 2147483648))
			mwrite("ptr", v52, v56)
			v57 = (v42 + 40)
			v58 = (v57 > v40)
			if v58 then
				break
			end
			v42 = v57
		end
	end
	v59 = (a0 + 24)
	v60 = mread("ptr", v59)
	v61lo, v61hi = v60, 0
	v62lo, v62hi = bit32.band(v61lo - v20lo, 0xFFFFFFFF), bit32.band(v61hi - v20hi - (v61lo < v20lo and 1 or 0), 0xFFFFFFFF)
	v63 = (v36 + (bit32.bxor(v62lo, 2147483648) - 2147483648))
	mwrite("ptr", v59, v63)
	return
end
_functab[290] = luaD_reallocstack
mwrite("u32", _mfunctab + 896, 290)

-- void (ptr, i32)
function luaD_reallocCI(a0: ptr, a1: number): unknown
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: number, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: ptr, v10: ptr, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17lo: number, v17hi: number, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20: ptr, v21: ptr, v22: ptr, v23: ptr
	v0 = (a0 + 80)
	v1 = mread("ptr", v0)
	v2 = ((bit32.bxor(a1, 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
	if v2 then
		v3 = (a0 + 92)
		v4 = mread("u32", v3)
		v5lo, v5hi = v4, bit32.arshift(v4, 31)
		v6lo, v6hi = _i64_mul(v5lo, v5hi, 40, 0)
		v7lo, v7hi = a1, bit32.arshift(a1, 31)
		v8lo, v8hi = _i64_mul(v7lo, v7hi, 40, 0)
		v9 = luaM_realloc_(a0, v1, v6lo, v6hi, v8lo, v8hi)
		v12lo, v12hi, v13 = v7lo, v7hi, v9
	else
		v10 = luaM_toobig(a0)
		v11lo, v11hi = a1, bit32.arshift(a1, 31)
		v12lo, v12hi, v13 = v11lo, v11hi, v10
	end
	mwrite("ptr", v0, v13)
	v14 = (a0 + 92)
	mwrite("u32", v14, a1)
	v15 = (a0 + 40)
	v16 = mread("ptr", v15)
	v17lo, v17hi = v16, 0
	v18lo, v18hi = v1, 0
	v19lo, v19hi = bit32.band(v17lo - v18lo, 0xFFFFFFFF), bit32.band(v17hi - v18hi - (v17lo < v18lo and 1 or 0), 0xFFFFFFFF)
	v20 = (v13 + (bit32.bxor(v19lo, 2147483648) - 2147483648))
	mwrite("ptr", v15, v20)
	v21 = (v13 + (bit32.bxor(v12lo, 2147483648) - 2147483648) * 40)
	v22 = (v21 - 40)
	v23 = (a0 + 72)
	mwrite("ptr", v23, v22)
	return
end
_functab[293] = luaD_reallocCI
mwrite("u32", _mfunctab + 900, 293)

-- void (ptr, i32)
function luaD_growstack(a0: ptr, a1: number): unknown
	local v0: ptr, v1: number, v2: boolean, v3: number, v4: number, v5: number
	v0 = (a0 + 88)
	v1 = mread("u32", v0)
	v2 = ((bit32.bxor(a1, 2147483648) - 2147483648) > (bit32.bxor(v1, 2147483648) - 2147483648))
	v3 = bit32.band((v1 + a1), 4294967295)
	v4 = bit32.band(bit32.lshift(v1, 1), 4294967295)
	v5 = (if v2 then v3 else v4)
	luaD_reallocstack(a0, v5)
	return
end
_functab[3] = luaD_growstack
mwrite("u32", _mfunctab + 904, 3)

-- void (ptr, i32, i32)
function luaD_callhook(a0: ptr, a1: number, a2: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: boolean, v4: ptr, v5: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20: ptr, v21: boolean, v22: ptr, v23: ptr, v24lo: number, v24hi: number, v25lo: number, v25hi: number, v26lo: number, v26hi: number, v27lo: number, v27hi: number, v28: number, v29: number, v30: ptr, v31: ptr, v32: ptr, v33lo: number, v33hi: number, v34lo: number, v34hi: number, v35: boolean, v36: ptr, v37: number, v38: boolean, v39: number, v40: number, v41: number, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 120
	v1 = (a0 + 112)
	v2 = mread("ptr", v1)
	v3 = (v2 == 0)
	if v3 then
	else
		v4 = (a0 + 101)
		v5 = mread("u8", v4)
		v6 = (v5 == 0)
		if v6 then
		else
			v7 = (a0 + 16)
			v8 = mread("ptr", v7)
			v9 = (a0 + 64)
			v10 = mread("ptr", v9)
			v11lo, v11hi = v8, 0
			v12lo, v12hi = v10, 0
			v13lo, v13hi = bit32.band(v11lo - v12lo, 0xFFFFFFFF), bit32.band(v11hi - v12hi - (v11lo < v12lo and 1 or 0), 0xFFFFFFFF)
			v14 = (a0 + 40)
			v15 = mread("ptr", v14)
			v16 = (v15 + 16)
			v17 = mread("ptr", v16)
			v18lo, v18hi = v17, 0
			v19lo, v19hi = bit32.band(v18lo - v12lo, 0xFFFFFFFF), bit32.band(v18hi - v12hi - (v18lo < v12lo and 1 or 0), 0xFFFFFFFF)
			llvm_lifetime_start_p0(v0)
			mwrite("u32", v0, a1)
			v20 = (v0 + 40)
			mwrite("u32", v20, a2)
			v21 = (a1 == 4)
			if v21 then
				v29 = 0
			else
				v22 = (a0 + 80)
				v23 = mread("ptr", v22)
				v24lo, v24hi = v15, 0
				v25lo, v25hi = v23, 0
				v26lo, v26hi = bit32.band(v24lo - v25lo, 0xFFFFFFFF), bit32.band(v24hi - v25hi - (v24lo < v25lo and 1 or 0), 0xFFFFFFFF)
				v27lo, v27hi = _i64_sdiv(v26lo, v26hi, 40, 0)
				v28 = bit32.band(v27lo, 4294967295)
				v29 = v28
			end
			v30 = (v0 + 116)
			mwrite("u32", v30, v29)
			v31 = (a0 + 56)
			v32 = mread("ptr", v31)
			v33lo, v33hi = v32, 0
			v34lo, v34hi = bit32.band(v33lo - v11lo, 0xFFFFFFFF), bit32.band(v33hi - v11hi - (v33lo < v11lo and 1 or 0), 0xFFFFFFFF)
			v35 = (bit32.bxor(v34hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v34hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v34lo < 321))
			if v35 then
				v36 = (a0 + 88)
				v37 = mread("u32", v36)
				v38 = ((bit32.bxor(v37, 2147483648) - 2147483648) < (bit32.bxor(20, 2147483648) - 2147483648))
				v39 = bit32.band((v37 + 20), 4294967295)
				v40 = bit32.band(bit32.lshift(v37, 1), 4294967295)
				v41 = (if v38 then v39 else v40)
				luaD_reallocstack(a0, v41)
				v42 = mread("ptr", v7)
				v43 = mread("ptr", v14)
				v44, v45 = v43, v42
			else
				v44, v45 = v15, v8
			end
			v46 = (v45 + 320)
			v47 = (v44 + 16)
			mwrite("ptr", v47, v46)
			mwrite("u8", v4, 0)
			_functab[v2](a0, v0)
			mwrite("u8", v4, 1)
			v48 = mread("ptr", v9)
			v49 = (v48 + (bit32.bxor(v19lo, 2147483648) - 2147483648))
			v50 = mread("ptr", v14)
			v51 = (v50 + 16)
			mwrite("ptr", v51, v49)
			v52 = (v48 + (bit32.bxor(v13lo, 2147483648) - 2147483648))
			mwrite("ptr", v7, v52)
			llvm_lifetime_end_p0(v0)
		end
	end
	return
end
_functab[294] = luaD_callhook
mwrite("u32", _mfunctab + 908, 294)

-- i32 (ptr, ptr, i32)
function luaD_precall(a0: ptr, a1: ptr, a2: number): number
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: boolean, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: number, v11: boolean, v12: ptr, v13: ptr, v14: boolean, v15: ptr, v16: ptr, v17lo: number, v17hi: number, v18: ptr, v19: number, v20: ptr, v21: boolean, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26lo: number, v26hi: number, v27lo: number, v27hi: number, v28lo: number, v28hi: number, v29: boolean, v30: ptr, v31: number, v32: boolean, v33: number, v34: number, v35: number, v36: ptr, v37: ptr, v38lo: number, v38hi: number, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44lo: number, v44hi: number, v45: number, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52lo: number, v52hi: number, v53lo: number, v53hi: number, v54lo: number, v54hi: number, v55: ptr, v56: ptr, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: number, v62: boolean, v63: ptr, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69lo: number, v69hi: number, v70lo: number, v70hi: number, v71lo: number, v71hi: number, v72: ptr, v73: number, v74: number, v75: number, v76lo: number, v76hi: number, v77: boolean, v78: ptr, v79: number, v80: boolean, v81: number, v82: number, v83: number, v84: ptr, v85: ptr, v86: ptr, v87: ptr, v88: number, v89: boolean, v90: ptr, v91: ptr, v92: ptr, v93: number, v94lo: number, v94hi: number, v95: ptr, v96: boolean, v97: ptr, v98lo: number, v98hi: number, v99lo: number, v99hi: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 120
			_msp += (-_msp) % 8
			v1 = _msp
			_msp += 120
			v2 = (a1 + 8)
			v3 = mread("u32", v2)
			v4 = (v3 == 6)
			if v4 then
				_dispatchPc = 9
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v6 = luaT_gettmbyobj(a0, a1, 16)
			v7 = (a0 + 64)
			v8 = mread("ptr", v7)
			v9 = (v6 + 8)
			v10 = mread("u32", v9)
			v11 = (v10 == 6)
			if v11 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			luaG_typeerror(a0, a1, _str_5)
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v12 = (a0 + 16)
			v13 = mread("ptr", v12)
			v14 = (v13 > a1)
			if v14 then
				v15 = v13
				_dispatchPc = 4
			else
				v23 = v13
				_dispatchPc = 6
			end
		elseif _dispatchPc == 4 then
			v16 = (v15 - 16)
			v17lo, v17hi = mread("u32", v16), mread("u32", (v16 + 4))
			mwrite("u32", v15, v17lo)
			mwrite("u32", (v15 + 4), v17hi)
			v18 = (v15 - 8)
			v19 = mread("u32", v18)
			v20 = (v15 + 8)
			mwrite("u32", v20, v19)
			v21 = (v16 > a1)
			if v21 then
				v15 = v16
				_dispatchPc = 4
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v22 = mread("ptr", v12)
			v23 = v22
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v24 = (a0 + 56)
			v25 = mread("ptr", v24)
			v26lo, v26hi = v25, 0
			v27lo, v27hi = v23, 0
			v28lo, v28hi = bit32.band(v26lo - v27lo, 0xFFFFFFFF), bit32.band(v26hi - v27hi - (v26lo < v27lo and 1 or 0), 0xFFFFFFFF)
			v29 = (bit32.bxor(v28hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v28hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v28lo < 17))
			if v29 then
				_dispatchPc = 7
			else
				v37 = v23
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			v30 = (a0 + 88)
			v31 = mread("u32", v30)
			v32 = ((bit32.bxor(v31, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
			v33 = bit32.band((v31 + 1), 4294967295)
			v34 = bit32.band(bit32.lshift(v31, 1), 4294967295)
			v35 = (if v32 then v33 else v34)
			luaD_reallocstack(a0, v35)
			v36 = mread("ptr", v12)
			v37 = v36
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			v38lo, v38hi = a1, 0
			v39lo, v39hi = v8, 0
			v40lo, v40hi = bit32.band(v38lo - v39lo, 0xFFFFFFFF), bit32.band(v38hi - v39hi - (v38lo < v39lo and 1 or 0), 0xFFFFFFFF)
			v41 = (v37 + 16)
			mwrite("ptr", v12, v41)
			v42 = mread("ptr", v7)
			v43 = (v42 + (bit32.bxor(v40lo, 2147483648) - 2147483648))
			v44lo, v44hi = mread("u32", v6), mread("u32", (v6 + 4))
			mwrite("u32", v43, v44lo)
			mwrite("u32", (v43 + 4), v44hi)
			v45 = mread("u32", v9)
			v46 = (v43 + 8)
			mwrite("u32", v46, v45)
			v47 = v44lo
			v48, v49 = v47, v43
			_dispatchPc = 10
		elseif _dispatchPc == 9 then
			v5 = mread("ptr", a1)
			v48, v49 = v5, a1
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			v50 = (a0 + 64)
			v51 = mread("ptr", v50)
			v52lo, v52hi = v49, 0
			v53lo, v53hi = v51, 0
			v54lo, v54hi = bit32.band(v52lo - v53lo, 0xFFFFFFFF), bit32.band(v52hi - v53hi - (v52lo < v53lo and 1 or 0), 0xFFFFFFFF)
			v55 = (a0 + 48)
			v56 = mread("ptr", v55)
			v57 = (a0 + 40)
			v58 = mread("ptr", v57)
			v59 = (v58 + 24)
			mwrite("ptr", v59, v56)
			v60 = (v48 + 10)
			v61 = mread("u8", v60)
			v62 = (v61 == 0)
			if v62 then
				_dispatchPc = 24
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			__v[626] = (a0 + 56)
			__v[628] = mread("ptr", __v[626])
			__v[630] = (a0 + 16)
			__v[632] = mread("ptr", __v[630])
			__v[634], __v[635] = __v[628], 0
			__v[636], __v[637] = __v[632], 0
			__v[638], __v[639] = bit32.band(__v[634] - __v[636], 0xFFFFFFFF), bit32.band(__v[635] - __v[637] - (__v[634] < __v[636] and 1 or 0), 0xFFFFFFFF)
			__v[640] = (bit32.bxor(__v[639], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[639], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[638] < 321))
			if __v[640] then
				_dispatchPc = 12
			else
				__v[656] = v58
				_dispatchPc = 13
			end
		elseif _dispatchPc == 12 then
			__v[642] = (a0 + 88)
			__v[644] = mread("u32", __v[642])
			__v[646] = ((bit32.bxor(__v[644], 2147483648) - 2147483648) < (bit32.bxor(20, 2147483648) - 2147483648))
			__v[648] = bit32.band((__v[644] + 20), 4294967295)
			__v[650] = bit32.band(bit32.lshift(__v[644], 1), 4294967295)
			__v[652] = (if __v[646] then __v[648] else __v[650])
			luaD_reallocstack(a0, __v[652])
			__v[654] = mread("ptr", v57)
			__v[656] = __v[654]
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			__v[658] = (a0 + 72)
			__v[660] = mread("ptr", __v[658])
			__v[662] = (__v[656] == __v[660])
			if __v[662] then
				_dispatchPc = 15
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			__v[666] = (__v[656] + 40)
			mwrite("ptr", v57, __v[666])
			__v[668] = __v[666]
			_dispatchPc = 16
		elseif _dispatchPc == 15 then
			__v[664] = growCI(a0)
			__v[668] = __v[664]
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			__v[670] = mread("ptr", v50)
			__v[672] = (__v[670] + (bit32.bxor(v54lo, 2147483648) - 2147483648))
			__v[674] = (__v[668] + 8)
			mwrite("ptr", __v[674], __v[672])
			__v[676] = (__v[672] + 16)
			mwrite("ptr", __v[668], __v[676])
			__v[678] = (a0 + 24)
			mwrite("ptr", __v[678], __v[676])
			__v[680] = mread("ptr", __v[630])
			__v[682] = (__v[680] + 320)
			__v[684] = (__v[668] + 16)
			mwrite("ptr", __v[684], __v[682])
			__v[686] = (__v[668] + 32)
			mwrite("u32", __v[686], a2)
			__v[688] = (a0 + 100)
			__v[690] = mread("u8", __v[688])
			__v[692] = bit32.band(__v[690], 1)
			__v[694] = (__v[692] == 0)
			if __v[694] then
				_dispatchPc = 22
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			__v[696] = (a0 + 112)
			__v[698] = mread("ptr", __v[696])
			__v[700] = (__v[698] == 0)
			if __v[700] then
				_dispatchPc = 22
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			__v[702] = (a0 + 101)
			__v[704] = mread("u8", __v[702])
			__v[706] = (__v[704] == 0)
			if __v[706] then
				_dispatchPc = 22
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 19 then
			__v[708], __v[709] = __v[680], 0
			__v[710], __v[711] = __v[670], 0
			__v[712], __v[713] = bit32.band(__v[708] - __v[710], 0xFFFFFFFF), bit32.band(__v[709] - __v[711] - (__v[708] < __v[710] and 1 or 0), 0xFFFFFFFF)
			__v[714] = mread("ptr", v57)
			__v[716] = (__v[714] + 16)
			__v[718] = mread("ptr", __v[716])
			__v[720], __v[721] = __v[718], 0
			__v[722], __v[723] = bit32.band(__v[720] - __v[710], 0xFFFFFFFF), bit32.band(__v[721] - __v[711] - (__v[720] < __v[710] and 1 or 0), 0xFFFFFFFF)
			llvm_lifetime_start_p0(v0)
			mwrite("u32", v0, 0)
			__v[724] = (v0 + 40)
			mwrite("u32", __v[724], 4294967295)
			__v[726] = (a0 + 80)
			__v[728] = mread("ptr", __v[726])
			__v[730], __v[731] = __v[714], 0
			__v[732], __v[733] = __v[728], 0
			__v[734], __v[735] = bit32.band(__v[730] - __v[732], 0xFFFFFFFF), bit32.band(__v[731] - __v[733] - (__v[730] < __v[732] and 1 or 0), 0xFFFFFFFF)
			__v[736], __v[737] = _i64_sdiv(__v[734], __v[735], 40, 0)
			__v[738] = bit32.band(__v[736], 4294967295)
			__v[740] = (v0 + 116)
			mwrite("u32", __v[740], __v[738])
			__v[742] = mread("ptr", __v[626])
			__v[744], __v[745] = __v[742], 0
			__v[746], __v[747] = bit32.band(__v[744] - __v[708], 0xFFFFFFFF), bit32.band(__v[745] - __v[709] - (__v[744] < __v[708] and 1 or 0), 0xFFFFFFFF)
			__v[748] = (bit32.bxor(__v[747], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[747], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[746] < 321))
			if __v[748] then
				_dispatchPc = 20
			else
				__v[766], __v[768] = __v[714], __v[680]
				_dispatchPc = 21
			end
		elseif _dispatchPc == 20 then
			__v[750] = (a0 + 88)
			__v[752] = mread("u32", __v[750])
			__v[754] = ((bit32.bxor(__v[752], 2147483648) - 2147483648) < (bit32.bxor(20, 2147483648) - 2147483648))
			__v[756] = bit32.band((__v[752] + 20), 4294967295)
			__v[758] = bit32.band(bit32.lshift(__v[752], 1), 4294967295)
			__v[760] = (if __v[754] then __v[756] else __v[758])
			luaD_reallocstack(a0, __v[760])
			__v[762] = mread("ptr", __v[630])
			__v[764] = mread("ptr", v57)
			__v[766], __v[768] = __v[764], __v[762]
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			__v[770] = (__v[768] + 320)
			__v[772] = (__v[766] + 16)
			mwrite("ptr", __v[772], __v[770])
			mwrite("u8", __v[702], 0)
			_functab[__v[698]](a0, v0)
			mwrite("u8", __v[702], 1)
			__v[774] = mread("ptr", v50)
			__v[776] = (__v[774] + (bit32.bxor(__v[722], 2147483648) - 2147483648))
			__v[778] = mread("ptr", v57)
			__v[780] = (__v[778] + 16)
			mwrite("ptr", __v[780], __v[776])
			__v[782] = (__v[774] + (bit32.bxor(__v[712], 2147483648) - 2147483648))
			mwrite("ptr", __v[630], __v[782])
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			__v[784] = mread("ptr", v57)
			__v[786] = (__v[784] + 8)
			__v[788] = mread("ptr", __v[786])
			__v[790] = mread("ptr", __v[788])
			__v[792] = (__v[790] + 32)
			__v[794] = mread("ptr", __v[792])
			__v[796] = _functab[__v[794]](a0)
			__v[798] = ((bit32.bxor(__v[796], 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[798] then
				__v[810] = 2
				_dispatchPc = 65
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			__v[800] = mread("ptr", __v[630])
			__v[802], __v[803] = __v[796], 0
			__v[804], __v[805] = bit32.band(0 - __v[802], 0xFFFFFFFF), bit32.band(0 - __v[803] - (0 < __v[802] and 1 or 0), 0xFFFFFFFF)
			__v[806] = (__v[800] + (bit32.bxor(__v[804], 2147483648) - 2147483648) * 16)
			__v[808] = luaD_poscall(a0, __v[806])
			__v[810] = 1
			_dispatchPc = 65
		elseif _dispatchPc == 24 then
			v63 = (v48 + 32)
			v64 = mread("ptr", v63)
			v65 = (a0 + 56)
			v66 = mread("ptr", v65)
			v67 = (a0 + 16)
			v68 = mread("ptr", v67)
			v69lo, v69hi = v66, 0
			v70lo, v70hi = v68, 0
			v71lo, v71hi = bit32.band(v69lo - v70lo, 0xFFFFFFFF), bit32.band(v69hi - v70hi - (v69lo < v70lo and 1 or 0), 0xFFFFFFFF)
			v72 = (v64 + 115)
			v73 = mread("u8", v72)
			v74 = v73
			v75 = bit32.band(bit32.lshift(v74, 4), 4294967295)
			v76lo, v76hi = v75, 0
			v77 = (bit32.bxor(v71hi, 0x80000000) > bit32.bxor(v76hi, 0x80000000) or (bit32.bxor(v71hi, 0x80000000) == bit32.bxor(v76hi, 0x80000000) and v71lo > v76lo))
			if v77 then
				v85 = v51
				_dispatchPc = 26
			else
				_dispatchPc = 25
			end
		elseif _dispatchPc == 25 then
			v78 = (a0 + 88)
			v79 = mread("u32", v78)
			v80 = ((bit32.bxor(v79, 2147483648) - 2147483648) < (bit32.bxor(v74, 2147483648) - 2147483648))
			v81 = bit32.band((v79 + v74), 4294967295)
			v82 = bit32.band(bit32.lshift(v79, 1), 4294967295)
			v83 = (if v80 then v81 else v82)
			luaD_reallocstack(a0, v83)
			v84 = mread("ptr", v50)
			v85 = v84
			_dispatchPc = 26
		elseif _dispatchPc == 26 then
			v86 = (v85 + (bit32.bxor(v54lo, 2147483648) - 2147483648))
			v87 = (v64 + 114)
			v88 = mread("u8", v87)
			v89 = (v88 == 0)
			if v89 then
				_dispatchPc = 51
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 27 then
			v97 = mread("ptr", v67)
			v98lo, v98hi = v97, 0
			v99lo, v99hi = v86, 0
			__v[200], __v[201] = bit32.band(v98lo - v99lo, 0xFFFFFFFF), bit32.band(v98hi - v99hi - (v98lo < v99lo and 1 or 0), 0xFFFFFFFF)
			__v[202], __v[203] = _i64_lshr(__v[200], __v[201], 4)
			__v[204] = bit32.band(__v[202], 4294967295)
			__v[206] = bit32.band((__v[204] + 4294967295), 4294967295)
			__v[208] = (v64 + 113)
			__v[210] = mread("u8", __v[208])
			__v[212] = __v[210]
			__v[214] = ((bit32.bxor(__v[204], 2147483648) - 2147483648) > (bit32.bxor(__v[212], 2147483648) - 2147483648))
			if __v[214] then
				__v[278], __v[280] = v97, __v[206]
				_dispatchPc = 33
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 28 then
			__v[216] = bit32.band((__v[212] + 1), 4294967295)
			__v[218] = bit32.band((__v[216] - __v[204]), 4294967295)
			__v[220] = bit32.band((__v[212] - __v[204]), 4294967295)
			__v[222] = bit32.band(__v[218], 7)
			__v[224] = (__v[222] == 0)
			if __v[224] then
				__v[242], __v[244], __v[246] = nil, v97, __v[206]
				_dispatchPc = 30
			else
				__v[226], __v[228], __v[230] = v97, __v[206], 0
				_dispatchPc = 29
			end
		elseif _dispatchPc == 29 then
			__v[232] = (__v[226] + 16)
			__v[234] = (__v[226] + 8)
			mwrite("u32", __v[234], 0)
			__v[236] = bit32.band((__v[228] + 1), 4294967295)
			__v[238] = bit32.band((__v[230] + 1), 4294967295)
			__v[240] = (__v[238] == __v[222])
			if __v[240] then
				__v[242], __v[244], __v[246] = __v[232], __v[232], __v[236]
				_dispatchPc = 30
			else
				__v[226], __v[228], __v[230] = __v[232], __v[236], __v[238]
				_dispatchPc = 29
			end
		elseif _dispatchPc == 30 then
			__v[248] = (__v[220] < 7)
			if __v[248] then
				__v[276] = __v[242]
				_dispatchPc = 32
			else
				__v[250], __v[252] = __v[244], __v[246]
				_dispatchPc = 31
			end
		elseif _dispatchPc == 31 then
			__v[254] = (__v[250] + 8)
			mwrite("u32", __v[254], 0)
			__v[256] = (__v[250] + 24)
			mwrite("u32", __v[256], 0)
			__v[258] = (__v[250] + 40)
			mwrite("u32", __v[258], 0)
			__v[260] = (__v[250] + 56)
			mwrite("u32", __v[260], 0)
			__v[262] = (__v[250] + 72)
			mwrite("u32", __v[262], 0)
			__v[264] = (__v[250] + 88)
			mwrite("u32", __v[264], 0)
			__v[266] = (__v[250] + 104)
			mwrite("u32", __v[266], 0)
			__v[268] = (__v[250] + 128)
			__v[270] = (__v[250] + 120)
			mwrite("u32", __v[270], 0)
			__v[272] = bit32.band((__v[252] + 8), 4294967295)
			__v[274] = (__v[272] == __v[212])
			if __v[274] then
				__v[276] = __v[268]
				_dispatchPc = 32
			else
				__v[250], __v[252] = __v[268], __v[272]
				_dispatchPc = 31
			end
		elseif _dispatchPc == 32 then
			mwrite("ptr", v67, __v[276])
			__v[278], __v[280] = __v[276], __v[212]
			_dispatchPc = 33
		elseif _dispatchPc == 33 then
			__v[282] = bit32.band(v88, 4)
			__v[284] = (__v[282] == 0)
			if __v[284] then
				__v[378], __v[380] = __v[278], 0
				_dispatchPc = 42
			else
				_dispatchPc = 34
			end
		elseif _dispatchPc == 34 then
			__v[286] = bit32.band((__v[280] - __v[212]), 4294967295)
			__v[288] = (a0 + 32)
			__v[290] = mread("ptr", __v[288])
			__v[292] = (__v[290] + 120)
			__v[294], __v[295] = mread("u32", __v[292]), mread("u32", (__v[292] + 4))
			__v[296] = (__v[290] + 112)
			__v[298], __v[299] = mread("u32", __v[296]), mread("u32", (__v[296] + 4))
			__v[300] = (__v[295] < __v[299] or (__v[295] == __v[299] and __v[294] < __v[298]))
			if __v[300] then
				__v[304] = __v[278]
				_dispatchPc = 36
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			luaC_step(a0)
			__v[302] = mread("ptr", v67)
			__v[304] = __v[302]
			_dispatchPc = 36
		elseif _dispatchPc == 36 then
			__v[306] = mread("ptr", v65)
			__v[308], __v[309] = __v[306], 0
			__v[310], __v[311] = __v[304], 0
			__v[312], __v[313] = bit32.band(__v[308] - __v[310], 0xFFFFFFFF), bit32.band(__v[309] - __v[311] - (__v[308] < __v[310] and 1 or 0), 0xFFFFFFFF)
			__v[314] = mread("u8", v72)
			__v[316] = __v[314]
			__v[318] = bit32.band(bit32.lshift(__v[316], 4), 4294967295)
			__v[320], __v[321] = __v[318], 0
			__v[322] = (bit32.bxor(__v[313], 0x80000000) > bit32.bxor(__v[321], 0x80000000) or (bit32.bxor(__v[313], 0x80000000) == bit32.bxor(__v[321], 0x80000000) and __v[312] > __v[320]))
			if __v[322] then
				_dispatchPc = 38
			else
				_dispatchPc = 37
			end
		elseif _dispatchPc == 37 then
			__v[324] = (a0 + 88)
			__v[326] = mread("u32", __v[324])
			__v[328] = ((bit32.bxor(__v[326], 2147483648) - 2147483648) < (bit32.bxor(__v[316], 2147483648) - 2147483648))
			__v[330] = bit32.band((__v[326] + __v[316]), 4294967295)
			__v[332] = bit32.band(bit32.lshift(__v[326], 1), 4294967295)
			__v[334] = (if __v[328] then __v[330] else __v[332])
			luaD_reallocstack(a0, __v[334])
			_dispatchPc = 38
		elseif _dispatchPc == 38 then
			__v[336] = luaH_new(a0, __v[286], 1)
			__v[338] = ((bit32.bxor(__v[286], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[338] then
				_dispatchPc = 39
			else
				_dispatchPc = 41
			end
		elseif _dispatchPc == 39 then
			__v[340], __v[341] = __v[286], 0
			__v[342], __v[343] = bit32.band(0 - __v[340], 0xFFFFFFFF), bit32.band(0 - __v[341] - (0 < __v[340] and 1 or 0), 0xFFFFFFFF)
			__v[344], __v[345] = 0, 0
			_dispatchPc = 40
		elseif _dispatchPc == 40 then
			__v[346] = mread("ptr", v67)
			__v[348] = (__v[346] + (bit32.bxor(__v[342], 2147483648) - 2147483648) * 16)
			__v[350] = (__v[348] + (bit32.bxor(__v[344], 2147483648) - 2147483648) * 16)
			__v[352], __v[353] = bit32.band(__v[344] + 1, 0xFFFFFFFF), bit32.band(__v[345] + 0 + (__v[344] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[354] = bit32.band(__v[352], 4294967295)
			__v[356] = luaH_setnum(a0, __v[336], __v[354])
			__v[358], __v[359] = mread("u32", __v[350]), mread("u32", (__v[350] + 4))
			mwrite("u32", __v[356], __v[358])
			mwrite("u32", (__v[356] + 4), __v[359])
			__v[360] = (__v[350] + 8)
			__v[362] = mread("u32", __v[360])
			__v[364] = (__v[356] + 8)
			mwrite("u32", __v[364], __v[362])
			__v[366] = (__v[352] == __v[340] and __v[353] == __v[341])
			if __v[366] then
				_dispatchPc = 41
			else
				__v[344], __v[345] = __v[352], __v[353]
				_dispatchPc = 40
			end
		elseif _dispatchPc == 41 then
			__v[368] = luaS_newlstr(a0, _str_6, 1, 0)
			__v[370] = luaH_setstr(a0, __v[336], __v[368])
			__v[372] = (bit32.bxor(__v[286], 2147483648) - 2147483648)
			mwrite("f64", __v[370], __v[372])
			__v[374] = (__v[370] + 8)
			mwrite("u32", __v[374], 3)
			__v[376] = mread("ptr", v67)
			__v[378], __v[380] = __v[376], __v[336]
			_dispatchPc = 42
		elseif _dispatchPc == 42 then
			__v[382], __v[383] = __v[280], 0
			__v[384], __v[385] = bit32.band(0 - __v[382], 0xFFFFFFFF), bit32.band(0 - __v[383] - (0 < __v[382] and 1 or 0), 0xFFFFFFFF)
			__v[386] = (__v[378] + (bit32.bxor(__v[384], 2147483648) - 2147483648) * 16)
			__v[388] = (__v[210] == 0)
			if __v[388] then
				_dispatchPc = 48
			else
				_dispatchPc = 43
			end
		elseif _dispatchPc == 43 then
			__v[390], __v[391] = __v[210], 0
			__v[392], __v[393] = bit32.band(__v[390], 1), bit32.band(__v[391], 0)
			__v[394] = (__v[210] == 1)
			if __v[394] then
				__v[440], __v[441] = 0, 0
				_dispatchPc = 47
			else
				_dispatchPc = 44
			end
		elseif _dispatchPc == 44 then
			__v[396], __v[397] = bit32.band(__v[390], 254), bit32.band(__v[391], 0)
			__v[398], __v[399], __v[400], __v[401] = 0, 0, 0, 0
			_dispatchPc = 45
		elseif _dispatchPc == 45 then
			__v[402] = (__v[386] + (bit32.bxor(__v[398], 2147483648) - 2147483648) * 16)
			__v[404] = mread("ptr", v67)
			__v[406] = (__v[404] + 16)
			mwrite("ptr", v67, __v[406])
			__v[408], __v[409] = mread("u32", __v[402]), mread("u32", (__v[402] + 4))
			mwrite("u32", __v[404], __v[408])
			mwrite("u32", (__v[404] + 4), __v[409])
			__v[410] = (__v[402] + 8)
			__v[412] = mread("u32", __v[410])
			__v[414] = (__v[404] + 8)
			mwrite("u32", __v[414], __v[412])
			mwrite("u32", __v[410], 0)
			__v[416] = (__v[386] + (bit32.bxor(__v[398], 2147483648) - 2147483648) * 16)
			__v[418] = (__v[416] + 16)
			__v[420] = mread("ptr", v67)
			__v[422] = (__v[420] + 16)
			mwrite("ptr", v67, __v[422])
			__v[424], __v[425] = mread("u32", __v[418]), mread("u32", (__v[418] + 4))
			mwrite("u32", __v[420], __v[424])
			mwrite("u32", (__v[420] + 4), __v[425])
			__v[426] = (__v[416] + 24)
			__v[428] = mread("u32", __v[426])
			__v[430] = (__v[420] + 8)
			mwrite("u32", __v[430], __v[428])
			mwrite("u32", __v[426], 0)
			__v[432], __v[433] = bit32.band(__v[398] + 2, 0xFFFFFFFF), bit32.band(__v[399] + 0 + (__v[398] + 2 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[434], __v[435] = bit32.band(__v[400] + 2, 0xFFFFFFFF), bit32.band(__v[401] + 0 + (__v[400] + 2 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[436] = (__v[434] == __v[396] and __v[435] == __v[397])
			if __v[436] then
				_dispatchPc = 46
			else
				__v[398], __v[399], __v[400], __v[401] = __v[432], __v[433], __v[434], __v[435]
				_dispatchPc = 45
			end
		elseif _dispatchPc == 46 then
			__v[438] = (__v[392] == 0 and __v[393] == 0)
			if __v[438] then
				_dispatchPc = 48
			else
				__v[440], __v[441] = __v[432], __v[433]
				_dispatchPc = 47
			end
		elseif _dispatchPc == 47 then
			__v[442] = (bit32.band(__v[210], 1) ~= 0)
			llvm_assume(__v[442])
			__v[444] = (__v[386] + (bit32.bxor(__v[440], 2147483648) - 2147483648) * 16)
			__v[446] = mread("ptr", v67)
			__v[448] = (__v[446] + 16)
			mwrite("ptr", v67, __v[448])
			__v[450], __v[451] = mread("u32", __v[444]), mread("u32", (__v[444] + 4))
			mwrite("u32", __v[446], __v[450])
			mwrite("u32", (__v[446] + 4), __v[451])
			__v[452] = (__v[444] + 8)
			__v[454] = mread("u32", __v[452])
			__v[456] = (__v[446] + 8)
			mwrite("u32", __v[456], __v[454])
			mwrite("u32", __v[452], 0)
			_dispatchPc = 48
		elseif _dispatchPc == 48 then
			__v[458] = (__v[380] == 0)
			if __v[458] then
				_dispatchPc = 50
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 49 then
			__v[460] = mread("ptr", v67)
			__v[462] = (__v[460] + 16)
			mwrite("ptr", v67, __v[462])
			mwrite("ptr", __v[460], __v[380])
			__v[464] = (__v[460] + 8)
			mwrite("u32", __v[464], 5)
			_dispatchPc = 50
		elseif _dispatchPc == 50 then
			__v[466] = mread("ptr", v50)
			__v[468] = (__v[466] + (bit32.bxor(v54lo, 2147483648) - 2147483648))
			__v[470], __v[472] = __v[378], __v[468]
			_dispatchPc = 53
		elseif _dispatchPc == 51 then
			v90 = (v86 + 16)
			v91 = mread("ptr", v67)
			v92 = (v64 + 113)
			v93 = mread("u8", v92)
			v94lo, v94hi = v93, 0
			v95 = (v90 + (bit32.bxor(v94lo, 2147483648) - 2147483648) * 16)
			v96 = (v91 > v95)
			if v96 then
				_dispatchPc = 52
			else
				__v[470], __v[472] = v90, v86
				_dispatchPc = 53
			end
		elseif _dispatchPc == 52 then
			mwrite("ptr", v67, v95)
			__v[470], __v[472] = v90, v86
			_dispatchPc = 53
		elseif _dispatchPc == 53 then
			__v[474] = mread("ptr", v57)
			__v[476] = (a0 + 72)
			__v[478] = mread("ptr", __v[476])
			__v[480] = (__v[474] == __v[478])
			if __v[480] then
				_dispatchPc = 55
			else
				_dispatchPc = 54
			end
		elseif _dispatchPc == 54 then
			__v[484] = (__v[474] + 40)
			mwrite("ptr", v57, __v[484])
			__v[486] = __v[484]
			_dispatchPc = 56
		elseif _dispatchPc == 55 then
			__v[482] = growCI(a0)
			__v[486] = __v[482]
			_dispatchPc = 56
		elseif _dispatchPc == 56 then
			__v[488] = (__v[486] + 8)
			mwrite("ptr", __v[488], __v[472])
			mwrite("ptr", __v[486], __v[470])
			__v[490] = (a0 + 24)
			mwrite("ptr", __v[490], __v[470])
			__v[492] = mread("u8", v72)
			__v[494], __v[495] = __v[492], 0
			__v[496] = (__v[470] + (bit32.bxor(__v[494], 2147483648) - 2147483648) * 16)
			__v[498] = (__v[486] + 16)
			mwrite("ptr", __v[498], __v[496])
			__v[500] = (v64 + 24)
			__v[502] = mread("ptr", __v[500])
			mwrite("ptr", v55, __v[502])
			__v[504] = (__v[486] + 36)
			mwrite("u32", __v[504], 0)
			__v[506] = (__v[486] + 32)
			mwrite("u32", __v[506], a2)
			__v[508] = mread("ptr", v67)
			__v[510] = (__v[508] < __v[496])
			if __v[510] then
				__v[512] = __v[508]
				_dispatchPc = 57
			else
				_dispatchPc = 58
			end
		elseif _dispatchPc == 57 then
			__v[514] = (__v[512] + 8)
			mwrite("u32", __v[514], 0)
			__v[516] = (__v[512] + 16)
			__v[518] = (__v[516] < __v[496])
			if __v[518] then
				__v[512] = __v[516]
				_dispatchPc = 57
			else
				_dispatchPc = 58
			end
		elseif _dispatchPc == 58 then
			mwrite("ptr", v67, __v[496])
			__v[520] = (a0 + 100)
			__v[522] = mread("u8", __v[520])
			__v[524] = bit32.band(__v[522], 1)
			__v[526] = (__v[524] == 0)
			if __v[526] then
				__v[810] = 0
				_dispatchPc = 65
			else
				_dispatchPc = 59
			end
		elseif _dispatchPc == 59 then
			__v[528] = (__v[502] + 4)
			mwrite("ptr", v55, __v[528])
			__v[530] = (a0 + 112)
			__v[532] = mread("ptr", __v[530])
			__v[534] = (__v[532] == 0)
			if __v[534] then
				__v[622] = __v[528]
				_dispatchPc = 64
			else
				_dispatchPc = 60
			end
		elseif _dispatchPc == 60 then
			__v[536] = (a0 + 101)
			__v[538] = mread("u8", __v[536])
			__v[540] = (__v[538] == 0)
			if __v[540] then
				__v[622] = __v[528]
				_dispatchPc = 64
			else
				_dispatchPc = 61
			end
		elseif _dispatchPc == 61 then
			__v[542] = mread("ptr", v50)
			__v[544], __v[545] = __v[496], 0
			__v[546], __v[547] = __v[542], 0
			__v[548], __v[549] = bit32.band(__v[544] - __v[546], 0xFFFFFFFF), bit32.band(__v[545] - __v[547] - (__v[544] < __v[546] and 1 or 0), 0xFFFFFFFF)
			__v[550] = mread("ptr", v57)
			__v[552] = (__v[550] + 16)
			__v[554] = mread("ptr", __v[552])
			__v[556], __v[557] = __v[554], 0
			__v[558], __v[559] = bit32.band(__v[556] - __v[546], 0xFFFFFFFF), bit32.band(__v[557] - __v[547] - (__v[556] < __v[546] and 1 or 0), 0xFFFFFFFF)
			llvm_lifetime_start_p0(v1)
			mwrite("u32", v1, 0)
			__v[560] = (v1 + 40)
			mwrite("u32", __v[560], 4294967295)
			__v[562] = (a0 + 80)
			__v[564] = mread("ptr", __v[562])
			__v[566], __v[567] = __v[550], 0
			__v[568], __v[569] = __v[564], 0
			__v[570], __v[571] = bit32.band(__v[566] - __v[568], 0xFFFFFFFF), bit32.band(__v[567] - __v[569] - (__v[566] < __v[568] and 1 or 0), 0xFFFFFFFF)
			__v[572], __v[573] = _i64_sdiv(__v[570], __v[571], 40, 0)
			__v[574] = bit32.band(__v[572], 4294967295)
			__v[576] = (v1 + 116)
			mwrite("u32", __v[576], __v[574])
			__v[578] = mread("ptr", v65)
			__v[580], __v[581] = __v[578], 0
			__v[582], __v[583] = bit32.band(__v[580] - __v[544], 0xFFFFFFFF), bit32.band(__v[581] - __v[545] - (__v[580] < __v[544] and 1 or 0), 0xFFFFFFFF)
			__v[584] = (bit32.bxor(__v[583], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[583], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[582] < 321))
			if __v[584] then
				_dispatchPc = 62
			else
				__v[602], __v[604] = __v[550], __v[496]
				_dispatchPc = 63
			end
		elseif _dispatchPc == 62 then
			__v[586] = (a0 + 88)
			__v[588] = mread("u32", __v[586])
			__v[590] = ((bit32.bxor(__v[588], 2147483648) - 2147483648) < (bit32.bxor(20, 2147483648) - 2147483648))
			__v[592] = bit32.band((__v[588] + 20), 4294967295)
			__v[594] = bit32.band(bit32.lshift(__v[588], 1), 4294967295)
			__v[596] = (if __v[590] then __v[592] else __v[594])
			luaD_reallocstack(a0, __v[596])
			__v[598] = mread("ptr", v67)
			__v[600] = mread("ptr", v57)
			__v[602], __v[604] = __v[600], __v[598]
			_dispatchPc = 63
		elseif _dispatchPc == 63 then
			__v[606] = (__v[604] + 320)
			__v[608] = (__v[602] + 16)
			mwrite("ptr", __v[608], __v[606])
			mwrite("u8", __v[536], 0)
			_functab[__v[532]](a0, v1)
			mwrite("u8", __v[536], 1)
			__v[610] = mread("ptr", v50)
			__v[612] = (__v[610] + (bit32.bxor(__v[558], 2147483648) - 2147483648))
			__v[614] = mread("ptr", v57)
			__v[616] = (__v[614] + 16)
			mwrite("ptr", __v[616], __v[612])
			__v[618] = (__v[610] + (bit32.bxor(__v[548], 2147483648) - 2147483648))
			mwrite("ptr", v67, __v[618])
			llvm_lifetime_end_p0(v1)
			__v[620] = mread("ptr", v55)
			__v[622] = __v[620]
			_dispatchPc = 64
		elseif _dispatchPc == 64 then
			__v[624] = (__v[622] - 4)
			mwrite("ptr", v55, __v[624])
			__v[810] = 0
			_dispatchPc = 65
		elseif _dispatchPc == 65 then
			return __v[810]
		end
	end
end
_functab[295] = luaD_precall
mwrite("u32", _mfunctab + 912, 295)

-- ptr (ptr)
function growCI(a0: ptr): ptr
	local v0: ptr, v1: number, v2: boolean, v3: number, v4: ptr, v5: ptr, v6: boolean, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10lo: number, v10hi: number, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: ptr, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20lo: number, v20hi: number, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: boolean, v26: ptr, v27: ptr, v28: ptr
	v0 = (a0 + 92)
	v1 = mread("u32", v0)
	v2 = ((bit32.bxor(v1, 2147483648) - 2147483648) > (bit32.bxor(20000, 2147483648) - 2147483648))
	if v2 then
		luaD_throw(a0, 5)
		--   unreachable
	else
		v3 = bit32.band(bit32.lshift(v1, 1), 4294967295)
		v4 = (a0 + 80)
		v5 = mread("ptr", v4)
		v6 = ((bit32.bxor(v1, 2147483648) - 2147483648) > (bit32.bxor(4294967295, 2147483648) - 2147483648))
		if v6 then
			v7lo, v7hi = v1, 0
			v8lo, v8hi = _i64_mul(v7lo, v7hi, 40, 0)
			v9lo, v9hi = v3, 0
			v10lo, v10hi = _i64_mul(v9lo, v9hi, 40, 0)
			v11 = luaM_realloc_(a0, v5, v8lo, v8hi, v10lo, v10hi)
			v14lo, v14hi, v15 = v9lo, v9hi, v11
		else
			v12 = luaM_toobig(a0)
			v13lo, v13hi = v3, bit32.arshift(v3, 31)
			v14lo, v14hi, v15 = v13lo, v13hi, v12
		end
		mwrite("ptr", v4, v15)
		mwrite("u32", v0, v3)
		v16 = (a0 + 40)
		v17 = mread("ptr", v16)
		v18lo, v18hi = v17, 0
		v19lo, v19hi = v5, 0
		v20lo, v20hi = bit32.band(v18lo - v19lo, 0xFFFFFFFF), bit32.band(v18hi - v19hi - (v18lo < v19lo and 1 or 0), 0xFFFFFFFF)
		v21 = (v15 + (bit32.bxor(v20lo, 2147483648) - 2147483648))
		mwrite("ptr", v16, v21)
		v22 = (v15 + (bit32.bxor(v14lo, 2147483648) - 2147483648) * 40)
		v23 = (v22 - 40)
		v24 = (a0 + 72)
		mwrite("ptr", v24, v23)
		v25 = ((bit32.bxor(v1, 2147483648) - 2147483648) > (bit32.bxor(10000, 2147483648) - 2147483648))
		if v25 then
			luaG_runerror(a0, _str_7)
			v26 = mread("ptr", v16)
			v27 = v26
		else
			v27 = v21
		end
		v28 = (v27 + 40)
		mwrite("ptr", v16, v28)
		return v28
	end
end
_functab[296] = growCI
mwrite("u32", _mfunctab + 916, 296)

-- i32 (ptr, ptr)
function luaD_poscall(a0: ptr, a1: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: number, v5: boolean, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: boolean, v13: ptr, v14: number, v15: boolean, v16: ptr, v17: ptr, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20lo: number, v20hi: number, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25lo: number, v25hi: number, v26lo: number, v26hi: number, v27: ptr, v28: ptr, v29: ptr, v30lo: number, v30hi: number, v31lo: number, v31hi: number, v32lo: number, v32hi: number, v33lo: number, v33hi: number, v34: number, v35: ptr, v36: ptr, v37: ptr, v38lo: number, v38hi: number, v39lo: number, v39hi: number, v40: boolean, v41: ptr, v42: number, v43: boolean, v44: number, v45: number, v46: number, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: ptr, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: ptr, v65: number, v66: boolean, v67: number, v68: number, v69: boolean, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: ptr, v76: number, v77: ptr, v78: ptr, v79: ptr, v80: number, v81: number, v82: boolean, v83: ptr, v84: boolean, v85: number, v86: boolean, v87: ptr, v88lo: number, v88hi: number, v89lo: number, v89hi: number, v90lo: number, v90hi: number, v91: ptr, v92: ptr, v93lo: number, v93hi: number, v94lo: number, v94hi: number, v95: ptr, v96lo: number, v96hi: number, v97lo: number, v97hi: number, v98: boolean, v99: number
	local __v = {}
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 120
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 120
	v2 = (a0 + 100)
	v3 = mread("u8", v2)
	v4 = bit32.band(v3, 2)
	v5 = (v4 == 0)
	if v5 then
		v6 = (a0 + 40)
		v7 = mread("ptr", v6)
		__v[254], __v[256] = v7, a1
	else
		v8 = (a0 + 64)
		v9 = mread("ptr", v8)
		v10 = (a0 + 112)
		v11 = mread("ptr", v10)
		v12 = (v11 == 0)
		if v12 then
			v58 = v9
		else
			v13 = (a0 + 101)
			v14 = mread("u8", v13)
			v15 = (v14 == 0)
			if v15 then
				v58 = v9
			else
				v16 = (a0 + 16)
				v17 = mread("ptr", v16)
				v18lo, v18hi = v17, 0
				v19lo, v19hi = v9, 0
				v20lo, v20hi = bit32.band(v18lo - v19lo, 0xFFFFFFFF), bit32.band(v18hi - v19hi - (v18lo < v19lo and 1 or 0), 0xFFFFFFFF)
				v21 = (a0 + 40)
				v22 = mread("ptr", v21)
				v23 = (v22 + 16)
				v24 = mread("ptr", v23)
				v25lo, v25hi = v24, 0
				v26lo, v26hi = bit32.band(v25lo - v19lo, 0xFFFFFFFF), bit32.band(v25hi - v19hi - (v25lo < v19lo and 1 or 0), 0xFFFFFFFF)
				llvm_lifetime_start_p0(v1)
				mwrite("u32", v1, 1)
				v27 = (v1 + 40)
				mwrite("u32", v27, 4294967295)
				v28 = (a0 + 80)
				v29 = mread("ptr", v28)
				v30lo, v30hi = v22, 0
				v31lo, v31hi = v29, 0
				v32lo, v32hi = bit32.band(v30lo - v31lo, 0xFFFFFFFF), bit32.band(v30hi - v31hi - (v30lo < v31lo and 1 or 0), 0xFFFFFFFF)
				v33lo, v33hi = _i64_sdiv(v32lo, v32hi, 40, 0)
				v34 = bit32.band(v33lo, 4294967295)
				v35 = (v1 + 116)
				mwrite("u32", v35, v34)
				v36 = (a0 + 56)
				v37 = mread("ptr", v36)
				v38lo, v38hi = v37, 0
				v39lo, v39hi = bit32.band(v38lo - v18lo, 0xFFFFFFFF), bit32.band(v38hi - v18hi - (v38lo < v18lo and 1 or 0), 0xFFFFFFFF)
				v40 = (bit32.bxor(v39hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v39hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v39lo < 321))
				if v40 then
					v41 = (a0 + 88)
					v42 = mread("u32", v41)
					v43 = ((bit32.bxor(v42, 2147483648) - 2147483648) < (bit32.bxor(20, 2147483648) - 2147483648))
					v44 = bit32.band((v42 + 20), 4294967295)
					v45 = bit32.band(bit32.lshift(v42, 1), 4294967295)
					v46 = (if v43 then v44 else v45)
					luaD_reallocstack(a0, v46)
					v47 = mread("ptr", v16)
					v48 = mread("ptr", v21)
					v49, v50 = v48, v47
				else
					v49, v50 = v22, v17
				end
				v51 = (v50 + 320)
				v52 = (v49 + 16)
				mwrite("ptr", v52, v51)
				mwrite("u8", v13, 0)
				_functab[v11](a0, v1)
				mwrite("u8", v13, 1)
				v53 = mread("ptr", v8)
				v54 = (v53 + (bit32.bxor(v26lo, 2147483648) - 2147483648))
				v55 = mread("ptr", v21)
				v56 = (v55 + 16)
				mwrite("ptr", v56, v54)
				v57 = (v53 + (bit32.bxor(v20lo, 2147483648) - 2147483648))
				mwrite("ptr", v16, v57)
				llvm_lifetime_end_p0(v1)
				v58 = v53
			end
		end
		v59 = (a0 + 40)
		v60 = mread("ptr", v59)
		v61 = (v60 + 8)
		v62 = mread("ptr", v61)
		v63 = mread("ptr", v62)
		v64 = (v63 + 10)
		v65 = mread("u8", v64)
		v66 = (v65 == 0)
		if v66 then
			v67 = mread("u8", v2)
			v68 = bit32.band(v67, 2)
			v69 = (v68 == 0)
			if v69 then
				__v[242], __v[244] = v60, v58
			else
				v70 = (a0 + 101)
				v71 = (a0 + 16)
				v72 = (v0 + 40)
				v73 = (v0 + 116)
				v74 = (a0 + 56)
				v75 = (a0 + 88)
				v76, v77, v78 = v67, v58, v60
				while true do
					v79 = (v78 + 36)
					v80 = mread("u32", v79)
					v81 = bit32.band((v80 + 4294967295), 4294967295)
					mwrite("u32", v79, v81)
					v82 = (v80 == 0)
					if v82 then
						__v[242], __v[244] = v78, v77
						break
					end
					v83 = mread("ptr", v10)
					v84 = (v83 == 0)
					if v84 then
						__v[232], __v[234], __v[236] = v76, v77, v78
					else
						v85 = mread("u8", v70)
						v86 = (v85 == 0)
						if v86 then
							__v[232], __v[234], __v[236] = v76, v77, v78
						else
							v87 = mread("ptr", v71)
							v88lo, v88hi = v87, 0
							v89lo, v89hi = v77, 0
							v90lo, v90hi = bit32.band(v88lo - v89lo, 0xFFFFFFFF), bit32.band(v88hi - v89hi - (v88lo < v89lo and 1 or 0), 0xFFFFFFFF)
							v91 = (v78 + 16)
							v92 = mread("ptr", v91)
							v93lo, v93hi = v92, 0
							v94lo, v94hi = bit32.band(v93lo - v89lo, 0xFFFFFFFF), bit32.band(v93hi - v89hi - (v93lo < v89lo and 1 or 0), 0xFFFFFFFF)
							llvm_lifetime_start_p0(v0)
							mwrite("u32", v0, 4)
							mwrite("u32", v72, 4294967295)
							mwrite("u32", v73, 0)
							v95 = mread("ptr", v74)
							v96lo, v96hi = v95, 0
							v97lo, v97hi = bit32.band(v96lo - v88lo, 0xFFFFFFFF), bit32.band(v96hi - v88hi - (v96lo < v88lo and 1 or 0), 0xFFFFFFFF)
							v98 = (bit32.bxor(v97hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v97hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v97lo < 321))
							if v98 then
								v99 = mread("u32", v75)
								__v[200] = ((bit32.bxor(v99, 2147483648) - 2147483648) < (bit32.bxor(20, 2147483648) - 2147483648))
								__v[202] = bit32.band((v99 + 20), 4294967295)
								__v[204] = bit32.band(bit32.lshift(v99, 1), 4294967295)
								__v[206] = (if __v[200] then __v[202] else __v[204])
								luaD_reallocstack(a0, __v[206])
								__v[208] = mread("ptr", v71)
								__v[210] = mread("ptr", v59)
								__v[212], __v[214] = __v[210], __v[208]
							else
								__v[212], __v[214] = v78, v87
							end
							__v[216] = (__v[214] + 320)
							__v[218] = (__v[212] + 16)
							mwrite("ptr", __v[218], __v[216])
							mwrite("u8", v70, 0)
							_functab[v83](a0, v0)
							mwrite("u8", v70, 1)
							__v[220] = mread("ptr", v8)
							__v[222] = (__v[220] + (bit32.bxor(v94lo, 2147483648) - 2147483648))
							__v[224] = mread("ptr", v59)
							__v[226] = (__v[224] + 16)
							mwrite("ptr", __v[226], __v[222])
							__v[228] = (__v[220] + (bit32.bxor(v90lo, 2147483648) - 2147483648))
							mwrite("ptr", v71, __v[228])
							llvm_lifetime_end_p0(v0)
							__v[230] = mread("u8", v2)
							__v[232], __v[234], __v[236] = __v[230], __v[220], __v[224]
						end
					end
					__v[238] = bit32.band(__v[232], 2)
					__v[240] = (__v[238] == 0)
					if __v[240] then
						__v[242], __v[244] = __v[236], __v[234]
						break
					else
						v76, v77, v78 = __v[232], __v[234], __v[236]
					end
				end
			end
		else
			__v[242], __v[244] = v60, v58
		end
		__v[246], __v[247] = a1, 0
		__v[248], __v[249] = v9, 0
		__v[250], __v[251] = bit32.band(__v[246] - __v[248], 0xFFFFFFFF), bit32.band(__v[247] - __v[249] - (__v[246] < __v[248] and 1 or 0), 0xFFFFFFFF)
		__v[252] = (__v[244] + (bit32.bxor(__v[250], 2147483648) - 2147483648))
		__v[254], __v[256] = __v[242], __v[252]
	end
	__v[258] = (a0 + 40)
	__v[260] = (__v[254] - 40)
	mwrite("ptr", __v[258], __v[260])
	__v[262] = (__v[254] + 8)
	__v[264] = mread("ptr", __v[262])
	__v[266] = (__v[254] + 32)
	__v[268] = mread("u32", __v[266])
	__v[270] = mread("ptr", __v[260])
	__v[272] = (a0 + 24)
	mwrite("ptr", __v[272], __v[270])
	__v[274] = (__v[254] - 16)
	__v[276] = mread("ptr", __v[274])
	__v[278] = (a0 + 48)
	mwrite("ptr", __v[278], __v[276])
	__v[280] = (a0 + 16)
	__v[282] = (__v[268] == 0)
	if __v[282] then
		__v[372] = __v[264]
	else
		__v[284], __v[286], __v[288], __v[290] = 0, __v[256], __v[264], __v[268]
		repeat
			__v[292] = mread("ptr", __v[280])
			__v[294] = (__v[286] < __v[292])
			if __v[294] then
				__v[296] = (__v[286] + 16)
				__v[298] = (__v[288] + 16)
				__v[300], __v[301] = mread("u32", __v[286]), mread("u32", (__v[286] + 4))
				mwrite("u32", __v[288], __v[300])
				mwrite("u32", (__v[288] + 4), __v[301])
				__v[302] = (__v[286] + 8)
				__v[304] = mread("u32", __v[302])
				__v[306] = (__v[288] + 8)
				mwrite("u32", __v[306], __v[304])
				__v[308] = bit32.band((__v[290] + 4294967295), 4294967295)
				__v[310] = (__v[308] == 0)
				__v[312] = bit32.band((__v[284] + 1), 4294967295)
				if not (__v[310]) then
					__v[284], __v[286], __v[288], __v[290] = __v[312], __v[296], __v[298], __v[308]
				else
					__v[372] = __v[298]
				end
			else
				__v[314] = ((bit32.bxor(__v[290], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
				if __v[314] then
					__v[316] = bit32.band(__v[290], 7)
					__v[318] = (__v[316] == 0)
					if __v[318] then
						__v[336], __v[338], __v[340] = __v[288], __v[290], nil
					else
						__v[320], __v[322], __v[324] = __v[288], __v[290], 0
						while true do
							__v[326] = bit32.band((__v[322] + 4294967295), 4294967295)
							__v[328] = (__v[320] + 16)
							__v[330] = (__v[320] + 8)
							mwrite("u32", __v[330], 0)
							__v[332] = bit32.band((__v[324] + 1), 4294967295)
							__v[334] = (__v[332] == __v[316])
							if __v[334] then
								__v[336], __v[338], __v[340] = __v[328], __v[326], __v[328]
								break
							end
							__v[320], __v[322], __v[324] = __v[328], __v[326], __v[332]
						end
					end
					__v[342] = bit32.band((__v[284] - __v[268]), 4294967295)
					__v[344] = (__v[342] > 4294967288)
					if __v[344] then
						__v[372] = __v[340]
						break
					else
						__v[346], __v[348] = __v[336], __v[338]
						while true do
							__v[350] = (__v[346] + 8)
							mwrite("u32", __v[350], 0)
							__v[352] = (__v[346] + 24)
							mwrite("u32", __v[352], 0)
							__v[354] = (__v[346] + 40)
							mwrite("u32", __v[354], 0)
							__v[356] = (__v[346] + 56)
							mwrite("u32", __v[356], 0)
							__v[358] = (__v[346] + 72)
							mwrite("u32", __v[358], 0)
							__v[360] = (__v[346] + 88)
							mwrite("u32", __v[360], 0)
							__v[362] = (__v[346] + 104)
							mwrite("u32", __v[362], 0)
							__v[364] = bit32.band((__v[348] + 4294967288), 4294967295)
							__v[366] = (__v[346] + 128)
							__v[368] = (__v[346] + 120)
							mwrite("u32", __v[368], 0)
							__v[370] = ((bit32.bxor(__v[348], 2147483648) - 2147483648) > (bit32.bxor(8, 2147483648) - 2147483648))
							if not (__v[370]) then
								__v[372] = __v[366]
								break
							end
							__v[346], __v[348] = __v[366], __v[364]
						end
						break
					end
				else
					__v[372] = __v[288]
					break
				end
			end
		until __v[310]
	end
	mwrite("ptr", __v[280], __v[372])
	__v[374] = bit32.band((__v[268] + 1), 4294967295)
	return __v[374]
end
_functab[297] = luaD_poscall
mwrite("u32", _mfunctab + 920, 297)

-- void (ptr, ptr, i32)
function luaD_call(a0: ptr, a1: ptr, a2: number): unknown
	local v0: ptr, v1: number, v2: number, v3: boolean, v4: boolean, v5: boolean, v6: number, v7: boolean, v8: number, v9: number, v10: ptr, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15lo: number, v15hi: number, v16: boolean
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 96)
			v1 = mread("u16", v0)
			v2 = bit32.band((v1 + 1), 65535)
			mwrite("u16", v0, v2)
			v3 = (v2 > 199)
			if v3 then
				_dispatchPc = 1
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 1 then
			v4 = (v2 == 200)
			if v4 then
				_dispatchPc = 4
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v5 = (v2 > 224)
			if v5 then
				_dispatchPc = 3
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 3 then
			luaD_throw(a0, 5)
			--   unreachable
		elseif _dispatchPc == 4 then
			luaG_runerror(a0, _str_2)
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v6 = luaD_precall(a0, a1, a2)
			v7 = (v6 == 0)
			if v7 then
				_dispatchPc = 6
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 6 then
			luaV_execute(a0, 1)
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v8 = mread("u16", v0)
			v9 = bit32.band((v8 + 65535), 65535)
			mwrite("u16", v0, v9)
			v10 = (a0 + 32)
			v11 = mread("ptr", v10)
			v12 = (v11 + 120)
			v13lo, v13hi = mread("u32", v12), mread("u32", (v12 + 4))
			v14 = (v11 + 112)
			v15lo, v15hi = mread("u32", v14), mread("u32", (v14 + 4))
			v16 = (v13hi < v15hi or (v13hi == v15hi and v13lo < v15lo))
			if v16 then
				_dispatchPc = 9
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			luaC_step(a0)
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			return
		end
	end
end
_functab[79] = luaD_call
mwrite("u32", _mfunctab + 924, 79)

-- i32 (ptr, i32)
function lua_resume(a0: ptr, a1: number): number
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17lo: number, v17hi: number, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20: boolean, v21: ptr, v22: number, v23: boolean, v24: number, v25: number, v26: number, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: number, v32: boolean, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: ptr, v40: ptr, v41: ptr, v42lo: number, v42hi: number, v43lo: number, v43hi: number, v44lo: number, v44hi: number, v45: boolean, v46: ptr, v47: number, v48: boolean, v49: number, v50: number, v51: number, v52: ptr, v53: ptr, v54: ptr, v55: number, v56: ptr, v57: ptr, v58: ptr, v59lo: number, v59hi: number, v60lo: number, v60hi: number, v61: ptr, v62: number, v63: boolean, v64: number, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69lo: number, v69hi: number, v70: ptr, v71: number, v72: number, v73: ptr, v74: ptr, v75: ptr, v76: ptr, v77: ptr, v78: number, v79: number, v80: number, v81: number, v82: number, v83: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 10)
			v1 = mread("u8", v0)
			if v1 == 1 then
				_dispatchPc = 2
			elseif v1 == 0 then
				_dispatchPc = 1
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 1 then
			v4 = (a0 + 40)
			v5 = mread("ptr", v4)
			v6 = (a0 + 80)
			v7 = mread("ptr", v6)
			v8 = (v5 == v7)
			if v8 then
				_dispatchPc = 2
			else
				v9 = v5
				_dispatchPc = 16
			end
		elseif _dispatchPc == 2 then
			v30 = (a0 + 96)
			v31 = mread("u16", v30)
			v32 = (v31 > 199)
			if v32 then
				_dispatchPc = 12
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v55 = bit32.band((v31 + 1), 65535)
			mwrite("u16", v30, v55)
			v56 = (a0 + 98)
			mwrite("u16", v56, v55)
			v57 = (a0 + 16)
			v58 = mread("ptr", v57)
			v59lo, v59hi = a1, bit32.arshift(a1, 31)
			v60lo, v60hi = bit32.band(0 - v59lo, 0xFFFFFFFF), bit32.band(0 - v59hi - (0 < v59lo and 1 or 0), 0xFFFFFFFF)
			v61 = (v58 + (bit32.bxor(v60lo, 2147483648) - 2147483648) * 16)
			v62 = luaD_rawrunprotected(a0, 299, v61)
			v63 = (v62 == 0)
			if v63 then
				_dispatchPc = 10
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v64 = bit32.band(v62, 255)
			mwrite("u8", v0, v64)
			v65 = mread("ptr", v57)
			if v62 == 4 then
				_dispatchPc = 7
			elseif v62 == 5 then
				_dispatchPc = 6
			elseif v62 == 3 or v62 == 2 then
				_dispatchPc = 5
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 5 then
			v68 = (v65 - 16)
			v69lo, v69hi = mread("u32", v68), mread("u32", (v68 + 4))
			mwrite("u32", v65, v69lo)
			mwrite("u32", (v65 + 4), v69hi)
			v70 = (v65 - 8)
			v71 = mread("u32", v70)
			v72 = v71
			_dispatchPc = 8
		elseif _dispatchPc == 6 then
			v67 = luaS_newlstr(a0, _str_1, 23, 0)
			mwrite("ptr", v65, v67)
			v72 = 4
			_dispatchPc = 8
		elseif _dispatchPc == 7 then
			v66 = luaS_newlstr(a0, _str, 17, 0)
			mwrite("ptr", v65, v66)
			v72 = 4
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			v73 = (v65 + 8)
			mwrite("u32", v73, v72)
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v74 = (v65 + 16)
			mwrite("ptr", v57, v74)
			v75 = (a0 + 40)
			v76 = mread("ptr", v75)
			v77 = (v76 + 16)
			mwrite("ptr", v77, v74)
			v80 = v62
			_dispatchPc = 11
		elseif _dispatchPc == 10 then
			v78 = mread("u8", v0)
			v79 = v78
			v80 = v79
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v81 = mread("u16", v30)
			v82 = bit32.band((v81 + 65535), 65535)
			mwrite("u16", v30, v82)
			v83 = v80
			_dispatchPc = 19
		elseif _dispatchPc == 12 then
			v33 = (a0 + 40)
			v34 = mread("ptr", v33)
			v35 = mread("ptr", v34)
			v36 = (a0 + 16)
			mwrite("ptr", v36, v35)
			v37 = luaS_newlstr(a0, _str_2, 16, 0)
			mwrite("ptr", v35, v37)
			v38 = (v35 + 8)
			mwrite("u32", v38, 4)
			v39 = (a0 + 56)
			v40 = mread("ptr", v39)
			v41 = mread("ptr", v36)
			v42lo, v42hi = v40, 0
			v43lo, v43hi = v41, 0
			v44lo, v44hi = bit32.band(v42lo - v43lo, 0xFFFFFFFF), bit32.band(v42hi - v43hi - (v42lo < v43lo and 1 or 0), 0xFFFFFFFF)
			v45 = (bit32.bxor(v44hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v44hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v44lo < 17))
			if v45 then
				_dispatchPc = 13
			else
				v53 = v41
				_dispatchPc = 14
			end
		elseif _dispatchPc == 13 then
			v46 = (a0 + 88)
			v47 = mread("u32", v46)
			v48 = ((bit32.bxor(v47, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
			v49 = bit32.band((v47 + 1), 4294967295)
			v50 = bit32.band(bit32.lshift(v47, 1), 4294967295)
			v51 = (if v48 then v49 else v50)
			luaD_reallocstack(a0, v51)
			v52 = mread("ptr", v36)
			v53 = v52
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			v54 = (v53 + 16)
			mwrite("ptr", v36, v54)
			v83 = 2
			_dispatchPc = 19
		elseif _dispatchPc == 15 then
			v2 = (a0 + 40)
			v3 = mread("ptr", v2)
			v9 = v3
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			v10 = mread("ptr", v9)
			v11 = (a0 + 16)
			mwrite("ptr", v11, v10)
			v12 = luaS_newlstr(a0, _str_3, 37, 0)
			mwrite("ptr", v10, v12)
			v13 = (v10 + 8)
			mwrite("u32", v13, 4)
			v14 = (a0 + 56)
			v15 = mread("ptr", v14)
			v16 = mread("ptr", v11)
			v17lo, v17hi = v15, 0
			v18lo, v18hi = v16, 0
			v19lo, v19hi = bit32.band(v17lo - v18lo, 0xFFFFFFFF), bit32.band(v17hi - v18hi - (v17lo < v18lo and 1 or 0), 0xFFFFFFFF)
			v20 = (bit32.bxor(v19hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v19hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v19lo < 17))
			if v20 then
				_dispatchPc = 17
			else
				v28 = v16
				_dispatchPc = 18
			end
		elseif _dispatchPc == 17 then
			v21 = (a0 + 88)
			v22 = mread("u32", v21)
			v23 = ((bit32.bxor(v22, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
			v24 = bit32.band((v22 + 1), 4294967295)
			v25 = bit32.band(bit32.lshift(v22, 1), 4294967295)
			v26 = (if v23 then v24 else v25)
			luaD_reallocstack(a0, v26)
			v27 = mread("ptr", v11)
			v28 = v27
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			v29 = (v28 + 16)
			mwrite("ptr", v11, v29)
			v83 = 2
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			return v83
		end
	end
end
_functab[203] = lua_resume
mwrite("u32", _mfunctab + 928, 203)

-- void (ptr, ptr)
function resume(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: ptr, v5: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: number, v14: boolean, v15: number, v16: boolean, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26lo: number, v26hi: number, v27lo: number, v27hi: number, v28lo: number, v28hi: number, v29lo: number, v29hi: number, v30: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 40)
			v1 = (a0 + 10)
			v2 = mread("u8", v1)
			v3 = (v2 == 0)
			if v3 then
				_dispatchPc = 5
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v8 = mread("ptr", v0)
			mwrite("u8", v1, 0)
			v9 = (v8 + 8)
			v10 = mread("ptr", v9)
			v11 = mread("ptr", v10)
			v12 = (v11 + 10)
			v13 = mread("u8", v12)
			v14 = (v13 == 0)
			if v14 then
				_dispatchPc = 4
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v15 = luaD_poscall(a0, a1)
			v16 = (v15 == 0)
			v17 = mread("ptr", v0)
			if v16 then
				v23 = v17
				_dispatchPc = 7
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v18 = (v17 + 16)
			v19 = mread("ptr", v18)
			v20 = (a0 + 16)
			mwrite("ptr", v20, v19)
			v23 = v17
			_dispatchPc = 7
		elseif _dispatchPc == 4 then
			v21 = mread("ptr", v8)
			v22 = (a0 + 24)
			mwrite("ptr", v22, v21)
			v23 = v8
			_dispatchPc = 7
		elseif _dispatchPc == 5 then
			v4 = (a1 - 16)
			v5 = luaD_precall(a0, v4, 4294967295)
			v6 = (v5 == 0)
			if v6 then
				_dispatchPc = 6
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 6 then
			v7 = mread("ptr", v0)
			v23 = v7
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v24 = (a0 + 80)
			v25 = mread("ptr", v24)
			v26lo, v26hi = v23, 0
			v27lo, v27hi = v25, 0
			v28lo, v28hi = bit32.band(v26lo - v27lo, 0xFFFFFFFF), bit32.band(v26hi - v27hi - (v26lo < v27lo and 1 or 0), 0xFFFFFFFF)
			v29lo, v29hi = _i64_sdiv(v28lo, v28hi, 40, 0)
			v30 = bit32.band(v29lo, 4294967295)
			luaV_execute(a0, v30)
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			return
		end
	end
end
_functab[299] = resume
mwrite("u32", _mfunctab + 932, 299)

-- i32 (ptr, i32)
function lua_yield(a0: ptr, a1: number): number
	local v0: ptr, v1: number, v2: ptr, v3: number, v4: boolean, v5: ptr, v6: ptr, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: ptr, v10: ptr, v11: ptr
	v0 = (a0 + 96)
	v1 = mread("u16", v0)
	v2 = (a0 + 98)
	v3 = mread("u16", v2)
	v4 = (v1 > v3)
	if v4 then
		luaG_runerror(a0, _str_4)
	end
	v5 = (a0 + 16)
	v6 = mread("ptr", v5)
	v7lo, v7hi = a1, bit32.arshift(a1, 31)
	v8lo, v8hi = bit32.band(0 - v7lo, 0xFFFFFFFF), bit32.band(0 - v7hi - (0 < v7lo and 1 or 0), 0xFFFFFFFF)
	v9 = (v6 + (bit32.bxor(v8lo, 2147483648) - 2147483648) * 16)
	v10 = (a0 + 24)
	mwrite("ptr", v10, v9)
	v11 = (a0 + 10)
	mwrite("u8", v11, 1)
	return 4294967295
end
_functab[205] = lua_yield
mwrite("u32", _mfunctab + 936, 205)

-- i32 (ptr, ptr, ptr, i64, i64)
function luaD_pcall(a0: ptr, a1: ptr, a2: ptr, loa3: number, hia3: number, loa4: number, hia4: number): number
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: number, v8: ptr, v9lo: number, v9hi: number, v10: number, v11: boolean, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23lo: number, v23hi: number, v24: ptr, v25: number, v26: number, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: number, v39: boolean, v40lo: number, v40hi: number, v41: number, v42: boolean, v43: boolean, v44lo: number, v44hi: number, v45lo: number, v45hi: number, v46lo: number, v46hi: number, v47: ptr, v48: ptr, v49lo: number, v49hi: number, v50lo: number, v50hi: number, v51: ptr, v52: ptr, v53: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 96)
			v1 = mread("u16", v0)
			v2 = (a0 + 40)
			v3 = mread("ptr", v2)
			v4 = (a0 + 80)
			v5 = mread("ptr", v4)
			v6 = (a0 + 101)
			v7 = mread("u8", v6)
			v8 = (a0 + 176)
			v9lo, v9hi = mread("u32", v8), mread("u32", (v8 + 4))
			mwrite("u32", v8, loa4)
			mwrite("u32", (v8 + 4), hia4)
			v10 = luaD_rawrunprotected(a0, a1, a2)
			v11 = (v10 == 0)
			if v11 then
				_dispatchPc = 8
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v12lo, v12hi = v3, 0
			v13lo, v13hi = v5, 0
			v14lo, v14hi = bit32.band(v12lo - v13lo, 0xFFFFFFFF), bit32.band(v12hi - v13hi - (v12lo < v13lo and 1 or 0), 0xFFFFFFFF)
			v15 = (a0 + 64)
			v16 = mread("ptr", v15)
			v17 = (v16 + (bit32.bxor(loa3, 2147483648) - 2147483648))
			luaF_close(a0, v17)
			if v10 == 4 then
				_dispatchPc = 4
			elseif v10 == 5 then
				_dispatchPc = 3
			elseif v10 == 3 or v10 == 2 then
				_dispatchPc = 2
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 2 then
			v20 = (a0 + 16)
			v21 = mread("ptr", v20)
			v22 = (v21 - 16)
			v23lo, v23hi = mread("u32", v22), mread("u32", (v22 + 4))
			mwrite("u32", v17, v23lo)
			mwrite("u32", (v17 + 4), v23hi)
			v24 = (v21 - 8)
			v25 = mread("u32", v24)
			v26 = v25
			_dispatchPc = 5
		elseif _dispatchPc == 3 then
			v19 = luaS_newlstr(a0, _str_1, 23, 0)
			mwrite("ptr", v17, v19)
			v26 = 4
			_dispatchPc = 5
		elseif _dispatchPc == 4 then
			v18 = luaS_newlstr(a0, _str, 17, 0)
			mwrite("ptr", v17, v18)
			v26 = 4
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v27 = (v17 + 8)
			mwrite("u32", v27, v26)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v28 = (v17 + 16)
			v29 = (a0 + 16)
			mwrite("ptr", v29, v28)
			mwrite("u16", v0, v1)
			v30 = mread("ptr", v4)
			v31 = (v30 + (bit32.bxor(v14lo, 2147483648) - 2147483648))
			mwrite("ptr", v2, v31)
			v32 = mread("ptr", v31)
			v33 = (a0 + 24)
			mwrite("ptr", v33, v32)
			v34 = (v31 + 24)
			v35 = mread("ptr", v34)
			v36 = (a0 + 48)
			mwrite("ptr", v36, v35)
			mwrite("u8", v6, v7)
			v37 = (a0 + 92)
			v38 = mread("u32", v37)
			v39 = ((bit32.bxor(v38, 2147483648) - 2147483648) > (bit32.bxor(20000, 2147483648) - 2147483648))
			v40lo, v40hi = _i64_sdiv(v14lo, v14hi, 40, 0)
			v41 = bit32.band(v40lo, 4294967295)
			v42 = ((bit32.bxor(v41, 2147483648) - 2147483648) < (bit32.bxor(19999, 2147483648) - 2147483648))
			v43 = (if v39 then v42 else false)
			if v43 then
				_dispatchPc = 7
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			v44lo, v44hi = v30, 0
			v45lo, v45hi = v38, 0
			v46lo, v46hi = _i64_mul(v45lo, v45hi, 40, 0)
			v47 = luaM_realloc_(a0, v30, v46lo, v46hi, 800000, 0)
			mwrite("ptr", v4, v47)
			mwrite("u32", v37, 20000)
			v48 = mread("ptr", v2)
			v49lo, v49hi = v48, 0
			v50lo, v50hi = bit32.band(v49lo - v44lo, 0xFFFFFFFF), bit32.band(v49hi - v44hi - (v49lo < v44lo and 1 or 0), 0xFFFFFFFF)
			v51 = (v47 + (bit32.bxor(v50lo, 2147483648) - 2147483648))
			mwrite("ptr", v2, v51)
			v52 = (v47 + 799960)
			v53 = (a0 + 72)
			mwrite("ptr", v53, v52)
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			mwrite("u32", v8, v9lo)
			mwrite("u32", (v8 + 4), v9hi)
			return v10
		end
	end
end
_functab[81] = luaD_pcall
mwrite("u32", _mfunctab + 940, 81)

-- i32 (ptr, ptr, ptr)
function luaD_protectedparser(a0: ptr, a1: ptr, a2: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10lo: number, v10hi: number, v11: ptr, v12lo: number, v12hi: number, v13: number, v14: ptr, v15lo: number, v15hi: number, v16: ptr
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 40
	llvm_lifetime_start_p0(v0)
	mwrite("ptr", v0, a1)
	v1 = (v0 + 32)
	mwrite("ptr", v1, a2)
	v2 = (v0 + 8)
	mwrite("ptr", v2, 0)
	v3 = (v0 + 24)
	mwrite("u32", v3, 0)
	mwrite("u32", (v3 + 4), 0)
	v4 = (a0 + 16)
	v5 = mread("ptr", v4)
	v6 = (a0 + 64)
	v7 = mread("ptr", v6)
	v8lo, v8hi = v5, 0
	v9lo, v9hi = v7, 0
	v10lo, v10hi = bit32.band(v8lo - v9lo, 0xFFFFFFFF), bit32.band(v8hi - v9hi - (v8lo < v9lo and 1 or 0), 0xFFFFFFFF)
	v11 = (a0 + 176)
	v12lo, v12hi = mread("u32", v11), mread("u32", (v11 + 4))
	v13 = luaD_pcall(a0, 301, v0, v10lo, v10hi, v12lo, v12hi)
	v14 = mread("ptr", v2)
	v15lo, v15hi = mread("u32", v3), mread("u32", (v3 + 4))
	v16 = luaM_realloc_(a0, v14, v15lo, v15hi, 0, 0)
	llvm_lifetime_end_p0(v0)
	return v13
end
_functab[87] = luaD_protectedparser
mwrite("u32", _mfunctab + 944, 87)

-- void (ptr, ptr)
function f_parser(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4: ptr, v5lo: number, v5hi: number, v6: ptr, v7lo: number, v7hi: number, v8: boolean, v9: boolean, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: number, v18: number, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: number, v24: boolean, v25: ptr, v26lo: number, v26hi: number, v27: ptr, v28: ptr, v29lo: number, v29hi: number, v30: number, v31lo: number, v31hi: number, v32: boolean, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41lo: number, v41hi: number, v42: boolean, v43: ptr, v44: number, v45: boolean, v46: number, v47: number, v48: number, v49: ptr, v50: ptr, v51: ptr
	v0 = mread("ptr", a1)
	v1 = luaZ_lookahead(v0)
	v2 = (a0 + 32)
	v3 = mread("ptr", v2)
	v4 = (v3 + 120)
	v5lo, v5hi = mread("u32", v4), mread("u32", (v4 + 4))
	v6 = (v3 + 112)
	v7lo, v7hi = mread("u32", v6), mread("u32", (v6 + 4))
	v8 = (v5hi < v7hi or (v5hi == v7hi and v5lo < v7lo))
	if v8 then
	else
		luaC_step(a0)
	end
	v9 = (v1 == 27)
	v10 = (if v9 then 305 else 306)
	v11 = mread("ptr", a1)
	v12 = (a1 + 8)
	v13 = (a1 + 32)
	v14 = mread("ptr", v13)
	v15 = _functab[v10](a0, v11, v12, v14)
	v16 = (v15 + 112)
	v17 = mread("u8", v16)
	v18 = v17
	v19 = (a0 + 120)
	v20 = mread("ptr", v19)
	v21 = luaF_newLclosure(a0, v18, v20)
	v22 = (v21 + 32)
	mwrite("ptr", v22, v15)
	v23 = mread("u8", v16)
	v24 = (v23 == 0)
	if v24 then
	else
		v25 = (v21 + 40)
		v26lo, v26hi = 0, 0
		while true do
			v27 = luaF_newupval(a0)
			v28 = (v25 + (bit32.bxor(v26lo, 2147483648) - 2147483648) * 8)
			mwrite("ptr", v28, v27)
			v29lo, v29hi = bit32.band(v26lo + 1, 0xFFFFFFFF), bit32.band(v26hi + 0 + (v26lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v30 = mread("u8", v16)
			v31lo, v31hi = v30, 0
			v32 = (v29hi < v31hi or (v29hi == v31hi and v29lo < v31lo))
			if not (v32) then
				break
			end
			v26lo, v26hi = v29lo, v29hi
		end
	end
	v33 = (a0 + 16)
	v34 = mread("ptr", v33)
	mwrite("ptr", v34, v21)
	v35 = (v34 + 8)
	mwrite("u32", v35, 6)
	v36 = (a0 + 56)
	v37 = mread("ptr", v36)
	v38 = mread("ptr", v33)
	v39lo, v39hi = v37, 0
	v40lo, v40hi = v38, 0
	v41lo, v41hi = bit32.band(v39lo - v40lo, 0xFFFFFFFF), bit32.band(v39hi - v40hi - (v39lo < v40lo and 1 or 0), 0xFFFFFFFF)
	v42 = (bit32.bxor(v41hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v41hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v41lo < 17))
	if v42 then
		v43 = (a0 + 88)
		v44 = mread("u32", v43)
		v45 = ((bit32.bxor(v44, 2147483648) - 2147483648) < (bit32.bxor(1, 2147483648) - 2147483648))
		v46 = bit32.band((v44 + 1), 4294967295)
		v47 = bit32.band(bit32.lshift(v44, 1), 4294967295)
		v48 = (if v45 then v46 else v47)
		luaD_reallocstack(a0, v48)
		v49 = mread("ptr", v33)
		v50 = v49
	else
		v50 = v38
	end
	v51 = (v50 + 16)
	mwrite("ptr", v33, v51)
	return
end
_functab[301] = f_parser
mwrite("u32", _mfunctab + 948, 301)

mwrite("u8", _str + 0, 110)
mwrite("u8", _str + 1, 111)
mwrite("u8", _str + 2, 116)
mwrite("u8", _str + 3, 32)
mwrite("u8", _str + 4, 101)
mwrite("u8", _str + 5, 110)
mwrite("u8", _str + 6, 111)
mwrite("u8", _str + 7, 117)
mwrite("u8", _str + 8, 103)
mwrite("u8", _str + 9, 104)
mwrite("u8", _str + 10, 32)
mwrite("u8", _str + 11, 109)
mwrite("u8", _str + 12, 101)
mwrite("u8", _str + 13, 109)
mwrite("u8", _str + 14, 111)
mwrite("u8", _str + 15, 114)
mwrite("u8", _str + 16, 121)
mwrite("u8", _str_1 + 0, 101)
mwrite("u8", _str_1 + 1, 114)
mwrite("u8", _str_1 + 2, 114)
mwrite("u8", _str_1 + 3, 111)
mwrite("u8", _str_1 + 4, 114)
mwrite("u8", _str_1 + 5, 32)
mwrite("u8", _str_1 + 6, 105)
mwrite("u8", _str_1 + 7, 110)
mwrite("u8", _str_1 + 8, 32)
mwrite("u8", _str_1 + 9, 101)
mwrite("u8", _str_1 + 10, 114)
mwrite("u8", _str_1 + 11, 114)
mwrite("u8", _str_1 + 12, 111)
mwrite("u8", _str_1 + 13, 114)
mwrite("u8", _str_1 + 14, 32)
mwrite("u8", _str_1 + 15, 104)
mwrite("u8", _str_1 + 16, 97)
mwrite("u8", _str_1 + 17, 110)
mwrite("u8", _str_1 + 18, 100)
mwrite("u8", _str_1 + 19, 108)
mwrite("u8", _str_1 + 20, 105)
mwrite("u8", _str_1 + 21, 110)
mwrite("u8", _str_1 + 22, 103)
mwrite("u8", _str_2 + 0, 67)
mwrite("u8", _str_2 + 1, 32)
mwrite("u8", _str_2 + 2, 115)
mwrite("u8", _str_2 + 3, 116)
mwrite("u8", _str_2 + 4, 97)
mwrite("u8", _str_2 + 5, 99)
mwrite("u8", _str_2 + 6, 107)
mwrite("u8", _str_2 + 7, 32)
mwrite("u8", _str_2 + 8, 111)
mwrite("u8", _str_2 + 9, 118)
mwrite("u8", _str_2 + 10, 101)
mwrite("u8", _str_2 + 11, 114)
mwrite("u8", _str_2 + 12, 102)
mwrite("u8", _str_2 + 13, 108)
mwrite("u8", _str_2 + 14, 111)
mwrite("u8", _str_2 + 15, 119)
mwrite("u8", _str_3 + 0, 99)
mwrite("u8", _str_3 + 1, 97)
mwrite("u8", _str_3 + 2, 110)
mwrite("u8", _str_3 + 3, 110)
mwrite("u8", _str_3 + 4, 111)
mwrite("u8", _str_3 + 5, 116)
mwrite("u8", _str_3 + 6, 32)
mwrite("u8", _str_3 + 7, 114)
mwrite("u8", _str_3 + 8, 101)
mwrite("u8", _str_3 + 9, 115)
mwrite("u8", _str_3 + 10, 117)
mwrite("u8", _str_3 + 11, 109)
mwrite("u8", _str_3 + 12, 101)
mwrite("u8", _str_3 + 13, 32)
mwrite("u8", _str_3 + 14, 110)
mwrite("u8", _str_3 + 15, 111)
mwrite("u8", _str_3 + 16, 110)
mwrite("u8", _str_3 + 17, 45)
mwrite("u8", _str_3 + 18, 115)
mwrite("u8", _str_3 + 19, 117)
mwrite("u8", _str_3 + 20, 115)
mwrite("u8", _str_3 + 21, 112)
mwrite("u8", _str_3 + 22, 101)
mwrite("u8", _str_3 + 23, 110)
mwrite("u8", _str_3 + 24, 100)
mwrite("u8", _str_3 + 25, 101)
mwrite("u8", _str_3 + 26, 100)
mwrite("u8", _str_3 + 27, 32)
mwrite("u8", _str_3 + 28, 99)
mwrite("u8", _str_3 + 29, 111)
mwrite("u8", _str_3 + 30, 114)
mwrite("u8", _str_3 + 31, 111)
mwrite("u8", _str_3 + 32, 117)
mwrite("u8", _str_3 + 33, 116)
mwrite("u8", _str_3 + 34, 105)
mwrite("u8", _str_3 + 35, 110)
mwrite("u8", _str_3 + 36, 101)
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
mwrite("u8", _str_4 + 11, 121)
mwrite("u8", _str_4 + 12, 105)
mwrite("u8", _str_4 + 13, 101)
mwrite("u8", _str_4 + 14, 108)
mwrite("u8", _str_4 + 15, 100)
mwrite("u8", _str_4 + 16, 32)
mwrite("u8", _str_4 + 17, 97)
mwrite("u8", _str_4 + 18, 99)
mwrite("u8", _str_4 + 19, 114)
mwrite("u8", _str_4 + 20, 111)
mwrite("u8", _str_4 + 21, 115)
mwrite("u8", _str_4 + 22, 115)
mwrite("u8", _str_4 + 23, 32)
mwrite("u8", _str_4 + 24, 109)
mwrite("u8", _str_4 + 25, 101)
mwrite("u8", _str_4 + 26, 116)
mwrite("u8", _str_4 + 27, 97)
mwrite("u8", _str_4 + 28, 109)
mwrite("u8", _str_4 + 29, 101)
mwrite("u8", _str_4 + 30, 116)
mwrite("u8", _str_4 + 31, 104)
mwrite("u8", _str_4 + 32, 111)
mwrite("u8", _str_4 + 33, 100)
mwrite("u8", _str_4 + 34, 47)
mwrite("u8", _str_4 + 35, 67)
mwrite("u8", _str_4 + 36, 45)
mwrite("u8", _str_4 + 37, 99)
mwrite("u8", _str_4 + 38, 97)
mwrite("u8", _str_4 + 39, 108)
mwrite("u8", _str_4 + 40, 108)
mwrite("u8", _str_4 + 41, 32)
mwrite("u8", _str_4 + 42, 98)
mwrite("u8", _str_4 + 43, 111)
mwrite("u8", _str_4 + 44, 117)
mwrite("u8", _str_4 + 45, 110)
mwrite("u8", _str_4 + 46, 100)
mwrite("u8", _str_4 + 47, 97)
mwrite("u8", _str_4 + 48, 114)
mwrite("u8", _str_4 + 49, 121)
mwrite("u8", _str_5 + 0, 99)
mwrite("u8", _str_5 + 1, 97)
mwrite("u8", _str_5 + 2, 108)
mwrite("u8", _str_5 + 3, 108)
mwrite("u8", _str_6 + 0, 110)
mwrite("u8", _str_7 + 0, 115)
mwrite("u8", _str_7 + 1, 116)
mwrite("u8", _str_7 + 2, 97)
mwrite("u8", _str_7 + 3, 99)
mwrite("u8", _str_7 + 4, 107)
mwrite("u8", _str_7 + 5, 32)
mwrite("u8", _str_7 + 6, 111)
mwrite("u8", _str_7 + 7, 118)
mwrite("u8", _str_7 + 8, 101)
mwrite("u8", _str_7 + 9, 114)
mwrite("u8", _str_7 + 10, 102)
mwrite("u8", _str_7 + 11, 108)
mwrite("u8", _str_7 + 12, 111)
mwrite("u8", _str_7 + 13, 119)
