--!native
--!optimize 2

type ptr = number


-- ptr (ptr, i32, ptr)
function luaF_newCclosure(a0: ptr, a1: number, a2: ptr): ptr
	local v0: number, v1: number, v2lo: number, v2hi: number, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: ptr
	v0 = bit32.band(bit32.lshift(a1, 4), 4294967295)
	v1 = bit32.band((v0 + 40), 4294967295)
	v2lo, v2hi = bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), 31)
	v3 = luaM_realloc_(a0, 0, 0, 0, v2lo, v2hi)
	luaC_link(a0, v3, 6)
	v4 = (v3 + 10)
	mwrite("u8", v4, 1)
	v5 = (v3 + 24)
	mwrite("ptr", v5, a2)
	v6 = bit32.band(a1, 255)
	v7 = (v3 + 11)
	mwrite("u8", v7, v6)
	return v3
end
_functab[241] = luaF_newCclosure
mwrite("u32", _mfunctab + 960, 241)

-- ptr (ptr, i32, ptr)
function luaF_newLclosure(a0: ptr, a1: number, a2: ptr): ptr
	local v0: number, v1: number, v2lo: number, v2hi: number, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: ptr, v8: boolean, v9: number, v10lo: number, v10hi: number, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16: ptr, v17lo: number, v17hi: number, v18lo: number, v18hi: number
	v0 = bit32.band(bit32.lshift(a1, 3), 4294967295)
	v1 = bit32.band((v0 + 40), 4294967295)
	v2lo, v2hi = bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), 31)
	v3 = luaM_realloc_(a0, 0, 0, 0, v2lo, v2hi)
	luaC_link(a0, v3, 6)
	v4 = (v3 + 10)
	mwrite("u8", v4, 0)
	v5 = (v3 + 24)
	mwrite("ptr", v5, a2)
	v6 = bit32.band(a1, 255)
	v7 = (v3 + 11)
	mwrite("u8", v7, v6)
	v8 = (a1 == 0)
	if v8 then
	else
		v9 = bit32.band((a1 + 4294967295), 4294967295)
		v10lo, v10hi = bit32.arshift(bit32.lshift(v9, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v9, 32 - 32), 32 - 32), 31)
		v11lo, v11hi = _i64_shl(v10lo, v10hi, 3)
		v12lo, v12hi = bit32.band(v11lo + 40, 0xFFFFFFFF), bit32.band(v11hi + 0 + (v11lo + 40 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
		v13lo, v13hi = v9, 0
		v14lo, v14hi = _i64_shl(v13lo, v13hi, 3)
		v15lo, v15hi = bit32.band(v12lo - v14lo, 0xFFFFFFFF), bit32.band(v12hi - v14hi - (v12lo < v14lo and 1 or 0), 0xFFFFFFFF)
		v16 = (v3 + bit32.arshift(bit32.lshift(v15lo, 32 - 32), 32 - 32))
		v17lo, v17hi = a1, 0
		v18lo, v18hi = _i64_shl(v17lo, v17hi, 3)
		llvm_memset_p0_i64(v16, 0, v18lo, v18hi, false)
	end
	return v3
end
_functab[242] = luaF_newLclosure
mwrite("u32", _mfunctab + 964, 242)

-- ptr (ptr)
function luaF_newupval(a0: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr
	v0 = luaM_realloc_(a0, 0, 0, 0, 40, 0)
	luaC_link(a0, v0, 10)
	v1 = (v0 + 24)
	v2 = (v0 + 16)
	mwrite("ptr", v2, v1)
	v3 = (v0 + 32)
	mwrite("u32", v3, 0)
	return v0
end
_functab[243] = luaF_newupval
mwrite("u32", _mfunctab + 968, 243)

-- ptr (ptr, ptr)
function luaF_findupval(a0: ptr, a1: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: boolean, v6: ptr, v7: ptr, v8: boolean, v9: boolean, v10: ptr, v11: number, v12: ptr, v13: number, v14: number, v15: number, v16: number, v17: boolean, v18: number, v19: ptr, v20: ptr, v21: ptr, v22: number, v23: number, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = (a0 + 32)
			v1 = mread("ptr", v0)
			v2 = (a0 + 152)
			v3 = v2
			__PC = 1
		elseif __PC == 1 then
			v4 = mread("ptr", v3)
			v5 = (v4 == 0)
			if v5 then
				__PC = 6
			else
				__PC = 2
			end
		elseif __PC == 2 then
			v6 = (v4 + 16)
			v7 = mread("ptr", v6)
			v8 = (v7 < a1)
			if v8 then
				__PC = 6
			else
				__PC = 3
			end
		elseif __PC == 3 then
			v9 = (v7 == a1)
			if v9 then
				__PC = 4
			else
				v3 = v4
				__PC = 1
			end
		elseif __PC == 4 then
			v10 = (v4 + 9)
			v11 = mread("u8", v10)
			v12 = (v1 + 32)
			v13 = mread("u8", v12)
			v14 = bit32.bxor(v13, 255)
			v15 = bit32.band(v11, 3)
			v16 = bit32.band(v15, v14)
			v17 = (v16 == 0)
			if v17 then
				v33 = v4
				__PC = 7
			else
				__PC = 5
			end
		elseif __PC == 5 then
			v18 = bit32.bxor(v11, 3)
			mwrite("u8", v10, v18)
			v33 = v4
			__PC = 7
		elseif __PC == 6 then
			v19 = luaM_realloc_(a0, 0, 0, 0, 40, 0)
			v20 = (v19 + 8)
			mwrite("u8", v20, 10)
			v21 = (v1 + 32)
			v22 = mread("u8", v21)
			v23 = bit32.band(v22, 3)
			v24 = (v19 + 9)
			mwrite("u8", v24, v23)
			v25 = (v19 + 16)
			mwrite("ptr", v25, a1)
			v26 = mread("ptr", v3)
			mwrite("ptr", v19, v26)
			mwrite("ptr", v3, v19)
			v27 = (v1 + 184)
			v28 = (v19 + 24)
			mwrite("ptr", v28, v27)
			v29 = (v1 + 216)
			v30 = mread("ptr", v29)
			v31 = (v19 + 32)
			mwrite("ptr", v31, v30)
			v32 = (v30 + 24)
			mwrite("ptr", v32, v19)
			mwrite("ptr", v29, v19)
			v33 = v19
			__PC = 7
		elseif __PC == 7 then
			return v33
		end
	end
end
_functab[244] = luaF_findupval
mwrite("u32", _mfunctab + 972, 244)

-- void (ptr, ptr)
function luaF_freeupval(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: boolean, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr
	v0 = (a1 + 16)
	v1 = mread("ptr", v0)
	v2 = (a1 + 24)
	v3 = (v1 == v2)
	if v3 then
	else
		v4 = mread("ptr", v2)
		v5 = (a1 + 32)
		v6 = mread("ptr", v5)
		v7 = (v6 + 24)
		mwrite("ptr", v7, v4)
		v8 = mread("ptr", v5)
		v9 = (v4 + 32)
		mwrite("ptr", v9, v8)
	end
	v10 = luaM_realloc_(a0, a1, 40, 0, 0, 0)
	return
end
_functab[245] = luaF_freeupval
mwrite("u32", _mfunctab + 976, 245)

-- void (ptr, ptr)
function luaF_close(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: boolean, v10: ptr, v11: ptr, v12: number, v13: number, v14: number, v15: number, v16: number, v17: boolean, v18: ptr, v19: boolean, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34lo: number, v34hi: number, v35: ptr, v36: number, v37: ptr, v38: boolean
	v0 = (a0 + 152)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
	else
		v3 = (a0 + 32)
		v4 = mread("ptr", v3)
		v5 = (v4 + 32)
		v6 = v1
		while true do
			v7 = (v6 + 16)
			v8 = mread("ptr", v7)
			v9 = (v8 < a1)
			if v9 then
				break
			end
			v10 = mread("ptr", v6)
			mwrite("ptr", v0, v10)
			v11 = (v6 + 9)
			v12 = mread("u8", v11)
			v13 = mread("u8", v5)
			v14 = bit32.bxor(v13, 255)
			v15 = bit32.band(v12, 3)
			v16 = bit32.band(v15, v14)
			v17 = (v16 == 0)
			v18 = (v6 + 24)
			if v17 then
				v27 = mread("ptr", v18)
				v28 = (v6 + 32)
				v29 = mread("ptr", v28)
				v30 = (v29 + 24)
				mwrite("ptr", v30, v27)
				v31 = mread("ptr", v28)
				v32 = (v27 + 32)
				mwrite("ptr", v32, v31)
				v33 = mread("ptr", v7)
				v34lo, v34hi = mread("u32", v33), mread("u32", (v33 + 4))
				mwrite("u32", v18, v34lo)
				mwrite("u32", (v18 + 4), v34hi)
				v35 = (v33 + 8)
				v36 = mread("u32", v35)
				mwrite("u32", v28, v36)
				mwrite("ptr", v7, v18)
				luaC_linkupval(a0, v6)
			else
				v19 = (v8 == v18)
				if v19 then
				else
					v20 = mread("ptr", v18)
					v21 = (v6 + 32)
					v22 = mread("ptr", v21)
					v23 = (v22 + 24)
					mwrite("ptr", v23, v20)
					v24 = mread("ptr", v21)
					v25 = (v20 + 32)
					mwrite("ptr", v25, v24)
				end
				v26 = luaM_realloc_(a0, v6, 40, 0, 0, 0)
			end
			v37 = mread("ptr", v0)
			v38 = (v37 == 0)
			if v38 then
				break
			else
				v6 = v37
			end
		end
	end
	return
end
_functab[246] = luaF_close
mwrite("u32", _mfunctab + 980, 246)

-- ptr (ptr)
function luaF_newproto(a0: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr
	v0 = luaM_realloc_(a0, 0, 0, 0, 120, 0)
	luaC_link(a0, v0, 9)
	v1 = (v0 + 16)
	v2 = (v0 + 112)
	llvm_memset_p0_i64(v1, 0, 88, 0, false)
	mwrite("u32", v2, 0)
	return v0
end
_functab[247] = luaF_newproto
mwrite("u32", _mfunctab + 984, 247)

-- void (ptr, ptr)
function luaF_freeproto(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: number, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: number, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: number, v25lo: number, v25hi: number, v26lo: number, v26hi: number, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: number, v32lo: number, v32hi: number, v33lo: number, v33hi: number, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: number, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr
	v0 = (a1 + 24)
	v1 = mread("ptr", v0)
	v2 = (a1 + 80)
	v3 = mread("u32", v2)
	v4lo, v4hi = bit32.arshift(bit32.lshift(v3, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v3, 32 - 32), 32 - 32), 31)
	v5lo, v5hi = _i64_shl(v4lo, v4hi, 2)
	v6 = luaM_realloc_(a0, v1, v5lo, v5hi, 0, 0)
	v7 = (a1 + 32)
	v8 = mread("ptr", v7)
	v9 = (a1 + 88)
	v10 = mread("u32", v9)
	v11lo, v11hi = bit32.arshift(bit32.lshift(v10, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v10, 32 - 32), 32 - 32), 31)
	v12lo, v12hi = _i64_shl(v11lo, v11hi, 3)
	v13 = luaM_realloc_(a0, v8, v12lo, v12hi, 0, 0)
	v14 = (a1 + 16)
	v15 = mread("ptr", v14)
	v16 = (a1 + 76)
	v17 = mread("u32", v16)
	v18lo, v18hi = bit32.arshift(bit32.lshift(v17, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v17, 32 - 32), 32 - 32), 31)
	v19lo, v19hi = _i64_shl(v18lo, v18hi, 4)
	v20 = luaM_realloc_(a0, v15, v19lo, v19hi, 0, 0)
	v21 = (a1 + 40)
	v22 = mread("ptr", v21)
	v23 = (a1 + 84)
	v24 = mread("u32", v23)
	v25lo, v25hi = bit32.arshift(bit32.lshift(v24, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v24, 32 - 32), 32 - 32), 31)
	v26lo, v26hi = _i64_shl(v25lo, v25hi, 2)
	v27 = luaM_realloc_(a0, v22, v26lo, v26hi, 0, 0)
	v28 = (a1 + 48)
	v29 = mread("ptr", v28)
	v30 = (a1 + 92)
	v31 = mread("u32", v30)
	v32lo, v32hi = bit32.arshift(bit32.lshift(v31, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v31, 32 - 32), 32 - 32), 31)
	v33lo, v33hi = _i64_shl(v32lo, v32hi, 4)
	v34 = luaM_realloc_(a0, v29, v33lo, v33hi, 0, 0)
	v35 = (a1 + 56)
	v36 = mread("ptr", v35)
	v37 = (a1 + 72)
	v38 = mread("u32", v37)
	v39lo, v39hi = bit32.arshift(bit32.lshift(v38, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v38, 32 - 32), 32 - 32), 31)
	v40lo, v40hi = _i64_shl(v39lo, v39hi, 3)
	v41 = luaM_realloc_(a0, v36, v40lo, v40hi, 0, 0)
	v42 = luaM_realloc_(a0, a1, 120, 0, 0, 0)
	return
end
_functab[248] = luaF_freeproto
mwrite("u32", _mfunctab + 988, 248)

-- void (ptr, ptr)
function luaF_freeclosure(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: number, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10: ptr
	v0 = (a1 + 10)
	v1 = mread("u8", v0)
	v2 = (v1 == 0)
	v3 = (a1 + 11)
	v4 = mread("u8", v3)
	v5lo, v5hi = v4, 0
	v6lo, v6hi = (if v2 then 3 else 4), (if v2 then 0 else 0)
	v7lo, v7hi = _i64_shl(v5lo, v5hi, v6lo)
	v8lo, v8hi = bit32.band(v7lo + 40, 0xFFFFFFFF), bit32.band(v7hi + 0 + (v7lo + 40 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
	v9lo, v9hi = bit32.band(v8lo, 65528), bit32.band(v8hi, 0)
	v10 = luaM_realloc_(a0, a1, v9lo, v9hi, 0, 0)
	return
end
_functab[249] = luaF_freeclosure
mwrite("u32", _mfunctab + 992, 249)

-- ptr (ptr, i32, i32)
function luaF_getlocalname(a0: ptr, a1: number, a2: number): ptr
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: ptr, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7: number, v8: ptr, v9: ptr, v10: number, v11: boolean, v12: ptr, v13: number, v14: boolean, v15: number, v16: boolean, v17: ptr, v18: ptr, v19: number, v20lo: number, v20hi: number, v21: boolean, v22: ptr
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = (a0 + 92)
			v1 = mread("u32", v0)
			v2 = (bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v2 then
				__PC = 1
			else
				v22 = 0
				__PC = 7
			end
		elseif __PC == 1 then
			v3 = (a0 + 48)
			v4 = mread("ptr", v3)
			v5lo, v5hi = v1, 0
			v6lo, v6hi, v7 = 0, 0, a1
			__PC = 2
		elseif __PC == 2 then
			v8 = (v4 + bit32.arshift(bit32.lshift(v6lo, 32 - 32), 32 - 32) * 16)
			v9 = (v8 + 8)
			v10 = mread("u32", v9)
			v11 = (bit32.arshift(bit32.lshift(v10, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32))
			if v11 then
				v22 = 0
				__PC = 7
			else
				__PC = 3
			end
		elseif __PC == 3 then
			v12 = (v8 + 12)
			v13 = mread("u32", v12)
			v14 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(v13, 32 - 32), 32 - 32))
			if v14 then
				__PC = 4
			else
				v19 = v7
				__PC = 5
			end
		elseif __PC == 4 then
			v15 = bit32.band((v7 + 4294967295), 4294967295)
			v16 = (v15 == 0)
			if v16 then
				__PC = 6
			else
				v19 = v15
				__PC = 5
			end
		elseif __PC == 5 then
			v20lo, v20hi = bit32.band(v6lo + 1, 0xFFFFFFFF), bit32.band(v6hi + 0 + (v6lo + 1 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			v21 = (v20lo == v5lo and v20hi == v5hi)
			if v21 then
				v22 = 0
				__PC = 7
			else
				v6lo, v6hi, v7 = v20lo, v20hi, v19
				__PC = 2
			end
		elseif __PC == 6 then
			v17 = mread("ptr", v8)
			v18 = (v17 + 24)
			v22 = v18
			__PC = 7
		elseif __PC == 7 then
			return v22
		end
	end
end
_functab[250] = luaF_getlocalname
mwrite("u32", _mfunctab + 996, 250)

