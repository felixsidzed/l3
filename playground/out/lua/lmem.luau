--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 5710

-- ptr (ptr, ptr, ptr, i64, i32, ptr)
function luaM_growaux_(a0: ptr, a1: ptr, a2: ptr, loa3: number, hia3: number, a4: number, a5: ptr): ptr
	local v0: number, v1: number, v2: boolean, v3: boolean, v4: number, v5: number, v6: number, v7: number, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10: boolean, v11: number, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: boolean, v24: boolean, v25: boolean, v26: ptr, v27lo: number, v27hi: number, v28lo: number, v28hi: number, v29lo: number, v29hi: number, v30: ptr
	v0 = mread("u32", a2)
	v1 = bit32.band(math.modf(bit32.arshift(bit32.lshift(a4, 32 - 32), 32 - 32) / bit32.arshift(bit32.lshift(2, 32 - 32), 32 - 32)), 4294967295)
	v2 = (bit32.arshift(bit32.lshift(v0, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32))
	if v2 then
		v4 = bit32.band(bit32.lshift(v0, 1), 4294967295)
		v5 = llvm_smax_i32(v4, 4)
		v6 = v5
	else
		v3 = (bit32.arshift(bit32.lshift(v0, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(a4, 32 - 32), 32 - 32))
		if v3 then
			v6 = a4
		else
			luaG_runerror(a0, a5)
			v6 = a4
		end
	end
	v7 = bit32.band((v6 + 1), 4294967295)
	v8lo, v8hi = bit32.arshift(bit32.lshift(v7, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v7, 32 - 32), 32 - 32), 31)
	v9lo, v9hi = _i64_udiv(4294967293, 4294967295, a3, 0)
	v10 = (v9hi < v8hi or (v9hi == v8hi and v9lo < v8lo))
	if v10 then
		luaG_runerror(a0, _str)
		v30 = 0
	else
		v11 = mread("u32", a2)
		v12lo, v12hi = bit32.arshift(bit32.lshift(v11, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v11, 32 - 32), 32 - 32), 31)
		v13lo, v13hi = _i64_mul(a3, 0, v12lo, v12hi)
		v14lo, v14hi = bit32.arshift(bit32.lshift(v6, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v6, 32 - 32), 32 - 32), 31)
		v15lo, v15hi = _i64_mul(a3, 0, v14lo, v14hi)
		v16 = (a0 + 32)
		v17 = mread("ptr", v16)
		v18 = (v17 + 16)
		v19 = mread("ptr", v18)
		v20 = (v17 + 24)
		v21 = mread("ptr", v20)
		v22 = _functab[v19](v21, a1, v13lo, v13hi, v15lo, v15hi)
		v23 = (v22 == 0)
		v24 = (v15lo ~= 0 or v15hi ~= 0)
		v25 = (v24 and v23)
		if v25 then
			luaD_throw(a0, 4)
		end
		v26 = (v17 + 120)
		v27lo, v27hi = mread("u32", v26), mread("u32", (v26 + 4))
		v28lo, v28hi = bit32.band(v15lo - v13lo, 0xFFFFFFFF), bit32.band(v15hi - v13hi - (v15lo < v13lo and 1 or 0), 0xFFFFFFFF)
		v29lo, v29hi = bit32.band(v28lo + v27lo, 0xFFFFFFFF), bit32.band(v28hi + v27hi + (v28lo + v27lo >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
		mwrite("u32", v26, v29lo)
		mwrite("u32", (v26 + 4), v29hi)
		v30 = v22
	end
	mwrite("u32", a2, v6)
	return v30
end
_functab[339] = luaM_growaux_
mwrite("u32", _mfunctab + 1352, 339)

-- ptr (ptr, ptr, i64, i64)
function luaM_realloc_(a0: ptr, a1: ptr, loa2: number, hia2: number, loa3: number, hia3: number): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: boolean, v8: boolean, v9: boolean, v10: ptr, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13lo: number, v13hi: number
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 + 16)
	v3 = mread("ptr", v2)
	v4 = (v1 + 24)
	v5 = mread("ptr", v4)
	v6 = _functab[v3](v5, a1, a2, a3)
	v7 = (v6 == 0)
	v8 = (a3 ~= 0 or 0 ~= 0)
	v9 = (v8 and v7)
	if v9 then
		luaD_throw(a0, 4)
	end
	v10 = (v1 + 120)
	v11lo, v11hi = mread("u32", v10), mread("u32", (v10 + 4))
	v12lo, v12hi = bit32.band(a3 - a2, 0xFFFFFFFF), bit32.band(0 - 0 - (a3 < a2 and 1 or 0), 0xFFFFFFFF)
	v13lo, v13hi = bit32.band(v12lo + v11lo, 0xFFFFFFFF), bit32.band(v12hi + v11hi + (v12lo + v11lo >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
	mwrite("u32", v10, v13lo)
	mwrite("u32", (v10 + 4), v13hi)
	return v6
end
_functab[340] = luaM_realloc_
mwrite("u32", _mfunctab + 1356, 340)

-- ptr (ptr)
function luaM_toobig(a0: ptr): ptr
	luaG_runerror(a0, _str)
	return 0
end
_functab[341] = luaM_toobig
mwrite("u32", _mfunctab + 1360, 341)

mwrite("u8", _str + 0, 109)
mwrite("u8", _str + 1, 101)
mwrite("u8", _str + 2, 109)
mwrite("u8", _str + 3, 111)
mwrite("u8", _str + 4, 114)
mwrite("u8", _str + 5, 121)
mwrite("u8", _str + 6, 32)
mwrite("u8", _str + 7, 97)
mwrite("u8", _str + 8, 108)
mwrite("u8", _str + 9, 108)
mwrite("u8", _str + 10, 111)
mwrite("u8", _str + 11, 99)
mwrite("u8", _str + 12, 97)
mwrite("u8", _str + 13, 116)
mwrite("u8", _str + 14, 105)
mwrite("u8", _str + 15, 111)
mwrite("u8", _str + 16, 110)
mwrite("u8", _str + 17, 32)
mwrite("u8", _str + 18, 101)
mwrite("u8", _str + 19, 114)
mwrite("u8", _str + 20, 114)
mwrite("u8", _str + 21, 111)
mwrite("u8", _str + 22, 114)
mwrite("u8", _str + 23, 58)
mwrite("u8", _str + 24, 32)
mwrite("u8", _str + 25, 98)
mwrite("u8", _str + 26, 108)
mwrite("u8", _str + 27, 111)
mwrite("u8", _str + 28, 99)
mwrite("u8", _str + 29, 107)
mwrite("u8", _str + 30, 32)
mwrite("u8", _str + 31, 116)
mwrite("u8", _str + 32, 111)
mwrite("u8", _str + 33, 111)
mwrite("u8", _str + 34, 32)
mwrite("u8", _str + 35, 98)
mwrite("u8", _str + 36, 105)
mwrite("u8", _str + 37, 103)
