--!native
--!optimize 2

type ptr = number


-- i64 (ptr, i32)
function luaC_separateudata(a0: ptr, a1: number): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: boolean, v6: ptr, v7: ptr, v8lo: number, v8hi: number, v9: ptr, v10: ptr, v11: number, v12: number, v13: number, v14: number, v15: boolean, v16: number, v17: boolean, v18: boolean, v19: ptr, v20: ptr, v21: boolean, v22: ptr, v23: number, v24: number, v25: boolean, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: boolean, v31: number, v32: number, v33: number, v34: ptr, v35lo: number, v35hi: number, v36lo: number, v36hi: number, v37lo: number, v37hi: number, v38: number, v39: ptr, v40: ptr, v41: boolean, v42: ptr, v43: ptr, v44: ptr, v45lo: number, v45hi: number, v46: ptr, v47: boolean, v48lo: number, v48hi: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 32)
			v1 = mread("ptr", v0)
			v2 = (v1 + 176)
			v3 = mread("ptr", v2)
			v4 = mread("ptr", v3)
			v5 = (v4 == 0)
			if v5 then
				v48lo, v48hi = 0, 0
				_dispatchPc = 11
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v6 = (v1 + 80)
			v7, v8lo, v8hi, v9 = v4, 0, 0, v3
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v10 = (v7 + 9)
			v11 = mread("u8", v10)
			v12 = v11
			v13 = bit32.band(v12, 3)
			v14 = bit32.bor(v13, a1)
			v15 = (v14 ~= 0)
			v16 = bit32.band(v12, 8)
			v17 = (v16 == 0)
			v18 = (v17 and v15)
			if v18 then
				_dispatchPc = 3
			else
				v44, v45lo, v45hi = v7, v8lo, v8hi
				_dispatchPc = 10
			end
		elseif _dispatchPc == 3 then
			v19 = (v7 + 16)
			v20 = mread("ptr", v19)
			v21 = (v20 == 0)
			if v21 then
				v32 = v11
				_dispatchPc = 9
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v22 = (v20 + 10)
			v23 = mread("u8", v22)
			v24 = bit32.band(v23, 4)
			v25 = (v24 == 0)
			if v25 then
				_dispatchPc = 5
			else
				v32 = v11
				_dispatchPc = 9
			end
		elseif _dispatchPc == 5 then
			v26 = mread("ptr", v0)
			v27 = (v26 + 312)
			v28 = mread("ptr", v27)
			v29 = luaT_gettm(v20, 2, v28)
			v30 = (v29 == 0)
			v31 = mread("u8", v10)
			if v30 then
				v32 = v31
				_dispatchPc = 9
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v34 = (v7 + 32)
			v35lo, v35hi = mread("u32", v34), mread("u32", (v34 + 4))
			v36lo, v36hi = bit32.band(v8lo + 40, 0xFFFFFFFF), bit32.band(v8hi + 0 + (v8lo + 40 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v37lo, v37hi = bit32.band(v36lo + v35lo, 0xFFFFFFFF), bit32.band(v36hi + v35hi + (v36lo + v35lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v38 = bit32.bor(v31, 8)
			mwrite("u8", v10, v38)
			v39 = mread("ptr", v7)
			mwrite("ptr", v9, v39)
			v40 = mread("ptr", v6)
			v41 = (v40 == 0)
			if v41 then
				_dispatchPc = 8
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v42 = mread("ptr", v40)
			mwrite("ptr", v7, v42)
			v43 = mread("ptr", v6)
			mwrite("ptr", v43, v7)
			mwrite("ptr", v6, v7)
			v44, v45lo, v45hi = v9, v37lo, v37hi
			_dispatchPc = 10
		elseif _dispatchPc == 8 then
			mwrite("ptr", v7, v7)
			mwrite("ptr", v6, v7)
			v44, v45lo, v45hi = v9, v37lo, v37hi
			_dispatchPc = 10
		elseif _dispatchPc == 9 then
			v33 = bit32.bor(v32, 8)
			mwrite("u8", v10, v33)
			v44, v45lo, v45hi = v7, v8lo, v8hi
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			v46 = mread("ptr", v44)
			v47 = (v46 == 0)
			if v47 then
				v48lo, v48hi = v45lo, v45hi
				_dispatchPc = 11
			else
				v7, v8lo, v8hi, v9 = v46, v45lo, v45hi, v44
				_dispatchPc = 2
			end
		elseif _dispatchPc == 11 then
			return v48lo, v48hi
		end
	end
end
_functab[318] = luaC_separateudata
mwrite("u32", _mfunctab + 1000, 318)

-- void (ptr)
function luaC_callGCTM(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: boolean, v5: ptr, v6: ptr, v7: ptr, v8: boolean
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 80)
	v3 = mread("ptr", v2)
	v4 = (v3 == 0)
	if v4 then
	else
		while true do
			GCTM(a0)
			v5 = mread("ptr", v0)
			v6 = (v5 + 80)
			v7 = mread("ptr", v6)
			v8 = (v7 == 0)
			if v8 then
				break
			end
		end
	end
	return
end
_functab[320] = luaC_callGCTM
mwrite("u32", _mfunctab + 1004, 320)

-- void (ptr)
function GCTM(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: boolean, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: number, v13: number, v14: ptr, v15: number, v16: number, v17: number, v18: ptr, v19: ptr, v20: boolean, v21: ptr, v22: number, v23: number, v24: boolean, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: boolean, v30: ptr, v31: number, v32: ptr, v33lo: number, v33hi: number, v34: ptr, v35lo: number, v35hi: number, v36lo: number, v36hi: number, v37: ptr, v38: ptr, v39lo: number, v39hi: number, v40: ptr, v41: number, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 80)
	v3 = mread("ptr", v2)
	v4 = mread("ptr", v3)
	v5 = (v4 == v3)
	if v5 then
		mwrite("ptr", v2, 0)
	else
		v6 = mread("ptr", v4)
		mwrite("ptr", v3, v6)
	end
	v7 = (v1 + 176)
	v8 = mread("ptr", v7)
	v9 = mread("ptr", v8)
	mwrite("ptr", v4, v9)
	v10 = mread("ptr", v7)
	mwrite("ptr", v10, v4)
	v11 = (v4 + 9)
	v12 = mread("u8", v11)
	v13 = bit32.band(v12, 248)
	v14 = (v1 + 32)
	v15 = mread("u8", v14)
	v16 = bit32.band(v15, 3)
	v17 = bit32.bor(v16, v13)
	mwrite("u8", v11, v17)
	v18 = (v4 + 16)
	v19 = mread("ptr", v18)
	v20 = (v19 == 0)
	if v20 then
	else
		v21 = (v19 + 10)
		v22 = mread("u8", v21)
		v23 = bit32.band(v22, 4)
		v24 = (v23 == 0)
		if v24 then
			v25 = mread("ptr", v0)
			v26 = (v25 + 312)
			v27 = mread("ptr", v26)
			v28 = luaT_gettm(v19, 2, v27)
			v29 = (v28 == 0)
			if v29 then
			else
				v30 = (a0 + 101)
				v31 = mread("u8", v30)
				v32 = (v1 + 112)
				v33lo, v33hi = mread("u32", v32), mread("u32", (v32 + 4))
				mwrite("u8", v30, 0)
				v34 = (v1 + 120)
				v35lo, v35hi = mread("u32", v34), mread("u32", (v34 + 4))
				v36lo, v36hi = _i64_shl(v35lo, v35hi, 1)
				mwrite("u32", v32, v36lo)
				mwrite("u32", (v32 + 4), v36hi)
				v37 = (a0 + 16)
				v38 = mread("ptr", v37)
				v39lo, v39hi = mread("u32", v28), mread("u32", (v28 + 4))
				mwrite("u32", v38, v39lo)
				mwrite("u32", (v38 + 4), v39hi)
				v40 = (v28 + 8)
				v41 = mread("u32", v40)
				v42 = (v38 + 8)
				mwrite("u32", v42, v41)
				v43 = mread("ptr", v37)
				v44 = (v43 + 16)
				mwrite("ptr", v44, v4)
				v45 = (v43 + 24)
				mwrite("u32", v45, 7)
				v46 = mread("ptr", v37)
				v47 = (v46 + 32)
				mwrite("ptr", v37, v47)
				luaD_call(a0, v46, 0)
				mwrite("u8", v30, v31)
				mwrite("u32", v32, v33lo)
				mwrite("u32", (v32 + 4), v33hi)
			end
		end
	end
	return
end
_functab[321] = GCTM
mwrite("u32", _mfunctab + 1008, 321)

-- void (ptr)
function luaC_freeall(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: boolean, v8lo: number, v8hi: number, v9: ptr, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13: number, v14lo: number, v14hi: number, v15: boolean
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 32)
	mwrite("u8", v2, 67)
	v3 = (v1 + 40)
	v4 = sweeplist(a0, v3, 4294967293, 4294967295)
	v5 = (v1 + 12)
	v6 = mread("u32", v5)
	v7 = ((bit32.bxor(v6, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
	if v7 then
		v8lo, v8hi = 0, 0
		while true do
			v9 = mread("ptr", v1)
			v10 = (v9 + (bit32.bxor(v8lo, 2147483648) - 2147483648) * 8)
			v11 = sweeplist(a0, v10, 4294967293, 4294967295)
			v12lo, v12hi = bit32.band(v8lo + 1, 0xFFFFFFFF), bit32.band(v8hi + 0 + (v8lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v13 = mread("u32", v5)
			v14lo, v14hi = v13, bit32.arshift(v13, 31)
			v15 = (bit32.bxor(v12hi, 0x80000000) < bit32.bxor(v14hi, 0x80000000) or (bit32.bxor(v12hi, 0x80000000) == bit32.bxor(v14hi, 0x80000000) and v12lo < v14lo))
			if not (v15) then
				break
			end
			v8lo, v8hi = v12lo, v12hi
		end
	end
	return
end
_functab[322] = luaC_freeall
mwrite("u32", _mfunctab + 1012, 322)

-- ptr (ptr, ptr, i64)
function sweeplist(a0: ptr, a1: ptr, loa2: number, hia2: number): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: number, v5: ptr, v6: boolean, v7: ptr, v8: boolean, v9: boolean, v10lo: number, v10hi: number, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: number, v16: boolean, v17: ptr, v18: ptr, v19: ptr, v20: number, v21: number, v22: number, v23: boolean, v24: number, v25: number, v26: number, v27: number, v28: ptr, v29: ptr, v30: boolean, v31: number, v32: ptr, v33: ptr, v34: number, v35: number, v36: ptr, v37lo: number, v37hi: number, v38lo: number, v38hi: number, v39: ptr, v40: ptr, v41lo: number, v41hi: number, v42lo: number, v42hi: number, v43: ptr, v44: ptr, v45: ptr, v46: boolean, v47: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 32)
	v3 = mread("u8", v2)
	v4 = bit32.bxor(v3, 3)
	v5 = mread("ptr", a1)
	v6 = (v5 == 0)
	if v6 then
		v47 = a1
	else
		v7 = (v1 + 40)
		v8 = (loa2 == 0 and hia2 == 0)
		if v8 then
			v47 = a1
		else
			v10lo, v10hi, v11, v12 = loa2, hia2, a1, v5
			repeat
				v13lo, v13hi = bit32.band(v10lo + 4294967295, 0xFFFFFFFF), bit32.band(v10hi + 4294967295 + (v10lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v14 = (v12 + 8)
				v15 = mread("u8", v14)
				v16 = (v15 == 8)
				if v16 then
					v17 = (v12 + 152)
					v18 = sweeplist(a0, v17, 4294967293, 4294967295)
				end
				v19 = (v12 + 9)
				v20 = mread("u8", v19)
				v21 = bit32.bxor(v20, 3)
				v22 = bit32.band(v21, v4)
				v23 = (v22 == 0)
				if v23 then
					v28 = mread("ptr", v12)
					mwrite("ptr", v11, v28)
					v29 = mread("ptr", v7)
					v30 = (v12 == v29)
					if v30 then
						mwrite("ptr", v7, v28)
					end
					v31 = mread("u8", v14)
					if v31 == 9 then
						luaF_freeproto(a0, v12)
						v44 = v11
					elseif v31 == 6 then
						luaF_freeclosure(a0, v12)
						v44 = v11
					elseif v31 == 10 then
						luaF_freeupval(a0, v12)
						v44 = v11
					elseif v31 == 5 then
						luaH_free(a0, v12)
						v44 = v11
					elseif v31 == 8 then
						luaE_freethread(a0, v12)
						v44 = v11
					elseif v31 == 4 then
						v32 = mread("ptr", v0)
						v33 = (v32 + 8)
						v34 = mread("u32", v33)
						v35 = bit32.band((v34 + 4294967295), 4294967295)
						mwrite("u32", v33, v35)
						v36 = (v12 + 16)
						v37lo, v37hi = mread("u32", v36), mread("u32", (v36 + 4))
						v38lo, v38hi = bit32.band(v37lo + 25, 0xFFFFFFFF), bit32.band(v37hi + 0 + (v37lo + 25 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
						v39 = luaM_realloc_(a0, v12, v38lo, v38hi, 0, 0)
						v44 = v11
					elseif v31 == 7 then
						v40 = (v12 + 32)
						v41lo, v41hi = mread("u32", v40), mread("u32", (v40 + 4))
						v42lo, v42hi = bit32.band(v41lo + 40, 0xFFFFFFFF), bit32.band(v41hi + 0 + (v41lo + 40 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
						v43 = luaM_realloc_(a0, v12, v42lo, v42hi, 0, 0)
						v44 = v11
					else
						v44 = v11
					end
				else
					v24 = bit32.band(v20, 248)
					v25 = mread("u8", v2)
					v26 = bit32.band(v25, 3)
					v27 = bit32.bor(v26, v24)
					mwrite("u8", v19, v27)
					v44 = v12
				end
				v45 = mread("ptr", v44)
				v46 = (v45 == 0)
				if v46 then
					v47 = v44
					break
				else
					v9 = (v13lo == 0 and v13hi == 0)
					if not (v9) then
						v10lo, v10hi, v11, v12 = v13lo, v13hi, v44, v45
					else
						v47 = v44
					end
				end
			until v9
		end
	end
	return v47
end
_functab[323] = sweeplist
mwrite("u32", _mfunctab + 1016, 323)

-- void (ptr)
function luaC_step(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: number, v5lo: number, v5hi: number, v6: boolean, v7lo: number, v7hi: number, v8: ptr, v9lo: number, v9hi: number, v10: ptr, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13: ptr, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16: ptr, v17lo: number, v17hi: number, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20: number, v21: boolean, v22: boolean, v23: boolean, v24lo: number, v24hi: number, v25: boolean, v26lo: number, v26hi: number, v27lo: number, v27hi: number, v28lo: number, v28hi: number, v29lo: number, v29hi: number, v30: ptr, v31lo: number, v31hi: number, v32lo: number, v32hi: number, v33: ptr, v34: number, v35lo: number, v35hi: number, v36lo: number, v36hi: number, v37lo: number, v37hi: number
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 148)
	v3 = mread("u32", v2)
	v4 = bit32.band(((v3 * bit32.rshift(10, 16)) % 65536 * 65536 + v3 * bit32.band(10, 65535)), 4294967295)
	v5lo, v5hi = v4, 0
	v6 = (v4 == 0)
	v7lo, v7hi = (if v6 then 4294967294 else v5lo), (if v6 then 2147483647 else v5hi)
	v8 = (v1 + 120)
	v9lo, v9hi = mread("u32", v8), mread("u32", (v8 + 4))
	v10 = (v1 + 112)
	v11lo, v11hi = mread("u32", v10), mread("u32", (v10 + 4))
	v12lo, v12hi = bit32.band(v9lo - v11lo, 0xFFFFFFFF), bit32.band(v9hi - v11hi - (v9lo < v11lo and 1 or 0), 0xFFFFFFFF)
	v13 = (v1 + 136)
	v14lo, v14hi = mread("u32", v13), mread("u32", (v13 + 4))
	v15lo, v15hi = bit32.band(v12lo + v14lo, 0xFFFFFFFF), bit32.band(v12hi + v14hi + (v12lo + v14lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	mwrite("u32", v13, v15lo)
	mwrite("u32", (v13 + 4), v15hi)
	v16 = (v1 + 33)
	v17lo, v17hi = v7lo, v7hi
	while true do
		v18lo, v18hi = singlestep(a0)
		v19lo, v19hi = bit32.band(v17lo - v18lo, 0xFFFFFFFF), bit32.band(v17hi - v18hi - (v17lo < v18lo and 1 or 0), 0xFFFFFFFF)
		v20 = mread("u8", v16)
		v21 = (v20 ~= 0)
		v22 = (bit32.bxor(v19hi, 0x80000000) > bit32.bxor(0, 0x80000000) or (bit32.bxor(v19hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v19lo > 0))
		v23 = (if v21 then v22 else false)
		if not (v23) then
			break
		end
		v17lo, v17hi = v19lo, v19hi
	end
	if v21 then
		v24lo, v24hi = mread("u32", v13), mread("u32", (v13 + 4))
		v25 = (v24hi < 0 or (v24hi == 0 and v24lo < 1024))
		if v25 then
			v26lo, v26hi = mread("u32", v8), mread("u32", (v8 + 4))
			v27lo, v27hi = bit32.band(v26lo + 1024, 0xFFFFFFFF), bit32.band(v26hi + 0 + (v26lo + 1024 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v37lo, v37hi = v27lo, v27hi
		else
			v28lo, v28hi = bit32.band(v24lo + 4294966272, 0xFFFFFFFF), bit32.band(v24hi + 4294967295 + (v24lo + 4294966272 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v13, v28lo)
			mwrite("u32", (v13 + 4), v28hi)
			v29lo, v29hi = mread("u32", v8), mread("u32", (v8 + 4))
			v37lo, v37hi = v29lo, v29hi
		end
	else
		v30 = (v1 + 128)
		v31lo, v31hi = mread("u32", v30), mread("u32", (v30 + 4))
		v32lo, v32hi = _i64_udiv(v31lo, v31hi, 100, 0)
		v33 = (v1 + 144)
		v34 = mread("u32", v33)
		v35lo, v35hi = v34, bit32.arshift(v34, 31)
		v36lo, v36hi = _i64_mul(v32lo, v32hi, v35lo, v35hi)
		v37lo, v37hi = v36lo, v36hi
	end
	mwrite("u32", v10, v37lo)
	mwrite("u32", (v10 + 4), v37hi)
	return
end
_functab[8] = luaC_step
mwrite("u32", _mfunctab + 1020, 8)

-- i64 (ptr)
function singlestep(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: ptr, v5: ptr, v6: boolean, v7lo: number, v7hi: number, v8: ptr, v9: ptr, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14: number, v15: number, v16: boolean, v17: ptr, v18: ptr, v19: ptr, v20: number, v21: boolean, v22: ptr, v23: ptr, v24: number, v25: number, v26: boolean, v27: ptr, v28: ptr, v29: boolean, v30: ptr, v31: boolean, v32lo: number, v32hi: number, v33: ptr, v34: boolean, v35: ptr, v36: ptr, v37: ptr, v38: number, v39: number, v40: boolean, v41: ptr, v42: boolean, v43lo: number, v43hi: number, v44: ptr, v45: boolean, v46: ptr, v47: ptr, v48: boolean, v49lo: number, v49hi: number, v50: ptr, v51: boolean, v52lo: number, v52hi: number, v53: ptr, v54: ptr, v55: boolean, v56: ptr, v57: ptr, v58: ptr, v59: ptr, v60: number, v61: number, v62: number, v63: number, v64: number, v65: ptr, v66: boolean, v67: ptr, v68: boolean, v69lo: number, v69hi: number, v70lo: number, v70hi: number, v71lo: number, v71hi: number, v72: ptr, v73: boolean, v74lo: number, v74hi: number, v75: ptr, v76: boolean, v77: ptr, v78: ptr, v79: number, v80: number, v81: boolean, v82: ptr, v83: number, v84: boolean, v85: ptr, v86lo: number, v86hi: number, v87lo: number, v87hi: number, v88lo: number, v88hi: number, v89: ptr, v90: ptr, v91: ptr, v92: number, v93: boolean, v94: boolean, v95: ptr, v96: ptr, v97: number, v98: number, v99: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 32)
			v1 = mread("ptr", v0)
			v2 = (v1 + 33)
			v3 = mread("u8", v2)
			if v3 == 0 then
				_dispatchPc = 63
			elseif v3 == 1 then
				_dispatchPc = 15
			elseif v3 == 2 then
				_dispatchPc = 12
			elseif v3 == 3 then
				_dispatchPc = 5
			elseif v3 == 4 then
				_dispatchPc = 1
			else
				__v[438], __v[439] = 0, 0
				_dispatchPc = 64
			end
		elseif _dispatchPc == 1 then
			__v[422] = (v1 + 80)
			__v[424] = mread("ptr", __v[422])
			__v[426] = (__v[424] == 0)
			if __v[426] then
				_dispatchPc = 4
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			GCTM(a0)
			__v[428] = (v1 + 128)
			__v[430], __v[431] = mread("u32", __v[428]), mread("u32", (__v[428] + 4))
			__v[432] = (__v[431] > 0 or (__v[431] == 0 and __v[430] > 100))
			if __v[432] then
				_dispatchPc = 3
			else
				__v[438], __v[439] = 100, 0
				_dispatchPc = 64
			end
		elseif _dispatchPc == 3 then
			__v[434], __v[435] = bit32.band(__v[430] + 4294967196, 0xFFFFFFFF), bit32.band(__v[431] + 4294967295 + (__v[430] + 4294967196 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[428], __v[434])
			mwrite("u32", (__v[428] + 4), __v[435])
			__v[438], __v[439] = 100, 0
			_dispatchPc = 64
		elseif _dispatchPc == 4 then
			mwrite("u8", v2, 0)
			__v[436] = (v1 + 136)
			mwrite("u32", __v[436], 0)
			mwrite("u32", (__v[436] + 4), 0)
			__v[438], __v[439] = 0, 0
			_dispatchPc = 64
		elseif _dispatchPc == 5 then
			__v[364] = (v1 + 120)
			__v[366], __v[367] = mread("u32", __v[364]), mread("u32", (__v[364] + 4))
			__v[368] = (v1 + 48)
			__v[370] = mread("ptr", __v[368])
			__v[372] = sweeplist(a0, __v[370], 40, 0)
			mwrite("ptr", __v[368], __v[372])
			__v[374] = mread("ptr", __v[372])
			__v[376] = (__v[374] == 0)
			if __v[376] then
				_dispatchPc = 6
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 6 then
			__v[378] = mread("ptr", v0)
			__v[380] = (__v[378] + 8)
			__v[382] = mread("u32", __v[380])
			__v[384] = (__v[378] + 12)
			__v[386] = mread("u32", __v[384])
			__v[388] = bit32.band(math.modf((bit32.bxor(__v[386], 2147483648) - 2147483648) / (bit32.bxor(4, 2147483648) - 2147483648)), 4294967295)
			__v[390] = (__v[382] < __v[388])
			__v[392] = ((bit32.bxor(__v[386], 2147483648) - 2147483648) > (bit32.bxor(64, 2147483648) - 2147483648))
			__v[394] = (__v[392] and __v[390])
			if __v[394] then
				_dispatchPc = 7
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			__v[396] = bit32.rshift(__v[386], 1)
			luaS_resize(a0, __v[396])
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			__v[398] = (__v[378] + 104)
			__v[400], __v[401] = mread("u32", __v[398]), mread("u32", (__v[398] + 4))
			__v[402] = (__v[401] > 0 or (__v[401] == 0 and __v[400] > 64))
			if __v[402] then
				_dispatchPc = 9
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 9 then
			__v[404] = (__v[378] + 88)
			__v[406], __v[407] = _i64_lshr(__v[400], __v[401], 1)
			__v[408] = mread("ptr", __v[404])
			__v[410] = luaM_realloc_(a0, __v[408], __v[400], __v[401], __v[406], __v[407])
			mwrite("ptr", __v[404], __v[410])
			mwrite("u32", __v[398], __v[406])
			mwrite("u32", (__v[398] + 4), __v[407])
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			mwrite("u8", v2, 4)
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			__v[412], __v[413] = mread("u32", __v[364]), mread("u32", (__v[364] + 4))
			__v[414], __v[415] = bit32.band(__v[412] - __v[366], 0xFFFFFFFF), bit32.band(__v[413] - __v[367] - (__v[412] < __v[366] and 1 or 0), 0xFFFFFFFF)
			__v[416] = (v1 + 128)
			__v[418], __v[419] = mread("u32", __v[416]), mread("u32", (__v[416] + 4))
			__v[420], __v[421] = bit32.band(__v[414] + __v[418], 0xFFFFFFFF), bit32.band(__v[415] + __v[419] + (__v[414] + __v[418] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[416], __v[420])
			mwrite("u32", (__v[416] + 4), __v[421])
			__v[438], __v[439] = 400, 0
			_dispatchPc = 64
		elseif _dispatchPc == 12 then
			__v[328] = (v1 + 120)
			__v[330], __v[331] = mread("u32", __v[328]), mread("u32", (__v[328] + 4))
			__v[332] = mread("ptr", v1)
			__v[334] = (v1 + 36)
			__v[336] = mread("u32", __v[334])
			__v[338] = bit32.band((__v[336] + 1), 4294967295)
			mwrite("u32", __v[334], __v[338])
			__v[340], __v[341] = __v[336], bit32.arshift(__v[336], 31)
			__v[342] = (__v[332] + (bit32.bxor(__v[340], 2147483648) - 2147483648) * 8)
			__v[344] = sweeplist(a0, __v[342], 4294967293, 4294967295)
			__v[346] = mread("u32", __v[334])
			__v[348] = (v1 + 12)
			__v[350] = mread("u32", __v[348])
			__v[352] = ((bit32.bxor(__v[346], 2147483648) - 2147483648) < (bit32.bxor(__v[350], 2147483648) - 2147483648))
			if __v[352] then
				_dispatchPc = 14
			else
				_dispatchPc = 13
			end
		elseif _dispatchPc == 13 then
			mwrite("u8", v2, 3)
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			__v[354], __v[355] = mread("u32", __v[328]), mread("u32", (__v[328] + 4))
			__v[356], __v[357] = bit32.band(__v[354] - __v[330], 0xFFFFFFFF), bit32.band(__v[355] - __v[331] - (__v[354] < __v[330] and 1 or 0), 0xFFFFFFFF)
			__v[358] = (v1 + 128)
			__v[360], __v[361] = mread("u32", __v[358]), mread("u32", (__v[358] + 4))
			__v[362], __v[363] = bit32.band(__v[356] + __v[360], 0xFFFFFFFF), bit32.band(__v[357] + __v[361] + (__v[356] + __v[360] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[358], __v[362])
			mwrite("u32", (__v[358] + 4), __v[363])
			__v[438], __v[439] = 10, 0
			_dispatchPc = 64
		elseif _dispatchPc == 15 then
			v4 = (v1 + 56)
			v5 = mread("ptr", v4)
			v6 = (v5 == 0)
			if v6 then
				_dispatchPc = 17
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v7lo, v7hi = propagatemark(v1)
			__v[438], __v[439] = v7lo, v7hi
			_dispatchPc = 64
		elseif _dispatchPc == 17 then
			v8 = (v1 + 184)
			v9 = (v1 + 216)
			v10 = mread("ptr", v9)
			v11 = (v10 == v8)
			if v11 then
				_dispatchPc = 25
			else
				v12 = v10
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			v13 = (v12 + 9)
			v14 = mread("u8", v13)
			v15 = bit32.band(v14, 7)
			v16 = (v15 == 0)
			if v16 then
				_dispatchPc = 19
			else
				_dispatchPc = 22
			end
		elseif _dispatchPc == 19 then
			v17 = (v12 + 16)
			v18 = mread("ptr", v17)
			v19 = (v18 + 8)
			v20 = mread("u32", v19)
			v21 = ((bit32.bxor(v20, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if v21 then
				_dispatchPc = 20
			else
				_dispatchPc = 22
			end
		elseif _dispatchPc == 20 then
			v22 = mread("ptr", v18)
			v23 = (v22 + 9)
			v24 = mread("u8", v23)
			v25 = bit32.band(v24, 3)
			v26 = (v25 == 0)
			if v26 then
				_dispatchPc = 22
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			reallymarkobject(v1, v22)
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			v27 = (v12 + 32)
			v28 = mread("ptr", v27)
			v29 = (v28 == v8)
			if v29 then
				_dispatchPc = 23
			else
				v12 = v28
				_dispatchPc = 18
			end
		elseif _dispatchPc == 23 then
			v30 = mread("ptr", v4)
			v31 = (v30 == 0)
			if v31 then
				_dispatchPc = 25
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			v32lo, v32hi = propagatemark(v1)
			v33 = mread("ptr", v4)
			v34 = (v33 == 0)
			if v34 then
				_dispatchPc = 25
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 25 then
			v35 = (v1 + 72)
			v36 = mread("ptr", v35)
			mwrite("ptr", v4, v36)
			mwrite("ptr", v35, 0)
			v37 = (a0 + 9)
			v38 = mread("u8", v37)
			v39 = bit32.band(v38, 3)
			v40 = (v39 == 0)
			if v40 then
				_dispatchPc = 27
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 26 then
			reallymarkobject(v1, a0)
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			markmt(v1)
			v41 = mread("ptr", v4)
			v42 = (v41 == 0)
			if v42 then
				_dispatchPc = 29
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 28 then
			v43lo, v43hi = propagatemark(v1)
			v44 = mread("ptr", v4)
			v45 = (v44 == 0)
			if v45 then
				_dispatchPc = 29
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 29 then
			v46 = (v1 + 64)
			v47 = mread("ptr", v46)
			mwrite("ptr", v4, v47)
			mwrite("ptr", v46, 0)
			v48 = (v47 == 0)
			if v48 then
				_dispatchPc = 31
			else
				_dispatchPc = 30
			end
		elseif _dispatchPc == 30 then
			v49lo, v49hi = propagatemark(v1)
			v50 = mread("ptr", v4)
			v51 = (v50 == 0)
			if v51 then
				_dispatchPc = 31
			else
				_dispatchPc = 30
			end
		elseif _dispatchPc == 31 then
			v52lo, v52hi = luaC_separateudata(a0, 0)
			v53 = (v1 + 80)
			v54 = mread("ptr", v53)
			v55 = (v54 == 0)
			if v55 then
				_dispatchPc = 34
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 32 then
			v56 = (v1 + 32)
			v57 = v54
			_dispatchPc = 33
		elseif _dispatchPc == 33 then
			v58 = mread("ptr", v57)
			v59 = (v58 + 9)
			v60 = mread("u8", v59)
			v61 = bit32.band(v60, 248)
			v62 = mread("u8", v56)
			v63 = bit32.band(v62, 3)
			v64 = bit32.bor(v63, v61)
			mwrite("u8", v59, v64)
			reallymarkobject(v1, v58)
			v65 = mread("ptr", v53)
			v66 = (v58 == v65)
			if v66 then
				_dispatchPc = 34
			else
				v57 = v58
				_dispatchPc = 33
			end
		elseif _dispatchPc == 34 then
			v67 = mread("ptr", v4)
			v68 = (v67 == 0)
			if v68 then
				v74lo, v74hi = 0, 0
				_dispatchPc = 36
			else
				v69lo, v69hi = 0, 0
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			v70lo, v70hi = propagatemark(v1)
			v71lo, v71hi = bit32.band(v70lo + v69lo, 0xFFFFFFFF), bit32.band(v70hi + v69hi + (v70lo + v69lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v72 = mread("ptr", v4)
			v73 = (v72 == 0)
			if v73 then
				v74lo, v74hi = v71lo, v71hi
				_dispatchPc = 36
			else
				v69lo, v69hi = v71lo, v71hi
				_dispatchPc = 35
			end
		elseif _dispatchPc == 36 then
			v75 = mread("ptr", v35)
			v76 = (v75 == 0)
			if v76 then
				_dispatchPc = 62
			else
				v77 = v75
				_dispatchPc = 37
			end
		elseif _dispatchPc == 37 then
			v78 = (v77 + 9)
			v79 = mread("u8", v78)
			v80 = bit32.band(v79, 16)
			v81 = (v80 == 0)
			if v81 then
				_dispatchPc = 47
			else
				_dispatchPc = 38
			end
		elseif _dispatchPc == 38 then
			v82 = (v77 + 56)
			v83 = mread("u32", v82)
			v84 = (v83 == 0)
			if v84 then
				_dispatchPc = 47
			else
				_dispatchPc = 39
			end
		elseif _dispatchPc == 39 then
			v85 = (v77 + 24)
			v86lo, v86hi = v83, bit32.arshift(v83, 31)
			v87lo, v87hi = v86lo, v86hi
			_dispatchPc = 40
		elseif _dispatchPc == 40 then
			v88lo, v88hi = bit32.band(v87lo + 4294967295, 0xFFFFFFFF), bit32.band(v87hi + 4294967295 + (v87lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v89 = mread("ptr", v85)
			v90 = (v89 + (bit32.bxor(v88lo, 2147483648) - 2147483648) * 16)
			v91 = (v90 + 8)
			v92 = mread("u32", v91)
			v93 = ((bit32.bxor(v92, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if v93 then
				_dispatchPc = 41
			else
				_dispatchPc = 46
			end
		elseif _dispatchPc == 41 then
			v94 = (v92 == 4)
			v95 = mread("ptr", v90)
			v96 = (v95 + 9)
			v97 = mread("u8", v96)
			if v94 then
				_dispatchPc = 45
			else
				_dispatchPc = 42
			end
		elseif _dispatchPc == 42 then
			v99 = v97
			__v[200] = bit32.band(v99, 3)
			__v[202] = (__v[200] == 0)
			if __v[202] then
				_dispatchPc = 43
			else
				_dispatchPc = 44
			end
		elseif _dispatchPc == 43 then
			__v[204] = (v92 ~= 7)
			__v[206] = bit32.band(v99, 8)
			__v[208] = (__v[206] == 0)
			__v[210] = (__v[204] or __v[208])
			if __v[210] then
				_dispatchPc = 46
			else
				_dispatchPc = 44
			end
		elseif _dispatchPc == 44 then
			mwrite("u32", v91, 0)
			_dispatchPc = 46
		elseif _dispatchPc == 45 then
			v98 = bit32.band(v97, 252)
			mwrite("u8", v96, v98)
			_dispatchPc = 46
		elseif _dispatchPc == 46 then
			__v[212] = (v88lo == 0 and v88hi == 0)
			if __v[212] then
				_dispatchPc = 47
			else
				v87lo, v87hi = v88lo, v88hi
				_dispatchPc = 40
			end
		elseif _dispatchPc == 47 then
			__v[214] = (v77 + 11)
			__v[216] = mread("u8", __v[214])
			__v[218] = __v[216]
			__v[220] = (v77 + 32)
			__v[222] = bit32.band(bit32.lshift(4294967295, __v[218]), 4294967295)
			__v[224] = bit32.bxor(__v[222], 4294967295)
			__v[226], __v[227] = __v[224], 0
			__v[228], __v[229] = __v[226], __v[227]
			_dispatchPc = 48
		elseif _dispatchPc == 48 then
			__v[230] = mread("ptr", __v[220])
			__v[232] = (__v[230] + (bit32.bxor(__v[228], 2147483648) - 2147483648) * 40)
			__v[234] = (__v[232] + 8)
			__v[236] = mread("u32", __v[234])
			__v[238] = (__v[236] == 0)
			if __v[238] then
				_dispatchPc = 60
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 49 then
			__v[240] = (__v[232] + 24)
			__v[242] = mread("u32", __v[240])
			__v[244] = ((bit32.bxor(__v[242], 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if __v[244] then
				_dispatchPc = 50
			else
				__v[264] = __v[236]
				_dispatchPc = 53
			end
		elseif _dispatchPc == 50 then
			__v[246] = (__v[232] + 16)
			__v[248] = (__v[242] == 4)
			__v[250] = mread("ptr", __v[246])
			__v[252] = (__v[250] + 9)
			__v[254] = mread("u8", __v[252])
			if __v[248] then
				_dispatchPc = 52
			else
				_dispatchPc = 51
			end
		elseif _dispatchPc == 51 then
			__v[260] = bit32.band(__v[254], 3)
			__v[262] = (__v[260] == 0)
			if __v[262] then
				__v[264] = __v[236]
				_dispatchPc = 53
			else
				_dispatchPc = 57
			end
		elseif _dispatchPc == 52 then
			__v[256] = bit32.band(__v[254], 252)
			mwrite("u8", __v[252], __v[256])
			__v[258] = mread("u32", __v[234])
			__v[264] = __v[258]
			_dispatchPc = 53
		elseif _dispatchPc == 53 then
			__v[266] = ((bit32.bxor(__v[264], 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if __v[266] then
				_dispatchPc = 54
			else
				_dispatchPc = 60
			end
		elseif _dispatchPc == 54 then
			__v[268] = (__v[264] == 4)
			__v[270] = mread("ptr", __v[232])
			__v[272] = (__v[270] + 9)
			__v[274] = mread("u8", __v[272])
			if __v[268] then
				_dispatchPc = 59
			else
				_dispatchPc = 55
			end
		elseif _dispatchPc == 55 then
			__v[278] = __v[274]
			__v[280] = bit32.band(__v[278], 3)
			__v[282] = (__v[280] == 0)
			if __v[282] then
				_dispatchPc = 56
			else
				_dispatchPc = 57
			end
		elseif _dispatchPc == 56 then
			__v[284] = (__v[264] ~= 7)
			__v[286] = bit32.band(__v[278], 8)
			__v[288] = (__v[286] == 0)
			__v[290] = (__v[284] or __v[288])
			if __v[290] then
				_dispatchPc = 60
			else
				_dispatchPc = 57
			end
		elseif _dispatchPc == 57 then
			mwrite("u32", __v[234], 0)
			__v[292] = mread("u32", __v[240])
			__v[294] = ((bit32.bxor(__v[292], 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if __v[294] then
				_dispatchPc = 58
			else
				_dispatchPc = 60
			end
		elseif _dispatchPc == 58 then
			mwrite("u32", __v[240], 11)
			_dispatchPc = 60
		elseif _dispatchPc == 59 then
			__v[276] = bit32.band(__v[274], 252)
			mwrite("u8", __v[272], __v[276])
			_dispatchPc = 60
		elseif _dispatchPc == 60 then
			__v[296], __v[297] = bit32.band(__v[228] + 4294967295, 0xFFFFFFFF), bit32.band(__v[229] + 4294967295 + (__v[228] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[298] = (__v[228] == 0 and __v[229] == 0)
			if __v[298] then
				_dispatchPc = 61
			else
				__v[228], __v[229] = __v[296], __v[297]
				_dispatchPc = 48
			end
		elseif _dispatchPc == 61 then
			__v[300] = (v77 + 48)
			__v[302] = mread("ptr", __v[300])
			__v[304] = (__v[302] == 0)
			if __v[304] then
				_dispatchPc = 62
			else
				v77 = __v[302]
				_dispatchPc = 37
			end
		elseif _dispatchPc == 62 then
			__v[306] = (v1 + 32)
			__v[308] = mread("u8", __v[306])
			__v[310] = bit32.bxor(__v[308], 3)
			mwrite("u8", __v[306], __v[310])
			__v[312] = (v1 + 36)
			mwrite("u32", __v[312], 0)
			__v[314] = (v1 + 40)
			__v[316] = (v1 + 48)
			mwrite("ptr", __v[316], __v[314])
			mwrite("u8", v2, 2)
			__v[318] = (v1 + 120)
			__v[320], __v[321] = mread("u32", __v[318]), mread("u32", (__v[318] + 4))
			__v[322], __v[323] = bit32.band(v74lo + v52lo, 0xFFFFFFFF), bit32.band(v74hi + v52hi + (v74lo + v52lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[324], __v[325] = bit32.band(__v[320] - __v[322], 0xFFFFFFFF), bit32.band(__v[321] - __v[323] - (__v[320] < __v[322] and 1 or 0), 0xFFFFFFFF)
			__v[326] = (v1 + 128)
			mwrite("u32", __v[326], __v[324])
			mwrite("u32", (__v[326] + 4), __v[325])
			__v[438], __v[439] = 0, 0
			_dispatchPc = 64
		elseif _dispatchPc == 63 then
			markroot(a0)
			__v[438], __v[439] = 0, 0
			_dispatchPc = 64
		elseif _dispatchPc == 64 then
			return __v[438], __v[439]
		end
	end
end
_functab[324] = singlestep
mwrite("u32", _mfunctab + 1024, 324)

-- void (ptr)
function luaC_fullgc(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: boolean, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: boolean, v10lo: number, v10hi: number, v11: number, v12: boolean, v13: number, v14: boolean, v15lo: number, v15hi: number, v16: number, v17: boolean, v18: ptr, v19lo: number, v19hi: number, v20lo: number, v20hi: number, v21: ptr, v22: number, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 32)
			v1 = mread("ptr", v0)
			v2 = (v1 + 33)
			v3 = mread("u8", v2)
			v4 = (v3 < 2)
			if v4 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v9 = (v3 == 4)
			if v9 then
				_dispatchPc = 5
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v5 = (v1 + 36)
			mwrite("u32", v5, 0)
			v6 = (v1 + 40)
			v7 = (v1 + 48)
			mwrite("ptr", v7, v6)
			v8 = (v1 + 56)
			llvm_memset_p0_i64(v8, 0, 24, 0, false)
			mwrite("u8", v2, 2)
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v10lo, v10hi = singlestep(a0)
			v11 = mread("u8", v2)
			v12 = (v11 == 4)
			if v12 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 5 then
			markroot(a0)
			v13 = mread("u8", v2)
			v14 = (v13 == 0)
			if v14 then
				_dispatchPc = 7
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v15lo, v15hi = singlestep(a0)
			v16 = mread("u8", v2)
			v17 = (v16 == 0)
			if v17 then
				_dispatchPc = 7
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 7 then
			v18 = (v1 + 128)
			v19lo, v19hi = mread("u32", v18), mread("u32", (v18 + 4))
			v20lo, v20hi = _i64_udiv(v19lo, v19hi, 100, 0)
			v21 = (v1 + 144)
			v22 = mread("u32", v21)
			v23lo, v23hi = v22, bit32.arshift(v22, 31)
			v24lo, v24hi = _i64_mul(v20lo, v20hi, v23lo, v23hi)
			v25 = (v1 + 112)
			mwrite("u32", v25, v24lo)
			mwrite("u32", (v25 + 4), v24hi)
			return
		end
	end
end
_functab[92] = luaC_fullgc
mwrite("u32", _mfunctab + 1028, 92)

-- void (ptr)
function markroot(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: number, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12: number, v13: boolean, v14: ptr, v15: ptr, v16: ptr, v17: number, v18: number, v19: boolean, v20: ptr, v21: ptr, v22: number, v23: boolean, v24: ptr, v25: ptr, v26: ptr, v27: number, v28: number, v29: boolean, v30: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 56)
	v3 = (v1 + 176)
	llvm_memset_p0_i64(v2, 0, 24, 0, false)
	v4 = mread("ptr", v3)
	v5 = (v4 + 9)
	v6 = mread("u8", v5)
	v7 = bit32.band(v6, 3)
	v8 = (v7 == 0)
	if v8 then
		v10 = v4
	else
		reallymarkobject(v1, v4)
		v9 = mread("ptr", v3)
		v10 = v9
	end
	v11 = (v10 + 128)
	v12 = mread("u32", v11)
	v13 = ((bit32.bxor(v12, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
	if v13 then
		v14 = (v10 + 120)
		v15 = mread("ptr", v14)
		v16 = (v15 + 9)
		v17 = mread("u8", v16)
		v18 = bit32.band(v17, 3)
		v19 = (v18 == 0)
		if v19 then
		else
			reallymarkobject(v1, v15)
		end
	end
	v20 = mread("ptr", v0)
	v21 = (v20 + 168)
	v22 = mread("u32", v21)
	v23 = ((bit32.bxor(v22, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
	if v23 then
		v24 = (v20 + 160)
		v25 = mread("ptr", v24)
		v26 = (v25 + 9)
		v27 = mread("u8", v26)
		v28 = bit32.band(v27, 3)
		v29 = (v28 == 0)
		if v29 then
		else
			reallymarkobject(v1, v25)
		end
	end
	markmt(v1)
	v30 = (v1 + 33)
	mwrite("u8", v30, 1)
	return
end
_functab[325] = markroot
mwrite("u32", _mfunctab + 1032, 325)

-- void (ptr, ptr, ptr)
function luaC_barrierf(a0: ptr, a1: ptr, a2: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: boolean, v5: ptr, v6: number, v7: number, v8: ptr, v9: number, v10: number, v11: number
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 33)
	v3 = mread("u8", v2)
	v4 = (v3 == 1)
	if v4 then
		reallymarkobject(v1, a2)
	else
		v5 = (a1 + 9)
		v6 = mread("u8", v5)
		v7 = bit32.band(v6, 248)
		v8 = (v1 + 32)
		v9 = mread("u8", v8)
		v10 = bit32.band(v9, 3)
		v11 = bit32.bor(v10, v7)
		mwrite("u8", v5, v11)
	end
	return
end
_functab[16] = luaC_barrierf
mwrite("u32", _mfunctab + 1036, 16)

-- void (ptr, ptr)
function reallymarkobject(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: number, v2: number, v3: ptr, v4: ptr, v5: number, v6: ptr, v7: number, v8: ptr, v9: ptr, v10: number, v11: boolean, v12: ptr, v13: number, v14: number, v15: boolean, v16: ptr, v17: ptr, v18: ptr, v19: number, v20: number, v21: boolean, v22: ptr, v23: ptr, v24: ptr, v25: number, v26: boolean, v27: ptr, v28: ptr, v29: number, v30: number, v31: boolean, v32: ptr, v33: ptr, v34: ptr, v35: boolean, v36: number, v37: number, v38: ptr, v39: ptr, v40: ptr, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48: ptr, v49: ptr
	v0 = (a1 + 9)
	v1 = mread("u8", v0)
	v2, v3 = v1, a1
	repeat
		v4 = (v3 + 9)
		v5 = bit32.band(v2, 252)
		mwrite("u8", v4, v5)
		v6 = (v3 + 8)
		v7 = mread("u8", v6)
		if v7 == 9 then
			v47 = (a0 + 56)
			v48 = mread("ptr", v47)
			v49 = (v3 + 104)
			mwrite("ptr", v49, v48)
			mwrite("ptr", v47, v3)
			break
		elseif v7 == 7 then
			v8 = (v3 + 16)
			v9 = mread("ptr", v8)
			v10 = bit32.bor(v5, 4)
			mwrite("u8", v4, v10)
			v11 = (v9 == 0)
			if v11 then
			else
				v12 = (v9 + 9)
				v13 = mread("u8", v12)
				v14 = bit32.band(v13, 3)
				v15 = (v14 == 0)
				if v15 then
				else
					reallymarkobject(a0, v9)
				end
			end
			v16 = (v3 + 24)
			v17 = mread("ptr", v16)
			v18 = (v17 + 9)
			v19 = mread("u8", v18)
			v20 = bit32.band(v19, 3)
			v21 = (v20 == 0)
			if not (v21) then
				v2, v3 = v19, v17
			else
			end
		elseif v7 == 10 then
			v22 = (v3 + 16)
			v23 = mread("ptr", v22)
			v24 = (v23 + 8)
			v25 = mread("u32", v24)
			v26 = ((bit32.bxor(v25, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if v26 then
				v27 = mread("ptr", v23)
				v28 = (v27 + 9)
				v29 = mread("u8", v28)
				v30 = bit32.band(v29, 3)
				v31 = (v30 == 0)
				if v31 then
					v33 = v23
				else
					reallymarkobject(a0, v27)
					v32 = mread("ptr", v22)
					v33 = v32
				end
			else
				v33 = v23
			end
			v34 = (v3 + 24)
			v35 = (v33 == v34)
			if v35 then
				v36 = mread("u8", v4)
				v37 = bit32.bor(v36, 4)
				mwrite("u8", v4, v37)
				break
			else
				break
			end
		elseif v7 == 6 then
			v38 = (a0 + 56)
			v39 = mread("ptr", v38)
			v40 = (v3 + 16)
			mwrite("ptr", v40, v39)
			mwrite("ptr", v38, v3)
			break
		elseif v7 == 5 then
			v41 = (a0 + 56)
			v42 = mread("ptr", v41)
			v43 = (v3 + 48)
			mwrite("ptr", v43, v42)
			mwrite("ptr", v41, v3)
			break
		elseif v7 == 8 then
			v44 = (a0 + 56)
			v45 = mread("ptr", v44)
			v46 = (v3 + 160)
			mwrite("ptr", v46, v45)
			mwrite("ptr", v44, v3)
			break
		else
			break
		end
	until v21
	return
end
_functab[326] = reallymarkobject
mwrite("u32", _mfunctab + 1040, 326)

-- void (ptr, ptr)
function luaC_barrierback(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: number, v5: ptr, v6: ptr, v7: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (a1 + 9)
	v3 = mread("u8", v2)
	v4 = bit32.band(v3, 251)
	mwrite("u8", v2, v4)
	v5 = (v1 + 64)
	v6 = mread("ptr", v5)
	v7 = (a1 + 48)
	mwrite("ptr", v7, v6)
	mwrite("ptr", v5, a1)
	return
end
_functab[73] = luaC_barrierback
mwrite("u32", _mfunctab + 1044, 73)

-- void (ptr, ptr, i8)
function luaC_link(a0: ptr, a1: ptr, a2: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: number, v7: ptr, v8: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 40)
	v3 = mread("ptr", v2)
	mwrite("ptr", a1, v3)
	mwrite("ptr", v2, a1)
	v4 = (v1 + 32)
	v5 = mread("u8", v4)
	v6 = bit32.band(v5, 3)
	v7 = (a1 + 9)
	mwrite("u8", v7, v6)
	v8 = (a1 + 8)
	mwrite("u8", v8, a2)
	return
end
_functab[311] = luaC_link
mwrite("u32", _mfunctab + 1048, 311)

-- void (ptr, ptr)
function luaC_linkupval(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: number, v7: boolean, v8: ptr, v9: number, v10: boolean, v11: number, v12: ptr, v13: ptr, v14: ptr, v15: number, v16: boolean, v17: ptr, v18: ptr, v19: number, v20: number, v21: boolean, v22: ptr, v23: ptr, v24: number, v25: boolean, v26: ptr, v27: number, v28: number, v29: number, v30: ptr, v31: number, v32: number, v33: number
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 40)
	v3 = mread("ptr", v2)
	mwrite("ptr", a1, v3)
	mwrite("ptr", v2, a1)
	v4 = (a1 + 9)
	v5 = mread("u8", v4)
	v6 = bit32.band(v5, 7)
	v7 = (v6 == 0)
	if v7 then
		v8 = (v1 + 33)
		v9 = mread("u8", v8)
		v10 = (v9 == 1)
		if v10 then
			v11 = bit32.bor(v5, 4)
			mwrite("u8", v4, v11)
			v12 = (a1 + 16)
			v13 = mread("ptr", v12)
			v14 = (v13 + 8)
			v15 = mread("u32", v14)
			v16 = ((bit32.bxor(v15, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if v16 then
				v17 = mread("ptr", v13)
				v18 = (v17 + 9)
				v19 = mread("u8", v18)
				v20 = bit32.band(v19, 3)
				v21 = (v20 == 0)
				if v21 then
				else
					v22 = mread("ptr", v0)
					v23 = (v22 + 33)
					v24 = mread("u8", v23)
					v25 = (v24 == 1)
					if v25 then
						reallymarkobject(v22, v17)
					else
						v26 = (v22 + 32)
						v27 = mread("u8", v26)
						v28 = bit32.band(v27, 3)
						v29 = bit32.bor(v28, v5)
						mwrite("u8", v4, v29)
					end
				end
			end
		else
			v30 = (v1 + 32)
			v31 = mread("u8", v30)
			v32 = bit32.band(v31, 3)
			v33 = bit32.bor(v32, v5)
			mwrite("u8", v4, v33)
		end
	end
	return
end
_functab[314] = luaC_linkupval
mwrite("u32", _mfunctab + 1052, 314)

-- i64 (ptr)
function propagatemark(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: number, v5: ptr, v6: number, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: boolean, v12: ptr, v13: number, v14: number, v15: boolean, v16: ptr, v17: boolean, v18: ptr, v19: ptr, v20: number, v21: number, v22: boolean, v23: ptr, v24: ptr, v25: ptr, v26: boolean, v27: ptr, v28: number, v29: boolean, v30: ptr, v31: ptr, v32: ptr, v33: boolean, v34: ptr, v35: boolean, v36: boolean, v37: number, v38: number, v39: number, v40: number, v41: number, v42: number, v43: ptr, v44: ptr, v45: boolean, v46: boolean, v47: ptr, v48: number, v49: boolean, v50: ptr, v51lo: number, v51hi: number, v52lo: number, v52hi: number, v53lo: number, v53hi: number, v54: ptr, v55: ptr, v56: ptr, v57: number, v58: boolean, v59: ptr, v60: ptr, v61: number, v62: number, v63: boolean, v64: boolean, v65: boolean, v66: boolean, v67: ptr, v68: number, v69: number, v70: ptr, v71: number, v72: number, v73lo: number, v73hi: number, v74lo: number, v74hi: number, v75: ptr, v76: ptr, v77: ptr, v78: number, v79: boolean, v80: ptr, v81: number, v82: boolean, v83: ptr, v84: number, v85: boolean, v86: ptr, v87: ptr, v88: ptr, v89: number, v90: number, v91: boolean, v92: number, v93: boolean, v94: ptr, v95: ptr, v96: number, v97: number, v98: boolean, v99lo: number, v99hi: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 56)
			v1 = mread("ptr", v0)
			v2 = (v1 + 9)
			v3 = mread("u8", v2)
			v4 = bit32.bor(v3, 4)
			mwrite("u8", v2, v4)
			v5 = (v1 + 8)
			v6 = mread("u8", v5)
			if v6 == 5 then
				_dispatchPc = 63
			elseif v6 == 6 then
				_dispatchPc = 46
			elseif v6 == 8 then
				_dispatchPc = 28
			elseif v6 == 9 then
				_dispatchPc = 1
			else
				__v[756], __v[757] = 0, 0
				_dispatchPc = 94
			end
		elseif _dispatchPc == 1 then
			__v[538] = (v1 + 104)
			__v[540] = mread("ptr", __v[538])
			mwrite("ptr", v0, __v[540])
			__v[542] = (v1 + 64)
			__v[544] = mread("ptr", __v[542])
			__v[546] = (__v[544] == 0)
			if __v[546] then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			__v[548] = (__v[544] + 9)
			__v[550] = mread("u8", __v[548])
			__v[552] = bit32.band(__v[550], 252)
			mwrite("u8", __v[548], __v[552])
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			__v[554] = (v1 + 76)
			__v[556] = mread("u32", __v[554])
			__v[558] = ((bit32.bxor(__v[556], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[558] then
				_dispatchPc = 4
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 4 then
			__v[560] = (v1 + 16)
			__v[570], __v[572], __v[573] = __v[556], 0, 0
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			__v[574] = mread("ptr", __v[560])
			__v[576] = (__v[574] + (bit32.bxor(__v[572], 2147483648) - 2147483648) * 16)
			__v[578] = (__v[576] + 8)
			__v[580] = mread("u32", __v[578])
			__v[582] = ((bit32.bxor(__v[580], 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if __v[582] then
				_dispatchPc = 6
			else
				__v[596] = __v[570]
				_dispatchPc = 8
			end
		elseif _dispatchPc == 6 then
			__v[584] = mread("ptr", __v[576])
			__v[586] = (__v[584] + 9)
			__v[588] = mread("u8", __v[586])
			__v[590] = bit32.band(__v[588], 3)
			__v[592] = (__v[590] == 0)
			if __v[592] then
				__v[596] = __v[570]
				_dispatchPc = 8
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			reallymarkobject(a0, __v[584])
			__v[594] = mread("u32", __v[554])
			__v[596] = __v[594]
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			__v[598], __v[599] = bit32.band(__v[572] + 1, 0xFFFFFFFF), bit32.band(__v[573] + 0 + (__v[572] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[600], __v[601] = __v[596], bit32.arshift(__v[596], 31)
			__v[602] = (bit32.bxor(__v[599], 0x80000000) < bit32.bxor(__v[601], 0x80000000) or (bit32.bxor(__v[599], 0x80000000) == bit32.bxor(__v[601], 0x80000000) and __v[598] < __v[600]))
			if __v[602] then
				__v[570], __v[572], __v[573] = __v[596], __v[598], __v[599]
				_dispatchPc = 5
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			__v[562] = (v1 + 72)
			__v[564] = mread("u32", __v[562])
			__v[566] = ((bit32.bxor(__v[564], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[566] then
				_dispatchPc = 10
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 10 then
			__v[568] = (v1 + 56)
			__v[612], __v[614], __v[615] = __v[564], 0, 0
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			__v[616] = mread("ptr", __v[568])
			__v[618] = (__v[616] + (bit32.bxor(__v[614], 2147483648) - 2147483648) * 8)
			__v[620] = mread("ptr", __v[618])
			__v[622] = (__v[620] == 0)
			if __v[622] then
				__v[632] = __v[612]
				_dispatchPc = 13
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			__v[624] = (__v[620] + 9)
			__v[626] = mread("u8", __v[624])
			__v[628] = bit32.band(__v[626], 252)
			mwrite("u8", __v[624], __v[628])
			__v[630] = mread("u32", __v[562])
			__v[632] = __v[630]
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			__v[634], __v[635] = bit32.band(__v[614] + 1, 0xFFFFFFFF), bit32.band(__v[615] + 0 + (__v[614] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[636], __v[637] = __v[632], bit32.arshift(__v[632], 31)
			__v[638] = (bit32.bxor(__v[635], 0x80000000) < bit32.bxor(__v[637], 0x80000000) or (bit32.bxor(__v[635], 0x80000000) == bit32.bxor(__v[637], 0x80000000) and __v[634] < __v[636]))
			if __v[638] then
				__v[612], __v[614], __v[615] = __v[632], __v[634], __v[635]
				_dispatchPc = 11
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			__v[604] = (v1 + 88)
			__v[606] = mread("u32", __v[604])
			__v[608] = ((bit32.bxor(__v[606], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[608] then
				_dispatchPc = 15
			else
				__v[640] = __v[606]
				_dispatchPc = 20
			end
		elseif _dispatchPc == 15 then
			__v[610] = (v1 + 32)
			__v[652], __v[654], __v[655] = __v[606], 0, 0
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			__v[656] = mread("ptr", __v[610])
			__v[658] = (__v[656] + (bit32.bxor(__v[654], 2147483648) - 2147483648) * 8)
			__v[660] = mread("ptr", __v[658])
			__v[662] = (__v[660] == 0)
			if __v[662] then
				__v[674] = __v[652]
				_dispatchPc = 19
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			__v[664] = (__v[660] + 9)
			__v[666] = mread("u8", __v[664])
			__v[668] = bit32.band(__v[666], 3)
			__v[670] = (__v[668] == 0)
			if __v[670] then
				__v[674] = __v[652]
				_dispatchPc = 19
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			reallymarkobject(a0, __v[660])
			__v[672] = mread("u32", __v[604])
			__v[674] = __v[672]
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			__v[676], __v[677] = bit32.band(__v[654] + 1, 0xFFFFFFFF), bit32.band(__v[655] + 0 + (__v[654] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[678], __v[679] = __v[674], bit32.arshift(__v[674], 31)
			__v[680] = (bit32.bxor(__v[677], 0x80000000) < bit32.bxor(__v[679], 0x80000000) or (bit32.bxor(__v[677], 0x80000000) == bit32.bxor(__v[679], 0x80000000) and __v[676] < __v[678]))
			if __v[680] then
				__v[652], __v[654], __v[655] = __v[674], __v[676], __v[677]
				_dispatchPc = 16
			else
				__v[640] = __v[674]
				_dispatchPc = 20
			end
		elseif _dispatchPc == 20 then
			__v[642] = (v1 + 92)
			__v[644] = mread("u32", __v[642])
			__v[646] = ((bit32.bxor(__v[644], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[646] then
				_dispatchPc = 22
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			__v[648], __v[649] = __v[644], bit32.arshift(__v[644], 31)
			__v[712], __v[713], __v[714] = __v[648], __v[649], __v[640]
			_dispatchPc = 27
		elseif _dispatchPc == 22 then
			__v[650] = (v1 + 48)
			__v[682], __v[684], __v[685] = __v[644], 0, 0
			_dispatchPc = 23
		elseif _dispatchPc == 23 then
			__v[686] = mread("ptr", __v[650])
			__v[688] = (__v[686] + (bit32.bxor(__v[684], 2147483648) - 2147483648) * 16)
			__v[690] = mread("ptr", __v[688])
			__v[692] = (__v[690] == 0)
			if __v[692] then
				__v[702] = __v[682]
				_dispatchPc = 25
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			__v[694] = (__v[690] + 9)
			__v[696] = mread("u8", __v[694])
			__v[698] = bit32.band(__v[696], 252)
			mwrite("u8", __v[694], __v[698])
			__v[700] = mread("u32", __v[642])
			__v[702] = __v[700]
			_dispatchPc = 25
		elseif _dispatchPc == 25 then
			__v[704], __v[705] = bit32.band(__v[684] + 1, 0xFFFFFFFF), bit32.band(__v[685] + 0 + (__v[684] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[706], __v[707] = __v[702], bit32.arshift(__v[702], 31)
			__v[708] = (bit32.bxor(__v[705], 0x80000000) < bit32.bxor(__v[707], 0x80000000) or (bit32.bxor(__v[705], 0x80000000) == bit32.bxor(__v[707], 0x80000000) and __v[704] < __v[706]))
			if __v[708] then
				__v[682], __v[684], __v[685] = __v[702], __v[704], __v[705]
				_dispatchPc = 23
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 26 then
			__v[710] = mread("u32", __v[604])
			__v[712], __v[713], __v[714] = __v[706], __v[707], __v[710]
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			__v[716] = (v1 + 80)
			__v[718] = mread("u32", __v[716])
			__v[720], __v[721] = __v[718], bit32.arshift(__v[718], 31)
			__v[722], __v[723] = __v[714], bit32.arshift(__v[714], 31)
			__v[724] = mread("u32", __v[554])
			__v[726], __v[727] = __v[724], bit32.arshift(__v[724], 31)
			__v[728] = (v1 + 84)
			__v[730] = mread("u32", __v[728])
			__v[732], __v[733] = __v[730], bit32.arshift(__v[730], 31)
			__v[734] = mread("u32", __v[562])
			__v[736], __v[737] = __v[734], bit32.arshift(__v[734], 31)
			__v[738], __v[739] = bit32.band(__v[712] + __v[726], 0xFFFFFFFF), bit32.band(__v[713] + __v[727] + (__v[712] + __v[726] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[740], __v[741] = _i64_shl(__v[738], __v[739], 4)
			__v[742], __v[743] = bit32.band(__v[736] + __v[722], 0xFFFFFFFF), bit32.band(__v[737] + __v[723] + (__v[736] + __v[722] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[744], __v[745] = _i64_shl(__v[742], __v[743], 3)
			__v[746], __v[747] = bit32.band(__v[732] + __v[720], 0xFFFFFFFF), bit32.band(__v[733] + __v[721] + (__v[732] + __v[720] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[748], __v[749] = _i64_shl(__v[746], __v[747], 2)
			__v[750], __v[751] = bit32.band(__v[748] + 120, 0xFFFFFFFF), bit32.band(__v[749] + 0 + (__v[748] + 120 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[752], __v[753] = bit32.band(__v[750] + __v[740], 0xFFFFFFFF), bit32.band(__v[751] + __v[741] + (__v[750] + __v[740] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[754], __v[755] = bit32.band(__v[752] + __v[744], 0xFFFFFFFF), bit32.band(__v[753] + __v[745] + (__v[752] + __v[744] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[756], __v[757] = __v[754], __v[755]
			_dispatchPc = 94
		elseif _dispatchPc == 28 then
			__v[356] = (v1 + 160)
			__v[358] = mread("ptr", __v[356])
			mwrite("ptr", v0, __v[358])
			__v[360] = (a0 + 64)
			__v[362] = mread("ptr", __v[360])
			mwrite("ptr", __v[356], __v[362])
			mwrite("ptr", __v[360], v1)
			__v[364] = mread("u8", v2)
			__v[366] = bit32.band(__v[364], 251)
			mwrite("u8", v2, __v[366])
			__v[368] = (v1 + 128)
			__v[370] = mread("u32", __v[368])
			__v[372] = ((bit32.bxor(__v[370], 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if __v[372] then
				_dispatchPc = 29
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 29 then
			__v[374] = (v1 + 120)
			__v[376] = mread("ptr", __v[374])
			__v[378] = (__v[376] + 9)
			__v[380] = mread("u8", __v[378])
			__v[382] = bit32.band(__v[380], 3)
			__v[384] = (__v[382] == 0)
			if __v[384] then
				_dispatchPc = 31
			else
				_dispatchPc = 30
			end
		elseif _dispatchPc == 30 then
			reallymarkobject(a0, __v[376])
			_dispatchPc = 31
		elseif _dispatchPc == 31 then
			__v[386] = (v1 + 16)
			__v[388] = mread("ptr", __v[386])
			__v[390] = (v1 + 80)
			__v[392] = mread("ptr", __v[390])
			__v[394] = (v1 + 40)
			__v[396] = mread("ptr", __v[394])
			__v[398] = (__v[392] > __v[396])
			if __v[398] then
				__v[416] = __v[388]
				_dispatchPc = 33
			else
				__v[400], __v[402] = __v[392], __v[388]
				_dispatchPc = 32
			end
		elseif _dispatchPc == 32 then
			__v[404] = (__v[400] + 16)
			__v[406] = mread("ptr", __v[404])
			__v[408] = (__v[402] < __v[406])
			__v[410] = (if __v[408] then __v[406] else __v[402])
			__v[412] = (__v[400] + 40)
			__v[414] = (__v[412] > __v[396])
			if __v[414] then
				__v[416] = __v[410]
				_dispatchPc = 33
			else
				__v[400], __v[402] = __v[412], __v[410]
				_dispatchPc = 32
			end
		elseif _dispatchPc == 33 then
			__v[418] = (v1 + 64)
			__v[420] = mread("ptr", __v[418])
			__v[422] = (__v[420] < __v[388])
			if __v[422] then
				__v[428], __v[430] = __v[388], __v[420]
				_dispatchPc = 34
			else
				__v[424] = __v[420]
				_dispatchPc = 38
			end
		elseif _dispatchPc == 34 then
			__v[432] = (__v[430] + 8)
			__v[434] = mread("u32", __v[432])
			__v[436] = ((bit32.bxor(__v[434], 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if __v[436] then
				_dispatchPc = 35
			else
				__v[450] = __v[428]
				_dispatchPc = 37
			end
		elseif _dispatchPc == 35 then
			__v[438] = mread("ptr", __v[430])
			__v[440] = (__v[438] + 9)
			__v[442] = mread("u8", __v[440])
			__v[444] = bit32.band(__v[442], 3)
			__v[446] = (__v[444] == 0)
			if __v[446] then
				__v[450] = __v[428]
				_dispatchPc = 37
			else
				_dispatchPc = 36
			end
		elseif _dispatchPc == 36 then
			reallymarkobject(a0, __v[438])
			__v[448] = mread("ptr", __v[386])
			__v[450] = __v[448]
			_dispatchPc = 37
		elseif _dispatchPc == 37 then
			__v[452] = (__v[430] + 16)
			__v[454] = (__v[452] < __v[450])
			if __v[454] then
				__v[428], __v[430] = __v[450], __v[452]
				_dispatchPc = 34
			else
				__v[424] = __v[452]
				_dispatchPc = 38
			end
		elseif _dispatchPc == 38 then
			__v[426] = (__v[424] > __v[416])
			if __v[426] then
				_dispatchPc = 40
			else
				__v[456] = __v[424]
				_dispatchPc = 39
			end
		elseif _dispatchPc == 39 then
			__v[458] = (__v[456] + 8)
			mwrite("u32", __v[458], 0)
			__v[460] = (__v[456] + 16)
			__v[462] = (__v[460] > __v[416])
			if __v[462] then
				_dispatchPc = 40
			else
				__v[456] = __v[460]
				_dispatchPc = 39
			end
		elseif _dispatchPc == 40 then
			__v[464] = mread("ptr", __v[418])
			__v[466], __v[467] = __v[416], 0
			__v[468], __v[469] = __v[464], 0
			__v[470], __v[471] = bit32.band(__v[466] - __v[468], 0xFFFFFFFF), bit32.band(__v[467] - __v[469] - (__v[466] < __v[468] and 1 or 0), 0xFFFFFFFF)
			__v[472] = (v1 + 92)
			__v[474] = mread("u32", __v[472])
			__v[476] = ((bit32.bxor(__v[474], 2147483648) - 2147483648) > (bit32.bxor(20000, 2147483648) - 2147483648))
			if __v[476] then
				_dispatchPc = 45
			else
				_dispatchPc = 41
			end
		elseif _dispatchPc == 41 then
			__v[478] = mread("ptr", __v[394])
			__v[480], __v[481] = __v[478], 0
			__v[482] = mread("ptr", __v[390])
			__v[484], __v[485] = __v[482], 0
			__v[486], __v[487] = bit32.band(__v[480] - __v[484], 0xFFFFFFFF), bit32.band(__v[481] - __v[485] - (__v[480] < __v[484] and 1 or 0), 0xFFFFFFFF)
			__v[488], __v[489] = _i64_sdiv(__v[486], __v[487], 40, 0)
			__v[490] = bit32.band(__v[488], 4294967295)
			__v[492] = bit32.band(bit32.lshift(__v[490], 2), 4294967295)
			__v[494] = ((bit32.bxor(__v[492], 2147483648) - 2147483648) < (bit32.bxor(__v[474], 2147483648) - 2147483648))
			__v[496] = ((bit32.bxor(__v[474], 2147483648) - 2147483648) > (bit32.bxor(16, 2147483648) - 2147483648))
			__v[498] = (__v[496] and __v[494])
			if __v[498] then
				_dispatchPc = 42
			else
				_dispatchPc = 43
			end
		elseif _dispatchPc == 42 then
			__v[500] = bit32.rshift(__v[474], 1)
			luaD_reallocCI(v1, __v[500])
			_dispatchPc = 43
		elseif _dispatchPc == 43 then
			__v[502], __v[503] = _i64_lshr(__v[470], __v[471], 2)
			__v[504] = bit32.band(__v[502], 4294967295)
			__v[506] = bit32.band(__v[504], 4294967292)
			__v[508] = (v1 + 88)
			__v[510] = mread("u32", __v[508])
			__v[512] = ((bit32.bxor(__v[506], 2147483648) - 2147483648) < (bit32.bxor(__v[510], 2147483648) - 2147483648))
			__v[514] = ((bit32.bxor(__v[510], 2147483648) - 2147483648) > (bit32.bxor(90, 2147483648) - 2147483648))
			__v[516] = (__v[512] and __v[514])
			if __v[516] then
				_dispatchPc = 44
			else
				_dispatchPc = 45
			end
		elseif _dispatchPc == 44 then
			__v[518] = bit32.rshift(__v[510], 1)
			luaD_reallocstack(v1, __v[518])
			_dispatchPc = 45
		elseif _dispatchPc == 45 then
			__v[520] = (v1 + 88)
			__v[522] = mread("u32", __v[520])
			__v[524], __v[525] = __v[522], bit32.arshift(__v[522], 31)
			__v[526], __v[527] = _i64_shl(__v[524], __v[525], 4)
			__v[528], __v[529] = bit32.band(__v[526] + 184, 0xFFFFFFFF), bit32.band(__v[527] + 0 + (__v[526] + 184 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[530] = mread("u32", __v[472])
			__v[532], __v[533] = __v[530], bit32.arshift(__v[530], 31)
			__v[534], __v[535] = _i64_mul(__v[532], __v[533], 40, 0)
			__v[536], __v[537] = bit32.band(__v[528] + __v[534], 0xFFFFFFFF), bit32.band(__v[529] + __v[535] + (__v[528] + __v[534] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[756], __v[757] = __v[536], __v[537]
			_dispatchPc = 94
		elseif _dispatchPc == 46 then
			__v[232] = (v1 + 16)
			__v[234] = mread("ptr", __v[232])
			mwrite("ptr", v0, __v[234])
			__v[236] = (v1 + 24)
			__v[238] = mread("ptr", __v[236])
			__v[240] = (__v[238] + 9)
			__v[242] = mread("u8", __v[240])
			__v[244] = bit32.band(__v[242], 3)
			__v[246] = (__v[244] == 0)
			if __v[246] then
				_dispatchPc = 48
			else
				_dispatchPc = 47
			end
		elseif _dispatchPc == 47 then
			reallymarkobject(a0, __v[238])
			_dispatchPc = 48
		elseif _dispatchPc == 48 then
			__v[248] = (v1 + 10)
			__v[250] = mread("u8", __v[248])
			__v[252] = (__v[250] == 0)
			if __v[252] then
				_dispatchPc = 55
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 49 then
			__v[254] = (v1 + 11)
			__v[256] = mread("u8", __v[254])
			__v[258] = (__v[256] == 0)
			if __v[258] then
				__v[340] = 0
				_dispatchPc = 62
			else
				_dispatchPc = 50
			end
		elseif _dispatchPc == 50 then
			__v[260] = (v1 + 40)
			__v[262], __v[264], __v[265] = __v[256], 0, 0
			_dispatchPc = 51
		elseif _dispatchPc == 51 then
			__v[266] = (__v[260] + (bit32.bxor(__v[264], 2147483648) - 2147483648) * 16)
			__v[268] = (__v[266] + 8)
			__v[270] = mread("u32", __v[268])
			__v[272] = ((bit32.bxor(__v[270], 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if __v[272] then
				_dispatchPc = 52
			else
				__v[286] = __v[262]
				_dispatchPc = 54
			end
		elseif _dispatchPc == 52 then
			__v[274] = mread("ptr", __v[266])
			__v[276] = (__v[274] + 9)
			__v[278] = mread("u8", __v[276])
			__v[280] = bit32.band(__v[278], 3)
			__v[282] = (__v[280] == 0)
			if __v[282] then
				__v[286] = __v[262]
				_dispatchPc = 54
			else
				_dispatchPc = 53
			end
		elseif _dispatchPc == 53 then
			reallymarkobject(a0, __v[274])
			__v[284] = mread("u8", __v[254])
			__v[286] = __v[284]
			_dispatchPc = 54
		elseif _dispatchPc == 54 then
			__v[288], __v[289] = bit32.band(__v[264] + 1, 0xFFFFFFFF), bit32.band(__v[265] + 0 + (__v[264] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[290], __v[291] = __v[286], 0
			__v[292] = (__v[289] < __v[291] or (__v[289] == __v[291] and __v[288] < __v[290]))
			if __v[292] then
				__v[262], __v[264], __v[265] = __v[286], __v[288], __v[289]
				_dispatchPc = 51
			else
				__v[340] = __v[286]
				_dispatchPc = 62
			end
		elseif _dispatchPc == 55 then
			__v[294] = (v1 + 32)
			__v[296] = mread("ptr", __v[294])
			__v[298] = (__v[296] + 9)
			__v[300] = mread("u8", __v[298])
			__v[302] = bit32.band(__v[300], 3)
			__v[304] = (__v[302] == 0)
			if __v[304] then
				_dispatchPc = 57
			else
				_dispatchPc = 56
			end
		elseif _dispatchPc == 56 then
			reallymarkobject(a0, __v[296])
			_dispatchPc = 57
		elseif _dispatchPc == 57 then
			__v[306] = (v1 + 11)
			__v[308] = mread("u8", __v[306])
			__v[310] = (__v[308] == 0)
			if __v[310] then
				__v[340] = 0
				_dispatchPc = 62
			else
				_dispatchPc = 58
			end
		elseif _dispatchPc == 58 then
			__v[312] = (v1 + 40)
			__v[314], __v[316], __v[317] = __v[308], 0, 0
			_dispatchPc = 59
		elseif _dispatchPc == 59 then
			__v[318] = (__v[312] + (bit32.bxor(__v[316], 2147483648) - 2147483648) * 8)
			__v[320] = mread("ptr", __v[318])
			__v[322] = (__v[320] + 9)
			__v[324] = mread("u8", __v[322])
			__v[326] = bit32.band(__v[324], 3)
			__v[328] = (__v[326] == 0)
			if __v[328] then
				__v[332] = __v[314]
				_dispatchPc = 61
			else
				_dispatchPc = 60
			end
		elseif _dispatchPc == 60 then
			reallymarkobject(a0, __v[320])
			__v[330] = mread("u8", __v[306])
			__v[332] = __v[330]
			_dispatchPc = 61
		elseif _dispatchPc == 61 then
			__v[334], __v[335] = bit32.band(__v[316] + 1, 0xFFFFFFFF), bit32.band(__v[317] + 0 + (__v[316] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[336], __v[337] = __v[332], 0
			__v[338] = (__v[335] < __v[337] or (__v[335] == __v[337] and __v[334] < __v[336]))
			if __v[338] then
				__v[314], __v[316], __v[317] = __v[332], __v[334], __v[335]
				_dispatchPc = 59
			else
				__v[340] = __v[332]
				_dispatchPc = 62
			end
		elseif _dispatchPc == 62 then
			__v[342] = mread("u8", __v[248])
			__v[344] = (__v[342] == 0)
			__v[346], __v[347] = __v[340], 0
			__v[348], __v[349] = (if __v[344] then 3 else 4), (if __v[344] then 0 else 0)
			__v[350], __v[351] = _i64_shl(__v[346], __v[347], __v[348])
			__v[352], __v[353] = bit32.band(__v[350] + 40, 0xFFFFFFFF), bit32.band(__v[351] + 0 + (__v[350] + 40 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[354], __v[355] = bit32.band(__v[352], 65528), bit32.band(__v[353], 0)
			__v[756], __v[757] = __v[354], __v[355]
			_dispatchPc = 94
		elseif _dispatchPc == 63 then
			v7 = (v1 + 48)
			v8 = mread("ptr", v7)
			mwrite("ptr", v0, v8)
			v9 = (v1 + 16)
			v10 = mread("ptr", v9)
			v11 = (v10 == 0)
			if v11 then
				v46 = false
				_dispatchPc = 72
			else
				_dispatchPc = 64
			end
		elseif _dispatchPc == 64 then
			v12 = (v10 + 9)
			v13 = mread("u8", v12)
			v14 = bit32.band(v13, 3)
			v15 = (v14 == 0)
			if v15 then
				v18 = v10
				_dispatchPc = 66
			else
				_dispatchPc = 65
			end
		elseif _dispatchPc == 65 then
			reallymarkobject(a0, v10)
			v16 = mread("ptr", v9)
			v17 = (v16 == 0)
			if v17 then
				v46 = false
				_dispatchPc = 72
			else
				v18 = v16
				_dispatchPc = 66
			end
		elseif _dispatchPc == 66 then
			v19 = (v18 + 10)
			v20 = mread("u8", v19)
			v21 = bit32.band(v20, 8)
			v22 = (v21 == 0)
			if v22 then
				_dispatchPc = 67
			else
				v46 = false
				_dispatchPc = 72
			end
		elseif _dispatchPc == 67 then
			v23 = (a0 + 320)
			v24 = mread("ptr", v23)
			v25 = luaT_gettm(v18, 3, v24)
			v26 = (v25 == 0)
			if v26 then
				v46 = false
				_dispatchPc = 72
			else
				_dispatchPc = 68
			end
		elseif _dispatchPc == 68 then
			v27 = (v25 + 8)
			v28 = mread("u32", v27)
			v29 = (v28 == 4)
			if v29 then
				_dispatchPc = 69
			else
				v46 = false
				_dispatchPc = 72
			end
		elseif _dispatchPc == 69 then
			v30 = mread("ptr", v25)
			v31 = (v30 + 24)
			v32 = strchr(v31, 107)
			v33 = (v32 ~= 0)
			v34 = strchr(v31, 118)
			v35 = (v34 ~= 0)
			v36 = (if v33 then true else v35)
			if v36 then
				_dispatchPc = 70
			else
				v46 = false
				_dispatchPc = 72
			end
		elseif _dispatchPc == 70 then
			v37 = mread("u8", v2)
			v38 = bit32.band(v37, 231)
			v39 = (if v33 then 8 else 0)
			v40 = (if v35 then 16 else 0)
			v41 = bit32.bor(v40, v39)
			v42 = bit32.bor(v41, v38)
			mwrite("u8", v2, v42)
			v43 = (a0 + 72)
			v44 = mread("ptr", v43)
			mwrite("ptr", v7, v44)
			mwrite("ptr", v43, v1)
			v45 = (if v33 then v35 else false)
			if v45 then
				_dispatchPc = 92
			else
				_dispatchPc = 71
			end
		elseif _dispatchPc == 71 then
			if v35 then
				v65, v66 = v33, true
				_dispatchPc = 78
			else
				v46 = v33
				_dispatchPc = 72
			end
		elseif _dispatchPc == 72 then
			v47 = (v1 + 56)
			v48 = mread("u32", v47)
			v49 = (v48 == 0)
			if v49 then
				v65, v66 = v46, false
				_dispatchPc = 78
			else
				_dispatchPc = 73
			end
		elseif _dispatchPc == 73 then
			v50 = (v1 + 24)
			v51lo, v51hi = v48, bit32.arshift(v48, 31)
			v52lo, v52hi = v51lo, v51hi
			_dispatchPc = 74
		elseif _dispatchPc == 74 then
			v53lo, v53hi = bit32.band(v52lo + 4294967295, 0xFFFFFFFF), bit32.band(v52hi + 4294967295 + (v52lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v54 = mread("ptr", v50)
			v55 = (v54 + (bit32.bxor(v53lo, 2147483648) - 2147483648) * 16)
			v56 = (v55 + 8)
			v57 = mread("u32", v56)
			v58 = ((bit32.bxor(v57, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if v58 then
				_dispatchPc = 75
			else
				_dispatchPc = 77
			end
		elseif _dispatchPc == 75 then
			v59 = mread("ptr", v55)
			v60 = (v59 + 9)
			v61 = mread("u8", v60)
			v62 = bit32.band(v61, 3)
			v63 = (v62 == 0)
			if v63 then
				_dispatchPc = 77
			else
				_dispatchPc = 76
			end
		elseif _dispatchPc == 76 then
			reallymarkobject(a0, v59)
			_dispatchPc = 77
		elseif _dispatchPc == 77 then
			v64 = (v53lo == 0 and v53hi == 0)
			if v64 then
				v65, v66 = v46, false
				_dispatchPc = 78
			else
				v52lo, v52hi = v53lo, v53hi
				_dispatchPc = 74
			end
		elseif _dispatchPc == 78 then
			v67 = (v1 + 11)
			v68 = mread("u8", v67)
			v69 = v68
			v70 = (v1 + 32)
			v71 = bit32.band(bit32.lshift(4294967295, v69), 4294967295)
			v72 = bit32.bxor(v71, 4294967295)
			v73lo, v73hi = v72, 0
			v74lo, v74hi = v73lo, v73hi
			_dispatchPc = 79
		elseif _dispatchPc == 79 then
			v75 = mread("ptr", v70)
			v76 = (v75 + (bit32.bxor(v74lo, 2147483648) - 2147483648) * 40)
			v77 = (v76 + 8)
			v78 = mread("u32", v77)
			v79 = (v78 == 0)
			if v79 then
				_dispatchPc = 88
			else
				_dispatchPc = 80
			end
		elseif _dispatchPc == 80 then
			if v65 then
				_dispatchPc = 84
			else
				_dispatchPc = 81
			end
		elseif _dispatchPc == 81 then
			v83 = (v76 + 24)
			v84 = mread("u32", v83)
			v85 = ((bit32.bxor(v84, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if v85 then
				_dispatchPc = 82
			else
				_dispatchPc = 84
			end
		elseif _dispatchPc == 82 then
			v86 = (v76 + 16)
			v87 = mread("ptr", v86)
			v88 = (v87 + 9)
			v89 = mread("u8", v88)
			v90 = bit32.band(v89, 3)
			v91 = (v90 == 0)
			if v91 then
				_dispatchPc = 84
			else
				_dispatchPc = 83
			end
		elseif _dispatchPc == 83 then
			reallymarkobject(a0, v87)
			_dispatchPc = 84
		elseif _dispatchPc == 84 then
			if v66 then
				_dispatchPc = 90
			else
				_dispatchPc = 85
			end
		elseif _dispatchPc == 85 then
			v92 = mread("u32", v77)
			v93 = ((bit32.bxor(v92, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if v93 then
				_dispatchPc = 86
			else
				_dispatchPc = 90
			end
		elseif _dispatchPc == 86 then
			v94 = mread("ptr", v76)
			v95 = (v94 + 9)
			v96 = mread("u8", v95)
			v97 = bit32.band(v96, 3)
			v98 = (v97 == 0)
			if v98 then
				_dispatchPc = 90
			else
				_dispatchPc = 87
			end
		elseif _dispatchPc == 87 then
			reallymarkobject(a0, v94)
			_dispatchPc = 90
		elseif _dispatchPc == 88 then
			v80 = (v76 + 24)
			v81 = mread("u32", v80)
			v82 = ((bit32.bxor(v81, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if v82 then
				_dispatchPc = 89
			else
				_dispatchPc = 90
			end
		elseif _dispatchPc == 89 then
			mwrite("u32", v80, 11)
			_dispatchPc = 90
		elseif _dispatchPc == 90 then
			v99lo, v99hi = bit32.band(v74lo + 4294967295, 0xFFFFFFFF), bit32.band(v74hi + 4294967295 + (v74lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[200] = (v74lo == 0 and v74hi == 0)
			if __v[200] then
				_dispatchPc = 91
			else
				v74lo, v74hi = v99lo, v99hi
				_dispatchPc = 79
			end
		elseif _dispatchPc == 91 then
			__v[202] = (v65 or v66)
			if __v[202] then
				_dispatchPc = 92
			else
				_dispatchPc = 93
			end
		elseif _dispatchPc == 92 then
			__v[204] = mread("u8", v2)
			__v[206] = bit32.band(__v[204], 251)
			mwrite("u8", v2, __v[206])
			_dispatchPc = 93
		elseif _dispatchPc == 93 then
			__v[208] = (v1 + 56)
			__v[210] = mread("u32", __v[208])
			__v[212], __v[213] = __v[210], bit32.arshift(__v[210], 31)
			__v[214], __v[215] = _i64_shl(__v[212], __v[213], 4)
			__v[216], __v[217] = bit32.band(__v[214] + 64, 0xFFFFFFFF), bit32.band(__v[215] + 0 + (__v[214] + 64 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[218] = (v1 + 11)
			__v[220] = mread("u8", __v[218])
			__v[222] = __v[220]
			__v[224] = bit32.band(bit32.lshift(1, __v[222]), 4294967295)
			__v[226], __v[227] = __v[224], bit32.arshift(__v[224], 31)
			__v[228], __v[229] = _i64_mul(__v[226], __v[227], 40, 0)
			__v[230], __v[231] = bit32.band(__v[216] + __v[228], 0xFFFFFFFF), bit32.band(__v[217] + __v[229] + (__v[216] + __v[228] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[756], __v[757] = __v[230], __v[231]
			_dispatchPc = 94
		elseif _dispatchPc == 94 then
			return __v[756], __v[757]
		end
	end
end
_functab[329] = propagatemark
mwrite("u32", _mfunctab + 1056, 329)

-- void (ptr)
function markmt(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: number, v5: number, v6: boolean, v7: ptr, v8: ptr, v9: boolean, v10: ptr, v11: number, v12: number, v13: boolean, v14: ptr, v15: ptr, v16: boolean, v17: ptr, v18: number, v19: number, v20: boolean, v21: ptr, v22: ptr, v23: boolean, v24: ptr, v25: number, v26: number, v27: boolean, v28: ptr, v29: ptr, v30: boolean, v31: ptr, v32: number, v33: number, v34: boolean, v35: ptr, v36: ptr, v37: boolean, v38: ptr, v39: number, v40: number, v41: boolean, v42: ptr, v43: ptr, v44: boolean, v45: ptr, v46: number, v47: number, v48: boolean, v49: ptr, v50: ptr, v51: boolean, v52: ptr, v53: number, v54: number, v55: boolean, v56: ptr, v57: ptr, v58: boolean, v59: ptr, v60: number, v61: number, v62: boolean
	v0 = (a0 + 224)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
	else
		v3 = (v1 + 9)
		v4 = mread("u8", v3)
		v5 = bit32.band(v4, 3)
		v6 = (v5 == 0)
		if v6 then
		else
			reallymarkobject(a0, v1)
		end
	end
	v7 = (a0 + 232)
	v8 = mread("ptr", v7)
	v9 = (v8 == 0)
	if v9 then
	else
		v10 = (v8 + 9)
		v11 = mread("u8", v10)
		v12 = bit32.band(v11, 3)
		v13 = (v12 == 0)
		if v13 then
		else
			reallymarkobject(a0, v8)
		end
	end
	v14 = (a0 + 240)
	v15 = mread("ptr", v14)
	v16 = (v15 == 0)
	if v16 then
	else
		v17 = (v15 + 9)
		v18 = mread("u8", v17)
		v19 = bit32.band(v18, 3)
		v20 = (v19 == 0)
		if v20 then
		else
			reallymarkobject(a0, v15)
		end
	end
	v21 = (a0 + 248)
	v22 = mread("ptr", v21)
	v23 = (v22 == 0)
	if v23 then
	else
		v24 = (v22 + 9)
		v25 = mread("u8", v24)
		v26 = bit32.band(v25, 3)
		v27 = (v26 == 0)
		if v27 then
		else
			reallymarkobject(a0, v22)
		end
	end
	v28 = (a0 + 256)
	v29 = mread("ptr", v28)
	v30 = (v29 == 0)
	if v30 then
	else
		v31 = (v29 + 9)
		v32 = mread("u8", v31)
		v33 = bit32.band(v32, 3)
		v34 = (v33 == 0)
		if v34 then
		else
			reallymarkobject(a0, v29)
		end
	end
	v35 = (a0 + 264)
	v36 = mread("ptr", v35)
	v37 = (v36 == 0)
	if v37 then
	else
		v38 = (v36 + 9)
		v39 = mread("u8", v38)
		v40 = bit32.band(v39, 3)
		v41 = (v40 == 0)
		if v41 then
		else
			reallymarkobject(a0, v36)
		end
	end
	v42 = (a0 + 272)
	v43 = mread("ptr", v42)
	v44 = (v43 == 0)
	if v44 then
	else
		v45 = (v43 + 9)
		v46 = mread("u8", v45)
		v47 = bit32.band(v46, 3)
		v48 = (v47 == 0)
		if v48 then
		else
			reallymarkobject(a0, v43)
		end
	end
	v49 = (a0 + 280)
	v50 = mread("ptr", v49)
	v51 = (v50 == 0)
	if v51 then
	else
		v52 = (v50 + 9)
		v53 = mread("u8", v52)
		v54 = bit32.band(v53, 3)
		v55 = (v54 == 0)
		if v55 then
		else
			reallymarkobject(a0, v50)
		end
	end
	v56 = (a0 + 288)
	v57 = mread("ptr", v56)
	v58 = (v57 == 0)
	if v58 then
	else
		v59 = (v57 + 9)
		v60 = mread("u8", v59)
		v61 = bit32.band(v60, 3)
		v62 = (v61 == 0)
		if v62 then
		else
			reallymarkobject(a0, v57)
		end
	end
	return
end
_functab[330] = markmt
mwrite("u32", _mfunctab + 1060, 330)

