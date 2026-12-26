--!native
--!optimize 2

type ptr = number


-- void (ptr, i32)
function luaS_resize(a0: ptr, a1: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: boolean, v5: boolean, v6: ptr, v7: ptr, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10: ptr, v11: ptr, v12: boolean, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: ptr, v18: number, v19: boolean, v20lo: number, v20hi: number, v21: number, v22: number, v23lo: number, v23hi: number, v24: ptr, v25: ptr, v26: ptr, v27: boolean, v28: ptr, v29: ptr, v30: ptr, v31: number, v32: number, v33lo: number, v33hi: number, v34: ptr, v35: ptr, v36: boolean, v37: number, v38: number, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41: boolean, v42lo: number, v42hi: number, v43: ptr, v44lo: number, v44hi: number, v45: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 33)
	v3 = mread("u8", v2)
	v4 = (v3 == 2)
	if v4 then
	else
		v5 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294967294, 32 - 32), 32 - 32))
		if v5 then
			v8lo, v8hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v9lo, v9hi = _i64_shl(v8lo, v8hi, 3)
			v10 = luaM_realloc_(a0, 0, 0, 0, v9lo, v9hi)
			v11 = mread("ptr", v0)
			v12 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v12 then
				v13lo, v13hi = a1, 0
				v14lo, v14hi = _i64_shl(v13lo, v13hi, 3)
				llvm_memset_p0_i64(v10, 0, v14lo, v14hi, false)
				v15, v16 = v11, v10
			else
				v15, v16 = v11, v10
			end
		else
			v6 = luaM_toobig(a0)
			v7 = mread("ptr", v0)
			v15, v16 = v7, v6
		end
		v17 = (v15 + 12)
		v18 = mread("u32", v17)
		v19 = (bit32.arshift(bit32.lshift(v18, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
		if v19 then
			v21 = bit32.band((a1 + 4294967295), 4294967295)
			v22, v23lo, v23hi = v18, 0, 0
			repeat
				v24 = mread("ptr", v15)
				v25 = (v24 + bit32.arshift(bit32.lshift(v23lo, 32 - 32), 32 - 32) * 8)
				v26 = mread("ptr", v25)
				v27 = (v26 == 0)
				if v27 then
					v38 = v22
				else
					v28 = v26
					while true do
						v29 = mread("ptr", v28)
						v30 = (v28 + 12)
						v31 = mread("u32", v30)
						v32 = bit32.band(v31, v21)
						v33lo, v33hi = bit32.arshift(bit32.lshift(v32, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v32, 32 - 32), 32 - 32), 31)
						v34 = (v16 + bit32.arshift(bit32.lshift(v33lo, 32 - 32), 32 - 32) * 8)
						v35 = mread("ptr", v34)
						mwrite("ptr", v28, v35)
						mwrite("ptr", v34, v28)
						v36 = (v29 == 0)
						if v36 then
							break
						end
						v28 = v29
					end
					v37 = mread("u32", v17)
					v38 = v37
				end
				v39lo, v39hi = bit32.band(v23lo + 1, 0xFFFFFFFF), bit32.band(v23hi + 0 + (v23lo + 1 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
				v40lo, v40hi = bit32.arshift(bit32.lshift(v38, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v38, 32 - 32), 32 - 32), 31)
				v41 = (bit32.bxor(v39hi, 0x80000000) < bit32.bxor(v40hi, 0x80000000) or (bit32.bxor(v39hi, 0x80000000) == bit32.bxor(v40hi, 0x80000000) and v39lo < v40lo))
				if v41 then
					v22, v23lo, v23hi = v38, v39lo, v39hi
				else
					v42lo, v42hi = v40lo, v40hi
				end
			until not (v41)
		else
			v20lo, v20hi = bit32.arshift(bit32.lshift(v18, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v18, 32 - 32), 32 - 32), 31)
			v42lo, v42hi = v20lo, v20hi
		end
		v43 = mread("ptr", v15)
		v44lo, v44hi = _i64_shl(v42lo, v42hi, 3)
		v45 = luaM_realloc_(a0, v43, v44lo, v44hi, 0, 0)
		mwrite("u32", v17, a1)
		mwrite("ptr", v15, v16)
	end
	return
end
_functab[415] = luaS_resize
mwrite("u32", _mfunctab + 1656, 415)

-- ptr (ptr, ptr, i64)
function luaS_newlstr(a0: ptr, a1: ptr, loa2: number, hia2: number): ptr
	local v0lo: number, v0hi: number, v1lo: number, v1hi: number, v2: boolean, v3: number, v4lo: number, v4hi: number, v5: number, v6: number, v7: number, v8: number, v9: ptr, v10: ptr, v11: number, v12: number, v13: number, v14: number, v15lo: number, v15hi: number, v16: boolean, v17: number, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: number, v23: number, v24: number, v25lo: number, v25hi: number, v26: ptr, v27: ptr, v28: boolean, v29: ptr, v30: ptr, v31lo: number, v31hi: number, v32: boolean, v33: ptr, v34: number, v35: boolean, v36: ptr, v37: number, v38: ptr, v39: number, v40: number, v41: number, v42: number, v43: boolean, v44: number, v45: ptr, v46: boolean, v47lo: number, v47hi: number, v48: boolean, v49: ptr, v50lo: number, v50hi: number, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: number, v57: number, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: ptr, v65: number, v66: number, v67: number, v68: ptr, v69lo: number, v69hi: number, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: number, v76: number, v77: number, v78: boolean, v79: boolean, v80: boolean, v81: number, v82: ptr
	local __PC = 0
	while true do
		if __PC == 0 then
			v0lo, v0hi = _i64_lshr(a2, 0, 5)
			v1lo, v1hi = bit32.bxor(v0lo, 4294967295), bit32.bxor(v0hi, 4294967295)
			v2 = (a2 == 0 and 0 == 0)
			if v2 then
				v17 = 0
				__PC = 3
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v3 = bit32.band(a2, 4294967295)
			v4lo, v4hi, v5 = a2, v3
			__PC = 2
		elseif __PC == 2 then
			v6 = bit32.band(bit32.lshift(v5, 5), 4294967295)
			v7 = bit32.rshift(v5, 2)
			v8 = bit32.band((v6 + v7), 4294967295)
			v9 = (a1 + bit32.arshift(bit32.lshift(v4lo, 32 - 32), 32 - 32))
			v10 = (v9 - 1)
			v11 = mread("u8", v10)
			v12 = v11
			v13 = bit32.band((v8 + v12), 4294967295)
			v14 = bit32.bxor(v13, v5)
			v15lo, v15hi = bit32.band(v4lo + v1lo, 0xFFFFFFFF), bit32.band(v4hi + v1hi + (v4lo + v1lo >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			v16 = (v15hi > v0hi or (v15hi == v0hi and v15lo > v0lo))
			if v16 then
				v4lo, v4hi, v5 = v15lo, v15hi, v14
				__PC = 2
			else
				v17 = v14
				__PC = 3
			end
		elseif __PC == 3 then
			v18 = (a0 + 32)
			v19 = mread("ptr", v18)
			v20 = mread("ptr", v19)
			v21 = (v19 + 12)
			v22 = mread("u32", v21)
			v23 = bit32.band((v22 + 4294967295), 4294967295)
			v24 = bit32.band(v23, v17)
			v25lo, v25hi = bit32.arshift(bit32.lshift(v24, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v24, 32 - 32), 32 - 32), 31)
			v26 = (v20 + bit32.arshift(bit32.lshift(v25lo, 32 - 32), 32 - 32) * 8)
			v27 = mread("ptr", v26)
			v28 = (v27 == 0)
			if v28 then
				__PC = 9
			else
				v29 = v27
				__PC = 4
			end
		elseif __PC == 4 then
			v30 = (v29 + 16)
			v31lo, v31hi = mread("u32", v30), mread("u32", (v30 + 4))
			v32 = (v31lo == a2 and v31hi == 0)
			if v32 then
				__PC = 5
			else
				__PC = 6
			end
		elseif __PC == 5 then
			v33 = (v29 + 24)
			v34 = bcmp(a1, v33, a2)
			v35 = (v34 == 0)
			if v35 then
				__PC = 7
			else
				__PC = 6
			end
		elseif __PC == 6 then
			v45 = mread("ptr", v29)
			v46 = (v45 == 0)
			if v46 then
				__PC = 9
			else
				v29 = v45
				__PC = 4
			end
		elseif __PC == 7 then
			v36 = (v29 + 9)
			v37 = mread("u8", v36)
			v38 = (v19 + 32)
			v39 = mread("u8", v38)
			v40 = bit32.bxor(v39, 255)
			v41 = bit32.band(v37, 3)
			v42 = bit32.band(v41, v40)
			v43 = (v42 == 0)
			if v43 then
				v82 = v29
				__PC = 13
			else
				__PC = 8
			end
		elseif __PC == 8 then
			v44 = bit32.bxor(v37, 3)
			mwrite("u8", v36, v44)
			v82 = v29
			__PC = 13
		elseif __PC == 9 then
			v47lo, v47hi = bit32.band(a2 + 27, 0xFFFFFFFF), bit32.band(0 + 0 + (a2 + 27 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			v48 = (v47hi < 0 or (v47hi == 0 and v47lo < 26))
			if v48 then
				__PC = 10
			else
				__PC = 11
			end
		elseif __PC == 10 then
			v49 = luaM_toobig(a0)
			__PC = 11
		elseif __PC == 11 then
			v50lo, v50hi = bit32.band(a2 + 25, 0xFFFFFFFF), bit32.band(0 + 0 + (a2 + 25 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			v51 = luaM_realloc_(a0, 0, 0, 0, v50lo, v50hi)
			v52 = (v51 + 16)
			mwrite("u32", v52, a2)
			mwrite("u32", (v52 + 4), 0)
			v53 = (v51 + 12)
			mwrite("u32", v53, v17)
			v54 = mread("ptr", v18)
			v55 = (v54 + 32)
			v56 = mread("u8", v55)
			v57 = bit32.band(v56, 3)
			v58 = (v51 + 9)
			mwrite("u8", v58, v57)
			v59 = (v51 + 8)
			mwrite("u8", v59, 4)
			v60 = (v51 + 10)
			mwrite("u8", v60, 0)
			v61 = (v51 + 24)
			llvm_memcpy_p0_p0_i64(v61, a1, a2, false)
			v62 = (v61 + bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32))
			mwrite("u8", v62, 0)
			v63 = mread("ptr", v18)
			v64 = (v63 + 12)
			v65 = mread("u32", v64)
			v66 = bit32.band((v65 + 4294967295), 4294967295)
			v67 = bit32.band(v66, v17)
			v68 = mread("ptr", v63)
			v69lo, v69hi = v67, 0
			v70 = (v68 + bit32.arshift(bit32.lshift(v69lo, 32 - 32), 32 - 32) * 8)
			v71 = mread("ptr", v70)
			mwrite("ptr", v51, v71)
			v72 = mread("ptr", v63)
			v73 = (v72 + bit32.arshift(bit32.lshift(v69lo, 32 - 32), 32 - 32) * 8)
			mwrite("ptr", v73, v51)
			v74 = (v63 + 8)
			v75 = mread("u32", v74)
			v76 = bit32.band((v75 + 1), 4294967295)
			mwrite("u32", v74, v76)
			v77 = mread("u32", v64)
			v78 = (v76 > v77)
			v79 = (bit32.arshift(bit32.lshift(v77, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(1073741823, 32 - 32), 32 - 32))
			v80 = (v78 and v79)
			if v80 then
				__PC = 12
			else
				v82 = v51
				__PC = 13
			end
		elseif __PC == 12 then
			v81 = bit32.band(bit32.lshift(v77, 1), 4294967295)
			luaS_resize(a0, v81)
			v82 = v51
			__PC = 13
		elseif __PC == 13 then
			return v82
		end
	end
end
_functab[416] = luaS_newlstr
mwrite("u32", _mfunctab + 1660, 416)

-- ptr (ptr, i64, ptr)
function luaS_newudata(a0: ptr, loa1: number, hia1: number, a2: ptr): ptr
	local v0: boolean, v1: ptr, v2lo: number, v2hi: number, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: number, v8: number, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr
	v0 = (0 > 4294967295 or (0 == 4294967295 and a1 > 4294967253))
	if v0 then
		v1 = luaM_toobig(a0)
	end
	v2lo, v2hi = bit32.band(a1 + 40, 0xFFFFFFFF), bit32.band(0 + 0 + (a1 + 40 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
	v3 = luaM_realloc_(a0, 0, 0, 0, v2lo, v2hi)
	v4 = (a0 + 32)
	v5 = mread("ptr", v4)
	v6 = (v5 + 32)
	v7 = mread("u8", v6)
	v8 = bit32.band(v7, 3)
	v9 = (v3 + 9)
	mwrite("u8", v9, v8)
	v10 = (v3 + 8)
	mwrite("u8", v10, 7)
	v11 = (v3 + 32)
	mwrite("u32", v11, a1)
	mwrite("u32", (v11 + 4), 0)
	v12 = (v3 + 16)
	mwrite("ptr", v12, 0)
	v13 = (v3 + 24)
	mwrite("ptr", v13, a2)
	v14 = mread("ptr", v4)
	v15 = (v14 + 176)
	v16 = mread("ptr", v15)
	v17 = mread("ptr", v16)
	mwrite("ptr", v3, v17)
	v18 = mread("ptr", v4)
	v19 = (v18 + 176)
	v20 = mread("ptr", v19)
	mwrite("ptr", v20, v3)
	return v3
end
_functab[417] = luaS_newudata
mwrite("u32", _mfunctab + 1664, 417)

