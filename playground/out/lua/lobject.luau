--!native
--!optimize 2

type ptr = number

luaO_nilobject_ = _mglobals + 7712
local luaO_log2_log_2 = _mglobals + 7728
local _str = _mglobals + 7984
local _str_1 = _mglobals + 7985
local _str_2 = _mglobals + 7992
local _str_3 = _mglobals + 7995
local _str_5 = _mglobals + 7997
local _str_6 = _mglobals + 8000
local _str_7 = _mglobals + 8010

-- i32 (i32)
function luaO_int2fb(a0: number): number
	local v0: boolean, v1: number, v2: number, v3: number, v4: number, v5: number, v6: boolean, v7: number, v8: number, v9: number, v10: number, v11: boolean, v12: number, v13: number, v14: number
	v0 = (a0 > 15)
	if v0 then
		v1, v2 = 0, a0
		while true do
			v3 = bit32.band((v2 + 1), 4294967295)
			v4 = bit32.rshift(v3, 1)
			v5 = bit32.band((v1 + 1), 4294967295)
			v6 = (v3 > 31)
			if not (v6) then
				break
			end
			v1, v2 = v5, v4
		end
		v7 = bit32.band(bit32.lshift(v5, 3), 4294967295)
		v8 = bit32.band((v7 + 8), 4294967295)
		v9, v10 = v4, v8
	else
		v9, v10 = a0, 8
	end
	v11 = (v9 < 8)
	v12 = bit32.band((v9 + 4294967288), 4294967295)
	v13 = bit32.bor(v10, v12)
	v14 = (if v11 then v9 else v13)
	return v14
end
_functab[367] = luaO_int2fb
mwrite("u32", _mfunctab + 1464, 367)

-- i32 (i32)
function luaO_fb2int(a0: number): number
	local v0: number, v1: number, v2: boolean, v3: number, v4: number, v5: number, v6: number, v7: number
	v0 = bit32.rshift(a0, 3)
	v1 = bit32.band(v0, 31)
	v2 = (v1 == 0)
	v3 = bit32.band(a0, 7)
	v4 = bit32.bor(v3, 8)
	v5 = bit32.band((v1 + 4294967295), 4294967295)
	v6 = bit32.band(bit32.lshift(v4, v5), 4294967295)
	v7 = (if v2 then a0 else v6)
	return v7
end
_functab[368] = luaO_fb2int
mwrite("u32", _mfunctab + 1468, 368)

-- i32 (i32)
function luaO_log2(a0: number): number
	local v0: boolean, v1: number, v2: number, v3: number, v4: number, v5: boolean, v6: number, v7: number, v8lo: number, v8hi: number, v9: ptr, v10: number, v11: number, v12: number
	v0 = (a0 > 255)
	if v0 then
		v1, v2 = 4294967295, a0
		while true do
			v3 = bit32.band((v1 + 8), 4294967295)
			v4 = bit32.rshift(v2, 8)
			v5 = (v2 > 65535)
			if not (v5) then
				v6, v7 = v4, v3
				break
			end
			v1, v2 = v3, v4
		end
	else
		v6, v7 = a0, 4294967295
	end
	v8lo, v8hi = v6, 0
	v9 = (luaO_log2_log_2 + bit32.arshift(bit32.lshift(v8lo, 32 - 32), 32 - 32))
	v10 = mread("u8", v9)
	v11 = v10
	v12 = bit32.band((v7 + v11), 4294967295)
	return v12
end
_functab[369] = luaO_log2
mwrite("u32", _mfunctab + 1472, 369)

-- i32 (ptr, ptr)
function luaO_rawequalObj(a0: ptr, a1: ptr): number
	local v0: ptr, v1: number, v2: ptr, v3: number, v4: boolean, v5: number, v6: number, v7: boolean, v8: number, v9: number, v10: boolean, v11: ptr, v12: ptr, v13: boolean, v14: ptr, v15: ptr, v16: boolean, v17: boolean, v18: number
	v0 = (a0 + 8)
	v1 = mread("u32", v0)
	v2 = (a1 + 8)
	v3 = mread("u32", v2)
	v4 = (v1 == v3)
	if v4 then
		if v1 == 0 then
			v17 = true
		elseif v1 == 3 then
			v5 = mread("f64", a0)
			v6 = mread("f64", a1)
			v7 = (v5 == v6)
			v17 = v7
		elseif v1 == 1 then
			v8 = mread("u32", a0)
			v9 = mread("u32", a1)
			v10 = (v8 == v9)
			v17 = v10
		elseif v1 == 2 then
			v11 = mread("ptr", a0)
			v12 = mread("ptr", a1)
			v13 = (v11 == v12)
			v17 = v13
		else
			v14 = mread("ptr", a0)
			v15 = mread("ptr", a1)
			v16 = (v14 == v15)
			v17 = v16
		end
	else
		v17 = false
	end
	v18 = (v17 and 1 or 0)
	return v18
end
_functab[370] = luaO_rawequalObj
mwrite("u32", _mfunctab + 1476, 370)

-- i32 (ptr, ptr)
function luaO_str2d(a0: ptr, a1: ptr): number
	local v0: ptr, v1: number, v2: ptr, v3: boolean, v4: number, v5lo: number, v5hi: number, v6: number, v7: ptr, v8: number, v9: number, v10: ptr, v11: boolean, v12: ptr, v13: ptr, v14: ptr, v15: number, v16lo: number, v16hi: number, v17: ptr, v18: number, v19: number, v20: boolean, v21: ptr, v22: boolean, v23: number, v24: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	llvm_lifetime_start_p0(v0)
	v1 = strtod(a0, v0)
	mwrite("f64", a1, v1)
	v2 = mread("ptr", v0)
	v3 = (v2 == a0)
	if v3 then
		v24 = 0
	else
		v4 = mread("u8", v2)
		if v4 == 120 or v4 == 88 then
			v5lo, v5hi = strtoul(a0, v0, 16)
			v6 = (v5hi * 0x100000000 + v5lo)
			mwrite("f64", a1, v6)
			v7 = mread("ptr", v0)
			v8 = mread("u8", v7)
			v9, v10 = v8, v7
		else
			v9, v10 = v4, v2
		end
		v11 = (v9 == 0)
		if v11 then
			v24 = 1
		else
			v12 = __ctype_b_loc()
			v13 = mread("ptr", v12)
			v14 = v10
			while true do
				v15 = mread("u8", v14)
				v16lo, v16hi = v15, 0
				v17 = (v13 + bit32.arshift(bit32.lshift(v16lo, 32 - 32), 32 - 32) * 2)
				v18 = mread("u16", v17)
				v19 = bit32.band(v18, 8192)
				v20 = (v19 == 0)
				v21 = (v14 + 1)
				if v20 then
					break
				end
				v14 = v21
			end
			v22 = (v15 == 0)
			v23 = (v22 and 1 or 0)
			v24 = v23
		end
	end
	llvm_lifetime_end_p0(v0)
	return v24
