--!native
--!optimize 2

type ptr = number


-- i32 (ptr)
function luaZ_fill(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: boolean, v9lo: number, v9hi: number, v10: boolean, v11: boolean, v12lo: number, v12hi: number, v13: ptr, v14: ptr, v15: number, v16: number, v17: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	llvm_lifetime_start_p0(v0)
	v1 = (a0 + 32)
	v2 = mread("ptr", v1)
	v3 = (a0 + 16)
	v4 = mread("ptr", v3)
	v5 = (a0 + 24)
	v6 = mread("ptr", v5)
	v7 = _functab[v4](v2, v6, v0)
	v8 = (v7 == 0)
	v9lo, v9hi = mread("u32", v0), mread("u32", (v0 + 4))
	v10 = (v9lo == 0 and v9hi == 0)
	v11 = (if v8 then true else v10)
	if v11 then
		v17 = 4294967295
	else
		v12lo, v12hi = bit32.band(v9lo + 4294967295, 0xFFFFFFFF), bit32.band(v9hi + 4294967295 + (v9lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
		mwrite("u32", a0, v12lo)
		mwrite("u32", (a0 + 4), v12hi)
		v13 = (a0 + 8)
		v14 = (v7 + 1)
		mwrite("ptr", v13, v14)
		v15 = mread("u8", v7)
		v16 = v15
		v17 = v16
	end
	llvm_lifetime_end_p0(v0)
	return v17
end
_functab[378] = luaZ_fill
mwrite("u32", _mfunctab + 1980, 378)

-- i32 (ptr)
function luaZ_lookahead(a0: ptr): number
	local v0: ptr, v1lo: number, v1hi: number, v2: boolean, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: boolean, v13lo: number, v13hi: number, v14: boolean, v15: boolean, v16: ptr, v17: ptr, v18: number, v19: number, v20: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			v1lo, v1hi = mread("u32", a0), mread("u32", (a0 + 4))
			v2 = (v1lo == 0 and v1hi == 0)
			if v2 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v3 = (a0 + 8)
			v4 = mread("ptr", v3)
			v17 = v4
			_dispatchPc = 4
		elseif _dispatchPc == 2 then
			llvm_lifetime_start_p0(v0)
			v5 = (a0 + 32)
			v6 = mread("ptr", v5)
			v7 = (a0 + 16)
			v8 = mread("ptr", v7)
			v9 = (a0 + 24)
			v10 = mread("ptr", v9)
			v11 = _functab[v8](v6, v10, v0)
			v12 = (v11 == 0)
			v13lo, v13hi = mread("u32", v0), mread("u32", (v0 + 4))
			v14 = (v13lo == 0 and v13hi == 0)
			v15 = (if v12 then true else v14)
			if v15 then
				_dispatchPc = 5
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v16 = (a0 + 8)
			llvm_lifetime_end_p0(v0)
			mwrite("u32", a0, v13lo)
			mwrite("u32", (a0 + 4), v13hi)
			mwrite("ptr", v16, v11)
			v17 = v11
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v18 = mread("u8", v17)
			v19 = v18
			v20 = v19
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			llvm_lifetime_end_p0(v0)
			v20 = 4294967295
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			return v20
		end
	end
end
_functab[304] = luaZ_lookahead
mwrite("u32", _mfunctab + 1984, 304)

-- void (ptr, ptr, ptr, ptr)
function luaZ_init(a0: ptr, a1: ptr, a2: ptr, a3: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr
	v0 = (a1 + 32)
	mwrite("ptr", v0, a0)
	v1 = (a1 + 16)
	mwrite("ptr", v1, a2)
	v2 = (a1 + 24)
	mwrite("ptr", v2, a3)
	llvm_memset_p0_i64(a1, 0, 16, 0, false)
	return
end
_functab[86] = luaZ_init
mwrite("u32", _mfunctab + 1988, 86)

-- i64 (ptr, ptr, i64)
function luaZ_read(a0: ptr, a1: ptr, loa2: number, hia2: number): number
	local v0: ptr, v1: boolean, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: boolean, v17lo: number, v17hi: number, v18: boolean, v19: boolean, v20: ptr, v21lo: number, v21hi: number, v22lo: number, v22hi: number, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25: ptr, v26: ptr, v27: ptr, v28lo: number, v28hi: number, v29: boolean, v30lo: number, v30hi: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			v1 = (loa2 == 0 and hia2 == 0)
			if v1 then
				v30lo, v30hi = 0, 0
				_dispatchPc = 7
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v2 = (a0 + 32)
			v3 = (a0 + 16)
			v4 = (a0 + 24)
			v5 = (a0 + 8)
			v6lo, v6hi = mread("u32", a0), mread("u32", (a0 + 4))
			v7lo, v7hi, v8lo, v8hi, v9 = v6lo, v6hi, loa2, hia2, a1
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v10 = (v7lo == 0 and v7hi == 0)
			if v10 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v11 = mread("ptr", v5)
			v20, v21lo, v21hi = v11, v7lo, v7hi
			_dispatchPc = 6
		elseif _dispatchPc == 4 then
			llvm_lifetime_start_p0(v0)
			v12 = mread("ptr", v2)
			v13 = mread("ptr", v3)
			v14 = mread("ptr", v4)
			v15 = _functab[v13](v12, v14, v0)
			v16 = (v15 == 0)
			v17lo, v17hi = mread("u32", v0), mread("u32", (v0 + 4))
			v18 = (v17lo == 0 and v17hi == 0)
			v19 = (if v16 then true else v18)
			llvm_lifetime_end_p0(v0)
			if v19 then
				v30lo, v30hi = v8lo, v8hi
				_dispatchPc = 7
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			mwrite("u32", a0, v17lo)
			mwrite("u32", (a0 + 4), v17hi)
			mwrite("ptr", v5, v15)
			v20, v21lo, v21hi = v15, v17lo, v17hi
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v22lo, v22hi = llvm_umin_i64(v8lo, v8hi, v21lo, v21hi)
			llvm_memcpy_p0_p0_i64(v9, v20, v22lo, v22hi, false)
			v23lo, v23hi = mread("u32", a0), mread("u32", (a0 + 4))
			v24lo, v24hi = bit32.band(v23lo - v22lo, 0xFFFFFFFF), bit32.band(v23hi - v22hi - (v23lo < v22lo and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", a0, v24lo)
			mwrite("u32", (a0 + 4), v24hi)
			v25 = mread("ptr", v5)
			v26 = (v25 + (bit32.bxor(v22lo, 2147483648) - 2147483648))
			mwrite("ptr", v5, v26)
			v27 = (v9 + (bit32.bxor(v22lo, 2147483648) - 2147483648))
			v28lo, v28hi = bit32.band(v8lo - v22lo, 0xFFFFFFFF), bit32.band(v8hi - v22hi - (v8lo < v22lo and 1 or 0), 0xFFFFFFFF)
			v29 = (v28lo == 0 and v28hi == 0)
			if v29 then
				v30lo, v30hi = 0, 0
				_dispatchPc = 7
			else
				v7lo, v7hi, v8lo, v8hi, v9 = v24lo, v24hi, v28lo, v28hi, v27
				_dispatchPc = 2
			end
		elseif _dispatchPc == 7 then
			return v30lo, v30hi
		end
	end
end
_functab[563] = luaZ_read
mwrite("u32", _mfunctab + 1992, 563)

-- ptr (ptr, ptr, i64)
function luaZ_openspace(a0: ptr, a1: ptr, loa2: number, hia2: number): ptr
	local v0: ptr, v1lo: number, v1hi: number, v2: boolean, v3: ptr, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr
	v0 = (a1 + 16)
	v1lo, v1hi = mread("u32", v0), mread("u32", (v0 + 4))
	v2 = (hia2 > v1hi or (hia2 == v1hi and loa2 > v1lo))
	if v2 then
		v4lo, v4hi = llvm_umax_i64(loa2, hia2, 32, 0)
		v5lo, v5hi = bit32.band(v4lo + 1, 0xFFFFFFFF), bit32.band(v4hi + 0 + (v4lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
		v6 = (v5hi < 4294967295 or (v5hi == 4294967295 and v5lo < 4294967294))
		if v6 then
			v7 = mread("ptr", a1)
			v8 = luaM_realloc_(a0, v7, v1lo, v1hi, v4lo, v4hi)
			v10 = v8
		else
			v9 = luaM_toobig(a0)
			v10 = v9
		end
		mwrite("ptr", a1, v10)
		mwrite("u32", v0, v4lo)
		mwrite("u32", (v0 + 4), v4hi)
		v11 = v10
	else
		v3 = mread("ptr", a1)
		v11 = v3
	end
	return v11
end
_functab[566] = luaZ_openspace
mwrite("u32", _mfunctab + 1996, 566)

