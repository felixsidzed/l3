--!native
--!optimize 2

type ptr = number

lua_ident = _mglobals + 0
local _str = _mglobals + 141
local _str_1 = _mglobals + 164
local _str_2 = _mglobals + 173
local _str_3 = _mglobals + 175

-- void (ptr, ptr)
function luaA_pushobject(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2lo: number, v2hi: number, v3: ptr, v4: number, v5: ptr, v6: ptr, v7: ptr
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	v2lo, v2hi = mread("u32", a1), mread("u32", (a1 + 4))
	mwrite("u32", v1, v2lo)
	mwrite("u32", (v1 + 4), v2hi)
	v3 = (a1 + 8)
	v4 = mread("u32", v3)
	v5 = (v1 + 8)
	mwrite("u32", v5, v4)
	v6 = mread("ptr", v0)
	v7 = (v6 + 16)
	mwrite("ptr", v0, v7)
	return
end
_functab[1] = luaA_pushobject
mwrite("u32", _mfunctab + 0, 1)

-- i32 (ptr, i32)
function lua_checkstack(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10lo: number, v10hi: number, v11: boolean, v12: boolean, v13: ptr, v14: ptr, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17: number, v18lo: number, v18hi: number, v19: boolean, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: boolean, v28: number
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(8000, 32 - 32), 32 - 32))
	if v0 then
		v28 = 0
	else
		v1 = (a0 + 16)
		v2 = mread("ptr", v1)
		v3 = (a0 + 24)
		v4 = mread("ptr", v3)
		v5lo, v5hi = v2, 0
		v6lo, v6hi = v4, 0
		v7lo, v7hi = bit32.band(v5lo - v6lo, 0xFFFFFFFF), bit32.band(v5hi - v6hi - (v5lo < v6lo and 1 or 0), 0xFFFFFFFF)
		v8lo, v8hi = _i64_ashr(v7lo, v7hi, 4)
		v9lo, v9hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
		v10lo, v10hi = bit32.band(v8lo + v9lo, 0xFFFFFFFF), bit32.band(v8hi + v9hi + (v8lo + v9lo >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
		v11 = (bit32.bxor(v10hi, 0x80000000) > bit32.bxor(0, 0x80000000) or (bit32.bxor(v10hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v10lo > 8000))
		if v11 then
			v28 = 0
		else
			v12 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v12 then
				v13 = (a0 + 56)
				v14 = mread("ptr", v13)
				v15lo, v15hi = v14, 0
				v16lo, v16hi = bit32.band(v15lo - v5lo, 0xFFFFFFFF), bit32.band(v15hi - v5hi - (v15lo < v5lo and 1 or 0), 0xFFFFFFFF)
				v17 = bit32.band(bit32.lshift(a1, 4), 4294967295)
				v18lo, v18hi = v17, 0
				v19 = (bit32.bxor(v16hi, 0x80000000) > bit32.bxor(v18hi, 0x80000000) or (bit32.bxor(v16hi, 0x80000000) == bit32.bxor(v18hi, 0x80000000) and v16lo > v18lo))
				if v19 then
					v21 = v2
				else
					luaD_growstack(a0, a1)
					v20 = mread("ptr", v1)
					v21 = v20
				end
				v22 = (a0 + 40)
				v23 = mread("ptr", v22)
				v24 = (v23 + 16)
				v25 = mread("ptr", v24)
				v26 = (v21 + bit32.arshift(bit32.lshift(v9lo, 32 - 32), 32 - 32) * 16)
				v27 = (v25 < v26)
				if v27 then
					mwrite("ptr", v24, v26)
					v28 = 1
				else
					v28 = 1
				end
			else
				v28 = 1
			end
		end
	end
	return v28
end
_functab[2] = lua_checkstack
mwrite("u32", _mfunctab + 4, 2)

-- void (ptr, ptr, i32)
function lua_xmove(a0: ptr, a1: ptr, a2: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4lo: number, v4hi: number, v5: ptr, v6: boolean, v7: ptr, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10: boolean, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18lo: number, v18hi: number, v19: ptr, v20: number, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27lo: number, v27hi: number, v28: ptr, v29: number, v30: ptr, v31lo: number, v31hi: number, v32lo: number, v32hi: number, v33: boolean, v34: boolean, v35lo: number, v35hi: number, v36: boolean, v37: ptr, v38: ptr, v39: ptr, v40: ptr, v41lo: number, v41hi: number, v42: ptr, v43: number, v44: ptr
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = (a0 == a1)
			if v0 then
				__PC = 7
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v1 = (a0 + 16)
			v2 = mread("ptr", v1)
			v3lo, v3hi = bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), 31)
			v4lo, v4hi = bit32.band(0 - v3lo, 0xFFFFFFFF), bit32.band(0 - v3hi - (0 < v3lo and 1 or 0), 0xFFFFFFFF)
			v5 = (v2 + bit32.arshift(bit32.lshift(v4lo, 32 - 32), 32 - 32) * 16)
			mwrite("ptr", v1, v5)
			v6 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v6 then
				__PC = 2
			else
				__PC = 7
			end
		elseif __PC == 2 then
			v7 = (a1 + 16)
			v8lo, v8hi = a2, 0
			v9lo, v9hi = bit32.band(v8lo, 1), bit32.band(v8hi, 0)
			v10 = (a2 == 1)
			if v10 then
				v35lo, v35hi = 0, 0
				__PC = 6
			else
				__PC = 3
			end
		elseif __PC == 3 then
			v11lo, v11hi = bit32.band(v8lo, 2147483646), bit32.band(v8hi, 0)
			v12lo, v12hi, v13lo, v13hi = 0, 0, 0, 0
			__PC = 4
		elseif __PC == 4 then
			v14 = mread("ptr", v1)
			v15 = (v14 + bit32.arshift(bit32.lshift(v12lo, 32 - 32), 32 - 32) * 16)
			v16 = mread("ptr", v7)
			v17 = (v16 + 16)
			mwrite("ptr", v7, v17)
			v18lo, v18hi = mread("u32", v15), mread("u32", (v15 + 4))
			mwrite("u32", v16, v18lo)
			mwrite("u32", (v16 + 4), v18hi)
			v19 = (v15 + 8)
			v20 = mread("u32", v19)
			v21 = (v16 + 8)
			mwrite("u32", v21, v20)
			v22 = mread("ptr", v1)
			v23 = (v22 + bit32.arshift(bit32.lshift(v12lo, 32 - 32), 32 - 32) * 16)
			v24 = (v23 + 16)
			v25 = mread("ptr", v7)
			v26 = (v25 + 16)
			mwrite("ptr", v7, v26)
			v27lo, v27hi = mread("u32", v24), mread("u32", (v24 + 4))
			mwrite("u32", v25, v27lo)
			mwrite("u32", (v25 + 4), v27hi)
			v28 = (v23 + 24)
			v29 = mread("u32", v28)
			v30 = (v25 + 8)
			mwrite("u32", v30, v29)
			v31lo, v31hi = bit32.band(v12lo + 2, 0xFFFFFFFF), bit32.band(v12hi + 0 + (v12lo + 2 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			v32lo, v32hi = bit32.band(v13lo + 2, 0xFFFFFFFF), bit32.band(v13hi + 0 + (v13lo + 2 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			v33 = (v32lo == v11lo and v32hi == v11hi)
			if v33 then
				__PC = 5
			else
				v12lo, v12hi, v13lo, v13hi = v31lo, v31hi, v32lo, v32hi
				__PC = 4
			end
		elseif __PC == 5 then
			v34 = (v9lo == 0 and v9hi == 0)
			if v34 then
				__PC = 7
			else
				v35lo, v35hi = v31lo, v31hi
				__PC = 6
			end
		elseif __PC == 6 then
			v36 = (bit32.band(a2, 1) ~= 0)
			llvm_assume(v36)
			v37 = mread("ptr", v1)
			v38 = (v37 + bit32.arshift(bit32.lshift(v35lo, 32 - 32), 32 - 32) * 16)
			v39 = mread("ptr", v7)
			v40 = (v39 + 16)
			mwrite("ptr", v7, v40)
			v41lo, v41hi = mread("u32", v38), mread("u32", (v38 + 4))
			mwrite("u32", v39, v41lo)
			mwrite("u32", (v39 + 4), v41hi)
			v42 = (v38 + 8)
			v43 = mread("u32", v42)
			v44 = (v39 + 8)
			mwrite("u32", v44, v43)
			__PC = 7
		elseif __PC == 7 then
			return
		end
	end
end
_functab[3] = lua_xmove
mwrite("u32", _mfunctab + 8, 3)

-- void (ptr, ptr)
function lua_setlevel(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: number, v2: ptr
	v0 = (a0 + 96)
	v1 = mread("u16", v0)
	v2 = (a1 + 96)
	mwrite("u16", v2, v1)
	return
end
_functab[4] = lua_setlevel
mwrite("u32", _mfunctab + 12, 4)

-- ptr (ptr, ptr)
function lua_atpanic(a0: ptr, a1: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 152)
	v3 = mread("ptr", v2)
	mwrite("ptr", v2, a1)
	return v3
end
_functab[5] = lua_atpanic
mwrite("u32", _mfunctab + 16, 5)

-- ptr (ptr)
function lua_newthread(a0: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5lo: number, v5hi: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 120)
	v3lo, v3hi = mread("u32", v2), mread("u32", (v2 + 4))
	v4 = (v1 + 112)
	v5lo, v5hi = mread("u32", v4), mread("u32", (v4 + 4))
	v6 = (v3hi < v5hi or (v3hi == v5hi and v3lo < v5lo))
	if v6 then
	else
		luaC_step(a0)
	end
	v7 = luaE_newthread(a0)
	v8 = (a0 + 16)
	v9 = mread("ptr", v8)
	mwrite("ptr", v9, v7)
	v10 = (v9 + 8)
	mwrite("u32", v10, 8)
	v11 = mread("ptr", v8)
	v12 = (v11 + 16)
	mwrite("ptr", v8, v12)
	return v7
end
_functab[6] = lua_newthread
mwrite("u32", _mfunctab + 20, 6)

-- i32 (ptr)
function lua_gettop(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8: number
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	v2 = (a0 + 24)
	v3 = mread("ptr", v2)
	v4lo, v4hi = v1, 0
	v5lo, v5hi = v3, 0
	v6lo, v6hi = bit32.band(v4lo - v5lo, 0xFFFFFFFF), bit32.band(v4hi - v5hi - (v4lo < v5lo and 1 or 0), 0xFFFFFFFF)
	v7lo, v7hi = _i64_lshr(v6lo, v6hi, 4)
	v8 = bit32.band(v7lo, 4294967295)
	return v8
end
_functab[7] = lua_gettop
mwrite("u32", _mfunctab + 24, 7)

-- void (ptr, i32)
function lua_settop(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: boolean, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294967295, 32 - 32), 32 - 32))
	v1 = (a0 + 16)
	if v0 then
		v2 = (a0 + 24)
		v3 = mread("ptr", v2)
		v4lo, v4hi = a1, 0
		v5 = (v3 + bit32.arshift(bit32.lshift(v4lo, 32 - 32), 32 - 32) * 16)
		v6 = mread("ptr", v1)
		v7 = (v6 < v5)
		if v7 then
			v8 = v6
			while true do
				v9 = (v8 + 16)
				v10 = (v8 + 8)
				mwrite("u32", v10, 0)
				v11 = (v9 < v5)
				if not (v11) then
					v16 = v5
					break
				end
				v8 = v9
			end
		else
			v16 = v5
		end
	else
		v12 = mread("ptr", v1)
		v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
		v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
		v15 = (v14 + 16)
		v16 = v15
	end
	mwrite("ptr", v1, v16)
	return
end
_functab[8] = lua_settop
mwrite("u32", _mfunctab + 28, 8)

-- void (ptr, i32)
function lua_remove(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: boolean, v48: ptr, v49: ptr, v50lo: number, v50hi: number, v51: ptr, v52: number, v53: ptr, v54: ptr, v55: ptr, v56: boolean, v57: ptr, v58: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (a0 + 16)
	v45 = (v43 + 16)
	v46 = mread("ptr", v44)
	v47 = (v45 < v46)
	if v47 then
		v48, v49 = v45, v43
		while true do
			v50lo, v50hi = mread("u32", v48), mread("u32", (v48 + 4))
			mwrite("u32", v49, v50lo)
			mwrite("u32", (v49 + 4), v50hi)
			v51 = (v49 + 24)
			v52 = mread("u32", v51)
			v53 = (v49 + 8)
			mwrite("u32", v53, v52)
			v54 = (v48 + 16)
			v55 = mread("ptr", v44)
			v56 = (v54 < v55)
			if not (v56) then
				v57 = v55
				break
			end
			v48, v49 = v54, v48
		end
	else
		v57 = v46
	end
	v58 = (v57 - 16)
	mwrite("ptr", v44, v58)
	return
end
_functab[9] = lua_remove
mwrite("u32", _mfunctab + 32, 9)

-- void (ptr, i32)
function lua_insert(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: boolean, v47: ptr, v48: ptr, v49lo: number, v49hi: number, v50: ptr, v51: number, v52: ptr, v53: boolean, v54: ptr, v55: ptr, v56lo: number, v56hi: number, v57: ptr, v58: number, v59: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (a0 + 16)
	v45 = mread("ptr", v44)
	v46 = (v45 > v43)
	if v46 then
		v47 = v45
		while true do
			v48 = (v47 - 16)
			v49lo, v49hi = mread("u32", v48), mread("u32", (v48 + 4))
			mwrite("u32", v47, v49lo)
			mwrite("u32", (v47 + 4), v49hi)
			v50 = (v47 - 8)
			v51 = mread("u32", v50)
			v52 = (v47 + 8)
			mwrite("u32", v52, v51)
			v53 = (v48 > v43)
			if not (v53) then
				break
			end
			v47 = v48
		end
		v54 = mread("ptr", v44)
		v55 = v54
	else
		v55 = v45
	end
	v56lo, v56hi = mread("u32", v55), mread("u32", (v55 + 4))
	mwrite("u32", v43, v56lo)
	mwrite("u32", (v43 + 4), v56hi)
	v57 = (v55 + 8)
	v58 = mread("u32", v57)
	v59 = (v43 + 8)
	mwrite("u32", v59, v58)
	return
end
_functab[10] = lua_insert
mwrite("u32", _mfunctab + 36, 10)

-- void (ptr, i32)
function lua_replace(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: boolean, v6: boolean, v7: ptr, v8: ptr, v9lo: number, v9hi: number, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: boolean, v15: ptr, v16: boolean, v17: ptr, v18: ptr, v19lo: number, v19hi: number, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: ptr, v40: ptr, v41: ptr, v42: ptr, v43: number, v44: boolean, v45: ptr, v46: ptr, v47: ptr, v48: number, v49: number, v50: boolean, v51: ptr, v52: number, v53: number, v54: boolean, v55: ptr, v56: ptr, v57: ptr, v58: ptr, v59lo: number, v59hi: number, v60: ptr, v61: number, v62: ptr, v63: ptr, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: number, v69: ptr, v70: number, v71: number, v72: boolean, v73: ptr, v74: number, v75lo: number, v75hi: number, v76: ptr, v77: ptr, v78: ptr, v79: ptr, v80: ptr, v81lo: number, v81hi: number, v82: ptr, v83: number, v84: ptr, v85: ptr, v86: ptr, v87: number, v88: boolean, v89: ptr, v90: ptr, v91: ptr, v92: number, v93: number, v94: boolean, v95: ptr, v96: ptr, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = (a1 == 4294957295)
			if v0 then
				__PC = 13
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v6 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v6 then
				__PC = 11
			else
				__PC = 2
			end
		elseif __PC == 2 then
			v16 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v16 then
				__PC = 10
			else
				__PC = 3
			end
		elseif __PC == 3 then
			if a1 == 4294957296 then
				__PC = 5
			elseif a1 == 4294957294 then
				__PC = 4
			else
				__PC = 6
			end
		elseif __PC == 4 then
			v24 = (a0 + 120)
			v55 = v24
			__PC = 12
		elseif __PC == 5 then
			v21 = (a0 + 32)
			v22 = mread("ptr", v21)
			v23 = (v22 + 160)
			v55 = v23
			__PC = 12
		elseif __PC == 6 then
			v63 = (a0 + 40)
			v64 = mread("ptr", v63)
			v65 = (v64 + 8)
			v66 = mread("ptr", v65)
			v67 = mread("ptr", v66)
			v68 = bit32.band((4294957294 - a1), 4294967295)
			v69 = (v67 + 11)
			v70 = mread("u8", v69)
			v71 = v70
			v72 = (v68 > v71)
			v73 = (v67 + 40)
			v74 = bit32.band((4294957293 - a1), 4294967295)
			v75lo, v75hi = v74, 0
			v76 = (v73 + bit32.arshift(bit32.lshift(v75lo, 32 - 32), 32 - 32) * 16)
			v77 = (if v72 then luaO_nilobject_ else v76)
			v78 = (a0 + 16)
			v79 = mread("ptr", v78)
			v80 = (v79 - 16)
			v81lo, v81hi = mread("u32", v80), mread("u32", (v80 + 4))
			mwrite("u32", v77, v81lo)
			mwrite("u32", (v77 + 4), v81hi)
			v82 = (v79 - 8)
			v83 = mread("u32", v82)
			v84 = (v77 + 8)
			mwrite("u32", v84, v83)
			v85 = mread("ptr", v78)
			v86 = (v85 - 8)
			v87 = mread("u32", v86)
			v88 = (bit32.arshift(bit32.lshift(v87, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(3, 32 - 32), 32 - 32))
			if v88 then
				__PC = 7
			else
				__PC = 19
			end
		elseif __PC == 7 then
			v89 = (v85 - 16)
			v90 = mread("ptr", v89)
			v91 = (v90 + 9)
			v92 = mread("u8", v91)
			v93 = bit32.band(v92, 3)
			v94 = (v93 == 0)
			if v94 then
				__PC = 19
			else
				__PC = 8
			end
		elseif __PC == 8 then
			v95 = mread("ptr", v63)
			v96 = (v95 + 8)
			v97 = mread("ptr", v96)
			v98 = mread("ptr", v97)
			v99 = (v98 + 9)
			__v[200] = mread("u8", v99)
			__v[202] = bit32.band(__v[200], 4)
			__v[204] = (__v[202] == 0)
			if __v[204] then
				__PC = 19
			else
				__PC = 9
			end
		elseif __PC == 9 then
			luaC_barrierf(a0, v98, v90)
			__PC = 19
		elseif __PC == 10 then
			v17 = (a0 + 16)
			v18 = mread("ptr", v17)
			v19lo, v19hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v20 = (v18 + bit32.arshift(bit32.lshift(v19lo, 32 - 32), 32 - 32) * 16)
			v55 = v20
			__PC = 12
		elseif __PC == 11 then
			v7 = (a0 + 24)
			v8 = mread("ptr", v7)
			v9lo, v9hi = a1, 0
			v10 = (v8 + bit32.arshift(bit32.lshift(v9lo, 32 - 32), 32 - 32) * 16)
			v11 = (v10 - 16)
			v12 = (a0 + 16)
			v13 = mread("ptr", v12)
			v14 = (v11 < v13)
			v15 = (if v14 then v11 else luaO_nilobject_)
			v55 = v15
			__PC = 12
		elseif __PC == 12 then
			v56 = (a0 + 16)
			v57 = mread("ptr", v56)
			v58 = (v57 - 16)
			v59lo, v59hi = mread("u32", v58), mread("u32", (v58 + 4))
			mwrite("u32", v55, v59lo)
			mwrite("u32", (v55 + 4), v59hi)
			v60 = (v57 - 8)
			v61 = mread("u32", v60)
			v62 = (v55 + 8)
			mwrite("u32", v62, v61)
			__PC = 19
		elseif __PC == 13 then
			v1 = (a0 + 40)
			v2 = mread("ptr", v1)
			v3 = (a0 + 80)
			v4 = mread("ptr", v3)
			v5 = (v2 == v4)
			if v5 then
				__PC = 14
			else
				__PC = 15
			end
		elseif __PC == 14 then
			luaG_runerror(a0, _str)
			__PC = 15
		elseif __PC == 15 then
			v25 = (a0 + 40)
			v26 = mread("ptr", v25)
			v27 = (v26 + 8)
			v28 = mread("ptr", v27)
			v29 = mread("ptr", v28)
			v30 = (a0 + 136)
			v31 = (v29 + 24)
			v32 = mread("ptr", v31)
			mwrite("ptr", v30, v32)
			v33 = (a0 + 144)
			mwrite("u32", v33, 5)
			v34 = mread("ptr", v27)
			v35 = mread("ptr", v34)
			v36 = (a0 + 16)
			v37 = mread("ptr", v36)
			v38 = (v37 - 16)
			v39 = mread("ptr", v38)
			v40 = (v35 + 24)
			mwrite("ptr", v40, v39)
			v41 = mread("ptr", v36)
			v42 = (v41 - 8)
			v43 = mread("u32", v42)
			v44 = (bit32.arshift(bit32.lshift(v43, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(3, 32 - 32), 32 - 32))
			if v44 then
				__PC = 16
			else
				__PC = 19
			end
		elseif __PC == 16 then
			v45 = (v41 - 16)
			v46 = mread("ptr", v45)
			v47 = (v46 + 9)
			v48 = mread("u8", v47)
			v49 = bit32.band(v48, 3)
			v50 = (v49 == 0)
			if v50 then
				__PC = 19
			else
				__PC = 17
			end
		elseif __PC == 17 then
			v51 = (v35 + 9)
			v52 = mread("u8", v51)
			v53 = bit32.band(v52, 4)
			v54 = (v53 == 0)
			if v54 then
				__PC = 19
			else
				__PC = 18
			end
		elseif __PC == 18 then
			luaC_barrierf(a0, v35, v46)
			__PC = 19
		elseif __PC == 19 then
			__v[206] = (a0 + 16)
			__v[208] = mread("ptr", __v[206])
			__v[210] = (__v[208] - 16)
			mwrite("ptr", __v[206], __v[210])
			return
		end
	end
end
_functab[11] = lua_replace
mwrite("u32", _mfunctab + 40, 11)

-- void (ptr, i32)
function lua_pushvalue(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46lo: number, v46hi: number, v47: ptr, v48: number, v49: ptr, v50: ptr, v51: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (a0 + 16)
	v45 = mread("ptr", v44)
	v46lo, v46hi = mread("u32", v43), mread("u32", (v43 + 4))
	mwrite("u32", v45, v46lo)
	mwrite("u32", (v45 + 4), v46hi)
	v47 = (v43 + 8)
	v48 = mread("u32", v47)
	v49 = (v45 + 8)
	mwrite("u32", v49, v48)
	v50 = mread("ptr", v44)
	v51 = (v50 + 16)
	mwrite("ptr", v44, v51)
	return
end
_functab[12] = lua_pushvalue
mwrite("u32", _mfunctab + 44, 12)

-- i32 (ptr, i32)
function lua_type(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: boolean, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: number, v33: ptr, v34: number, v35: number, v36: boolean, v37: ptr, v38: number, v39lo: number, v39hi: number, v40: ptr, v41: ptr, v42: boolean, v43: ptr, v44: number, v45: number
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v0 then
				__PC = 8
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v9 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v9 then
				__PC = 7
			else
				__PC = 2
			end
		elseif __PC == 2 then
			if a1 == 4294957296 then
				__PC = 5
			elseif a1 == 4294957295 then
				__PC = 4
			elseif a1 == 4294957294 then
				__PC = 3
			else
				__PC = 6
			end
		elseif __PC == 3 then
			v26 = (a0 + 120)
			v41 = v26
			__PC = 9
		elseif __PC == 4 then
			v17 = (a0 + 40)
			v18 = mread("ptr", v17)
			v19 = (v18 + 8)
			v20 = mread("ptr", v19)
			v21 = mread("ptr", v20)
			v22 = (a0 + 136)
			v23 = (v21 + 24)
			v24 = mread("ptr", v23)
			mwrite("ptr", v22, v24)
			v25 = (a0 + 144)
			mwrite("u32", v25, 5)
			v41 = v22
			__PC = 9
		elseif __PC == 5 then
			v14 = (a0 + 32)
			v15 = mread("ptr", v14)
			v16 = (v15 + 160)
			v41 = v16
			__PC = 9
		elseif __PC == 6 then
			v27 = (a0 + 40)
			v28 = mread("ptr", v27)
			v29 = (v28 + 8)
			v30 = mread("ptr", v29)
			v31 = mread("ptr", v30)
			v32 = bit32.band((4294957294 - a1), 4294967295)
			v33 = (v31 + 11)
			v34 = mread("u8", v33)
			v35 = v34
			v36 = (v32 > v35)
			v37 = (v31 + 40)
			v38 = bit32.band((4294957293 - a1), 4294967295)
			v39lo, v39hi = v38, 0
			v40 = (v37 + bit32.arshift(bit32.lshift(v39lo, 32 - 32), 32 - 32) * 16)
			if v36 then
				v45 = 4294967295
				__PC = 11
			else
				v41 = v40
				__PC = 9
			end
		elseif __PC == 7 then
			v10 = (a0 + 16)
			v11 = mread("ptr", v10)
			v12lo, v12hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v13 = (v11 + bit32.arshift(bit32.lshift(v12lo, 32 - 32), 32 - 32) * 16)
			v41 = v13
			__PC = 9
		elseif __PC == 8 then
			v1 = (a0 + 24)
			v2 = mread("ptr", v1)
			v3lo, v3hi = a1, 0
			v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
			v5 = (v4 - 16)
			v6 = (a0 + 16)
			v7 = mread("ptr", v6)
			v8 = (v5 < v7)
			if v8 then
				v41 = v5
				__PC = 9
			else
				v45 = 4294967295
				__PC = 11
			end
		elseif __PC == 9 then
			v42 = (v41 == luaO_nilobject_)
			if v42 then
				v45 = 4294967295
				__PC = 11
			else
				__PC = 10
			end
		elseif __PC == 10 then
			v43 = (v41 + 8)
			v44 = mread("u32", v43)
			v45 = v44
			__PC = 11
		elseif __PC == 11 then
			return v45
		end
	end
end
_functab[13] = lua_type
mwrite("u32", _mfunctab + 48, 13)

-- ptr (ptr, i32)
function lua_typename(a0: ptr, a1: number): ptr
	local v0: boolean, v1lo: number, v1hi: number, v2: ptr, v3: ptr, v4: ptr
	v0 = (a1 == 4294967295)
	if v0 then
		v4 = _str_1
	else
		v1lo, v1hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
		v2 = (luaT_typenames + bit32.arshift(bit32.lshift(v1lo, 32 - 32), 32 - 32) * 8)
		v3 = mread("ptr", v2)
		v4 = v3
	end
	return v4
end
_functab[14] = lua_typename
mwrite("u32", _mfunctab + 52, 14)

-- i32 (ptr, i32)
function lua_iscfunction(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: boolean, v47: ptr, v48: ptr, v49: number, v50: boolean, v51: number, v52: number
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (v43 + 8)
	v45 = mread("u32", v44)
	v46 = (v45 == 6)
	if v46 then
		v47 = mread("ptr", v43)
		v48 = (v47 + 10)
		v49 = mread("u8", v48)
		v50 = (v49 ~= 0)
		v51 = (v50 and 1 or 0)
		v52 = v51
	else
		v52 = 0
	end
	return v52
end
_functab[15] = lua_iscfunction
mwrite("u32", _mfunctab + 56, 15)

-- i32 (ptr, i32)
function lua_isnumber(a0: ptr, a1: number): number
	local v0: ptr, v1: boolean, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: boolean, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: number, v35: ptr, v36: number, v37: number, v38: boolean, v39: ptr, v40: number, v41lo: number, v41hi: number, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: number, v47: boolean, v48: ptr, v49: boolean, v50: number, v51: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	llvm_lifetime_start_p0(v0)
	v1 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v1 then
		v2 = (a0 + 24)
		v3 = mread("ptr", v2)
		v4lo, v4hi = a1, 0
		v5 = (v3 + bit32.arshift(bit32.lshift(v4lo, 32 - 32), 32 - 32) * 16)
		v6 = (v5 - 16)
		v7 = (a0 + 16)
		v8 = mread("ptr", v7)
		v9 = (v6 < v8)
		v10 = (if v9 then v6 else luaO_nilobject_)
		v44 = v10
	else
		v11 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v11 then
			v12 = (a0 + 16)
			v13 = mread("ptr", v12)
			v14lo, v14hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v15 = (v13 + bit32.arshift(bit32.lshift(v14lo, 32 - 32), 32 - 32) * 16)
			v44 = v15
		else
			if a1 == 4294957296 then
				v16 = (a0 + 32)
				v17 = mread("ptr", v16)
				v18 = (v17 + 160)
				v44 = v18
			elseif a1 == 4294957295 then
				v19 = (a0 + 40)
				v20 = mread("ptr", v19)
				v21 = (v20 + 8)
				v22 = mread("ptr", v21)
				v23 = mread("ptr", v22)
				v24 = (a0 + 136)
				v25 = (v23 + 24)
				v26 = mread("ptr", v25)
				mwrite("ptr", v24, v26)
				v27 = (a0 + 144)
				mwrite("u32", v27, 5)
				v44 = v24
			elseif a1 == 4294957294 then
				v28 = (a0 + 120)
				v44 = v28
			else
				v29 = (a0 + 40)
				v30 = mread("ptr", v29)
				v31 = (v30 + 8)
				v32 = mread("ptr", v31)
				v33 = mread("ptr", v32)
				v34 = bit32.band((4294957294 - a1), 4294967295)
				v35 = (v33 + 11)
				v36 = mread("u8", v35)
				v37 = v36
				v38 = (v34 > v37)
				v39 = (v33 + 40)
				v40 = bit32.band((4294957293 - a1), 4294967295)
				v41lo, v41hi = v40, 0
				v42 = (v39 + bit32.arshift(bit32.lshift(v41lo, 32 - 32), 32 - 32) * 16)
				v43 = (if v38 then luaO_nilobject_ else v42)
				v44 = v43
			end
		end
	end
	v45 = (v44 + 8)
	v46 = mread("u32", v45)
	v47 = (v46 == 3)
	if v47 then
		v51 = 1
	else
		v48 = luaV_tonumber(v44, v0)
		v49 = (v48 ~= 0)
		v50 = (v49 and 1 or 0)
		v51 = v50
	end
	llvm_lifetime_end_p0(v0)
	return v51
end
_functab[16] = lua_isnumber
mwrite("u32", _mfunctab + 60, 16)

-- i32 (ptr, i32)
function lua_isstring(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: boolean, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: number, v33: ptr, v34: number, v35: number, v36: boolean, v37: ptr, v38: number, v39lo: number, v39hi: number, v40: ptr, v41: ptr, v42: boolean, v43: ptr, v44: number, v45: number, v46: boolean, v47: number, v48: number
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v0 then
				__PC = 8
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v9 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v9 then
				__PC = 7
			else
				__PC = 2
			end
		elseif __PC == 2 then
			if a1 == 4294957296 then
				__PC = 5
			elseif a1 == 4294957295 then
				__PC = 4
			elseif a1 == 4294957294 then
				__PC = 3
			else
				__PC = 6
			end
		elseif __PC == 3 then
			v26 = (a0 + 120)
			v41 = v26
			__PC = 9
		elseif __PC == 4 then
			v17 = (a0 + 40)
			v18 = mread("ptr", v17)
			v19 = (v18 + 8)
			v20 = mread("ptr", v19)
			v21 = mread("ptr", v20)
			v22 = (a0 + 136)
			v23 = (v21 + 24)
			v24 = mread("ptr", v23)
			mwrite("ptr", v22, v24)
			v25 = (a0 + 144)
			mwrite("u32", v25, 5)
			v41 = v22
			__PC = 9
		elseif __PC == 5 then
			v14 = (a0 + 32)
			v15 = mread("ptr", v14)
			v16 = (v15 + 160)
			v41 = v16
			__PC = 9
		elseif __PC == 6 then
			v27 = (a0 + 40)
			v28 = mread("ptr", v27)
			v29 = (v28 + 8)
			v30 = mread("ptr", v29)
			v31 = mread("ptr", v30)
			v32 = bit32.band((4294957294 - a1), 4294967295)
			v33 = (v31 + 11)
			v34 = mread("u8", v33)
			v35 = v34
			v36 = (v32 > v35)
			v37 = (v31 + 40)
			v38 = bit32.band((4294957293 - a1), 4294967295)
			v39lo, v39hi = v38, 0
			v40 = (v37 + bit32.arshift(bit32.lshift(v39lo, 32 - 32), 32 - 32) * 16)
			if v36 then
				v48 = 0
				__PC = 11
			else
				v41 = v40
				__PC = 9
			end
		elseif __PC == 7 then
			v10 = (a0 + 16)
			v11 = mread("ptr", v10)
			v12lo, v12hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v13 = (v11 + bit32.arshift(bit32.lshift(v12lo, 32 - 32), 32 - 32) * 16)
			v41 = v13
			__PC = 9
		elseif __PC == 8 then
			v1 = (a0 + 24)
			v2 = mread("ptr", v1)
			v3lo, v3hi = a1, 0
			v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
			v5 = (v4 - 16)
			v6 = (a0 + 16)
			v7 = mread("ptr", v6)
			v8 = (v5 < v7)
			if v8 then
				v41 = v5
				__PC = 9
			else
				v48 = 0
				__PC = 11
			end
		elseif __PC == 9 then
			v42 = (v41 == luaO_nilobject_)
			if v42 then
				v48 = 0
				__PC = 11
			else
				__PC = 10
			end
		elseif __PC == 10 then
			v43 = (v41 + 8)
			v44 = mread("u32", v43)
			v45 = bit32.band((v44 + 4294967293), 4294967295)
			v46 = (v45 < 2)
			v47 = (v46 and 1 or 0)
			v48 = v47
			__PC = 11
		elseif __PC == 11 then
			return v48
		end
	end
end
_functab[17] = lua_isstring
mwrite("u32", _mfunctab + 64, 17)

-- i32 (ptr, i32)
function lua_isuserdata(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: boolean, v47: boolean, v48: boolean, v49: number
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (v43 + 8)
	v45 = mread("u32", v44)
	v46 = (v45 == 7)
	v47 = (v45 == 2)
	v48 = (v46 or v47)
	v49 = (v48 and 1 or 0)
	return v49
end
_functab[18] = lua_isuserdata
mwrite("u32", _mfunctab + 68, 18)

-- i32 (ptr, i32, i32)
function lua_rawequal(a0: ptr, a1: number, a2: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: boolean, v45: ptr, v46: ptr, v47lo: number, v47hi: number, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: boolean, v53: ptr, v54: boolean, v55: ptr, v56: ptr, v57lo: number, v57hi: number, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69: ptr, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: ptr, v76: ptr, v77: number, v78: ptr, v79: number, v80: number, v81: boolean, v82: ptr, v83: number, v84lo: number, v84hi: number, v85: ptr, v86: ptr, v87: ptr, v88: boolean, v89: boolean, v90: boolean, v91: number, v92: number
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v44 then
		v45 = (a0 + 24)
		v46 = mread("ptr", v45)
		v47lo, v47hi = a2, 0
		v48 = (v46 + bit32.arshift(bit32.lshift(v47lo, 32 - 32), 32 - 32) * 16)
		v49 = (v48 - 16)
		v50 = (a0 + 16)
		v51 = mread("ptr", v50)
		v52 = (v49 < v51)
		v53 = (if v52 then v49 else luaO_nilobject_)
		v87 = v53
	else
		v54 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v54 then
			v55 = (a0 + 16)
			v56 = mread("ptr", v55)
			v57lo, v57hi = bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), 31)
			v58 = (v56 + bit32.arshift(bit32.lshift(v57lo, 32 - 32), 32 - 32) * 16)
			v87 = v58
		else
			if a2 == 4294957296 then
				v59 = (a0 + 32)
				v60 = mread("ptr", v59)
				v61 = (v60 + 160)
				v87 = v61
			elseif a2 == 4294957295 then
				v62 = (a0 + 40)
				v63 = mread("ptr", v62)
				v64 = (v63 + 8)
				v65 = mread("ptr", v64)
				v66 = mread("ptr", v65)
				v67 = (a0 + 136)
				v68 = (v66 + 24)
				v69 = mread("ptr", v68)
				mwrite("ptr", v67, v69)
				v70 = (a0 + 144)
				mwrite("u32", v70, 5)
				v87 = v67
			elseif a2 == 4294957294 then
				v71 = (a0 + 120)
				v87 = v71
			else
				v72 = (a0 + 40)
				v73 = mread("ptr", v72)
				v74 = (v73 + 8)
				v75 = mread("ptr", v74)
				v76 = mread("ptr", v75)
				v77 = bit32.band((4294957294 - a2), 4294967295)
				v78 = (v76 + 11)
				v79 = mread("u8", v78)
				v80 = v79
				v81 = (v77 > v80)
				v82 = (v76 + 40)
				v83 = bit32.band((4294957293 - a2), 4294967295)
				v84lo, v84hi = v83, 0
				v85 = (v82 + bit32.arshift(bit32.lshift(v84lo, 32 - 32), 32 - 32) * 16)
				v86 = (if v81 then luaO_nilobject_ else v85)
				v87 = v86
			end
		end
	end
	v88 = (v43 == luaO_nilobject_)
	v89 = (v87 == luaO_nilobject_)
	v90 = (if v88 then true else v89)
	if v90 then
		v92 = 0
	else
		v91 = luaO_rawequalObj(v43, v87)
		v92 = v91
	end
	return v92
end
_functab[19] = lua_rawequal
mwrite("u32", _mfunctab + 72, 19)

-- i32 (ptr, i32, i32)
function lua_equal(a0: ptr, a1: number, a2: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: boolean, v45: ptr, v46: ptr, v47lo: number, v47hi: number, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: boolean, v53: ptr, v54: boolean, v55: ptr, v56: ptr, v57lo: number, v57hi: number, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69: ptr, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: ptr, v76: ptr, v77: number, v78: ptr, v79: number, v80: number, v81: boolean, v82: ptr, v83: number, v84lo: number, v84hi: number, v85: ptr, v86: ptr, v87: ptr, v88: boolean, v89: boolean, v90: boolean, v91: ptr, v92: number, v93: ptr, v94: number, v95: boolean, v96: number, v97: boolean, v98: number, v99: number
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v44 then
		v45 = (a0 + 24)
		v46 = mread("ptr", v45)
		v47lo, v47hi = a2, 0
		v48 = (v46 + bit32.arshift(bit32.lshift(v47lo, 32 - 32), 32 - 32) * 16)
		v49 = (v48 - 16)
		v50 = (a0 + 16)
		v51 = mread("ptr", v50)
		v52 = (v49 < v51)
		v53 = (if v52 then v49 else luaO_nilobject_)
		v87 = v53
	else
		v54 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v54 then
			v55 = (a0 + 16)
			v56 = mread("ptr", v55)
			v57lo, v57hi = bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), 31)
			v58 = (v56 + bit32.arshift(bit32.lshift(v57lo, 32 - 32), 32 - 32) * 16)
			v87 = v58
		else
			if a2 == 4294957296 then
				v59 = (a0 + 32)
				v60 = mread("ptr", v59)
				v61 = (v60 + 160)
				v87 = v61
			elseif a2 == 4294957295 then
				v62 = (a0 + 40)
				v63 = mread("ptr", v62)
				v64 = (v63 + 8)
				v65 = mread("ptr", v64)
				v66 = mread("ptr", v65)
				v67 = (a0 + 136)
				v68 = (v66 + 24)
				v69 = mread("ptr", v68)
				mwrite("ptr", v67, v69)
				v70 = (a0 + 144)
				mwrite("u32", v70, 5)
				v87 = v67
			elseif a2 == 4294957294 then
				v71 = (a0 + 120)
				v87 = v71
			else
				v72 = (a0 + 40)
				v73 = mread("ptr", v72)
				v74 = (v73 + 8)
				v75 = mread("ptr", v74)
				v76 = mread("ptr", v75)
				v77 = bit32.band((4294957294 - a2), 4294967295)
				v78 = (v76 + 11)
				v79 = mread("u8", v78)
				v80 = v79
				v81 = (v77 > v80)
				v82 = (v76 + 40)
				v83 = bit32.band((4294957293 - a2), 4294967295)
				v84lo, v84hi = v83, 0
				v85 = (v82 + bit32.arshift(bit32.lshift(v84lo, 32 - 32), 32 - 32) * 16)
				v86 = (if v81 then luaO_nilobject_ else v85)
				v87 = v86
			end
		end
	end
	v88 = (v43 == luaO_nilobject_)
	v89 = (v87 == luaO_nilobject_)
	v90 = (if v88 then true else v89)
	if v90 then
		v99 = 0
	else
		v91 = (v43 + 8)
		v92 = mread("u32", v91)
		v93 = (v87 + 8)
		v94 = mread("u32", v93)
		v95 = (v92 == v94)
		if v95 then
			v96 = luaV_equalval(a0, v43, v87)
			v97 = (v96 ~= 0)
			v98 = (v97 and 1 or 0)
			v99 = v98
		else
			v99 = 0
		end
	end
	return v99
end
_functab[20] = lua_equal
mwrite("u32", _mfunctab + 76, 20)

-- i32 (ptr, i32, i32)
function lua_lessthan(a0: ptr, a1: number, a2: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: boolean, v45: ptr, v46: ptr, v47lo: number, v47hi: number, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: boolean, v53: ptr, v54: boolean, v55: ptr, v56: ptr, v57lo: number, v57hi: number, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69: ptr, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: ptr, v76: ptr, v77: number, v78: ptr, v79: number, v80: number, v81: boolean, v82: ptr, v83: number, v84lo: number, v84hi: number, v85: ptr, v86: ptr, v87: ptr, v88: boolean, v89: boolean, v90: boolean, v91: number, v92: number
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v44 then
		v45 = (a0 + 24)
		v46 = mread("ptr", v45)
		v47lo, v47hi = a2, 0
		v48 = (v46 + bit32.arshift(bit32.lshift(v47lo, 32 - 32), 32 - 32) * 16)
		v49 = (v48 - 16)
		v50 = (a0 + 16)
		v51 = mread("ptr", v50)
		v52 = (v49 < v51)
		v53 = (if v52 then v49 else luaO_nilobject_)
		v87 = v53
	else
		v54 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v54 then
			v55 = (a0 + 16)
			v56 = mread("ptr", v55)
			v57lo, v57hi = bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), 31)
			v58 = (v56 + bit32.arshift(bit32.lshift(v57lo, 32 - 32), 32 - 32) * 16)
			v87 = v58
		else
			if a2 == 4294957296 then
				v59 = (a0 + 32)
				v60 = mread("ptr", v59)
				v61 = (v60 + 160)
				v87 = v61
			elseif a2 == 4294957295 then
				v62 = (a0 + 40)
				v63 = mread("ptr", v62)
				v64 = (v63 + 8)
				v65 = mread("ptr", v64)
				v66 = mread("ptr", v65)
				v67 = (a0 + 136)
				v68 = (v66 + 24)
				v69 = mread("ptr", v68)
				mwrite("ptr", v67, v69)
				v70 = (a0 + 144)
				mwrite("u32", v70, 5)
				v87 = v67
			elseif a2 == 4294957294 then
				v71 = (a0 + 120)
				v87 = v71
			else
				v72 = (a0 + 40)
				v73 = mread("ptr", v72)
				v74 = (v73 + 8)
				v75 = mread("ptr", v74)
				v76 = mread("ptr", v75)
				v77 = bit32.band((4294957294 - a2), 4294967295)
				v78 = (v76 + 11)
				v79 = mread("u8", v78)
				v80 = v79
				v81 = (v77 > v80)
				v82 = (v76 + 40)
				v83 = bit32.band((4294957293 - a2), 4294967295)
				v84lo, v84hi = v83, 0
				v85 = (v82 + bit32.arshift(bit32.lshift(v84lo, 32 - 32), 32 - 32) * 16)
				v86 = (if v81 then luaO_nilobject_ else v85)
				v87 = v86
			end
		end
	end
	v88 = (v43 == luaO_nilobject_)
	v89 = (v87 == luaO_nilobject_)
	v90 = (if v88 then true else v89)
	if v90 then
		v92 = 0
	else
		v91 = luaV_lessthan(a0, v43, v87)
		v92 = v91
	end
	return v92
end
_functab[21] = lua_lessthan
mwrite("u32", _mfunctab + 80, 21)

-- double (ptr, i32)
function lua_tonumber(a0: ptr, a1: number): number
	local v0: ptr, v1: boolean, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: boolean, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: number, v35: ptr, v36: number, v37: number, v38: boolean, v39: ptr, v40: number, v41lo: number, v41hi: number, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: number, v47: boolean, v48: ptr, v49: boolean, v50: ptr, v51: number, v52: number
	local __PC = 0
	while true do
		if __PC == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 16
			llvm_lifetime_start_p0(v0)
			v1 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v1 then
				__PC = 8
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v11 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v11 then
				__PC = 7
			else
				__PC = 2
			end
		elseif __PC == 2 then
			if a1 == 4294957296 then
				__PC = 5
			elseif a1 == 4294957295 then
				__PC = 4
			elseif a1 == 4294957294 then
				__PC = 3
			else
				__PC = 6
			end
		elseif __PC == 3 then
			v28 = (a0 + 120)
			v44 = v28
			__PC = 9
		elseif __PC == 4 then
			v19 = (a0 + 40)
			v20 = mread("ptr", v19)
			v21 = (v20 + 8)
			v22 = mread("ptr", v21)
			v23 = mread("ptr", v22)
			v24 = (a0 + 136)
			v25 = (v23 + 24)
			v26 = mread("ptr", v25)
			mwrite("ptr", v24, v26)
			v27 = (a0 + 144)
			mwrite("u32", v27, 5)
			v44 = v24
			__PC = 9
		elseif __PC == 5 then
			v16 = (a0 + 32)
			v17 = mread("ptr", v16)
			v18 = (v17 + 160)
			v44 = v18
			__PC = 9
		elseif __PC == 6 then
			v29 = (a0 + 40)
			v30 = mread("ptr", v29)
			v31 = (v30 + 8)
			v32 = mread("ptr", v31)
			v33 = mread("ptr", v32)
			v34 = bit32.band((4294957294 - a1), 4294967295)
			v35 = (v33 + 11)
			v36 = mread("u8", v35)
			v37 = v36
			v38 = (v34 > v37)
			v39 = (v33 + 40)
			v40 = bit32.band((4294957293 - a1), 4294967295)
			v41lo, v41hi = v40, 0
			v42 = (v39 + bit32.arshift(bit32.lshift(v41lo, 32 - 32), 32 - 32) * 16)
			v43 = (if v38 then luaO_nilobject_ else v42)
			v44 = v43
			__PC = 9
		elseif __PC == 7 then
			v12 = (a0 + 16)
			v13 = mread("ptr", v12)
			v14lo, v14hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v15 = (v13 + bit32.arshift(bit32.lshift(v14lo, 32 - 32), 32 - 32) * 16)
			v44 = v15
			__PC = 9
		elseif __PC == 8 then
			v2 = (a0 + 24)
			v3 = mread("ptr", v2)
			v4lo, v4hi = a1, 0
			v5 = (v3 + bit32.arshift(bit32.lshift(v4lo, 32 - 32), 32 - 32) * 16)
			v6 = (v5 - 16)
			v7 = (a0 + 16)
			v8 = mread("ptr", v7)
			v9 = (v6 < v8)
			v10 = (if v9 then v6 else luaO_nilobject_)
			v44 = v10
			__PC = 9
		elseif __PC == 9 then
			v45 = (v44 + 8)
			v46 = mread("u32", v45)
			v47 = (v46 == 3)
			if v47 then
				v50 = v44
				__PC = 11
			else
				__PC = 10
			end
		elseif __PC == 10 then
			v48 = luaV_tonumber(v44, v0)
			v49 = (v48 == 0)
			if v49 then
				v52 = 0.0
				__PC = 12
			else
				v50 = v48
				__PC = 11
			end
		elseif __PC == 11 then
			v51 = mread("f64", v50)
			v52 = v51
			__PC = 12
		elseif __PC == 12 then
			llvm_lifetime_end_p0(v0)
			return v52
		end
	end
end
_functab[22] = lua_tonumber
mwrite("u32", _mfunctab + 84, 22)

-- i64 (ptr, i32)
function lua_tointeger(a0: ptr, a1: number): number
	local v0: ptr, v1: boolean, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: boolean, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: number, v35: ptr, v36: number, v37: number, v38: boolean, v39: ptr, v40: number, v41lo: number, v41hi: number, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: number, v47: boolean, v48: ptr, v49: boolean, v50: ptr, v51: number, v52lo: number, v52hi: number, v53lo: number, v53hi: number
	local __PC = 0
	while true do
		if __PC == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 16
			llvm_lifetime_start_p0(v0)
			v1 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v1 then
				__PC = 8
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v11 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v11 then
				__PC = 7
			else
				__PC = 2
			end
		elseif __PC == 2 then
			if a1 == 4294957296 then
				__PC = 5
			elseif a1 == 4294957295 then
				__PC = 4
			elseif a1 == 4294957294 then
				__PC = 3
			else
				__PC = 6
			end
		elseif __PC == 3 then
			v28 = (a0 + 120)
			v44 = v28
			__PC = 9
		elseif __PC == 4 then
			v19 = (a0 + 40)
			v20 = mread("ptr", v19)
			v21 = (v20 + 8)
			v22 = mread("ptr", v21)
			v23 = mread("ptr", v22)
			v24 = (a0 + 136)
			v25 = (v23 + 24)
			v26 = mread("ptr", v25)
			mwrite("ptr", v24, v26)
			v27 = (a0 + 144)
			mwrite("u32", v27, 5)
			v44 = v24
			__PC = 9
		elseif __PC == 5 then
			v16 = (a0 + 32)
			v17 = mread("ptr", v16)
			v18 = (v17 + 160)
			v44 = v18
			__PC = 9
		elseif __PC == 6 then
			v29 = (a0 + 40)
			v30 = mread("ptr", v29)
			v31 = (v30 + 8)
			v32 = mread("ptr", v31)
			v33 = mread("ptr", v32)
			v34 = bit32.band((4294957294 - a1), 4294967295)
			v35 = (v33 + 11)
			v36 = mread("u8", v35)
			v37 = v36
			v38 = (v34 > v37)
			v39 = (v33 + 40)
			v40 = bit32.band((4294957293 - a1), 4294967295)
			v41lo, v41hi = v40, 0
			v42 = (v39 + bit32.arshift(bit32.lshift(v41lo, 32 - 32), 32 - 32) * 16)
			v43 = (if v38 then luaO_nilobject_ else v42)
			v44 = v43
			__PC = 9
		elseif __PC == 7 then
			v12 = (a0 + 16)
			v13 = mread("ptr", v12)
			v14lo, v14hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v15 = (v13 + bit32.arshift(bit32.lshift(v14lo, 32 - 32), 32 - 32) * 16)
			v44 = v15
			__PC = 9
		elseif __PC == 8 then
			v2 = (a0 + 24)
			v3 = mread("ptr", v2)
			v4lo, v4hi = a1, 0
			v5 = (v3 + bit32.arshift(bit32.lshift(v4lo, 32 - 32), 32 - 32) * 16)
			v6 = (v5 - 16)
			v7 = (a0 + 16)
			v8 = mread("ptr", v7)
			v9 = (v6 < v8)
			v10 = (if v9 then v6 else luaO_nilobject_)
			v44 = v10
			__PC = 9
		elseif __PC == 9 then
			v45 = (v44 + 8)
			v46 = mread("u32", v45)
			v47 = (v46 == 3)
			if v47 then
				v50 = v44
				__PC = 11
			else
				__PC = 10
			end
		elseif __PC == 10 then
			v48 = luaV_tonumber(v44, v0)
			v49 = (v48 == 0)
			if v49 then
				v53lo, v53hi = 0, 0
				__PC = 12
			else
				v50 = v48
				__PC = 11
			end
		elseif __PC == 11 then
			v51 = mread("f64", v50)
			v52lo, v52hi = _i64_fptosi(v51)
			v53lo, v53hi = v52lo, v52hi
			__PC = 12
		elseif __PC == 12 then
			llvm_lifetime_end_p0(v0)
			return v53lo, v53hi
		end
	end
end
_functab[23] = lua_tointeger
mwrite("u32", _mfunctab + 88, 23)

-- i32 (ptr, i32)
function lua_toboolean(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: number, v47: boolean, v48: number, v49: number
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (v43 + 8)
	v45 = mread("u32", v44)
	if v45 == 0 then
		v49 = v45
	elseif v45 == 1 then
		v46 = mread("u32", v43)
		v47 = (v46 ~= 0)
		v48 = (v47 and 1 or 0)
		v49 = v48
	else
		v49 = 1
	end
	return v49
end
_functab[24] = lua_toboolean
mwrite("u32", _mfunctab + 92, 24)

-- ptr (ptr, i32, ptr)
function lua_tolstring(a0: ptr, a1: number, a2: ptr): ptr
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: boolean, v47: number, v48: boolean, v49: boolean, v50: ptr, v51: ptr, v52: ptr, v53lo: number, v53hi: number, v54: ptr, v55lo: number, v55hi: number, v56: boolean, v57: ptr, v58: ptr, v59lo: number, v59hi: number, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: boolean, v65: ptr, v66: boolean, v67: ptr, v68: ptr, v69lo: number, v69hi: number, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: ptr, v76: ptr, v77: ptr, v78: ptr, v79: ptr, v80: ptr, v81: ptr, v82: ptr, v83: ptr, v84: ptr, v85: ptr, v86: ptr, v87: ptr, v88: number, v89: ptr, v90: number, v91: number, v92: boolean, v93: ptr, v94: number, v95lo: number, v95hi: number, v96: ptr, v97: ptr, v98: ptr, v99: boolean
	local __v = {}
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v0 then
				__PC = 8
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v10 then
				__PC = 7
			else
				__PC = 2
			end
		elseif __PC == 2 then
			if a1 == 4294957296 then
				__PC = 5
			elseif a1 == 4294957295 then
				__PC = 4
			elseif a1 == 4294957294 then
				__PC = 3
			else
				__PC = 6
			end
		elseif __PC == 3 then
			v27 = (a0 + 120)
			v43 = v27
			__PC = 9
		elseif __PC == 4 then
			v18 = (a0 + 40)
			v19 = mread("ptr", v18)
			v20 = (v19 + 8)
			v21 = mread("ptr", v20)
			v22 = mread("ptr", v21)
			v23 = (a0 + 136)
			v24 = (v22 + 24)
			v25 = mread("ptr", v24)
			mwrite("ptr", v23, v25)
			v26 = (a0 + 144)
			mwrite("u32", v26, 5)
			v43 = v23
			__PC = 9
		elseif __PC == 5 then
			v15 = (a0 + 32)
			v16 = mread("ptr", v15)
			v17 = (v16 + 160)
			v43 = v17
			__PC = 9
		elseif __PC == 6 then
			v28 = (a0 + 40)
			v29 = mread("ptr", v28)
			v30 = (v29 + 8)
			v31 = mread("ptr", v30)
			v32 = mread("ptr", v31)
			v33 = bit32.band((4294957294 - a1), 4294967295)
			v34 = (v32 + 11)
			v35 = mread("u8", v34)
			v36 = v35
			v37 = (v33 > v36)
			v38 = (v32 + 40)
			v39 = bit32.band((4294957293 - a1), 4294967295)
			v40lo, v40hi = v39, 0
			v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
			v42 = (if v37 then luaO_nilobject_ else v41)
			v43 = v42
			__PC = 9
		elseif __PC == 7 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
			__PC = 9
		elseif __PC == 8 then
			v1 = (a0 + 24)
			v2 = mread("ptr", v1)
			v3lo, v3hi = a1, 0
			v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
			v5 = (v4 - 16)
			v6 = (a0 + 16)
			v7 = mread("ptr", v6)
			v8 = (v5 < v7)
			v9 = (if v8 then v5 else luaO_nilobject_)
			v43 = v9
			__PC = 9
		elseif __PC == 9 then
			v44 = (v43 + 8)
			v45 = mread("u32", v44)
			v46 = (v45 == 4)
			if v46 then
				v98 = v43
				__PC = 24
			else
				__PC = 10
			end
		elseif __PC == 10 then
			v47 = luaV_tostring(a0, v43)
			v48 = (v47 == 0)
			if v48 then
				__PC = 22
			else
				__PC = 11
			end
		elseif __PC == 11 then
			v50 = (a0 + 32)
			v51 = mread("ptr", v50)
			v52 = (v51 + 120)
			v53lo, v53hi = mread("u32", v52), mread("u32", (v52 + 4))
			v54 = (v51 + 112)
			v55lo, v55hi = mread("u32", v54), mread("u32", (v54 + 4))
			v56 = (v53hi < v55hi or (v53hi == v55hi and v53lo < v55lo))
			if v56 then
				__PC = 13
			else
				__PC = 12
			end
		elseif __PC == 12 then
			luaC_step(a0)
			__PC = 13
		elseif __PC == 13 then
			if v0 then
				__PC = 21
			else
				__PC = 14
			end
		elseif __PC == 14 then
			v66 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v66 then
				__PC = 20
			else
				__PC = 15
			end
		elseif __PC == 15 then
			if a1 == 4294957296 then
				__PC = 18
			elseif a1 == 4294957295 then
				__PC = 17
			elseif a1 == 4294957294 then
				__PC = 16
			else
				__PC = 19
			end
		elseif __PC == 16 then
			v82 = (a0 + 120)
			v98 = v82
			__PC = 24
		elseif __PC == 17 then
			v73 = (a0 + 40)
			v74 = mread("ptr", v73)
			v75 = (v74 + 8)
			v76 = mread("ptr", v75)
			v77 = mread("ptr", v76)
			v78 = (a0 + 136)
			v79 = (v77 + 24)
			v80 = mread("ptr", v79)
			mwrite("ptr", v78, v80)
			v81 = (a0 + 144)
			mwrite("u32", v81, 5)
			v98 = v78
			__PC = 24
		elseif __PC == 18 then
			v71 = mread("ptr", v50)
			v72 = (v71 + 160)
			v98 = v72
			__PC = 24
		elseif __PC == 19 then
			v83 = (a0 + 40)
			v84 = mread("ptr", v83)
			v85 = (v84 + 8)
			v86 = mread("ptr", v85)
			v87 = mread("ptr", v86)
			v88 = bit32.band((4294957294 - a1), 4294967295)
			v89 = (v87 + 11)
			v90 = mread("u8", v89)
			v91 = v90
			v92 = (v88 > v91)
			v93 = (v87 + 40)
			v94 = bit32.band((4294957293 - a1), 4294967295)
			v95lo, v95hi = v94, 0
			v96 = (v93 + bit32.arshift(bit32.lshift(v95lo, 32 - 32), 32 - 32) * 16)
			v97 = (if v92 then luaO_nilobject_ else v96)
			v98 = v97
			__PC = 24
		elseif __PC == 20 then
			v67 = (a0 + 16)
			v68 = mread("ptr", v67)
			v69lo, v69hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v70 = (v68 + bit32.arshift(bit32.lshift(v69lo, 32 - 32), 32 - 32) * 16)
			v98 = v70
			__PC = 24
		elseif __PC == 21 then
			v57 = (a0 + 24)
			v58 = mread("ptr", v57)
			v59lo, v59hi = a1, 0
			v60 = (v58 + bit32.arshift(bit32.lshift(v59lo, 32 - 32), 32 - 32) * 16)
			v61 = (v60 - 16)
			v62 = (a0 + 16)
			v63 = mread("ptr", v62)
			v64 = (v61 < v63)
			v65 = (if v64 then v61 else luaO_nilobject_)
			v98 = v65
			__PC = 24
		elseif __PC == 22 then
			v49 = (a2 == 0)
			if v49 then
				__v[212] = 0
				__PC = 27
			else
				__PC = 23
			end
		elseif __PC == 23 then
			mwrite("u32", a2, 0)
			mwrite("u32", (a2 + 4), 0)
			__v[212] = 0
			__PC = 27
		elseif __PC == 24 then
			v99 = (a2 == 0)
			__v[200] = mread("ptr", v98)
			if v99 then
				__v[208] = __v[200]
				__PC = 26
			else
				__PC = 25
			end
		elseif __PC == 25 then
			__v[202] = (__v[200] + 16)
			__v[204], __v[205] = mread("u32", __v[202]), mread("u32", (__v[202] + 4))
			mwrite("u32", a2, __v[204])
			mwrite("u32", (a2 + 4), __v[205])
			__v[206] = mread("ptr", v98)
			__v[208] = __v[206]
			__PC = 26
		elseif __PC == 26 then
			__v[210] = (__v[208] + 24)
			__v[212] = __v[210]
			__PC = 27
		elseif __PC == 27 then
			return __v[212]
		end
	end
end
_functab[25] = lua_tolstring
mwrite("u32", _mfunctab + 96, 25)

-- i64 (ptr, i32)
function lua_objlen(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: ptr, v47: ptr, v48lo: number, v48hi: number, v49: ptr, v50: ptr, v51lo: number, v51hi: number, v52: ptr, v53: number, v54lo: number, v54hi: number, v55: number, v56: boolean, v57: ptr, v58: ptr, v59lo: number, v59hi: number, v60lo: number, v60hi: number
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (v43 + 8)
	v45 = mread("u32", v44)
	if v45 == 4 then
		v46 = mread("ptr", v43)
		v47 = (v46 + 16)
		v48lo, v48hi = mread("u32", v47), mread("u32", (v47 + 4))
		v60lo, v60hi = v48lo, v48hi
	elseif v45 == 7 then
		v49 = mread("ptr", v43)
		v50 = (v49 + 32)
		v51lo, v51hi = mread("u32", v50), mread("u32", (v50 + 4))
		v60lo, v60hi = v51lo, v51hi
	elseif v45 == 5 then
		v52 = mread("ptr", v43)
		v53 = luaH_getn(v52)
		v54lo, v54hi = bit32.arshift(bit32.lshift(v53, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v53, 32 - 32), 32 - 32), 31)
		v60lo, v60hi = v54lo, v54hi
	elseif v45 == 3 then
		v55 = luaV_tostring(a0, v43)
		v56 = (v55 == 0)
		if v56 then
			v60lo, v60hi = 0, 0
		else
			v57 = mread("ptr", v43)
			v58 = (v57 + 16)
			v59lo, v59hi = mread("u32", v58), mread("u32", (v58 + 4))
			v60lo, v60hi = v59lo, v59hi
		end
	else
		v60lo, v60hi = 0, 0
	end
	return v60lo, v60hi
end
_functab[26] = lua_objlen
mwrite("u32", _mfunctab + 100, 26)

-- ptr (ptr, i32)
function lua_tocfunction(a0: ptr, a1: number): ptr
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: boolean, v47: ptr, v48: ptr, v49: number, v50: boolean, v51: ptr, v52: ptr, v53: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (v43 + 8)
	v45 = mread("u32", v44)
	v46 = (v45 == 6)
	if v46 then
		v47 = mread("ptr", v43)
		v48 = (v47 + 10)
		v49 = mread("u8", v48)
		v50 = (v49 == 0)
		if v50 then
			v53 = 0
		else
			v51 = (v47 + 32)
			v52 = mread("ptr", v51)
			v53 = v52
		end
	else
		v53 = 0
	end
	return v53
end
_functab[27] = lua_tocfunction
mwrite("u32", _mfunctab + 104, 27)

-- ptr (ptr, i32)
function lua_touserdata(a0: ptr, a1: number): ptr
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: ptr, v47: ptr, v48: ptr, v49: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (v43 + 8)
	v45 = mread("u32", v44)
	if v45 == 7 then
		v46 = mread("ptr", v43)
		v47 = (v46 + 40)
		v49 = v47
	elseif v45 == 2 then
		v48 = mread("ptr", v43)
		v49 = v48
	else
		v49 = 0
	end
	return v49
end
_functab[28] = lua_touserdata
mwrite("u32", _mfunctab + 108, 28)

-- ptr (ptr, i32)
function lua_tothread(a0: ptr, a1: number): ptr
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: boolean, v47: ptr, v48: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (v43 + 8)
	v45 = mread("u32", v44)
	v46 = (v45 == 8)
	if v46 then
		v47 = mread("ptr", v43)
		v48 = v47
	else
		v48 = 0
	end
	return v48
end
_functab[29] = lua_tothread
mwrite("u32", _mfunctab + 112, 29)

-- ptr (ptr, i32)
function lua_topointer(a0: ptr, a1: number): ptr
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51lo: number, v51hi: number, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: boolean, v57: ptr, v58: boolean, v59: ptr, v60: ptr, v61lo: number, v61hi: number, v62: ptr, v63: ptr, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69: ptr, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: ptr, v76: ptr, v77: ptr, v78: ptr, v79: ptr, v80: ptr, v81: number, v82: ptr, v83: number, v84: number, v85: boolean, v86: ptr, v87: number, v88lo: number, v88hi: number, v89: ptr, v90: ptr, v91: ptr, v92: ptr, v93: number, v94: ptr, v95: ptr, v96: ptr, v97: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (v43 + 8)
	v45 = mread("u32", v44)
	if v45 == 5 then
		v46 = mread("ptr", v43)
		v97 = v46
	elseif v45 == 6 then
		v47 = mread("ptr", v43)
		v97 = v47
	elseif v45 == 8 then
		v48 = mread("ptr", v43)
		v97 = v48
	elseif v45 == 7 or v45 == 2 then
		if v0 then
			v49 = (a0 + 24)
			v50 = mread("ptr", v49)
			v51lo, v51hi = a1, 0
			v52 = (v50 + bit32.arshift(bit32.lshift(v51lo, 32 - 32), 32 - 32) * 16)
			v53 = (v52 - 16)
			v54 = (a0 + 16)
			v55 = mread("ptr", v54)
			v56 = (v53 < v55)
			v57 = (if v56 then v53 else luaO_nilobject_)
			v91 = v57
		else
			v58 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v58 then
				v59 = (a0 + 16)
				v60 = mread("ptr", v59)
				v61lo, v61hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
				v62 = (v60 + bit32.arshift(bit32.lshift(v61lo, 32 - 32), 32 - 32) * 16)
				v91 = v62
			else
				if a1 == 4294957296 then
					v63 = (a0 + 32)
					v64 = mread("ptr", v63)
					v65 = (v64 + 160)
					v91 = v65
				elseif a1 == 4294957295 then
					v66 = (a0 + 40)
					v67 = mread("ptr", v66)
					v68 = (v67 + 8)
					v69 = mread("ptr", v68)
					v70 = mread("ptr", v69)
					v71 = (a0 + 136)
					v72 = (v70 + 24)
					v73 = mread("ptr", v72)
					mwrite("ptr", v71, v73)
					v74 = (a0 + 144)
					mwrite("u32", v74, 5)
					v91 = v71
				elseif a1 == 4294957294 then
					v75 = (a0 + 120)
					v91 = v75
				else
					v76 = (a0 + 40)
					v77 = mread("ptr", v76)
					v78 = (v77 + 8)
					v79 = mread("ptr", v78)
					v80 = mread("ptr", v79)
					v81 = bit32.band((4294957294 - a1), 4294967295)
					v82 = (v80 + 11)
					v83 = mread("u8", v82)
					v84 = v83
					v85 = (v81 > v84)
					v86 = (v80 + 40)
					v87 = bit32.band((4294957293 - a1), 4294967295)
					v88lo, v88hi = v87, 0
					v89 = (v86 + bit32.arshift(bit32.lshift(v88lo, 32 - 32), 32 - 32) * 16)
					v90 = (if v85 then luaO_nilobject_ else v89)
					v91 = v90
				end
			end
		end
		v92 = (v91 + 8)
		v93 = mread("u32", v92)
		if v93 == 7 then
			v94 = mread("ptr", v91)
			v95 = (v94 + 40)
			v97 = v95
		elseif v93 == 2 then
			v96 = mread("ptr", v91)
			v97 = v96
		else
			v97 = 0
		end
	else
		v97 = 0
	end
	return v97
end
_functab[30] = lua_topointer
mwrite("u32", _mfunctab + 116, 30)

-- void (ptr)
function lua_pushnil(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	v2 = (v1 + 8)
	mwrite("u32", v2, 0)
	v3 = (v1 + 16)
	mwrite("ptr", v0, v3)
	return
end
_functab[31] = lua_pushnil
mwrite("u32", _mfunctab + 120, 31)

-- void (ptr, double)
function lua_pushnumber(a0: ptr, a1: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	mwrite("f64", v1, a1)
	v2 = (v1 + 8)
	mwrite("u32", v2, 3)
	v3 = mread("ptr", v0)
	v4 = (v3 + 16)
	mwrite("ptr", v0, v4)
	return
end
_functab[32] = lua_pushnumber
mwrite("u32", _mfunctab + 124, 32)

-- void (ptr, i64)
function lua_pushinteger(a0: ptr, loa1: number, hia1: number): unknown
	local v0: ptr, v1: ptr, v2: number, v3: ptr, v4: ptr, v5: ptr
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	v2 = ((0 - (0 >= 0x80000000 and 0x100000000 or 0)) * 0x100000000 + a1)
	mwrite("f64", v1, v2)
	v3 = (v1 + 8)
	mwrite("u32", v3, 3)
	v4 = mread("ptr", v0)
	v5 = (v4 + 16)
	mwrite("ptr", v0, v5)
	return
end
_functab[33] = lua_pushinteger
mwrite("u32", _mfunctab + 128, 33)

-- void (ptr, ptr, i64)
function lua_pushlstring(a0: ptr, a1: ptr, loa2: number, hia2: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5lo: number, v5hi: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 120)
	v3lo, v3hi = mread("u32", v2), mread("u32", (v2 + 4))
	v4 = (v1 + 112)
	v5lo, v5hi = mread("u32", v4), mread("u32", (v4 + 4))
	v6 = (v3hi < v5hi or (v3hi == v5hi and v3lo < v5lo))
	if v6 then
	else
		luaC_step(a0)
	end
	v7 = (a0 + 16)
	v8 = mread("ptr", v7)
	v9 = luaS_newlstr(a0, a1, a2)
	mwrite("ptr", v8, v9)
	v10 = (v8 + 8)
	mwrite("u32", v10, 4)
	v11 = mread("ptr", v7)
	v12 = (v11 + 16)
	mwrite("ptr", v7, v12)
	return
end
_functab[34] = lua_pushlstring
mwrite("u32", _mfunctab + 132, 34)

-- void (ptr, ptr)
function lua_pushstring(a0: ptr, a1: ptr): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5lo: number, v5hi: number, v6: ptr, v7: ptr, v8: ptr, v9lo: number, v9hi: number, v10: ptr, v11lo: number, v11hi: number, v12: boolean, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr
	v0 = (a1 == 0)
	if v0 then
		v1 = (a0 + 16)
		v2 = mread("ptr", v1)
		v3 = (v2 + 8)
		mwrite("u32", v3, 0)
		v4 = (v2 + 16)
		mwrite("ptr", v1, v4)
	else
		v5lo, v5hi = strlen(a1)
		v6 = (a0 + 32)
		v7 = mread("ptr", v6)
		v8 = (v7 + 120)
		v9lo, v9hi = mread("u32", v8), mread("u32", (v8 + 4))
		v10 = (v7 + 112)
		v11lo, v11hi = mread("u32", v10), mread("u32", (v10 + 4))
		v12 = (v9hi < v11hi or (v9hi == v11hi and v9lo < v11lo))
		if v12 then
		else
			luaC_step(a0)
		end
		v13 = (a0 + 16)
		v14 = mread("ptr", v13)
		v15 = luaS_newlstr(a0, a1, v5lo, v5hi)
		mwrite("ptr", v14, v15)
		v16 = (v14 + 8)
		mwrite("u32", v16, 4)
		v17 = mread("ptr", v13)
		v18 = (v17 + 16)
		mwrite("ptr", v13, v18)
	end
	return
end
_functab[35] = lua_pushstring
mwrite("u32", _mfunctab + 136, 35)

-- ptr (ptr, ptr, ptr)
function lua_pushvfstring(a0: ptr, a1: ptr, a2: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5lo: number, v5hi: number, v6: boolean, v7: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 120)
	v3lo, v3hi = mread("u32", v2), mread("u32", (v2 + 4))
	v4 = (v1 + 112)
	v5lo, v5hi = mread("u32", v4), mread("u32", (v4 + 4))
	v6 = (v3hi < v5hi or (v3hi == v5hi and v3lo < v5lo))
	if v6 then
	else
		luaC_step(a0)
	end
	v7 = luaO_pushvfstring(a0, a1, a2)
	return v7
end
_functab[36] = lua_pushvfstring
mwrite("u32", _mfunctab + 140, 36)

-- ptr (ptr, ptr, ...)
function lua_pushfstring(a0: ptr, a1: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6lo: number, v6hi: number, v7: boolean, v8: ptr
	_msp += (-_msp) % 16
	v0 = _msp
	_msp += 24
	llvm_lifetime_start_p0(v0)
	v1 = (a0 + 32)
	v2 = mread("ptr", v1)
	v3 = (v2 + 120)
	v4lo, v4hi = mread("u32", v3), mread("u32", (v3 + 4))
	v5 = (v2 + 112)
	v6lo, v6hi = mread("u32", v5), mread("u32", (v5 + 4))
	v7 = (v4hi < v6hi or (v4hi == v6hi and v4lo < v6lo))
	if v7 then
	else
		luaC_step(a0)
	end
	llvm_va_start_p0(v0)
	v8 = luaO_pushvfstring(a0, a1, v0)
	llvm_va_end_p0(v0)
	llvm_lifetime_end_p0(v0)
	return v8
end
_functab[37] = lua_pushfstring
mwrite("u32", _mfunctab + 144, 37)

-- void (ptr, ptr, i32)
function lua_pushcclosure(a0: ptr, a1: ptr, a2: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5lo: number, v5hi: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25: ptr, v26: boolean, v27: ptr, v28: number, v29: boolean, v30lo: number, v30hi: number, v31: ptr, v32: ptr, v33: ptr, v34lo: number, v34hi: number, v35: ptr, v36: number, v37: ptr, v38lo: number, v38hi: number, v39: boolean, v40lo: number, v40hi: number, v41lo: number, v41hi: number, v42: ptr, v43: ptr, v44: ptr, v45lo: number, v45hi: number, v46: ptr, v47: number, v48: ptr, v49lo: number, v49hi: number, v50: ptr, v51: ptr, v52: ptr, v53lo: number, v53hi: number, v54: ptr, v55: number, v56: ptr, v57: boolean, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 120)
	v3lo, v3hi = mread("u32", v2), mread("u32", (v2 + 4))
	v4 = (v1 + 112)
	v5lo, v5hi = mread("u32", v4), mread("u32", (v4 + 4))
	v6 = (v3hi < v5hi or (v3hi == v5hi and v3lo < v5lo))
	if v6 then
	else
		luaC_step(a0)
	end
	v7 = (a0 + 40)
	v8 = mread("ptr", v7)
	v9 = (a0 + 80)
	v10 = mread("ptr", v9)
	v11 = (v8 == v10)
	if v11 then
		v12 = (a0 + 120)
		v17 = v12
	else
		v13 = (v8 + 8)
		v14 = mread("ptr", v13)
		v15 = mread("ptr", v14)
		v16 = (v15 + 24)
		v17 = v16
	end
	v18 = mread("ptr", v17)
	v19 = luaF_newCclosure(a0, a2, v18)
	v20 = (v19 + 32)
	mwrite("ptr", v20, a1)
	v21 = (a0 + 16)
	v22 = mread("ptr", v21)
	v23lo, v23hi = bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), 31)
	v24lo, v24hi = bit32.band(0 - v23lo, 0xFFFFFFFF), bit32.band(0 - v23hi - (0 < v23lo and 1 or 0), 0xFFFFFFFF)
	v25 = (v22 + bit32.arshift(bit32.lshift(v24lo, 32 - 32), 32 - 32) * 16)
	mwrite("ptr", v21, v25)
	v26 = (a2 == 0)
	if v26 then
		v59 = v25
	else
		v27 = (v19 + 40)
		v28 = bit32.band(a2, 1)
		v29 = (v28 == 0)
		if v29 then
			v38lo, v38hi = v23lo, v23hi
		else
			v30lo, v30hi = bit32.band(v23lo + 4294967295, 0xFFFFFFFF), bit32.band(v23hi + 4294967295 + (v23lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			v31 = mread("ptr", v21)
			v32 = (v31 + bit32.arshift(bit32.lshift(v30lo, 32 - 32), 32 - 32) * 16)
			v33 = (v27 + bit32.arshift(bit32.lshift(v30lo, 32 - 32), 32 - 32) * 16)
			v34lo, v34hi = mread("u32", v32), mread("u32", (v32 + 4))
			mwrite("u32", v33, v34lo)
			mwrite("u32", (v33 + 4), v34hi)
			v35 = (v32 + 8)
			v36 = mread("u32", v35)
			v37 = (v33 + 8)
			mwrite("u32", v37, v36)
			v38lo, v38hi = v30lo, v30hi
		end
		v39 = (a2 == 1)
		if v39 then
		else
			v40lo, v40hi = v38lo, v38hi
			while true do
				v41lo, v41hi = bit32.band(v40lo + 4294967295, 0xFFFFFFFF), bit32.band(v40hi + 4294967295 + (v40lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
				v42 = mread("ptr", v21)
				v43 = (v42 + bit32.arshift(bit32.lshift(v41lo, 32 - 32), 32 - 32) * 16)
				v44 = (v27 + bit32.arshift(bit32.lshift(v41lo, 32 - 32), 32 - 32) * 16)
				v45lo, v45hi = mread("u32", v43), mread("u32", (v43 + 4))
				mwrite("u32", v44, v45lo)
				mwrite("u32", (v44 + 4), v45hi)
				v46 = (v43 + 8)
				v47 = mread("u32", v46)
				v48 = (v44 + 8)
				mwrite("u32", v48, v47)
				v49lo, v49hi = bit32.band(v40lo + 4294967294, 0xFFFFFFFF), bit32.band(v40hi + 4294967295 + (v40lo + 4294967294 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
				v50 = mread("ptr", v21)
				v51 = (v50 + bit32.arshift(bit32.lshift(v49lo, 32 - 32), 32 - 32) * 16)
				v52 = (v27 + bit32.arshift(bit32.lshift(v49lo, 32 - 32), 32 - 32) * 16)
				v53lo, v53hi = mread("u32", v51), mread("u32", (v51 + 4))
				mwrite("u32", v52, v53lo)
				mwrite("u32", (v52 + 4), v53hi)
				v54 = (v51 + 8)
				v55 = mread("u32", v54)
				v56 = (v52 + 8)
				mwrite("u32", v56, v55)
				v57 = (v49lo == 0 and v49hi == 0)
				if v57 then
					break
				end
				v40lo, v40hi = v49lo, v49hi
			end
		end
		v58 = mread("ptr", v21)
		v59 = v58
	end
	mwrite("ptr", v59, v19)
	v60 = (v59 + 8)
	mwrite("u32", v60, 6)
	v61 = mread("ptr", v21)
	v62 = (v61 + 16)
	mwrite("ptr", v21, v62)
	return
end
_functab[38] = lua_pushcclosure
mwrite("u32", _mfunctab + 148, 38)

-- void (ptr, i32)
function lua_pushboolean(a0: ptr, a1: number): unknown
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: ptr, v5: ptr, v6: ptr
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	v2 = (a1 ~= 0)
	v3 = (v2 and 1 or 0)
	mwrite("u32", v1, v3)
	v4 = (v1 + 8)
	mwrite("u32", v4, 1)
	v5 = mread("ptr", v0)
	v6 = (v5 + 16)
	mwrite("ptr", v0, v6)
	return
end
_functab[39] = lua_pushboolean
mwrite("u32", _mfunctab + 152, 39)

-- void (ptr, ptr)
function lua_pushlightuserdata(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	mwrite("ptr", v1, a1)
	v2 = (v1 + 8)
	mwrite("u32", v2, 2)
	v3 = mread("ptr", v0)
	v4 = (v3 + 16)
	mwrite("ptr", v0, v4)
	return
end
_functab[40] = lua_pushlightuserdata
mwrite("u32", _mfunctab + 156, 40)

-- i32 (ptr)
function lua_pushthread(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: boolean, v10: number
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	mwrite("ptr", v1, a0)
	v2 = (v1 + 8)
	mwrite("u32", v2, 8)
	v3 = mread("ptr", v0)
	v4 = (v3 + 16)
	mwrite("ptr", v0, v4)
	v5 = (a0 + 32)
	v6 = mread("ptr", v5)
	v7 = (v6 + 176)
	v8 = mread("ptr", v7)
	v9 = (v8 == a0)
	v10 = (v9 and 1 or 0)
	return v10
end
_functab[41] = lua_pushthread
mwrite("u32", _mfunctab + 160, 41)

-- void (ptr, i32)
function lua_gettable(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (a0 + 16)
	v45 = mread("ptr", v44)
	v46 = (v45 - 16)
	luaV_gettable(a0, v43, v46, v46)
	return
end
_functab[42] = lua_gettable
mwrite("u32", _mfunctab + 164, 42)

-- void (ptr, i32, ptr)
function lua_getfield(a0: ptr, a1: number, a2: ptr): unknown
	local v0: ptr, v1: boolean, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: boolean, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: number, v35: ptr, v36: number, v37: number, v38: boolean, v39: ptr, v40: number, v41lo: number, v41hi: number, v42: ptr, v43: ptr, v44: ptr, v45lo: number, v45hi: number, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	llvm_lifetime_start_p0(v0)
	v1 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v1 then
		v2 = (a0 + 24)
		v3 = mread("ptr", v2)
		v4lo, v4hi = a1, 0
		v5 = (v3 + bit32.arshift(bit32.lshift(v4lo, 32 - 32), 32 - 32) * 16)
		v6 = (v5 - 16)
		v7 = (a0 + 16)
		v8 = mread("ptr", v7)
		v9 = (v6 < v8)
		v10 = (if v9 then v6 else luaO_nilobject_)
		v44 = v10
	else
		v11 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v11 then
			v12 = (a0 + 16)
			v13 = mread("ptr", v12)
			v14lo, v14hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v15 = (v13 + bit32.arshift(bit32.lshift(v14lo, 32 - 32), 32 - 32) * 16)
			v44 = v15
		else
			if a1 == 4294957296 then
				v16 = (a0 + 32)
				v17 = mread("ptr", v16)
				v18 = (v17 + 160)
				v44 = v18
			elseif a1 == 4294957295 then
				v19 = (a0 + 40)
				v20 = mread("ptr", v19)
				v21 = (v20 + 8)
				v22 = mread("ptr", v21)
				v23 = mread("ptr", v22)
				v24 = (a0 + 136)
				v25 = (v23 + 24)
				v26 = mread("ptr", v25)
				mwrite("ptr", v24, v26)
				v27 = (a0 + 144)
				mwrite("u32", v27, 5)
				v44 = v24
			elseif a1 == 4294957294 then
				v28 = (a0 + 120)
				v44 = v28
			else
				v29 = (a0 + 40)
				v30 = mread("ptr", v29)
				v31 = (v30 + 8)
				v32 = mread("ptr", v31)
				v33 = mread("ptr", v32)
				v34 = bit32.band((4294957294 - a1), 4294967295)
				v35 = (v33 + 11)
				v36 = mread("u8", v35)
				v37 = v36
				v38 = (v34 > v37)
				v39 = (v33 + 40)
				v40 = bit32.band((4294957293 - a1), 4294967295)
				v41lo, v41hi = v40, 0
				v42 = (v39 + bit32.arshift(bit32.lshift(v41lo, 32 - 32), 32 - 32) * 16)
				v43 = (if v38 then luaO_nilobject_ else v42)
				v44 = v43
			end
		end
	end
	v45lo, v45hi = strlen(a2)
	v46 = luaS_newlstr(a0, a2, v45lo, v45hi)
	mwrite("ptr", v0, v46)
	v47 = (v0 + 8)
	mwrite("u32", v47, 4)
	v48 = (a0 + 16)
	v49 = mread("ptr", v48)
	luaV_gettable(a0, v44, v0, v49)
	v50 = mread("ptr", v48)
	v51 = (v50 + 16)
	mwrite("ptr", v48, v51)
	llvm_lifetime_end_p0(v0)
	return
end
_functab[43] = lua_getfield
mwrite("u32", _mfunctab + 168, 43)

-- void (ptr, i32)
function lua_rawget(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51lo: number, v51hi: number, v52: ptr, v53: number, v54: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = mread("ptr", v43)
	v45 = (a0 + 16)
	v46 = mread("ptr", v45)
	v47 = (v46 - 16)
	v48 = luaH_get(v44, v47)
	v49 = mread("ptr", v45)
	v50 = (v49 - 16)
	v51lo, v51hi = mread("u32", v48), mread("u32", (v48 + 4))
	mwrite("u32", v50, v51lo)
	mwrite("u32", (v50 + 4), v51hi)
	v52 = (v48 + 8)
	v53 = mread("u32", v52)
	v54 = (v49 - 8)
	mwrite("u32", v54, v53)
	return
end
_functab[44] = lua_rawget
mwrite("u32", _mfunctab + 172, 44)

-- void (ptr, i32, i32)
function lua_rawgeti(a0: ptr, a1: number, a2: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48lo: number, v48hi: number, v49: ptr, v50: number, v51: ptr, v52: ptr, v53: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = mread("ptr", v43)
	v45 = luaH_getnum(v44, a2)
	v46 = (a0 + 16)
	v47 = mread("ptr", v46)
	v48lo, v48hi = mread("u32", v45), mread("u32", (v45 + 4))
	mwrite("u32", v47, v48lo)
	mwrite("u32", (v47 + 4), v48hi)
	v49 = (v45 + 8)
	v50 = mread("u32", v49)
	v51 = (v47 + 8)
	mwrite("u32", v51, v50)
	v52 = mread("ptr", v46)
	v53 = (v52 + 16)
	mwrite("ptr", v46, v53)
	return
end
_functab[45] = lua_rawgeti
mwrite("u32", _mfunctab + 176, 45)

-- void (ptr, i32, i32)
function lua_createtable(a0: ptr, a1: number, a2: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5lo: number, v5hi: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 120)
	v3lo, v3hi = mread("u32", v2), mread("u32", (v2 + 4))
	v4 = (v1 + 112)
	v5lo, v5hi = mread("u32", v4), mread("u32", (v4 + 4))
	v6 = (v3hi < v5hi or (v3hi == v5hi and v3lo < v5lo))
	if v6 then
	else
		luaC_step(a0)
	end
	v7 = (a0 + 16)
	v8 = mread("ptr", v7)
	v9 = luaH_new(a0, a1, a2)
	mwrite("ptr", v8, v9)
	v10 = (v8 + 8)
	mwrite("u32", v10, 5)
	v11 = mread("ptr", v7)
	v12 = (v11 + 16)
	mwrite("ptr", v7, v12)
	return
end
_functab[46] = lua_createtable
mwrite("u32", _mfunctab + 180, 46)

-- i32 (ptr, i32)
function lua_getmetatable(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53lo: number, v53hi: number, v54: ptr, v55: ptr, v56: ptr, v57: boolean, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: number
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (v43 + 8)
	v45 = mread("u32", v44)
	if v45 == 5 then
		v46 = mread("ptr", v43)
		v47 = (v46 + 16)
		v55 = v47
	elseif v45 == 7 then
		v48 = mread("ptr", v43)
		v49 = (v48 + 16)
		v55 = v49
	else
		v50 = (a0 + 32)
		v51 = mread("ptr", v50)
		v52 = (v51 + 224)
		v53lo, v53hi = bit32.arshift(bit32.lshift(v45, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v45, 32 - 32), 32 - 32), 31)
		v54 = (v52 + bit32.arshift(bit32.lshift(v53lo, 32 - 32), 32 - 32) * 8)
		v55 = v54
	end
	v56 = mread("ptr", v55)
	v57 = (v56 == 0)
	if v57 then
		v63 = 0
	else
		v58 = (a0 + 16)
		v59 = mread("ptr", v58)
		mwrite("ptr", v59, v56)
		v60 = (v59 + 8)
		mwrite("u32", v60, 5)
		v61 = mread("ptr", v58)
		v62 = (v61 + 16)
		mwrite("ptr", v58, v62)
		v63 = 1
	end
	return v63
end
_functab[47] = lua_getmetatable
mwrite("u32", _mfunctab + 184, 47)

-- void (ptr, i32)
function lua_getfenv(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: ptr, v57: ptr, v58: ptr, v59: ptr, v60lo: number, v60hi: number, v61: ptr, v62: number, v63: ptr, v64: ptr, v65: ptr, v66: number, v67: ptr, v68: ptr, v69: ptr, v70: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (v43 + 8)
	v45 = mread("u32", v44)
	if v45 == 6 then
		v46 = (a0 + 16)
		v47 = mread("ptr", v46)
		v48 = mread("ptr", v43)
		v49 = (v48 + 24)
		v50 = mread("ptr", v49)
		mwrite("ptr", v47, v50)
		v65, v66 = v47, 5
	elseif v45 == 7 then
		v51 = (a0 + 16)
		v52 = mread("ptr", v51)
		v53 = mread("ptr", v43)
		v54 = (v53 + 24)
		v55 = mread("ptr", v54)
		mwrite("ptr", v52, v55)
		v65, v66 = v52, 5
	elseif v45 == 8 then
		v56 = mread("ptr", v43)
		v57 = (v56 + 120)
		v58 = (a0 + 16)
		v59 = mread("ptr", v58)
		v60lo, v60hi = mread("u32", v57), mread("u32", (v57 + 4))
		mwrite("u32", v59, v60lo)
		mwrite("u32", (v59 + 4), v60hi)
		v61 = (v56 + 128)
		v62 = mread("u32", v61)
		v65, v66 = v59, v62
	else
		v63 = (a0 + 16)
		v64 = mread("ptr", v63)
		v65, v66 = v64, 0
	end
	v67 = (v65 + 8)
	mwrite("u32", v67, v66)
	v68 = (a0 + 16)
	v69 = mread("ptr", v68)
	v70 = (v69 + 16)
	mwrite("ptr", v68, v70)
	return
end
_functab[48] = lua_getfenv
mwrite("u32", _mfunctab + 188, 48)

-- void (ptr, i32)
function lua_settable(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48: ptr, v49: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (a0 + 16)
	v45 = mread("ptr", v44)
	v46 = (v45 - 32)
	v47 = (v45 - 16)
	luaV_settable(a0, v43, v46, v47)
	v48 = mread("ptr", v44)
	v49 = (v48 - 32)
	mwrite("ptr", v44, v49)
	return
end
_functab[49] = lua_settable
mwrite("u32", _mfunctab + 192, 49)

-- void (ptr, i32, ptr)
function lua_setfield(a0: ptr, a1: number, a2: ptr): unknown
	local v0: ptr, v1: boolean, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: boolean, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: number, v35: ptr, v36: number, v37: number, v38: boolean, v39: ptr, v40: number, v41lo: number, v41hi: number, v42: ptr, v43: ptr, v44: ptr, v45lo: number, v45hi: number, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	llvm_lifetime_start_p0(v0)
	v1 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v1 then
		v2 = (a0 + 24)
		v3 = mread("ptr", v2)
		v4lo, v4hi = a1, 0
		v5 = (v3 + bit32.arshift(bit32.lshift(v4lo, 32 - 32), 32 - 32) * 16)
		v6 = (v5 - 16)
		v7 = (a0 + 16)
		v8 = mread("ptr", v7)
		v9 = (v6 < v8)
		v10 = (if v9 then v6 else luaO_nilobject_)
		v44 = v10
	else
		v11 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v11 then
			v12 = (a0 + 16)
			v13 = mread("ptr", v12)
			v14lo, v14hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v15 = (v13 + bit32.arshift(bit32.lshift(v14lo, 32 - 32), 32 - 32) * 16)
			v44 = v15
		else
			if a1 == 4294957296 then
				v16 = (a0 + 32)
				v17 = mread("ptr", v16)
				v18 = (v17 + 160)
				v44 = v18
			elseif a1 == 4294957295 then
				v19 = (a0 + 40)
				v20 = mread("ptr", v19)
				v21 = (v20 + 8)
				v22 = mread("ptr", v21)
				v23 = mread("ptr", v22)
				v24 = (a0 + 136)
				v25 = (v23 + 24)
				v26 = mread("ptr", v25)
				mwrite("ptr", v24, v26)
				v27 = (a0 + 144)
				mwrite("u32", v27, 5)
				v44 = v24
			elseif a1 == 4294957294 then
				v28 = (a0 + 120)
				v44 = v28
			else
				v29 = (a0 + 40)
				v30 = mread("ptr", v29)
				v31 = (v30 + 8)
				v32 = mread("ptr", v31)
				v33 = mread("ptr", v32)
				v34 = bit32.band((4294957294 - a1), 4294967295)
				v35 = (v33 + 11)
				v36 = mread("u8", v35)
				v37 = v36
				v38 = (v34 > v37)
				v39 = (v33 + 40)
				v40 = bit32.band((4294957293 - a1), 4294967295)
				v41lo, v41hi = v40, 0
				v42 = (v39 + bit32.arshift(bit32.lshift(v41lo, 32 - 32), 32 - 32) * 16)
				v43 = (if v38 then luaO_nilobject_ else v42)
				v44 = v43
			end
		end
	end
	v45lo, v45hi = strlen(a2)
	v46 = luaS_newlstr(a0, a2, v45lo, v45hi)
	mwrite("ptr", v0, v46)
	v47 = (v0 + 8)
	mwrite("u32", v47, 4)
	v48 = (a0 + 16)
	v49 = mread("ptr", v48)
	v50 = (v49 - 16)
	luaV_settable(a0, v44, v0, v50)
	v51 = mread("ptr", v48)
	v52 = (v51 - 16)
	mwrite("ptr", v48, v52)
	llvm_lifetime_end_p0(v0)
	return
end
_functab[50] = lua_setfield
mwrite("u32", _mfunctab + 196, 50)

-- void (ptr, i32)
function lua_rawset(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50lo: number, v50hi: number, v51: ptr, v52: number, v53: ptr, v54: ptr, v55: ptr, v56: number, v57: boolean, v58: ptr, v59: ptr, v60: ptr, v61: number, v62: number, v63: boolean, v64: ptr, v65: ptr, v66: number, v67: number, v68: boolean, v69: ptr, v70: ptr, v71: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (a0 + 16)
	v45 = mread("ptr", v44)
	v46 = (v45 - 16)
	v47 = mread("ptr", v43)
	v48 = (v45 - 32)
	v49 = luaH_set(a0, v47, v48)
	v50lo, v50hi = mread("u32", v46), mread("u32", (v46 + 4))
	mwrite("u32", v49, v50lo)
	mwrite("u32", (v49 + 4), v50hi)
	v51 = (v45 - 8)
	v52 = mread("u32", v51)
	v53 = (v49 + 8)
	mwrite("u32", v53, v52)
	v54 = mread("ptr", v44)
	v55 = (v54 - 8)
	v56 = mread("u32", v55)
	v57 = (bit32.arshift(bit32.lshift(v56, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(3, 32 - 32), 32 - 32))
	if v57 then
		v58 = (v54 - 16)
		v59 = mread("ptr", v58)
		v60 = (v59 + 9)
		v61 = mread("u8", v60)
		v62 = bit32.band(v61, 3)
		v63 = (v62 == 0)
		if v63 then
			v70 = v54
		else
			v64 = mread("ptr", v43)
			v65 = (v64 + 9)
			v66 = mread("u8", v65)
			v67 = bit32.band(v66, 4)
			v68 = (v67 == 0)
			if v68 then
				v70 = v54
			else
				luaC_barrierback(a0, v64)
				v69 = mread("ptr", v44)
				v70 = v69
			end
		end
	else
		v70 = v54
	end
	v71 = (v70 - 32)
	mwrite("ptr", v44, v71)
	return
end
_functab[51] = lua_rawset
mwrite("u32", _mfunctab + 200, 51)

-- void (ptr, i32, i32)
function lua_rawseti(a0: ptr, a1: number, a2: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48: ptr, v49lo: number, v49hi: number, v50: ptr, v51: number, v52: ptr, v53: ptr, v54: ptr, v55: number, v56: boolean, v57: ptr, v58: ptr, v59: ptr, v60: number, v61: number, v62: boolean, v63: ptr, v64: ptr, v65: number, v66: number, v67: boolean, v68: ptr, v69: ptr, v70: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (a0 + 16)
	v45 = mread("ptr", v44)
	v46 = (v45 - 16)
	v47 = mread("ptr", v43)
	v48 = luaH_setnum(a0, v47, a2)
	v49lo, v49hi = mread("u32", v46), mread("u32", (v46 + 4))
	mwrite("u32", v48, v49lo)
	mwrite("u32", (v48 + 4), v49hi)
	v50 = (v45 - 8)
	v51 = mread("u32", v50)
	v52 = (v48 + 8)
	mwrite("u32", v52, v51)
	v53 = mread("ptr", v44)
	v54 = (v53 - 8)
	v55 = mread("u32", v54)
	v56 = (bit32.arshift(bit32.lshift(v55, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(3, 32 - 32), 32 - 32))
	if v56 then
		v57 = (v53 - 16)
		v58 = mread("ptr", v57)
		v59 = (v58 + 9)
		v60 = mread("u8", v59)
		v61 = bit32.band(v60, 3)
		v62 = (v61 == 0)
		if v62 then
			v69 = v53
		else
			v63 = mread("ptr", v43)
			v64 = (v63 + 9)
			v65 = mread("u8", v64)
			v66 = bit32.band(v65, 4)
			v67 = (v66 == 0)
			if v67 then
				v69 = v53
			else
				luaC_barrierback(a0, v63)
				v68 = mread("ptr", v44)
				v69 = v68
			end
		end
	else
		v69 = v53
	end
	v70 = (v69 - 16)
	mwrite("ptr", v44, v70)
	return
end
_functab[52] = lua_rawseti
mwrite("u32", _mfunctab + 204, 52)

-- i32 (ptr, i32)
function lua_setmetatable(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: number, v48: boolean, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: number, v54: ptr, v55: ptr, v56: boolean, v57: ptr, v58: number, v59: number, v60: boolean, v61: ptr, v62: ptr, v63: number, v64: number, v65: boolean, v66: ptr, v67: ptr, v68: boolean, v69: ptr, v70: number, v71: number, v72: boolean, v73: ptr, v74: ptr, v75: number, v76: number, v77: boolean, v78: ptr, v79: ptr, v80: ptr, v81lo: number, v81hi: number, v82: ptr, v83: ptr, v84: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = (a0 + 16)
	v45 = mread("ptr", v44)
	v46 = (v45 - 8)
	v47 = mread("u32", v46)
	v48 = (v47 == 0)
	if v48 then
		v51 = 0
	else
		v49 = (v45 - 16)
		v50 = mread("ptr", v49)
		v51 = v50
	end
	v52 = (v43 + 8)
	v53 = mread("u32", v52)
	if v53 == 5 then
		v54 = mread("ptr", v43)
		v55 = (v54 + 16)
		mwrite("ptr", v55, v51)
		v56 = (v51 == 0)
		if v56 then
		else
			v57 = (v51 + 9)
			v58 = mread("u8", v57)
			v59 = bit32.band(v58, 3)
			v60 = (v59 == 0)
			if v60 then
			else
				v61 = mread("ptr", v43)
				v62 = (v61 + 9)
				v63 = mread("u8", v62)
				v64 = bit32.band(v63, 4)
				v65 = (v64 == 0)
				if v65 then
				else
					luaC_barrierback(a0, v61)
				end
			end
		end
	elseif v53 == 7 then
		v66 = mread("ptr", v43)
		v67 = (v66 + 16)
		mwrite("ptr", v67, v51)
		v68 = (v51 == 0)
		if v68 then
		else
			v69 = (v51 + 9)
			v70 = mread("u8", v69)
			v71 = bit32.band(v70, 3)
			v72 = (v71 == 0)
			if v72 then
			else
				v73 = mread("ptr", v43)
				v74 = (v73 + 9)
				v75 = mread("u8", v74)
				v76 = bit32.band(v75, 4)
				v77 = (v76 == 0)
				if v77 then
				else
					luaC_barrierf(a0, v73, v51)
				end
			end
		end
	else
		v78 = (a0 + 32)
		v79 = mread("ptr", v78)
		v80 = (v79 + 224)
		v81lo, v81hi = bit32.arshift(bit32.lshift(v53, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v53, 32 - 32), 32 - 32), 31)
		v82 = (v80 + bit32.arshift(bit32.lshift(v81lo, 32 - 32), 32 - 32) * 8)
		mwrite("ptr", v82, v51)
	end
	v83 = mread("ptr", v44)
	v84 = (v83 - 16)
	mwrite("ptr", v44, v84)
	return 1
end
_functab[53] = lua_setmetatable
mwrite("u32", _mfunctab + 208, 53)

-- i32 (ptr, i32)
function lua_setfenv(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: ptr, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69: ptr, v70: number, v71: number, v72: boolean, v73: ptr, v74: ptr, v75: number, v76: number, v77: boolean, v78: number, v79: ptr, v80: ptr, v81: ptr
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v0 then
				__PC = 8
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v10 then
				__PC = 7
			else
				__PC = 2
			end
		elseif __PC == 2 then
			if a1 == 4294957296 then
				__PC = 5
			elseif a1 == 4294957295 then
				__PC = 4
			elseif a1 == 4294957294 then
				__PC = 3
			else
				__PC = 6
			end
		elseif __PC == 3 then
			v27 = (a0 + 120)
			v43 = v27
			__PC = 9
		elseif __PC == 4 then
			v18 = (a0 + 40)
			v19 = mread("ptr", v18)
			v20 = (v19 + 8)
			v21 = mread("ptr", v20)
			v22 = mread("ptr", v21)
			v23 = (a0 + 136)
			v24 = (v22 + 24)
			v25 = mread("ptr", v24)
			mwrite("ptr", v23, v25)
			v26 = (a0 + 144)
			mwrite("u32", v26, 5)
			v43 = v23
			__PC = 9
		elseif __PC == 5 then
			v15 = (a0 + 32)
			v16 = mread("ptr", v15)
			v17 = (v16 + 160)
			v43 = v17
			__PC = 9
		elseif __PC == 6 then
			v28 = (a0 + 40)
			v29 = mread("ptr", v28)
			v30 = (v29 + 8)
			v31 = mread("ptr", v30)
			v32 = mread("ptr", v31)
			v33 = bit32.band((4294957294 - a1), 4294967295)
			v34 = (v32 + 11)
			v35 = mread("u8", v34)
			v36 = v35
			v37 = (v33 > v36)
			v38 = (v32 + 40)
			v39 = bit32.band((4294957293 - a1), 4294967295)
			v40lo, v40hi = v39, 0
			v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
			v42 = (if v37 then luaO_nilobject_ else v41)
			v43 = v42
			__PC = 9
		elseif __PC == 7 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
			__PC = 9
		elseif __PC == 8 then
			v1 = (a0 + 24)
			v2 = mread("ptr", v1)
			v3lo, v3hi = a1, 0
			v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
			v5 = (v4 - 16)
			v6 = (a0 + 16)
			v7 = mread("ptr", v6)
			v8 = (v5 < v7)
			v9 = (if v8 then v5 else luaO_nilobject_)
			v43 = v9
			__PC = 9
		elseif __PC == 9 then
			v44 = (v43 + 8)
			v45 = mread("u32", v44)
			if v45 == 6 then
				__PC = 12
			elseif v45 == 7 then
				__PC = 11
			elseif v45 == 8 then
				__PC = 10
			else
				v78 = 0
				__PC = 16
			end
		elseif __PC == 10 then
			v58 = mread("ptr", v43)
			v59 = (v58 + 120)
			v60 = (a0 + 16)
			v61 = mread("ptr", v60)
			v62 = (v61 - 16)
			v63 = mread("ptr", v62)
			mwrite("ptr", v59, v63)
			v64 = (v58 + 128)
			mwrite("u32", v64, 5)
			__PC = 13
		elseif __PC == 11 then
			v52 = (a0 + 16)
			v53 = mread("ptr", v52)
			v54 = (v53 - 16)
			v55 = mread("ptr", v54)
			v56 = mread("ptr", v43)
			v57 = (v56 + 24)
			mwrite("ptr", v57, v55)
			__PC = 13
		elseif __PC == 12 then
			v46 = (a0 + 16)
			v47 = mread("ptr", v46)
			v48 = (v47 - 16)
			v49 = mread("ptr", v48)
			v50 = mread("ptr", v43)
			v51 = (v50 + 24)
			mwrite("ptr", v51, v49)
			__PC = 13
		elseif __PC == 13 then
			v65 = (a0 + 16)
			v66 = mread("ptr", v65)
			v67 = (v66 - 16)
			v68 = mread("ptr", v67)
			v69 = (v68 + 9)
			v70 = mread("u8", v69)
			v71 = bit32.band(v70, 3)
			v72 = (v71 == 0)
			if v72 then
				v78 = 1
				__PC = 16
			else
				__PC = 14
			end
		elseif __PC == 14 then
			v73 = mread("ptr", v43)
			v74 = (v73 + 9)
			v75 = mread("u8", v74)
			v76 = bit32.band(v75, 4)
			v77 = (v76 == 0)
			if v77 then
				v78 = 1
				__PC = 16
			else
				__PC = 15
			end
		elseif __PC == 15 then
			luaC_barrierf(a0, v73, v68)
			v78 = 1
			__PC = 16
		elseif __PC == 16 then
			v79 = (a0 + 16)
			v80 = mread("ptr", v79)
			v81 = (v80 - 16)
			mwrite("ptr", v79, v81)
			return v78
		end
	end
end
_functab[54] = lua_setfenv
mwrite("u32", _mfunctab + 212, 54)

-- void (ptr, i32, i32)
function lua_call(a0: ptr, a1: number, a2: number): unknown
	local v0: ptr, v1: ptr, v2: number, v3lo: number, v3hi: number, v4: ptr, v5: boolean, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: boolean
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	v2 = bit32.bxor(a1, 4294967295)
	v3lo, v3hi = bit32.arshift(bit32.lshift(v2, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v2, 32 - 32), 32 - 32), 31)
	v4 = (v1 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
	luaD_call(a0, v4, a2)
	v5 = (a2 == 4294967295)
	if v5 then
		v6 = mread("ptr", v0)
		v7 = (a0 + 40)
		v8 = mread("ptr", v7)
		v9 = (v8 + 16)
		v10 = mread("ptr", v9)
		v11 = (v6 < v10)
		if v11 then
		else
			mwrite("ptr", v9, v6)
		end
	end
	return
end
_functab[55] = lua_call
mwrite("u32", _mfunctab + 216, 55)

-- i32 (ptr, i32, i32, i32)
function lua_pcall(a0: ptr, a1: number, a2: number, a3: number): number
	local v0: ptr, v1: boolean, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: boolean, v6: ptr, v7: ptr, v8lo: number, v8hi: number, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: boolean, v14: ptr, v15: boolean, v16: ptr, v17: ptr, v18lo: number, v18hi: number, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: number, v39: ptr, v40: number, v41: number, v42: boolean, v43: ptr, v44: number, v45lo: number, v45hi: number, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51lo: number, v51hi: number, v52lo: number, v52hi: number, v53lo: number, v53hi: number, v54lo: number, v54hi: number, v55lo: number, v55hi: number, v56: ptr, v57: ptr, v58: number, v59lo: number, v59hi: number, v60: ptr, v61: ptr, v62lo: number, v62hi: number, v63lo: number, v63hi: number, v64: number, v65: boolean, v66: ptr, v67: ptr, v68: ptr, v69: ptr, v70: ptr, v71: boolean
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	llvm_lifetime_start_p0(v0)
	v1 = (a3 == 0)
	if v1 then
		v2 = (a0 + 64)
		v3 = mread("ptr", v2)
		v4lo, v4hi = v3, 0
		v54lo, v54hi, v55lo, v55hi = v4lo, v4hi, 0, 0
	else
		v5 = (bit32.arshift(bit32.lshift(a3, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
		if v5 then
			v6 = (a0 + 24)
			v7 = mread("ptr", v6)
			v8lo, v8hi = a3, 0
			v9 = (v7 + bit32.arshift(bit32.lshift(v8lo, 32 - 32), 32 - 32) * 16)
			v10 = (v9 - 16)
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13 = (v10 < v12)
			v14 = (if v13 then v10 else luaO_nilobject_)
			v48 = v14
		else
			v15 = (a3 > 4294957296)
			if v15 then
				v16 = (a0 + 16)
				v17 = mread("ptr", v16)
				v18lo, v18hi = bit32.arshift(bit32.lshift(a3, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a3, 32 - 32), 32 - 32), 31)
				v19 = (v17 + bit32.arshift(bit32.lshift(v18lo, 32 - 32), 32 - 32) * 16)
				v48 = v19
			else
				if a3 == 4294957296 then
					v20 = (a0 + 32)
					v21 = mread("ptr", v20)
					v22 = (v21 + 160)
					v48 = v22
				elseif a3 == 4294957295 then
					v23 = (a0 + 40)
					v24 = mread("ptr", v23)
					v25 = (v24 + 8)
					v26 = mread("ptr", v25)
					v27 = mread("ptr", v26)
					v28 = (a0 + 136)
					v29 = (v27 + 24)
					v30 = mread("ptr", v29)
					mwrite("ptr", v28, v30)
					v31 = (a0 + 144)
					mwrite("u32", v31, 5)
					v48 = v28
				elseif a3 == 4294957294 then
					v32 = (a0 + 120)
					v48 = v32
				else
					v33 = (a0 + 40)
					v34 = mread("ptr", v33)
					v35 = (v34 + 8)
					v36 = mread("ptr", v35)
					v37 = mread("ptr", v36)
					v38 = bit32.band((4294957294 - a3), 4294967295)
					v39 = (v37 + 11)
					v40 = mread("u8", v39)
					v41 = v40
					v42 = (v38 > v41)
					v43 = (v37 + 40)
					v44 = bit32.band((4294957293 - a3), 4294967295)
					v45lo, v45hi = v44, 0
					v46 = (v43 + bit32.arshift(bit32.lshift(v45lo, 32 - 32), 32 - 32) * 16)
					v47 = (if v42 then luaO_nilobject_ else v46)
					v48 = v47
				end
			end
		end
		v49 = (a0 + 64)
		v50 = mread("ptr", v49)
		v51lo, v51hi = v48, 0
		v52lo, v52hi = v50, 0
		v53lo, v53hi = bit32.band(v51lo - v52lo, 0xFFFFFFFF), bit32.band(v51hi - v52hi - (v51lo < v52lo and 1 or 0), 0xFFFFFFFF)
		v54lo, v54hi, v55lo, v55hi = v52lo, v52hi, v53lo, v53hi
	end
	v56 = (a0 + 16)
	v57 = mread("ptr", v56)
	v58 = bit32.bxor(a1, 4294967295)
	v59lo, v59hi = bit32.arshift(bit32.lshift(v58, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v58, 32 - 32), 32 - 32), 31)
	v60 = (v57 + bit32.arshift(bit32.lshift(v59lo, 32 - 32), 32 - 32) * 16)
	mwrite("ptr", v0, v60)
	v61 = (v0 + 8)
	mwrite("u32", v61, a2)
	v62lo, v62hi = v60, 0
	v63lo, v63hi = bit32.band(v62lo - v54lo, 0xFFFFFFFF), bit32.band(v62hi - v54hi - (v62lo < v54lo and 1 or 0), 0xFFFFFFFF)
	v64 = luaD_pcall(a0, 57, v0, v63lo, v63hi, v55lo, v55hi)
	v65 = (a2 == 4294967295)
	if v65 then
		v66 = mread("ptr", v56)
		v67 = (a0 + 40)
		v68 = mread("ptr", v67)
		v69 = (v68 + 16)
		v70 = mread("ptr", v69)
		v71 = (v66 < v70)
		if v71 then
		else
			mwrite("ptr", v69, v66)
		end
	end
	llvm_lifetime_end_p0(v0)
	return v64
end
_functab[56] = lua_pcall
mwrite("u32", _mfunctab + 220, 56)

-- void (ptr, ptr)
function f_call(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: number
	v0 = mread("ptr", a1)
	v1 = (a1 + 8)
	v2 = mread("u32", v1)
	luaD_call(a0, v0, v2)
	return
end
_functab[57] = f_call
mwrite("u32", _mfunctab + 224, 57)

-- i32 (ptr, ptr, ptr)
function lua_cpcall(a0: ptr, a1: ptr, a2: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	llvm_lifetime_start_p0(v0)
	mwrite("ptr", v0, a1)
	v1 = (v0 + 8)
	mwrite("ptr", v1, a2)
	v2 = (a0 + 16)
	v3 = mread("ptr", v2)
	v4 = (a0 + 64)
	v5 = mread("ptr", v4)
	v6lo, v6hi = v3, 0
	v7lo, v7hi = v5, 0
	v8lo, v8hi = bit32.band(v6lo - v7lo, 0xFFFFFFFF), bit32.band(v6hi - v7hi - (v6lo < v7lo and 1 or 0), 0xFFFFFFFF)
	v9 = luaD_pcall(a0, 59, v0, v8lo, v8hi, 0, 0)
	llvm_lifetime_end_p0(v0)
	return v9
end
_functab[58] = lua_cpcall
mwrite("u32", _mfunctab + 228, 58)

-- void (ptr, ptr)
function f_Ccall(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: boolean, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr
	v0 = (a0 + 40)
	v1 = mread("ptr", v0)
	v2 = (a0 + 80)
	v3 = mread("ptr", v2)
	v4 = (v1 == v3)
	if v4 then
		v5 = (a0 + 120)
		v10 = v5
	else
		v6 = (v1 + 8)
		v7 = mread("ptr", v6)
		v8 = mread("ptr", v7)
		v9 = (v8 + 24)
		v10 = v9
	end
	v11 = mread("ptr", v10)
	v12 = luaF_newCclosure(a0, 0, v11)
	v13 = mread("ptr", a1)
	v14 = (v12 + 32)
	mwrite("ptr", v14, v13)
	v15 = (a0 + 16)
	v16 = mread("ptr", v15)
	mwrite("ptr", v16, v12)
	v17 = (v16 + 8)
	mwrite("u32", v17, 6)
	v18 = mread("ptr", v15)
	v19 = (v18 + 16)
	mwrite("ptr", v15, v19)
	v20 = (a1 + 8)
	v21 = mread("ptr", v20)
	mwrite("ptr", v19, v21)
	v22 = (v18 + 24)
	mwrite("u32", v22, 2)
	v23 = mread("ptr", v15)
	v24 = (v23 + 16)
	mwrite("ptr", v15, v24)
	v25 = (v23 - 16)
	luaD_call(a0, v25, 0)
	return
end
_functab[59] = f_Ccall
mwrite("u32", _mfunctab + 232, 59)

-- i32 (ptr, ptr, ptr, ptr)
function lua_load(a0: ptr, a1: ptr, a2: ptr, a3: ptr): number
	local v0: ptr, v1: boolean, v2: ptr, v3: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 40
	llvm_lifetime_start_p0(v0)
	v1 = (a3 == 0)
	v2 = (if v1 then _str_2 else a3)
	luaZ_init(a0, v0, a1, a2)
	v3 = luaD_protectedparser(a0, v0, v2)
	llvm_lifetime_end_p0(v0)
	return v3
end
_functab[60] = lua_load
mwrite("u32", _mfunctab + 236, 60)

-- i32 (ptr, ptr, ptr)
function lua_dump(a0: ptr, a1: ptr, a2: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: boolean, v5: ptr, v6: ptr, v7: ptr, v8: number, v9: boolean, v10: ptr, v11: ptr, v12: number, v13: number
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	v2 = (v1 - 8)
	v3 = mread("u32", v2)
	v4 = (v3 == 6)
	if v4 then
		v5 = (v1 - 16)
		v6 = mread("ptr", v5)
		v7 = (v6 + 10)
		v8 = mread("u8", v7)
		v9 = (v8 == 0)
		if v9 then
			v10 = (v6 + 32)
			v11 = mread("ptr", v10)
			v12 = luaU_dump(a0, v11, a1, a2, 0)
			v13 = v12
		else
			v13 = 1
		end
	else
		v13 = 1
	end
	return v13
end
_functab[61] = lua_dump
mwrite("u32", _mfunctab + 240, 61)

-- i32 (ptr)
function lua_status(a0: ptr): number
	local v0: ptr, v1: number, v2: number
	v0 = (a0 + 10)
	v1 = mread("u8", v0)
	v2 = v1
	return v2
end
_functab[62] = lua_status
mwrite("u32", _mfunctab + 244, 62)

-- i32 (ptr, i32, i32)
function lua_gc(a0: ptr, a1: number, a2: number): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6: ptr, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: number, v10: ptr, v11lo: number, v11hi: number, v12: number, v13: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16: ptr, v17lo: number, v17hi: number, v18lo: number, v18hi: number, v19: ptr, v20: ptr, v21lo: number, v21hi: number, v22lo: number, v22hi: number, v23: boolean, v24: number, v25: boolean, v26: ptr, v27: number, v28: ptr, v29: number, v30: number
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	if a1 == 0 then
		v2 = (v1 + 112)
		mwrite("u32", v2, 4294967293)
		mwrite("u32", (v2 + 4), 4294967295)
		v30 = 0
	elseif a1 == 1 then
		v3 = (v1 + 120)
		v4lo, v4hi = mread("u32", v3), mread("u32", (v3 + 4))
		v5 = (v1 + 112)
		mwrite("u32", v5, v4lo)
		mwrite("u32", (v5 + 4), v4hi)
		v30 = 0
	elseif a1 == 2 then
		luaC_fullgc(a0)
		v30 = 0
	elseif a1 == 3 then
		v6 = (v1 + 120)
		v7lo, v7hi = mread("u32", v6), mread("u32", (v6 + 4))
		v8lo, v8hi = _i64_lshr(v7lo, v7hi, 10)
		v9 = bit32.band(v8lo, 4294967295)
		v30 = v9
	elseif a1 == 4 then
		v10 = (v1 + 120)
		v11lo, v11hi = mread("u32", v10), mread("u32", (v10 + 4))
		v12 = bit32.band(v11lo, 4294967295)
		v13 = bit32.band(v12, 1023)
		v30 = v13
	elseif a1 == 5 then
		v14lo, v14hi = bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), 31)
		v15lo, v15hi = _i64_shl(v14lo, v14hi, 10)
		v16 = (v1 + 120)
		v17lo, v17hi = mread("u32", v16), mread("u32", (v16 + 4))
		v18lo, v18hi = llvm_usub_sat_i64(v17lo, v17hi, v15lo, v15hi)
		v19 = (v1 + 112)
		mwrite("u32", v19, v18lo)
		mwrite("u32", (v19 + 4), v18hi)
		v20 = (v1 + 33)
		while true do
			v21lo, v21hi = mread("u32", v19), mread("u32", (v19 + 4))
			v22lo, v22hi = mread("u32", v16), mread("u32", (v16 + 4))
			v23 = (v21hi > v22hi or (v21hi == v22hi and v21lo > v22lo))
			if v23 then
				v30 = 0
				break
			end
			luaC_step(a0)
			v24 = mread("u8", v20)
			v25 = (v24 == 0)
			if v25 then
				v30 = 1
				break
			else
			end
		end
	elseif a1 == 6 then
		v26 = (v1 + 144)
		v27 = mread("u32", v26)
		mwrite("u32", v26, a2)
		v30 = v27
	elseif a1 == 7 then
		v28 = (v1 + 148)
		v29 = mread("u32", v28)
		mwrite("u32", v28, a2)
		v30 = v29
	else
		v30 = 4294967295
	end
	return v30
end
_functab[63] = lua_gc
mwrite("u32", _mfunctab + 248, 63)

-- i32 (ptr)
function lua_error(a0: ptr): number
	luaG_errormsg(a0)
	return 0
end
_functab[64] = lua_error
mwrite("u32", _mfunctab + 252, 64)

-- i32 (ptr, i32)
function lua_next(a0: ptr, a1: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48: number, v49: boolean, v50: ptr, v51lo: number, v51hi: number, v52: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 24)
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, 0
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
		v5 = (v4 - 16)
		v6 = (a0 + 16)
		v7 = mread("ptr", v6)
		v8 = (v5 < v7)
		v9 = (if v8 then v5 else luaO_nilobject_)
		v43 = v9
	else
		v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
		if v10 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
		else
			if a1 == 4294957296 then
				v15 = (a0 + 32)
				v16 = mread("ptr", v15)
				v17 = (v16 + 160)
				v43 = v17
			elseif a1 == 4294957295 then
				v18 = (a0 + 40)
				v19 = mread("ptr", v18)
				v20 = (v19 + 8)
				v21 = mread("ptr", v20)
				v22 = mread("ptr", v21)
				v23 = (a0 + 136)
				v24 = (v22 + 24)
				v25 = mread("ptr", v24)
				mwrite("ptr", v23, v25)
				v26 = (a0 + 144)
				mwrite("u32", v26, 5)
				v43 = v23
			elseif a1 == 4294957294 then
				v27 = (a0 + 120)
				v43 = v27
			else
				v28 = (a0 + 40)
				v29 = mread("ptr", v28)
				v30 = (v29 + 8)
				v31 = mread("ptr", v30)
				v32 = mread("ptr", v31)
				v33 = bit32.band((4294957294 - a1), 4294967295)
				v34 = (v32 + 11)
				v35 = mread("u8", v34)
				v36 = v35
				v37 = (v33 > v36)
				v38 = (v32 + 40)
				v39 = bit32.band((4294957293 - a1), 4294967295)
				v40lo, v40hi = v39, 0
				v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
				v42 = (if v37 then luaO_nilobject_ else v41)
				v43 = v42
			end
		end
	end
	v44 = mread("ptr", v43)
	v45 = (a0 + 16)
	v46 = mread("ptr", v45)
	v47 = (v46 - 16)
	v48 = luaH_next(a0, v44, v47)
	v49 = (v48 == 0)
	v50 = mread("ptr", v45)
	v51lo, v51hi = (if v49 then 4294967280 else 16), (if v49 then 4294967295 else 0)
	v52 = (v50 + bit32.arshift(bit32.lshift(v51lo, 32 - 32), 32 - 32))
	mwrite("ptr", v45, v52)
	return v48
end
_functab[65] = lua_next
mwrite("u32", _mfunctab + 256, 65)

-- void (ptr, i32)
function lua_concat(a0: ptr, a1: number): unknown
	local v0: boolean, v1: ptr, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5: ptr, v6lo: number, v6hi: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16: number, v17: number, v18: number, v19: ptr, v20lo: number, v20hi: number, v21lo: number, v21hi: number, v22: ptr, v23: boolean, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(1, 32 - 32), 32 - 32))
	if v0 then
		v1 = (a0 + 32)
		v2 = mread("ptr", v1)
		v3 = (v2 + 120)
		v4lo, v4hi = mread("u32", v3), mread("u32", (v3 + 4))
		v5 = (v2 + 112)
		v6lo, v6hi = mread("u32", v5), mread("u32", (v5 + 4))
		v7 = (v4hi < v6hi or (v4hi == v6hi and v4lo < v6lo))
		if v7 then
		else
			luaC_step(a0)
		end
		v8 = (a0 + 16)
		v9 = mread("ptr", v8)
		v10 = (a0 + 24)
		v11 = mread("ptr", v10)
		v12lo, v12hi = v9, 0
		v13lo, v13hi = v11, 0
		v14lo, v14hi = bit32.band(v12lo - v13lo, 0xFFFFFFFF), bit32.band(v12hi - v13hi - (v12lo < v13lo and 1 or 0), 0xFFFFFFFF)
		v15lo, v15hi = _i64_lshr(v14lo, v14hi, 4)
		v16 = bit32.band(v15lo, 4294967295)
		v17 = bit32.band((v16 + 4294967295), 4294967295)
		luaV_concat(a0, a1, v17)
		v18 = bit32.band((a1 + 4294967295), 4294967295)
		v19 = mread("ptr", v8)
		v20lo, v20hi = v18, 0
		v21lo, v21hi = bit32.band(0 - v20lo, 0xFFFFFFFF), bit32.band(0 - v20hi - (0 < v20lo and 1 or 0), 0xFFFFFFFF)
		v22 = (v19 + bit32.arshift(bit32.lshift(v21lo, 32 - 32), 32 - 32) * 16)
		mwrite("ptr", v8, v22)
	else
		v23 = (a1 == 0)
		if v23 then
			v24 = (a0 + 16)
			v25 = mread("ptr", v24)
			v26 = luaS_newlstr(a0, _str_3, 0, 0)
			mwrite("ptr", v25, v26)
			v27 = (v25 + 8)
			mwrite("u32", v27, 4)
			v28 = mread("ptr", v24)
			v29 = (v28 + 16)
			mwrite("ptr", v24, v29)
		end
	end
	return
end
_functab[66] = lua_concat
mwrite("u32", _mfunctab + 260, 66)

-- ptr (ptr, ptr)
function lua_getallocf(a0: ptr, a1: ptr): ptr
	local v0: boolean, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr
	v0 = (a1 == 0)
	if v0 then
	else
		v1 = (a0 + 32)
		v2 = mread("ptr", v1)
		v3 = (v2 + 24)
		v4 = mread("ptr", v3)
		mwrite("ptr", a1, v4)
	end
	v5 = (a0 + 32)
	v6 = mread("ptr", v5)
	v7 = (v6 + 16)
	v8 = mread("ptr", v7)
	return v8
end
_functab[67] = lua_getallocf
mwrite("u32", _mfunctab + 264, 67)

-- void (ptr, ptr, ptr)
function lua_setallocf(a0: ptr, a1: ptr, a2: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 24)
	mwrite("ptr", v2, a2)
	v3 = (v1 + 16)
	mwrite("ptr", v3, a1)
	return
end
_functab[68] = lua_setallocf
mwrite("u32", _mfunctab + 268, 68)

-- ptr (ptr, i64)
function lua_newuserdata(a0: ptr, loa1: number, hia1: number): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5lo: number, v5hi: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 120)
	v3lo, v3hi = mread("u32", v2), mread("u32", (v2 + 4))
	v4 = (v1 + 112)
	v5lo, v5hi = mread("u32", v4), mread("u32", (v4 + 4))
	v6 = (v3hi < v5hi or (v3hi == v5hi and v3lo < v5lo))
	if v6 then
	else
		luaC_step(a0)
	end
	v7 = (a0 + 40)
	v8 = mread("ptr", v7)
	v9 = (a0 + 80)
	v10 = mread("ptr", v9)
	v11 = (v8 == v10)
	if v11 then
		v12 = (a0 + 120)
		v17 = v12
	else
		v13 = (v8 + 8)
		v14 = mread("ptr", v13)
		v15 = mread("ptr", v14)
		v16 = (v15 + 24)
		v17 = v16
	end
	v18 = mread("ptr", v17)
	v19 = luaS_newudata(a0, a1, v18)
	v20 = (a0 + 16)
	v21 = mread("ptr", v20)
	mwrite("ptr", v21, v19)
	v22 = (v21 + 8)
	mwrite("u32", v22, 7)
	v23 = mread("ptr", v20)
	v24 = (v23 + 16)
	mwrite("ptr", v20, v24)
	v25 = (v19 + 40)
	return v25
end
_functab[69] = lua_newuserdata
mwrite("u32", _mfunctab + 272, 69)

-- ptr (ptr, i32, i32)
function lua_getupvalue(a0: ptr, a1: number, a2: number): ptr
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: boolean, v47: ptr, v48: ptr, v49: number, v50: boolean, v51: boolean, v52: ptr, v53: number, v54: number, v55: boolean, v56lo: number, v56hi: number, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: boolean, v62: ptr, v63: number, v64: boolean, v65: ptr, v66: number, v67lo: number, v67hi: number, v68: ptr, v69: ptr, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: ptr, v76: ptr, v77: ptr, v78: ptr, v79: ptr, v80: ptr, v81lo: number, v81hi: number, v82: ptr, v83: number, v84: ptr, v85: ptr, v86: ptr, v87: ptr
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v0 then
				__PC = 8
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v10 then
				__PC = 7
			else
				__PC = 2
			end
		elseif __PC == 2 then
			if a1 == 4294957296 then
				__PC = 5
			elseif a1 == 4294957295 then
				__PC = 4
			elseif a1 == 4294957294 then
				__PC = 3
			else
				__PC = 6
			end
		elseif __PC == 3 then
			v27 = (a0 + 120)
			v43 = v27
			__PC = 9
		elseif __PC == 4 then
			v18 = (a0 + 40)
			v19 = mread("ptr", v18)
			v20 = (v19 + 8)
			v21 = mread("ptr", v20)
			v22 = mread("ptr", v21)
			v23 = (a0 + 136)
			v24 = (v22 + 24)
			v25 = mread("ptr", v24)
			mwrite("ptr", v23, v25)
			v26 = (a0 + 144)
			mwrite("u32", v26, 5)
			v43 = v23
			__PC = 9
		elseif __PC == 5 then
			v15 = (a0 + 32)
			v16 = mread("ptr", v15)
			v17 = (v16 + 160)
			v43 = v17
			__PC = 9
		elseif __PC == 6 then
			v28 = (a0 + 40)
			v29 = mread("ptr", v28)
			v30 = (v29 + 8)
			v31 = mread("ptr", v30)
			v32 = mread("ptr", v31)
			v33 = bit32.band((4294957294 - a1), 4294967295)
			v34 = (v32 + 11)
			v35 = mread("u8", v34)
			v36 = v35
			v37 = (v33 > v36)
			v38 = (v32 + 40)
			v39 = bit32.band((4294957293 - a1), 4294967295)
			v40lo, v40hi = v39, 0
			v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
			v42 = (if v37 then luaO_nilobject_ else v41)
			v43 = v42
			__PC = 9
		elseif __PC == 7 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
			__PC = 9
		elseif __PC == 8 then
			v1 = (a0 + 24)
			v2 = mread("ptr", v1)
			v3lo, v3hi = a1, 0
			v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
			v5 = (v4 - 16)
			v6 = (a0 + 16)
			v7 = mread("ptr", v6)
			v8 = (v5 < v7)
			v9 = (if v8 then v5 else luaO_nilobject_)
			v43 = v9
			__PC = 9
		elseif __PC == 9 then
			v44 = (v43 + 8)
			v45 = mread("u32", v44)
			v46 = (v45 == 6)
			if v46 then
				__PC = 10
			else
				v87 = 0
				__PC = 18
			end
		elseif __PC == 10 then
			v47 = mread("ptr", v43)
			v48 = (v47 + 10)
			v49 = mread("u8", v48)
			v50 = (v49 == 0)
			if v50 then
				__PC = 14
			else
				__PC = 11
			end
		elseif __PC == 11 then
			v51 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v51 then
				__PC = 12
			else
				v87 = 0
				__PC = 18
			end
		elseif __PC == 12 then
			v52 = (v47 + 11)
			v53 = mread("u8", v52)
			v54 = v53
			v55 = (a2 > v54)
			if v55 then
				v87 = 0
				__PC = 18
			else
				__PC = 13
			end
		elseif __PC == 13 then
			v56lo, v56hi = a2, 0
			v57 = (v47 + bit32.arshift(bit32.lshift(v56lo, 32 - 32), 32 - 32) * 16)
			v58 = (v57 + 24)
			v77, v78 = v58, _str_3
			__PC = 17
		elseif __PC == 14 then
			v59 = (v47 + 32)
			v60 = mread("ptr", v59)
			v61 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v61 then
				__PC = 15
			else
				v87 = 0
				__PC = 18
			end
		elseif __PC == 15 then
			v62 = (v60 + 72)
			v63 = mread("u32", v62)
			v64 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(v63, 32 - 32), 32 - 32))
			if v64 then
				v87 = 0
				__PC = 18
			else
				__PC = 16
			end
		elseif __PC == 16 then
			v65 = (v47 + 40)
			v66 = bit32.band((a2 + 4294967295), 4294967295)
			v67lo, v67hi = v66, 0
			v68 = (v65 + bit32.arshift(bit32.lshift(v67lo, 32 - 32), 32 - 32) * 8)
			v69 = mread("ptr", v68)
			v70 = (v69 + 16)
			v71 = mread("ptr", v70)
			v72 = (v60 + 56)
			v73 = mread("ptr", v72)
			v74 = (v73 + bit32.arshift(bit32.lshift(v67lo, 32 - 32), 32 - 32) * 8)
			v75 = mread("ptr", v74)
			v76 = (v75 + 24)
			v77, v78 = v71, v76
			__PC = 17
		elseif __PC == 17 then
			v79 = (a0 + 16)
			v80 = mread("ptr", v79)
			v81lo, v81hi = mread("u32", v77), mread("u32", (v77 + 4))
			mwrite("u32", v80, v81lo)
			mwrite("u32", (v80 + 4), v81hi)
			v82 = (v77 + 8)
			v83 = mread("u32", v82)
			v84 = (v80 + 8)
			mwrite("u32", v84, v83)
			v85 = mread("ptr", v79)
			v86 = (v85 + 16)
			mwrite("ptr", v79, v86)
			v87 = v78
			__PC = 18
		elseif __PC == 18 then
			return v87
		end
	end
end
_functab[70] = lua_getupvalue
mwrite("u32", _mfunctab + 276, 70)

-- ptr (ptr, i32, i32)
function lua_setupvalue(a0: ptr, a1: number, a2: number): ptr
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40lo: number, v40hi: number, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: boolean, v47: ptr, v48: ptr, v49: number, v50: boolean, v51: boolean, v52: ptr, v53: number, v54: number, v55: boolean, v56lo: number, v56hi: number, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: boolean, v62: ptr, v63: number, v64: boolean, v65: ptr, v66: number, v67lo: number, v67hi: number, v68: ptr, v69: ptr, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: ptr, v76: ptr, v77: ptr, v78: ptr, v79: ptr, v80: ptr, v81: ptr, v82lo: number, v82hi: number, v83: ptr, v84: number, v85: ptr, v86: ptr, v87: ptr, v88: number, v89: boolean, v90: ptr, v91: ptr, v92: number, v93: number, v94: boolean, v95: ptr, v96: ptr, v97: number, v98: number, v99: boolean
	local __v = {}
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v0 then
				__PC = 8
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v10 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294957296, 32 - 32), 32 - 32))
			if v10 then
				__PC = 7
			else
				__PC = 2
			end
		elseif __PC == 2 then
			if a1 == 4294957296 then
				__PC = 5
			elseif a1 == 4294957295 then
				__PC = 4
			elseif a1 == 4294957294 then
				__PC = 3
			else
				__PC = 6
			end
		elseif __PC == 3 then
			v27 = (a0 + 120)
			v43 = v27
			__PC = 9
		elseif __PC == 4 then
			v18 = (a0 + 40)
			v19 = mread("ptr", v18)
			v20 = (v19 + 8)
			v21 = mread("ptr", v20)
			v22 = mread("ptr", v21)
			v23 = (a0 + 136)
			v24 = (v22 + 24)
			v25 = mread("ptr", v24)
			mwrite("ptr", v23, v25)
			v26 = (a0 + 144)
			mwrite("u32", v26, 5)
			v43 = v23
			__PC = 9
		elseif __PC == 5 then
			v15 = (a0 + 32)
			v16 = mread("ptr", v15)
			v17 = (v16 + 160)
			v43 = v17
			__PC = 9
		elseif __PC == 6 then
			v28 = (a0 + 40)
			v29 = mread("ptr", v28)
			v30 = (v29 + 8)
			v31 = mread("ptr", v30)
			v32 = mread("ptr", v31)
			v33 = bit32.band((4294957294 - a1), 4294967295)
			v34 = (v32 + 11)
			v35 = mread("u8", v34)
			v36 = v35
			v37 = (v33 > v36)
			v38 = (v32 + 40)
			v39 = bit32.band((4294957293 - a1), 4294967295)
			v40lo, v40hi = v39, 0
			v41 = (v38 + bit32.arshift(bit32.lshift(v40lo, 32 - 32), 32 - 32) * 16)
			v42 = (if v37 then luaO_nilobject_ else v41)
			v43 = v42
			__PC = 9
		elseif __PC == 7 then
			v11 = (a0 + 16)
			v12 = mread("ptr", v11)
			v13lo, v13hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
			v14 = (v12 + bit32.arshift(bit32.lshift(v13lo, 32 - 32), 32 - 32) * 16)
			v43 = v14
			__PC = 9
		elseif __PC == 8 then
			v1 = (a0 + 24)
			v2 = mread("ptr", v1)
			v3lo, v3hi = a1, 0
			v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 16)
			v5 = (v4 - 16)
			v6 = (a0 + 16)
			v7 = mread("ptr", v6)
			v8 = (v5 < v7)
			v9 = (if v8 then v5 else luaO_nilobject_)
			v43 = v9
			__PC = 9
		elseif __PC == 9 then
			v44 = (v43 + 8)
			v45 = mread("u32", v44)
			v46 = (v45 == 6)
			if v46 then
				__PC = 10
			else
				__v[200] = 0
				__PC = 21
			end
		elseif __PC == 10 then
			v47 = mread("ptr", v43)
			v48 = (v47 + 10)
			v49 = mread("u8", v48)
			v50 = (v49 == 0)
			if v50 then
				__PC = 14
			else
				__PC = 11
			end
		elseif __PC == 11 then
			v51 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v51 then
				__PC = 12
			else
				__v[200] = 0
				__PC = 21
			end
		elseif __PC == 12 then
			v52 = (v47 + 11)
			v53 = mread("u8", v52)
			v54 = v53
			v55 = (a2 > v54)
			if v55 then
				__v[200] = 0
				__PC = 21
			else
				__PC = 13
			end
		elseif __PC == 13 then
			v56lo, v56hi = a2, 0
			v57 = (v47 + bit32.arshift(bit32.lshift(v56lo, 32 - 32), 32 - 32) * 16)
			v58 = (v57 + 24)
			v77, v78 = v58, _str_3
			__PC = 17
		elseif __PC == 14 then
			v59 = (v47 + 32)
			v60 = mread("ptr", v59)
			v61 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v61 then
				__PC = 15
			else
				__v[200] = 0
				__PC = 21
			end
		elseif __PC == 15 then
			v62 = (v60 + 72)
			v63 = mread("u32", v62)
			v64 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(v63, 32 - 32), 32 - 32))
			if v64 then
				__v[200] = 0
				__PC = 21
			else
				__PC = 16
			end
		elseif __PC == 16 then
			v65 = (v47 + 40)
			v66 = bit32.band((a2 + 4294967295), 4294967295)
			v67lo, v67hi = v66, 0
			v68 = (v65 + bit32.arshift(bit32.lshift(v67lo, 32 - 32), 32 - 32) * 8)
			v69 = mread("ptr", v68)
			v70 = (v69 + 16)
			v71 = mread("ptr", v70)
			v72 = (v60 + 56)
			v73 = mread("ptr", v72)
			v74 = (v73 + bit32.arshift(bit32.lshift(v67lo, 32 - 32), 32 - 32) * 8)
			v75 = mread("ptr", v74)
			v76 = (v75 + 24)
			v77, v78 = v71, v76
			__PC = 17
		elseif __PC == 17 then
			v79 = (a0 + 16)
			v80 = mread("ptr", v79)
			v81 = (v80 - 16)
			mwrite("ptr", v79, v81)
			v82lo, v82hi = mread("u32", v81), mread("u32", (v81 + 4))
			mwrite("u32", v77, v82lo)
			mwrite("u32", (v77 + 4), v82hi)
			v83 = (v80 - 8)
			v84 = mread("u32", v83)
			v85 = (v77 + 8)
			mwrite("u32", v85, v84)
			v86 = mread("ptr", v79)
			v87 = (v86 + 8)
			v88 = mread("u32", v87)
			v89 = (bit32.arshift(bit32.lshift(v88, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(3, 32 - 32), 32 - 32))
			if v89 then
				__PC = 18
			else
				__v[200] = v78
				__PC = 21
			end
		elseif __PC == 18 then
			v90 = mread("ptr", v86)
			v91 = (v90 + 9)
			v92 = mread("u8", v91)
			v93 = bit32.band(v92, 3)
			v94 = (v93 == 0)
			if v94 then
				__v[200] = v78
				__PC = 21
			else
				__PC = 19
			end
		elseif __PC == 19 then
			v95 = mread("ptr", v43)
			v96 = (v95 + 9)
			v97 = mread("u8", v96)
			v98 = bit32.band(v97, 4)
			v99 = (v98 == 0)
			if v99 then
				__v[200] = v78
				__PC = 21
			else
				__PC = 20
			end
		elseif __PC == 20 then
			luaC_barrierf(a0, v95, v90)
			__v[200] = v78
			__PC = 21
		elseif __PC == 21 then
			return __v[200]
		end
	end
end
_functab[71] = lua_setupvalue
mwrite("u32", _mfunctab + 280, 71)

mwrite("u8", lua_ident + 0, 36)
mwrite("u8", lua_ident + 1, 76)
mwrite("u8", lua_ident + 2, 117)
mwrite("u8", lua_ident + 3, 97)
mwrite("u8", lua_ident + 4, 58)
mwrite("u8", lua_ident + 5, 32)
mwrite("u8", lua_ident + 6, 76)
mwrite("u8", lua_ident + 7, 117)
mwrite("u8", lua_ident + 8, 97)
mwrite("u8", lua_ident + 9, 32)
mwrite("u8", lua_ident + 10, 53)
mwrite("u8", lua_ident + 11, 46)
mwrite("u8", lua_ident + 12, 49)
mwrite("u8", lua_ident + 13, 46)
mwrite("u8", lua_ident + 14, 53)
mwrite("u8", lua_ident + 15, 32)
mwrite("u8", lua_ident + 16, 67)
mwrite("u8", lua_ident + 17, 111)
mwrite("u8", lua_ident + 18, 112)
mwrite("u8", lua_ident + 19, 121)
mwrite("u8", lua_ident + 20, 114)
mwrite("u8", lua_ident + 21, 105)
mwrite("u8", lua_ident + 22, 103)
mwrite("u8", lua_ident + 23, 104)
mwrite("u8", lua_ident + 24, 116)
mwrite("u8", lua_ident + 25, 32)
mwrite("u8", lua_ident + 26, 40)
mwrite("u8", lua_ident + 27, 67)
mwrite("u8", lua_ident + 28, 41)
mwrite("u8", lua_ident + 29, 32)
mwrite("u8", lua_ident + 30, 49)
mwrite("u8", lua_ident + 31, 57)
mwrite("u8", lua_ident + 32, 57)
mwrite("u8", lua_ident + 33, 52)
mwrite("u8", lua_ident + 34, 45)
mwrite("u8", lua_ident + 35, 50)
mwrite("u8", lua_ident + 36, 48)
mwrite("u8", lua_ident + 37, 49)
mwrite("u8", lua_ident + 38, 50)
mwrite("u8", lua_ident + 39, 32)
mwrite("u8", lua_ident + 40, 76)
mwrite("u8", lua_ident + 41, 117)
mwrite("u8", lua_ident + 42, 97)
mwrite("u8", lua_ident + 43, 46)
mwrite("u8", lua_ident + 44, 111)
mwrite("u8", lua_ident + 45, 114)
mwrite("u8", lua_ident + 46, 103)
mwrite("u8", lua_ident + 47, 44)
mwrite("u8", lua_ident + 48, 32)
mwrite("u8", lua_ident + 49, 80)
mwrite("u8", lua_ident + 50, 85)
mwrite("u8", lua_ident + 51, 67)
mwrite("u8", lua_ident + 52, 45)
mwrite("u8", lua_ident + 53, 82)
mwrite("u8", lua_ident + 54, 105)
mwrite("u8", lua_ident + 55, 111)
mwrite("u8", lua_ident + 56, 32)
mwrite("u8", lua_ident + 57, 36)
mwrite("u8", lua_ident + 58, 10)
mwrite("u8", lua_ident + 59, 36)
mwrite("u8", lua_ident + 60, 65)
mwrite("u8", lua_ident + 61, 117)
mwrite("u8", lua_ident + 62, 116)
mwrite("u8", lua_ident + 63, 104)
mwrite("u8", lua_ident + 64, 111)
mwrite("u8", lua_ident + 65, 114)
mwrite("u8", lua_ident + 66, 115)
mwrite("u8", lua_ident + 67, 58)
mwrite("u8", lua_ident + 68, 32)
mwrite("u8", lua_ident + 69, 82)
mwrite("u8", lua_ident + 70, 46)
mwrite("u8", lua_ident + 71, 32)
mwrite("u8", lua_ident + 72, 73)
mwrite("u8", lua_ident + 73, 101)
mwrite("u8", lua_ident + 74, 114)
mwrite("u8", lua_ident + 75, 117)
mwrite("u8", lua_ident + 76, 115)
mwrite("u8", lua_ident + 77, 97)
mwrite("u8", lua_ident + 78, 108)
mwrite("u8", lua_ident + 79, 105)
mwrite("u8", lua_ident + 80, 109)
mwrite("u8", lua_ident + 81, 115)
mwrite("u8", lua_ident + 82, 99)
mwrite("u8", lua_ident + 83, 104)
mwrite("u8", lua_ident + 84, 121)
mwrite("u8", lua_ident + 85, 44)
mwrite("u8", lua_ident + 86, 32)
mwrite("u8", lua_ident + 87, 76)
mwrite("u8", lua_ident + 88, 46)
mwrite("u8", lua_ident + 89, 32)
mwrite("u8", lua_ident + 90, 72)
mwrite("u8", lua_ident + 91, 46)
mwrite("u8", lua_ident + 92, 32)
mwrite("u8", lua_ident + 93, 100)
mwrite("u8", lua_ident + 94, 101)
mwrite("u8", lua_ident + 95, 32)
mwrite("u8", lua_ident + 96, 70)
mwrite("u8", lua_ident + 97, 105)
mwrite("u8", lua_ident + 98, 103)
mwrite("u8", lua_ident + 99, 117)
mwrite("u8", lua_ident + 100, 101)
mwrite("u8", lua_ident + 101, 105)
mwrite("u8", lua_ident + 102, 114)
mwrite("u8", lua_ident + 103, 101)
mwrite("u8", lua_ident + 104, 100)
mwrite("u8", lua_ident + 105, 111)
mwrite("u8", lua_ident + 106, 32)
mwrite("u8", lua_ident + 107, 38)
mwrite("u8", lua_ident + 108, 32)
mwrite("u8", lua_ident + 109, 87)
mwrite("u8", lua_ident + 110, 46)
mwrite("u8", lua_ident + 111, 32)
mwrite("u8", lua_ident + 112, 67)
mwrite("u8", lua_ident + 113, 101)
mwrite("u8", lua_ident + 114, 108)
mwrite("u8", lua_ident + 115, 101)
mwrite("u8", lua_ident + 116, 115)
mwrite("u8", lua_ident + 117, 32)
mwrite("u8", lua_ident + 118, 36)
mwrite("u8", lua_ident + 119, 10)
mwrite("u8", lua_ident + 120, 36)
mwrite("u8", lua_ident + 121, 85)
mwrite("u8", lua_ident + 122, 82)
mwrite("u8", lua_ident + 123, 76)
mwrite("u8", lua_ident + 124, 58)
mwrite("u8", lua_ident + 125, 32)
mwrite("u8", lua_ident + 126, 119)
mwrite("u8", lua_ident + 127, 119)
mwrite("u8", lua_ident + 128, 119)
mwrite("u8", lua_ident + 129, 46)
mwrite("u8", lua_ident + 130, 108)
mwrite("u8", lua_ident + 131, 117)
mwrite("u8", lua_ident + 132, 97)
mwrite("u8", lua_ident + 133, 46)
mwrite("u8", lua_ident + 134, 111)
mwrite("u8", lua_ident + 135, 114)
mwrite("u8", lua_ident + 136, 103)
mwrite("u8", lua_ident + 137, 32)
mwrite("u8", lua_ident + 138, 36)
mwrite("u8", lua_ident + 139, 10)
mwrite("u8", _str + 0, 110)
mwrite("u8", _str + 1, 111)
mwrite("u8", _str + 2, 32)
mwrite("u8", _str + 3, 99)
mwrite("u8", _str + 4, 97)
mwrite("u8", _str + 5, 108)
mwrite("u8", _str + 6, 108)
mwrite("u8", _str + 7, 105)
mwrite("u8", _str + 8, 110)
mwrite("u8", _str + 9, 103)
mwrite("u8", _str + 10, 32)
mwrite("u8", _str + 11, 101)
mwrite("u8", _str + 12, 110)
mwrite("u8", _str + 13, 118)
mwrite("u8", _str + 14, 105)
mwrite("u8", _str + 15, 114)
mwrite("u8", _str + 16, 111)
mwrite("u8", _str + 17, 110)
mwrite("u8", _str + 18, 109)
mwrite("u8", _str + 19, 101)
mwrite("u8", _str + 20, 110)
mwrite("u8", _str + 21, 116)
mwrite("u8", _str_1 + 0, 110)
mwrite("u8", _str_1 + 1, 111)
mwrite("u8", _str_1 + 2, 32)
mwrite("u8", _str_1 + 3, 118)
mwrite("u8", _str_1 + 4, 97)
mwrite("u8", _str_1 + 5, 108)
mwrite("u8", _str_1 + 6, 117)
mwrite("u8", _str_1 + 7, 101)
mwrite("u8", _str_2 + 0, 63)