end
_functab[371] = luaO_str2d
mwrite("u32", _mfunctab + 1480, 371)

-- ptr (ptr, ptr, ptr)
function luaO_pushvfstring(a0: ptr, a1: ptr, a2: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10lo: number, v10hi: number, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13: boolean, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: boolean, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: number, v29lo: number, v29hi: number, v30lo: number, v30hi: number, v31lo: number, v31hi: number, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36lo: number, v36hi: number, v37lo: number, v37hi: number, v38lo: number, v38hi: number, v39: boolean, v40: ptr, v41: ptr, v42: ptr, v43: ptr, v44: number, v45: number, v46: boolean, v47: ptr, v48lo: number, v48hi: number, v49: ptr, v50: number, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: boolean, v56: ptr, v57: ptr, v58lo: number, v58hi: number, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63lo: number, v63hi: number, v64lo: number, v64hi: number, v65lo: number, v65hi: number, v66: boolean, v67: ptr, v68: ptr, v69: ptr, v70: number, v71: boolean, v72: ptr, v73lo: number, v73hi: number, v74: ptr, v75: number, v76: ptr, v77: ptr, v78: ptr, v79: number, v80: number, v81: ptr, v82lo: number, v82hi: number, v83: ptr, v84: ptr, v85: ptr, v86: ptr, v87lo: number, v87hi: number, v88lo: number, v88hi: number, v89lo: number, v89hi: number, v90: boolean, v91: ptr, v92: ptr, v93: ptr, v94: number, v95: boolean, v96: ptr, v97lo: number, v97hi: number, v98: ptr, v99: number
	local __v = {}
	_msp += (-_msp) % 1
	v0 = _msp
	_msp += 2
	_msp += (-_msp) % 16
	v1 = _msp
	_msp += 40
	_msp += (-_msp) % 1
	v2 = _msp
	_msp += 3
	v3 = (a0 + 16)
	v4 = mread("ptr", v3)
	v5 = luaS_newlstr(a0, _str, 0, 0)
	mwrite("ptr", v4, v5)
	v6 = (v4 + 8)
	mwrite("u32", v6, 4)
	v7 = (a0 + 56)
	v8 = mread("ptr", v7)
	v9 = mread("ptr", v3)
	v10lo, v10hi = v8, 0
	v11lo, v11hi = v9, 0
	v12lo, v12hi = bit32.band(v10lo - v11lo, 0xFFFFFFFF), bit32.band(v10hi - v11hi - (v10lo < v11lo and 1 or 0), 0xFFFFFFFF)
	v13 = (bit32.bxor(v12hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v12hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v12lo < 17))
	if v13 then
		luaD_growstack(a0, 1)
		v14 = mread("ptr", v3)
		v15 = v14
	else
		v15 = v9
	end
	v16 = (v15 + 16)
	mwrite("ptr", v3, v16)
	v17 = strchr(a1, 37)
	v18 = (v17 == 0)
	if v18 then
		__v[374], __v[376], __v[378] = v16, 1, a1
	else
		v19 = (a2 + 8)
		v20 = (a2 + 16)
		v21 = (a2 + 4)
		v22 = (v0 + 1)
		v23 = (v2 + 1)
		v24 = (v2 + 2)
		v25, v26, v27, v28 = v16, v17, a1, 1
		repeat
			v29lo, v29hi = v26, 0
			v30lo, v30hi = v27, 0
			v31lo, v31hi = bit32.band(v29lo - v30lo, 0xFFFFFFFF), bit32.band(v29hi - v30hi - (v29lo < v30lo and 1 or 0), 0xFFFFFFFF)
			v32 = luaS_newlstr(a0, v27, v31lo, v31hi)
			mwrite("ptr", v25, v32)
			v33 = (v25 + 8)
			mwrite("u32", v33, 4)
			v34 = mread("ptr", v7)
			v35 = mread("ptr", v3)
			v36lo, v36hi = v34, 0
			v37lo, v37hi = v35, 0
			v38lo, v38hi = bit32.band(v36lo - v37lo, 0xFFFFFFFF), bit32.band(v36hi - v37hi - (v36lo < v37lo and 1 or 0), 0xFFFFFFFF)
			v39 = (bit32.bxor(v38hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v38hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v38lo < 17))
			if v39 then
				luaD_growstack(a0, 1)
				v40 = mread("ptr", v3)
				v41 = v40
			else
				v41 = v35
			end
			v42 = (v41 + 16)
			mwrite("ptr", v3, v42)
			v43 = (v26 + 1)
			v44 = mread("u8", v43)
			if v44 == 115 then
				v45 = mread("u32", a2)
				v46 = (v45 < 41)
				if v46 then
					v47 = mread("ptr", v20)
					v48lo, v48hi = v45, 0
					v49 = (v47 + bit32.arshift(bit32.lshift(v48lo, 32 - 32), 32 - 32))
					v50 = bit32.band((v45 + 8), 4294967295)
					mwrite("u32", a2, v50)
					v53 = v49
				else
					v51 = mread("ptr", v19)
					v52 = (v51 + 8)
					mwrite("ptr", v19, v52)
					v53 = v51
				end
				v54 = mread("ptr", v53)
				v55 = (v54 == 0)
				v56 = (if v55 then _str_1 else v54)
				v57 = mread("ptr", v3)
				v58lo, v58hi = strlen(v56)
				v59 = luaS_newlstr(a0, v56, v58lo, v58hi)
				mwrite("ptr", v57, v59)
				v60 = (v57 + 8)
				mwrite("u32", v60, 4)
				v61 = mread("ptr", v7)
				v62 = mread("ptr", v3)
				v63lo, v63hi = v61, 0
				v64lo, v64hi = v62, 0
				v65lo, v65hi = bit32.band(v63lo - v64lo, 0xFFFFFFFF), bit32.band(v63hi - v64hi - (v63lo < v64lo and 1 or 0), 0xFFFFFFFF)
				v66 = (bit32.bxor(v65hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v65hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v65lo < 17))
				if v66 then
					luaD_growstack(a0, 1)
					v67 = mread("ptr", v3)
					v68 = v67
				else
					v68 = v62
				end
				v69 = (v68 + 16)
				mwrite("ptr", v3, v69)
				__v[364] = v69
			elseif v44 == 99 then
				llvm_lifetime_start_p0(v0)
				v70 = mread("u32", a2)
				v71 = (v70 < 41)
				if v71 then
					v72 = mread("ptr", v20)
					v73lo, v73hi = v70, 0
					v74 = (v72 + bit32.arshift(bit32.lshift(v73lo, 32 - 32), 32 - 32))
					v75 = bit32.band((v70 + 8), 4294967295)
					mwrite("u32", a2, v75)
					v78 = v74
				else
					v76 = mread("ptr", v19)
					v77 = (v76 + 8)
					mwrite("ptr", v19, v77)
					v78 = v76
				end
				v79 = mread("u32", v78)
				v80 = bit32.band(v79, 255)
				mwrite("u8", v0, v80)
				mwrite("u8", v22, 0)
				v81 = mread("ptr", v3)
				v82lo, v82hi = strlen(v0)
				v83 = luaS_newlstr(a0, v0, v82lo, v82hi)
				mwrite("ptr", v81, v83)
				v84 = (v81 + 8)
				mwrite("u32", v84, 4)
				v85 = mread("ptr", v7)
				v86 = mread("ptr", v3)
				v87lo, v87hi = v85, 0
				v88lo, v88hi = v86, 0
				v89lo, v89hi = bit32.band(v87lo - v88lo, 0xFFFFFFFF), bit32.band(v87hi - v88hi - (v87lo < v88lo and 1 or 0), 0xFFFFFFFF)
				v90 = (bit32.bxor(v89hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v89hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v89lo < 17))
				if v90 then
					luaD_growstack(a0, 1)
					v91 = mread("ptr", v3)
					v92 = v91
				else
					v92 = v86
				end
				v93 = (v92 + 16)
				mwrite("ptr", v3, v93)
				llvm_lifetime_end_p0(v0)
				__v[364] = v93
			elseif v44 == 100 then
				v94 = mread("u32", a2)
				v95 = (v94 < 41)
				if v95 then
					v96 = mread("ptr", v20)
					v97lo, v97hi = v94, 0
					v98 = (v96 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
					v99 = bit32.band((v94 + 8), 4294967295)
					mwrite("u32", a2, v99)
					__v[204] = v98
				else
					__v[200] = mread("ptr", v19)
					__v[202] = (__v[200] + 8)
					mwrite("ptr", v19, __v[202])
					__v[204] = __v[200]
				end
				__v[206] = mread("u32", __v[204])
				__v[208] = bit32.arshift(bit32.lshift(__v[206], 32 - 32), 32 - 32)
				mwrite("f64", v42, __v[208])
				__v[210] = (v41 + 24)
				mwrite("u32", __v[210], 3)
				__v[212] = mread("ptr", v7)
				__v[214] = mread("ptr", v3)
				__v[216], __v[217] = __v[212], 0
				__v[218], __v[219] = __v[214], 0
				__v[220], __v[221] = bit32.band(__v[216] - __v[218], 0xFFFFFFFF), bit32.band(__v[217] - __v[219] - (__v[216] < __v[218] and 1 or 0), 0xFFFFFFFF)
				__v[222] = (bit32.bxor(__v[221], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[221], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[220] < 17))
				if __v[222] then
					luaD_growstack(a0, 1)
					__v[224] = mread("ptr", v3)
					__v[226] = __v[224]
				else
					__v[226] = __v[214]
				end
				__v[228] = (__v[226] + 16)
				mwrite("ptr", v3, __v[228])
				__v[364] = __v[228]
			elseif v44 == 102 then
				__v[230] = mread("u32", v21)
				__v[232] = (__v[230] < 161)
				if __v[232] then
					__v[234] = mread("ptr", v20)
					__v[236], __v[237] = __v[230], 0
					__v[238] = (__v[234] + bit32.arshift(bit32.lshift(__v[236], 32 - 32), 32 - 32))
					__v[240] = bit32.band((__v[230] + 16), 4294967295)
					mwrite("u32", v21, __v[240])
					__v[246] = __v[238]
				else
					__v[242] = mread("ptr", v19)
					__v[244] = (__v[242] + 8)
					mwrite("ptr", v19, __v[244])
					__v[246] = __v[242]
				end
				__v[248] = mread("f64", __v[246])
				mwrite("f64", v42, __v[248])
				__v[250] = (v41 + 24)
				mwrite("u32", __v[250], 3)
				__v[252] = mread("ptr", v7)
				__v[254] = mread("ptr", v3)
				__v[256], __v[257] = __v[252], 0
				__v[258], __v[259] = __v[254], 0
				__v[260], __v[261] = bit32.band(__v[256] - __v[258], 0xFFFFFFFF), bit32.band(__v[257] - __v[259] - (__v[256] < __v[258] and 1 or 0), 0xFFFFFFFF)
				__v[262] = (bit32.bxor(__v[261], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[261], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[260] < 17))
				if __v[262] then
					luaD_growstack(a0, 1)
					__v[264] = mread("ptr", v3)
					__v[266] = __v[264]
				else
					__v[266] = __v[254]
				end
				__v[268] = (__v[266] + 16)
				mwrite("ptr", v3, __v[268])
				__v[364] = __v[268]
			elseif v44 == 112 then
				llvm_lifetime_start_p0(v1)
				__v[270] = mread("u32", a2)
				__v[272] = (__v[270] < 41)
				if __v[272] then
					__v[274] = mread("ptr", v20)
					__v[276], __v[277] = __v[270], 0
					__v[278] = (__v[274] + bit32.arshift(bit32.lshift(__v[276], 32 - 32), 32 - 32))
					__v[280] = bit32.band((__v[270] + 8), 4294967295)
					mwrite("u32", a2, __v[280])
					__v[286] = __v[278]
				else
					__v[282] = mread("ptr", v19)
					__v[284] = (__v[282] + 8)
					mwrite("ptr", v19, __v[284])
					__v[286] = __v[282]
				end
				__v[288] = mread("ptr", __v[286])
				__v[290] = sprintf(v1, _str_2, __v[288])
				__v[292] = mread("ptr", v3)
				__v[294], __v[295] = strlen(v1)
				__v[296] = luaS_newlstr(a0, v1, __v[294], __v[295])
				mwrite("ptr", __v[292], __v[296])
				__v[298] = (__v[292] + 8)
				mwrite("u32", __v[298], 4)
				__v[300] = mread("ptr", v7)
				__v[302] = mread("ptr", v3)
				__v[304], __v[305] = __v[300], 0
				__v[306], __v[307] = __v[302], 0
				__v[308], __v[309] = bit32.band(__v[304] - __v[306], 0xFFFFFFFF), bit32.band(__v[305] - __v[307] - (__v[304] < __v[306] and 1 or 0), 0xFFFFFFFF)
				__v[310] = (bit32.bxor(__v[309], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[309], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[308] < 17))
				if __v[310] then
					luaD_growstack(a0, 1)
					__v[312] = mread("ptr", v3)
					__v[314] = __v[312]
				else
					__v[314] = __v[302]
				end
				__v[316] = (__v[314] + 16)
				mwrite("ptr", v3, __v[316])
				llvm_lifetime_end_p0(v1)
				__v[364] = __v[316]
			elseif v44 == 37 then
				__v[318] = luaS_newlstr(a0, _str_3, 1, 0)
				mwrite("ptr", v42, __v[318])
				__v[320] = (v41 + 24)
				mwrite("u32", __v[320], 4)
				__v[322] = mread("ptr", v7)
				__v[324] = mread("ptr", v3)
				__v[326], __v[327] = __v[322], 0
				__v[328], __v[329] = __v[324], 0
				__v[330], __v[331] = bit32.band(__v[326] - __v[328], 0xFFFFFFFF), bit32.band(__v[327] - __v[329] - (__v[326] < __v[328] and 1 or 0), 0xFFFFFFFF)
				__v[332] = (bit32.bxor(__v[331], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[331], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[330] < 17))
				if __v[332] then
					luaD_growstack(a0, 1)
					__v[334] = mread("ptr", v3)
					__v[336] = __v[334]
				else
					__v[336] = __v[324]
				end
				__v[338] = (__v[336] + 16)
				mwrite("ptr", v3, __v[338])
				__v[364] = __v[338]
			else
				llvm_lifetime_start_p0(v2)
				mwrite("u8", v2, 37)
				mwrite("u8", v23, v44)
				mwrite("u8", v24, 0)
				__v[340], __v[341] = strlen(v2)
				__v[342] = luaS_newlstr(a0, v2, __v[340], __v[341])
				mwrite("ptr", v42, __v[342])
				__v[344] = (v41 + 24)
				mwrite("u32", __v[344], 4)
				__v[346] = mread("ptr", v7)
				__v[348] = mread("ptr", v3)
				__v[350], __v[351] = __v[346], 0
				__v[352], __v[353] = __v[348], 0
				__v[354], __v[355] = bit32.band(__v[350] - __v[352], 0xFFFFFFFF), bit32.band(__v[351] - __v[353] - (__v[350] < __v[352] and 1 or 0), 0xFFFFFFFF)
				__v[356] = (bit32.bxor(__v[355], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[355], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[354] < 17))
				if __v[356] then
					luaD_growstack(a0, 1)
					__v[358] = mread("ptr", v3)
					__v[360] = __v[358]
				else
					__v[360] = __v[348]
				end
				__v[362] = (__v[360] + 16)
				mwrite("ptr", v3, __v[362])
				llvm_lifetime_end_p0(v2)
				__v[364] = __v[362]
			end
			__v[366] = bit32.band((v28 + 2), 4294967295)
			__v[368] = (v26 + 2)
			__v[370] = strchr(__v[368], 37)
			__v[372] = (__v[370] == 0)
			if not (__v[372]) then
				v25, v26, v27, v28 = __v[364], __v[370], __v[368], __v[366]
			else
				__v[374], __v[376], __v[378] = __v[364], __v[366], __v[368]
			end
		until __v[372]
	end
	__v[380], __v[381] = strlen(__v[378])
	__v[382] = luaS_newlstr(a0, __v[378], __v[380], __v[381])
	mwrite("ptr", __v[374], __v[382])
	__v[384] = (__v[374] + 8)
	mwrite("u32", __v[384], 4)
	__v[386] = mread("ptr", v7)
	__v[388] = mread("ptr", v3)
	__v[390], __v[391] = __v[386], 0
	__v[392], __v[393] = __v[388], 0
	__v[394], __v[395] = bit32.band(__v[390] - __v[392], 0xFFFFFFFF), bit32.band(__v[391] - __v[393] - (__v[390] < __v[392] and 1 or 0), 0xFFFFFFFF)
	__v[396] = (bit32.bxor(__v[395], 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(__v[395], 0x80000000) == bit32.bxor(0, 0x80000000) and __v[394] < 17))
	if __v[396] then
		luaD_growstack(a0, 1)
		__v[398] = mread("ptr", v3)
		__v[400] = __v[398]
	else
		__v[400] = __v[388]
	end
	__v[402] = (__v[400] + 16)
	mwrite("ptr", v3, __v[402])
	__v[404] = bit32.band((__v[376] + 1), 4294967295)
	__v[406] = (a0 + 24)
	__v[408] = mread("ptr", __v[406])
	__v[410], __v[411] = __v[402], 0
	__v[412], __v[413] = __v[408], 0
	__v[414], __v[415] = bit32.band(__v[410] - __v[412], 0xFFFFFFFF), bit32.band(__v[411] - __v[413] - (__v[410] < __v[412] and 1 or 0), 0xFFFFFFFF)
	__v[416], __v[417] = _i64_lshr(__v[414], __v[415], 4)
	__v[418] = bit32.band(__v[416], 4294967295)
	__v[420] = bit32.band((__v[418] + 4294967295), 4294967295)
	luaV_concat(a0, __v[404], __v[420])
	__v[422] = mread("ptr", v3)
	__v[424], __v[425] = __v[376], 0
	__v[426], __v[427] = bit32.band(0 - __v[424], 0xFFFFFFFF), bit32.band(0 - __v[425] - (0 < __v[424] and 1 or 0), 0xFFFFFFFF)
	__v[428] = (__v[422] + bit32.arshift(bit32.lshift(__v[426], 32 - 32), 32 - 32) * 16)
	mwrite("ptr", v3, __v[428])
	__v[430] = (__v[428] - 16)
	__v[432] = mread("ptr", __v[430])
	__v[434] = (__v[432] + 24)
	return __v[434]
end
_functab[372] = luaO_pushvfstring
mwrite("u32", _mfunctab + 1484, 372)

-- ptr (ptr, ptr, ...)
function luaO_pushfstring(a0: ptr, a1: ptr): ptr
	local v0: ptr, v1: ptr
	_msp += (-_msp) % 16
	v0 = _msp
	_msp += 24
	llvm_lifetime_start_p0(v0)
	llvm_va_start_p0(v0)
	v1 = luaO_pushvfstring(a0, a1, v0)
	llvm_va_end_p0(v0)
	llvm_lifetime_end_p0(v0)
	return v1
end
_functab[373] = luaO_pushfstring
mwrite("u32", _mfunctab + 1488, 373)

-- void (ptr, ptr, i64)
function luaO_chunkid(a0: ptr, a1: ptr, loa2: number, hia2: number): unknown
	local v0: number, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6lo: number, v6hi: number, v7lo: number, v7hi: number, v8: boolean, v9lo: number, v9hi: number, v10: ptr, v11lo: number, v11hi: number, v12: ptr, v13: ptr, v14: ptr, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17lo: number, v17hi: number, v18: ptr, v19: number, v20: boolean, v21: ptr, v22lo: number, v22hi: number, v23: ptr, v24: ptr, v25lo: number, v25hi: number, v26: ptr
	v0 = mread("u8", a1)
	if v0 == 61 then
		v1 = (a1 + 1)
		v2 = strncpy(a0, v1, a2)
		v3 = (a0 + bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32))
		v4 = (v3 - 1)
		mwrite("u8", v4, 0)
	elseif v0 == 64 then
		v5 = (a1 + 1)
		v6lo, v6hi = bit32.band(a2 + 4294967288, 0xFFFFFFFF), bit32.band(0 + 4294967295 + (a2 + 4294967288 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
		v7lo, v7hi = strlen(v5)
		mwrite("u8", a0, 0)
		v8 = (v7hi > v6hi or (v7hi == v6hi and v7lo > v6lo))
		if v8 then
			v9lo, v9hi = bit32.band(v7lo - v6lo, 0xFFFFFFFF), bit32.band(v7hi - v6hi - (v7lo < v6lo and 1 or 0), 0xFFFFFFFF)
			v10 = (v5 + bit32.arshift(bit32.lshift(v9lo, 32 - 32), 32 - 32))
			v11lo, v11hi = strlen(a0)
			v12 = (a0 + bit32.arshift(bit32.lshift(v11lo, 32 - 32), 32 - 32))
			mwrite("u32", v12, 3026478)
			v13 = v10
		else
			v13 = v5
		end
		v14 = strcat(a0, v13)
	else
		v15lo, v15hi = strcspn(a1, _str_5)
		v16lo, v16hi = bit32.band(a2 + 4294967279, 0xFFFFFFFF), bit32.band(0 + 4294967295 + (a2 + 4294967279 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
		v17lo, v17hi = llvm_umin_i64(v15lo, v15hi, v16lo, v16hi)
		llvm_memcpy_p0_p0_i64(a0, _str_6, 10, 0, false)
		v18 = (a1 + bit32.arshift(bit32.lshift(v17lo, 32 - 32), 32 - 32))
		v19 = mread("u8", v18)
		v20 = (v19 == 0)
		if v20 then
			v24 = strcat(a0, a1)
		else
			v21 = strncat(a0, a1, v17lo, v17hi)
			v22lo, v22hi = strlen(a0)
			v23 = (a0 + bit32.arshift(bit32.lshift(v22lo, 32 - 32), 32 - 32))
			mwrite("u32", v23, 3026478)
		end
		v25lo, v25hi = strlen(a0)
		v26 = (a0 + bit32.arshift(bit32.lshift(v25lo, 32 - 32), 32 - 32))
		llvm_memcpy_p0_p0_i64(v26, _str_7, 3, 0, false)
	end
	return
end
_functab[374] = luaO_chunkid
mwrite("u32", _mfunctab + 1492, 374)

mwrite("u8", luaO_log2_log_2 + 1, 1)
mwrite("u8", luaO_log2_log_2 + 2, 2)
mwrite("u8", luaO_log2_log_2 + 3, 2)
mwrite("u8", luaO_log2_log_2 + 4, 3)
mwrite("u8", luaO_log2_log_2 + 5, 3)
mwrite("u8", luaO_log2_log_2 + 6, 3)
mwrite("u8", luaO_log2_log_2 + 7, 3)
mwrite("u8", luaO_log2_log_2 + 8, 4)
mwrite("u8", luaO_log2_log_2 + 9, 4)
mwrite("u8", luaO_log2_log_2 + 10, 4)
mwrite("u8", luaO_log2_log_2 + 11, 4)
mwrite("u8", luaO_log2_log_2 + 12, 4)
mwrite("u8", luaO_log2_log_2 + 13, 4)
mwrite("u8", luaO_log2_log_2 + 14, 4)
mwrite("u8", luaO_log2_log_2 + 15, 4)
mwrite("u8", luaO_log2_log_2 + 16, 5)
mwrite("u8", luaO_log2_log_2 + 17, 5)
mwrite("u8", luaO_log2_log_2 + 18, 5)
mwrite("u8", luaO_log2_log_2 + 19, 5)
mwrite("u8", luaO_log2_log_2 + 20, 5)
mwrite("u8", luaO_log2_log_2 + 21, 5)
mwrite("u8", luaO_log2_log_2 + 22, 5)
mwrite("u8", luaO_log2_log_2 + 23, 5)
mwrite("u8", luaO_log2_log_2 + 24, 5)
mwrite("u8", luaO_log2_log_2 + 25, 5)
mwrite("u8", luaO_log2_log_2 + 26, 5)
mwrite("u8", luaO_log2_log_2 + 27, 5)
mwrite("u8", luaO_log2_log_2 + 28, 5)
mwrite("u8", luaO_log2_log_2 + 29, 5)
mwrite("u8", luaO_log2_log_2 + 30, 5)
mwrite("u8", luaO_log2_log_2 + 31, 5)
mwrite("u8", luaO_log2_log_2 + 32, 6)
mwrite("u8", luaO_log2_log_2 + 33, 6)
mwrite("u8", luaO_log2_log_2 + 34, 6)
mwrite("u8", luaO_log2_log_2 + 35, 6)
mwrite("u8", luaO_log2_log_2 + 36, 6)
mwrite("u8", luaO_log2_log_2 + 37, 6)
mwrite("u8", luaO_log2_log_2 + 38, 6)
mwrite("u8", luaO_log2_log_2 + 39, 6)
mwrite("u8", luaO_log2_log_2 + 40, 6)
mwrite("u8", luaO_log2_log_2 + 41, 6)
mwrite("u8", luaO_log2_log_2 + 42, 6)
mwrite("u8", luaO_log2_log_2 + 43, 6)
mwrite("u8", luaO_log2_log_2 + 44, 6)
mwrite("u8", luaO_log2_log_2 + 45, 6)
mwrite("u8", luaO_log2_log_2 + 46, 6)
mwrite("u8", luaO_log2_log_2 + 47, 6)
mwrite("u8", luaO_log2_log_2 + 48, 6)
mwrite("u8", luaO_log2_log_2 + 49, 6)
mwrite("u8", luaO_log2_log_2 + 50, 6)
mwrite("u8", luaO_log2_log_2 + 51, 6)
mwrite("u8", luaO_log2_log_2 + 52, 6)
mwrite("u8", luaO_log2_log_2 + 53, 6)
mwrite("u8", luaO_log2_log_2 + 54, 6)
mwrite("u8", luaO_log2_log_2 + 55, 6)
mwrite("u8", luaO_log2_log_2 + 56, 6)
mwrite("u8", luaO_log2_log_2 + 57, 6)
mwrite("u8", luaO_log2_log_2 + 58, 6)
mwrite("u8", luaO_log2_log_2 + 59, 6)
mwrite("u8", luaO_log2_log_2 + 60, 6)
mwrite("u8", luaO_log2_log_2 + 61, 6)
mwrite("u8", luaO_log2_log_2 + 62, 6)
mwrite("u8", luaO_log2_log_2 + 63, 6)
mwrite("u8", luaO_log2_log_2 + 64, 7)
mwrite("u8", luaO_log2_log_2 + 65, 7)
mwrite("u8", luaO_log2_log_2 + 66, 7)
mwrite("u8", luaO_log2_log_2 + 67, 7)
mwrite("u8", luaO_log2_log_2 + 68, 7)
mwrite("u8", luaO_log2_log_2 + 69, 7)
mwrite("u8", luaO_log2_log_2 + 70, 7)
mwrite("u8", luaO_log2_log_2 + 71, 7)
mwrite("u8", luaO_log2_log_2 + 72, 7)
mwrite("u8", luaO_log2_log_2 + 73, 7)
mwrite("u8", luaO_log2_log_2 + 74, 7)
mwrite("u8", luaO_log2_log_2 + 75, 7)
mwrite("u8", luaO_log2_log_2 + 76, 7)
mwrite("u8", luaO_log2_log_2 + 77, 7)
mwrite("u8", luaO_log2_log_2 + 78, 7)
mwrite("u8", luaO_log2_log_2 + 79, 7)
mwrite("u8", luaO_log2_log_2 + 80, 7)
mwrite("u8", luaO_log2_log_2 + 81, 7)
mwrite("u8", luaO_log2_log_2 + 82, 7)
mwrite("u8", luaO_log2_log_2 + 83, 7)
mwrite("u8", luaO_log2_log_2 + 84, 7)
mwrite("u8", luaO_log2_log_2 + 85, 7)
mwrite("u8", luaO_log2_log_2 + 86, 7)
mwrite("u8", luaO_log2_log_2 + 87, 7)
mwrite("u8", luaO_log2_log_2 + 88, 7)
mwrite("u8", luaO_log2_log_2 + 89, 7)
mwrite("u8", luaO_log2_log_2 + 90, 7)
mwrite("u8", luaO_log2_log_2 + 91, 7)
mwrite("u8", luaO_log2_log_2 + 92, 7)
mwrite("u8", luaO_log2_log_2 + 93, 7)
mwrite("u8", luaO_log2_log_2 + 94, 7)
mwrite("u8", luaO_log2_log_2 + 95, 7)
mwrite("u8", luaO_log2_log_2 + 96, 7)
mwrite("u8", luaO_log2_log_2 + 97, 7)
mwrite("u8", luaO_log2_log_2 + 98, 7)
mwrite("u8", luaO_log2_log_2 + 99, 7)
mwrite("u8", luaO_log2_log_2 + 100, 7)
mwrite("u8", luaO_log2_log_2 + 101, 7)
mwrite("u8", luaO_log2_log_2 + 102, 7)
mwrite("u8", luaO_log2_log_2 + 103, 7)
mwrite("u8", luaO_log2_log_2 + 104, 7)
mwrite("u8", luaO_log2_log_2 + 105, 7)
mwrite("u8", luaO_log2_log_2 + 106, 7)
mwrite("u8", luaO_log2_log_2 + 107, 7)
mwrite("u8", luaO_log2_log_2 + 108, 7)
mwrite("u8", luaO_log2_log_2 + 109, 7)
mwrite("u8", luaO_log2_log_2 + 110, 7)
mwrite("u8", luaO_log2_log_2 + 111, 7)
mwrite("u8", luaO_log2_log_2 + 112, 7)
mwrite("u8", luaO_log2_log_2 + 113, 7)
mwrite("u8", luaO_log2_log_2 + 114, 7)
mwrite("u8", luaO_log2_log_2 + 115, 7)
mwrite("u8", luaO_log2_log_2 + 116, 7)
mwrite("u8", luaO_log2_log_2 + 117, 7)
mwrite("u8", luaO_log2_log_2 + 118, 7)
mwrite("u8", luaO_log2_log_2 + 119, 7)
mwrite("u8", luaO_log2_log_2 + 120, 7)
mwrite("u8", luaO_log2_log_2 + 121, 7)
mwrite("u8", luaO_log2_log_2 + 122, 7)
mwrite("u8", luaO_log2_log_2 + 123, 7)
mwrite("u8", luaO_log2_log_2 + 124, 7)
mwrite("u8", luaO_log2_log_2 + 125, 7)
mwrite("u8", luaO_log2_log_2 + 126, 7)
mwrite("u8", luaO_log2_log_2 + 127, 7)
mwrite("u8", luaO_log2_log_2 + 128, 8)
mwrite("u8", luaO_log2_log_2 + 129, 8)
mwrite("u8", luaO_log2_log_2 + 130, 8)
mwrite("u8", luaO_log2_log_2 + 131, 8)
mwrite("u8", luaO_log2_log_2 + 132, 8)
mwrite("u8", luaO_log2_log_2 + 133, 8)
mwrite("u8", luaO_log2_log_2 + 134, 8)
mwrite("u8", luaO_log2_log_2 + 135, 8)
mwrite("u8", luaO_log2_log_2 + 136, 8)
mwrite("u8", luaO_log2_log_2 + 137, 8)
mwrite("u8", luaO_log2_log_2 + 138, 8)
mwrite("u8", luaO_log2_log_2 + 139, 8)
mwrite("u8", luaO_log2_log_2 + 140, 8)
mwrite("u8", luaO_log2_log_2 + 141, 8)
mwrite("u8", luaO_log2_log_2 + 142, 8)
mwrite("u8", luaO_log2_log_2 + 143, 8)
mwrite("u8", luaO_log2_log_2 + 144, 8)
mwrite("u8", luaO_log2_log_2 + 145, 8)
mwrite("u8", luaO_log2_log_2 + 146, 8)
mwrite("u8", luaO_log2_log_2 + 147, 8)
mwrite("u8", luaO_log2_log_2 + 148, 8)
mwrite("u8", luaO_log2_log_2 + 149, 8)
mwrite("u8", luaO_log2_log_2 + 150, 8)
mwrite("u8", luaO_log2_log_2 + 151, 8)
mwrite("u8", luaO_log2_log_2 + 152, 8)
mwrite("u8", luaO_log2_log_2 + 153, 8)
mwrite("u8", luaO_log2_log_2 + 154, 8)
mwrite("u8", luaO_log2_log_2 + 155, 8)
mwrite("u8", luaO_log2_log_2 + 156, 8)
mwrite("u8", luaO_log2_log_2 + 157, 8)
mwrite("u8", luaO_log2_log_2 + 158, 8)
mwrite("u8", luaO_log2_log_2 + 159, 8)
mwrite("u8", luaO_log2_log_2 + 160, 8)
mwrite("u8", luaO_log2_log_2 + 161, 8)
mwrite("u8", luaO_log2_log_2 + 162, 8)
mwrite("u8", luaO_log2_log_2 + 163, 8)
mwrite("u8", luaO_log2_log_2 + 164, 8)
mwrite("u8", luaO_log2_log_2 + 165, 8)
mwrite("u8", luaO_log2_log_2 + 166, 8)
mwrite("u8", luaO_log2_log_2 + 167, 8)
mwrite("u8", luaO_log2_log_2 + 168, 8)
mwrite("u8", luaO_log2_log_2 + 169, 8)
mwrite("u8", luaO_log2_log_2 + 170, 8)
mwrite("u8", luaO_log2_log_2 + 171, 8)
mwrite("u8", luaO_log2_log_2 + 172, 8)
mwrite("u8", luaO_log2_log_2 + 173, 8)
mwrite("u8", luaO_log2_log_2 + 174, 8)
mwrite("u8", luaO_log2_log_2 + 175, 8)
mwrite("u8", luaO_log2_log_2 + 176, 8)
mwrite("u8", luaO_log2_log_2 + 177, 8)
mwrite("u8", luaO_log2_log_2 + 178, 8)
mwrite("u8", luaO_log2_log_2 + 179, 8)
mwrite("u8", luaO_log2_log_2 + 180, 8)
mwrite("u8", luaO_log2_log_2 + 181, 8)
mwrite("u8", luaO_log2_log_2 + 182, 8)
mwrite("u8", luaO_log2_log_2 + 183, 8)
mwrite("u8", luaO_log2_log_2 + 184, 8)
mwrite("u8", luaO_log2_log_2 + 185, 8)
mwrite("u8", luaO_log2_log_2 + 186, 8)
mwrite("u8", luaO_log2_log_2 + 187, 8)
mwrite("u8", luaO_log2_log_2 + 188, 8)
mwrite("u8", luaO_log2_log_2 + 189, 8)
mwrite("u8", luaO_log2_log_2 + 190, 8)
mwrite("u8", luaO_log2_log_2 + 191, 8)
mwrite("u8", luaO_log2_log_2 + 192, 8)
mwrite("u8", luaO_log2_log_2 + 193, 8)
mwrite("u8", luaO_log2_log_2 + 194, 8)
mwrite("u8", luaO_log2_log_2 + 195, 8)
mwrite("u8", luaO_log2_log_2 + 196, 8)
mwrite("u8", luaO_log2_log_2 + 197, 8)
mwrite("u8", luaO_log2_log_2 + 198, 8)
mwrite("u8", luaO_log2_log_2 + 199, 8)
mwrite("u8", luaO_log2_log_2 + 200, 8)
mwrite("u8", luaO_log2_log_2 + 201, 8)
mwrite("u8", luaO_log2_log_2 + 202, 8)
mwrite("u8", luaO_log2_log_2 + 203, 8)
mwrite("u8", luaO_log2_log_2 + 204, 8)
mwrite("u8", luaO_log2_log_2 + 205, 8)
mwrite("u8", luaO_log2_log_2 + 206, 8)
mwrite("u8", luaO_log2_log_2 + 207, 8)
mwrite("u8", luaO_log2_log_2 + 208, 8)
mwrite("u8", luaO_log2_log_2 + 209, 8)
mwrite("u8", luaO_log2_log_2 + 210, 8)
mwrite("u8", luaO_log2_log_2 + 211, 8)
mwrite("u8", luaO_log2_log_2 + 212, 8)
mwrite("u8", luaO_log2_log_2 + 213, 8)
mwrite("u8", luaO_log2_log_2 + 214, 8)
mwrite("u8", luaO_log2_log_2 + 215, 8)
mwrite("u8", luaO_log2_log_2 + 216, 8)
mwrite("u8", luaO_log2_log_2 + 217, 8)
mwrite("u8", luaO_log2_log_2 + 218, 8)
mwrite("u8", luaO_log2_log_2 + 219, 8)
mwrite("u8", luaO_log2_log_2 + 220, 8)
mwrite("u8", luaO_log2_log_2 + 221, 8)
mwrite("u8", luaO_log2_log_2 + 222, 8)
mwrite("u8", luaO_log2_log_2 + 223, 8)
mwrite("u8", luaO_log2_log_2 + 224, 8)
mwrite("u8", luaO_log2_log_2 + 225, 8)
mwrite("u8", luaO_log2_log_2 + 226, 8)
mwrite("u8", luaO_log2_log_2 + 227, 8)
mwrite("u8", luaO_log2_log_2 + 228, 8)
mwrite("u8", luaO_log2_log_2 + 229, 8)
mwrite("u8", luaO_log2_log_2 + 230, 8)
mwrite("u8", luaO_log2_log_2 + 231, 8)
mwrite("u8", luaO_log2_log_2 + 232, 8)
mwrite("u8", luaO_log2_log_2 + 233, 8)
mwrite("u8", luaO_log2_log_2 + 234, 8)
mwrite("u8", luaO_log2_log_2 + 235, 8)
mwrite("u8", luaO_log2_log_2 + 236, 8)
mwrite("u8", luaO_log2_log_2 + 237, 8)
mwrite("u8", luaO_log2_log_2 + 238, 8)
mwrite("u8", luaO_log2_log_2 + 239, 8)
mwrite("u8", luaO_log2_log_2 + 240, 8)
mwrite("u8", luaO_log2_log_2 + 241, 8)
mwrite("u8", luaO_log2_log_2 + 242, 8)
mwrite("u8", luaO_log2_log_2 + 243, 8)
mwrite("u8", luaO_log2_log_2 + 244, 8)
mwrite("u8", luaO_log2_log_2 + 245, 8)
mwrite("u8", luaO_log2_log_2 + 246, 8)
mwrite("u8", luaO_log2_log_2 + 247, 8)
mwrite("u8", luaO_log2_log_2 + 248, 8)
mwrite("u8", luaO_log2_log_2 + 249, 8)
mwrite("u8", luaO_log2_log_2 + 250, 8)
mwrite("u8", luaO_log2_log_2 + 251, 8)
mwrite("u8", luaO_log2_log_2 + 252, 8)
mwrite("u8", luaO_log2_log_2 + 253, 8)
mwrite("u8", luaO_log2_log_2 + 254, 8)
mwrite("u8", luaO_log2_log_2 + 255, 8)
mwrite("u8", _str_1 + 0, 40)
mwrite("u8", _str_1 + 1, 110)
mwrite("u8", _str_1 + 2, 117)
mwrite("u8", _str_1 + 3, 108)
mwrite("u8", _str_1 + 4, 108)
mwrite("u8", _str_1 + 5, 41)
mwrite("u8", _str_2 + 0, 37)
mwrite("u8", _str_2 + 1, 112)
mwrite("u8", _str_3 + 0, 37)
mwrite("u8", _str_5 + 0, 10)
mwrite("u8", _str_5 + 1, 13)
mwrite("u8", _str_6 + 0, 91)
mwrite("u8", _str_6 + 1, 115)
mwrite("u8", _str_6 + 2, 116)
mwrite("u8", _str_6 + 3, 114)
mwrite("u8", _str_6 + 4, 105)
mwrite("u8", _str_6 + 5, 110)
mwrite("u8", _str_6 + 6, 103)
mwrite("u8", _str_6 + 7, 32)
mwrite("u8", _str_6 + 8, 34)
mwrite("u8", _str_7 + 0, 34)
mwrite("u8", _str_7 + 1, 93)
