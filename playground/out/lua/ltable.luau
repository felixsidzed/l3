--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 10635
local _str_1 = _mglobals + 10654
local _str_2 = _mglobals + 10673
local dummynode_ = _mglobals + 10696
local _str_4 = _mglobals + 10736

-- i32 (ptr, ptr, ptr)
function luaH_next(a0: ptr, a1: ptr, a2: ptr): number
	local v0: ptr, v1: number, v2: number, v3: number, v4: number, v5: boolean, v6: boolean, v7: boolean, v8: ptr, v9: number, v10: boolean, v11: number, v12: boolean, v13: ptr, v14: ptr, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17lo: number, v17hi: number, v18: ptr, v19: ptr, v20: number, v21: ptr, v22: number, v23: number, v24: number, v25: number, v26: number, v27: number, v28lo: number, v28hi: number, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: number, v35: ptr, v36: number, v37: number, v38: number, v39: number, v40: number, v41lo: number, v41hi: number, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: ptr, v47: number, v48: number, v49: number, v50: number, v51: number, v52lo: number, v52hi: number, v53: ptr, v54: ptr, v55: ptr, v56: ptr, v57lo: number, v57hi: number, v58: number, v59: ptr, v60: number, v61: number, v62: number, v63: number, v64: number, v65: number, v66lo: number, v66hi: number, v67: ptr, v68: ptr, v69: ptr, v70: ptr, v71lo: number, v71hi: number, v72: number, v73: ptr, v74: number, v75: number, v76: number, v77: number, v78: number, v79: number, v80lo: number, v80hi: number, v81: ptr, v82: ptr, v83: ptr, v84: ptr, v85: number, v86: boolean, v87: ptr, v88: number, v89: boolean, v90: number, v91: boolean, v92: ptr, v93: ptr, v94: boolean, v95: ptr, v96: ptr, v97lo: number, v97hi: number, v98lo: number, v98hi: number, v99lo: number, v99hi: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a2 + 8)
			v1 = mread("u32", v0)
			if v1 == 0 then
				__v[216] = 4294967295
				_dispatchPc = 19
			elseif v1 == 3 then
				_dispatchPc = 4
			elseif v1 == 2 then
				_dispatchPc = 3
			elseif v1 == 4 then
				_dispatchPc = 2
			elseif v1 == 1 then
				_dispatchPc = 1
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 1 then
			v43 = (a1 + 32)
			v44 = mread("ptr", v43)
			v45 = mread("u32", a2)
			v46 = (a1 + 11)
			v47 = mread("u8", v46)
			v48 = v47
			v49 = bit32.band(bit32.lshift(4294967295, v48), 4294967295)
			v50 = bit32.bxor(v49, 4294967295)
			v51 = bit32.band(v45, v50)
			v52lo, v52hi = v51, 0
			v53 = (v44 + (bit32.bxor(v52lo, 2147483648) - 2147483648) * 40)
			v82 = v53
			_dispatchPc = 11
		elseif _dispatchPc == 2 then
			v30 = (a1 + 32)
			v31 = mread("ptr", v30)
			v32 = mread("ptr", a2)
			v33 = (v32 + 12)
			v34 = mread("u32", v33)
			v35 = (a1 + 11)
			v36 = mread("u8", v35)
			v37 = v36
			v38 = bit32.band(bit32.lshift(4294967295, v37), 4294967295)
			v39 = bit32.bxor(v38, 4294967295)
			v40 = bit32.band(v34, v39)
			v41lo, v41hi = v40, 0
			v42 = (v31 + (bit32.bxor(v41lo, 2147483648) - 2147483648) * 40)
			v82 = v42
			_dispatchPc = 11
		elseif _dispatchPc == 3 then
			v54 = (a1 + 32)
			v55 = mread("ptr", v54)
			v56 = mread("ptr", a2)
			v57lo, v57hi = v56, 0
			v58 = bit32.band(v57lo, 4294967295)
			v59 = (a1 + 11)
			v60 = mread("u8", v59)
			v61 = v60
			v62 = bit32.band(bit32.lshift(4294967295, v61), 4294967295)
			v63 = bit32.bxor(v62, 4294967295)
			v64 = bit32.bor(v63, 1)
			v65 = (v58 % v64)
			v66lo, v66hi = v65, 0
			v67 = (v55 + (bit32.bxor(v66lo, 2147483648) - 2147483648) * 40)
			v82 = v67
			_dispatchPc = 11
		elseif _dispatchPc == 4 then
			v2 = mread("f64", a2)
			v3 = bit32.band(bit32.band(v2), 4294967295)
			v4 = (bit32.bxor(v3, 2147483648) - 2147483648)
			v5 = (v2 == v4)
			v6 = ((bit32.bxor(v3, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			v7 = (v6 and v5)
			if v7 then
				_dispatchPc = 5
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 5 then
			v8 = (a1 + 56)
			v9 = mread("u32", v8)
			v10 = ((bit32.bxor(v9, 2147483648) - 2147483648) < (bit32.bxor(v3, 2147483648) - 2147483648))
			if v10 then
				_dispatchPc = 7
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v11 = bit32.band((v3 + 4294967295), 4294967295)
			__v[216] = v11
			_dispatchPc = 19
		elseif _dispatchPc == 7 then
			v12 = (v2 == 0.0)
			if v12 then
				_dispatchPc = 9
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v15lo, v15hi = string.unpack("<I4I4", string.pack("<d", v2))
			v16lo, v16hi = _i64_lshr(v15lo, v15hi, 32)
			v17lo, v17hi = bit32.band(v16lo + v15lo, 0xFFFFFFFF), bit32.band(v16hi + v15hi + (v16lo + v15lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v18 = (a1 + 32)
			v19 = mread("ptr", v18)
			v20 = bit32.band(v17lo, 4294967295)
			v21 = (a1 + 11)
			v22 = mread("u8", v21)
			v23 = v22
			v24 = bit32.band(bit32.lshift(4294967295, v23), 4294967295)
			v25 = bit32.bxor(v24, 4294967295)
			v26 = bit32.bor(v25, 1)
			v27 = (v20 % v26)
			v28lo, v28hi = v27, 0
			v29 = (v19 + (bit32.bxor(v28lo, 2147483648) - 2147483648) * 40)
			v82 = v29
			_dispatchPc = 11
		elseif _dispatchPc == 9 then
			v13 = (a1 + 32)
			v14 = mread("ptr", v13)
			v82 = v14
			_dispatchPc = 11
		elseif _dispatchPc == 10 then
			v68 = (a1 + 32)
			v69 = mread("ptr", v68)
			v70 = mread("ptr", a2)
			v71lo, v71hi = v70, 0
			v72 = bit32.band(v71lo, 4294967295)
			v73 = (a1 + 11)
			v74 = mread("u8", v73)
			v75 = v74
			v76 = bit32.band(bit32.lshift(4294967295, v75), 4294967295)
			v77 = bit32.bxor(v76, 4294967295)
			v78 = bit32.bor(v77, 1)
			v79 = (v72 % v78)
			v80lo, v80hi = v79, 0
			v81 = (v69 + (bit32.bxor(v80lo, 2147483648) - 2147483648) * 40)
			v82 = v81
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v83 = v82
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v84 = (v83 + 16)
			v85 = luaO_rawequalObj(v84, a2)
			v86 = (v85 == 0)
			if v86 then
				_dispatchPc = 13
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 13 then
			v87 = (v83 + 24)
			v88 = mread("u32", v87)
			v89 = (v88 == 11)
			if v89 then
				_dispatchPc = 14
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 14 then
			v90 = mread("u32", v0)
			v91 = ((bit32.bxor(v90, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if v91 then
				_dispatchPc = 15
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 15 then
			v92 = mread("ptr", v84)
			v93 = mread("ptr", a2)
			v94 = (v92 == v93)
			if v94 then
				_dispatchPc = 18
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			__v[210] = (v83 + 32)
			__v[212] = mread("ptr", __v[210])
			__v[214] = (__v[212] == 0)
			if __v[214] then
				_dispatchPc = 17
			else
				v83 = __v[212]
				_dispatchPc = 12
			end
		elseif _dispatchPc == 17 then
			luaG_runerror(a0, _str_2)
			__v[216] = 0
			_dispatchPc = 19
		elseif _dispatchPc == 18 then
			v95 = (a1 + 32)
			v96 = mread("ptr", v95)
			v97lo, v97hi = v83, 0
			v98lo, v98hi = v96, 0
			v99lo, v99hi = bit32.band(v97lo - v98lo, 0xFFFFFFFF), bit32.band(v97hi - v98hi - (v97lo < v98lo and 1 or 0), 0xFFFFFFFF)
			__v[200], __v[201] = _i64_sdiv(v99lo, v99hi, 40, 0)
			__v[202] = bit32.band(__v[200], 4294967295)
			__v[204] = (a1 + 56)
			__v[206] = mread("u32", __v[204])
			__v[208] = bit32.band((__v[206] + __v[202]), 4294967295)
			__v[216] = __v[208]
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			__v[218] = (a1 + 56)
			__v[220] = mread("u32", __v[218])
			__v[222] = (a1 + 24)
			__v[224], __v[225] = __v[216], bit32.arshift(__v[216], 31)
			__v[226], __v[227] = __v[220], bit32.arshift(__v[220], 31)
			__v[228] = bit32.band((__v[216] + 1), 4294967295)
			__v[230] = bit32.band((__v[228] - __v[220]), 4294967295)
			__v[232], __v[233] = bit32.band(__v[224] + 1, 0xFFFFFFFF), bit32.band(__v[225] + 0 + (__v[224] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[234] = (bit32.bxor(__v[233], 0x80000000) < bit32.bxor(__v[227], 0x80000000) or (bit32.bxor(__v[233], 0x80000000) == bit32.bxor(__v[227], 0x80000000) and __v[232] < __v[226]))
			if __v[234] then
				_dispatchPc = 20
			else
				__v[272], __v[274], __v[275] = __v[230], __v[232], __v[233]
				_dispatchPc = 24
			end
		elseif _dispatchPc == 20 then
			__v[236] = mread("ptr", __v[222])
			__v[244], __v[245], __v[246], __v[247], __v[248] = __v[232], __v[233], __v[224], __v[225], __v[230]
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			__v[250] = (__v[236] + (bit32.bxor(__v[244], 2147483648) - 2147483648) * 16)
			__v[252] = (__v[250] + 8)
			__v[254] = mread("u32", __v[252])
			__v[256] = (__v[254] == 0)
			if __v[256] then
				_dispatchPc = 23
			else
				_dispatchPc = 22
			end
		elseif _dispatchPc == 22 then
			__v[258] = bit32.band(__v[246], 4294967295)
			__v[260] = bit32.band((__v[258] + 2), 4294967295)
			__v[262] = (bit32.bxor(__v[260], 2147483648) - 2147483648)
			mwrite("f64", a2, __v[262])
			mwrite("u32", v0, 3)
			__v[264] = mread("ptr", __v[222])
			__v[266] = (__v[264] + (bit32.bxor(__v[244], 2147483648) - 2147483648) * 16)
			__v[268] = (a2 + 16)
			__v[270], __v[271] = mread("u32", __v[266]), mread("u32", (__v[266] + 4))
			mwrite("u32", __v[268], __v[270])
			mwrite("u32", (__v[268] + 4), __v[271])
			__v[328] = __v[266]
			_dispatchPc = 28
		elseif _dispatchPc == 23 then
			__v[238] = bit32.band((__v[248] + 1), 4294967295)
			__v[240], __v[241] = bit32.band(__v[244] + 1, 0xFFFFFFFF), bit32.band(__v[245] + 0 + (__v[244] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[242] = (bit32.bxor(__v[241], 0x80000000) < bit32.bxor(__v[227], 0x80000000) or (bit32.bxor(__v[241], 0x80000000) == bit32.bxor(__v[227], 0x80000000) and __v[240] < __v[226]))
			if __v[242] then
				__v[244], __v[245], __v[246], __v[247], __v[248] = __v[240], __v[241], __v[244], __v[245], __v[238]
				_dispatchPc = 21
			else
				__v[272], __v[274], __v[275] = __v[238], __v[240], __v[241]
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			__v[276] = bit32.band(__v[274], 4294967295)
			__v[278] = bit32.band((__v[276] - __v[220]), 4294967295)
			__v[280] = (a1 + 11)
			__v[282] = mread("u8", __v[280])
			__v[284] = __v[282]
			__v[286] = bit32.band(bit32.lshift(1, __v[284]), 4294967295)
			__v[288] = ((bit32.bxor(__v[278], 2147483648) - 2147483648) < (bit32.bxor(__v[286], 2147483648) - 2147483648))
			if __v[288] then
				_dispatchPc = 25
			else
				__v[336] = 0
				_dispatchPc = 30
			end
		elseif _dispatchPc == 25 then
			__v[290] = (a1 + 32)
			__v[292] = mread("ptr", __v[290])
			__v[294], __v[295] = __v[272], 0
			__v[302], __v[303] = __v[294], __v[295]
			_dispatchPc = 26
		elseif _dispatchPc == 26 then
			__v[304] = (__v[292] + (bit32.bxor(__v[302], 2147483648) - 2147483648) * 40)
			__v[306] = (__v[304] + 8)
			__v[308] = mread("u32", __v[306])
			__v[310] = (__v[308] == 0)
			if __v[310] then
				_dispatchPc = 29
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 27 then
			__v[312] = (__v[304] + 16)
			__v[314], __v[315] = mread("u32", __v[312]), mread("u32", (__v[312] + 4))
			mwrite("u32", a2, __v[314])
			mwrite("u32", (a2 + 4), __v[315])
			__v[316] = (__v[304] + 24)
			__v[318] = mread("u32", __v[316])
			mwrite("u32", v0, __v[318])
			__v[320] = mread("ptr", __v[290])
			__v[322] = (__v[320] + (bit32.bxor(__v[302], 2147483648) - 2147483648) * 40)
			__v[324] = (a2 + 16)
			__v[326], __v[327] = mread("u32", __v[322]), mread("u32", (__v[322] + 4))
			mwrite("u32", __v[324], __v[326])
			mwrite("u32", (__v[324] + 4), __v[327])
			__v[328] = __v[322]
			_dispatchPc = 28
		elseif _dispatchPc == 28 then
			__v[330] = (__v[328] + 8)
			__v[332] = mread("u32", __v[330])
			__v[334] = (a2 + 24)
			mwrite("u32", __v[334], __v[332])
			__v[336] = 1
			_dispatchPc = 30
		elseif _dispatchPc == 29 then
			__v[296], __v[297] = bit32.band(__v[302] + 1, 0xFFFFFFFF), bit32.band(__v[303] + 0 + (__v[302] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[298] = bit32.band(__v[296], 4294967295)
			__v[300] = ((bit32.bxor(__v[286], 2147483648) - 2147483648) > (bit32.bxor(__v[298], 2147483648) - 2147483648))
			if __v[300] then
				__v[302], __v[303] = __v[296], __v[297]
				_dispatchPc = 26
			else
				__v[336] = 0
				_dispatchPc = 30
			end
		elseif _dispatchPc == 30 then
			return __v[336]
		end
	end
end
_functab[96] = luaH_next
mwrite("u32", _mfunctab + 1756, 96)

-- void (ptr, ptr, i32)
function luaH_resizearray(a0: ptr, a1: ptr, a2: number): unknown
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: number, v5: number, v6: number, v7: number
	v0 = (a1 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 == dummynode_)
	if v2 then
		v7 = 0
	else
		v3 = (a1 + 11)
		v4 = mread("u8", v3)
		v5 = v4
		v6 = bit32.band(bit32.lshift(1, v5), 4294967295)
		v7 = v6
	end
	resize(a0, a1, a2, v7)
	return
end
_functab[534] = luaH_resizearray
mwrite("u32", _mfunctab + 1760, 534)

-- void (ptr, ptr, i32, i32)
function resize(a0: ptr, a1: ptr, a2: number, a3: number): unknown
	local v0: ptr, v1: ptr, v2: number, v3: ptr, v4: number, v5: number, v6: ptr, v7: ptr, v8: boolean, v9: boolean, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: number, v21: boolean, v22lo: number, v22hi: number, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25lo: number, v25hi: number, v26: boolean, v27lo: number, v27hi: number, v28lo: number, v28hi: number, v29: ptr, v30: ptr, v31lo: number, v31hi: number, v32lo: number, v32hi: number, v33: boolean, v34lo: number, v34hi: number, v35lo: number, v35hi: number, v36: boolean, v37lo: number, v37hi: number, v38: ptr, v39: ptr, v40: ptr, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54lo: number, v54hi: number, v55: boolean, v56: boolean, v57: ptr, v58: ptr, v59lo: number, v59hi: number, v60lo: number, v60hi: number, v61: ptr, v62: ptr, v63: ptr, v64: number, v65: boolean, v66lo: number, v66hi: number, v67: number, v68: number, v69: boolean, v70: number, v71: number, v72: boolean, v73: ptr, v74lo: number, v74hi: number, v75lo: number, v75hi: number, v76lo: number, v76hi: number, v77: ptr, v78: number, v79: number, v80: number, v81: number, v82: number, v83: number, v84: number, v85lo: number, v85hi: number, v86: ptr, v87: ptr, v88: ptr, v89: ptr, v90: number, v91: boolean, v92: ptr, v93: number, v94: boolean, v95: ptr, v96: ptr, v97: boolean, v98: ptr, v99: boolean
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 16
			v1 = (a1 + 56)
			v2 = mread("u32", v1)
			v3 = (a1 + 11)
			v4 = mread("u8", v3)
			v5 = v4
			v6 = (a1 + 32)
			v7 = mread("ptr", v6)
			v8 = ((bit32.bxor(a2, 2147483648) - 2147483648) > (bit32.bxor(v2, 2147483648) - 2147483648))
			if v8 then
				_dispatchPc = 1
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 1 then
			v9 = ((bit32.bxor(a2, 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
			if v9 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v17 = luaM_toobig(a0)
			v18 = v17
			_dispatchPc = 4
		elseif _dispatchPc == 3 then
			v10 = (a1 + 24)
			v11 = mread("ptr", v10)
			v12lo, v12hi = v2, bit32.arshift(v2, 31)
			v13lo, v13hi = _i64_shl(v12lo, v12hi, 4)
			v14lo, v14hi = a2, bit32.arshift(a2, 31)
			v15lo, v15hi = _i64_shl(v14lo, v14hi, 4)
			v16 = luaM_realloc_(a0, v11, v13lo, v13hi, v15lo, v15hi)
			v18 = v16
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v19 = (a1 + 24)
			mwrite("ptr", v19, v18)
			v20 = mread("u32", v1)
			v21 = ((bit32.bxor(v20, 2147483648) - 2147483648) < (bit32.bxor(a2, 2147483648) - 2147483648))
			if v21 then
				_dispatchPc = 5
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 5 then
			v22lo, v22hi = v20, bit32.arshift(v20, 31)
			v23lo, v23hi = a2, bit32.arshift(a2, 31)
			v24lo, v24hi = bit32.band(v23lo - v22lo, 0xFFFFFFFF), bit32.band(v23hi - v22hi - (v23lo < v22lo and 1 or 0), 0xFFFFFFFF)
			v25lo, v25hi = bit32.band(v24lo, 7), bit32.band(v24hi, 0)
			v26 = (v25lo == 0 and v25hi == 0)
			if v26 then
				v34lo, v34hi = v22lo, v22hi
				_dispatchPc = 7
			else
				v27lo, v27hi, v28lo, v28hi = v22lo, v22hi, 0, 0
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v29 = (v18 + (bit32.bxor(v27lo, 2147483648) - 2147483648) * 16)
			v30 = (v29 + 8)
			mwrite("u32", v30, 0)
			v31lo, v31hi = bit32.band(v27lo + 1, 0xFFFFFFFF), bit32.band(v27hi + 0 + (v27lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v32lo, v32hi = bit32.band(v28lo + 1, 0xFFFFFFFF), bit32.band(v28hi + 0 + (v28lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v33 = (v32lo == v25lo and v32hi == v25hi)
			if v33 then
				v34lo, v34hi = v31lo, v31hi
				_dispatchPc = 7
			else
				v27lo, v27hi, v28lo, v28hi = v31lo, v31hi, v32lo, v32hi
				_dispatchPc = 6
			end
		elseif _dispatchPc == 7 then
			v35lo, v35hi = bit32.band(v22lo - v23lo, 0xFFFFFFFF), bit32.band(v22hi - v23hi - (v22lo < v23lo and 1 or 0), 0xFFFFFFFF)
			v36 = (v35hi > 4294967295 or (v35hi == 4294967295 and v35lo > 4294967288))
			if v36 then
				_dispatchPc = 9
			else
				v37lo, v37hi = v34lo, v34hi
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v38 = (v18 + (bit32.bxor(v37lo, 2147483648) - 2147483648) * 16)
			v39 = (v38 + 8)
			mwrite("u32", v39, 0)
			v40 = (v18 + (bit32.bxor(v37lo, 2147483648) - 2147483648) * 16)
			v41 = (v40 + 24)
			mwrite("u32", v41, 0)
			v42 = (v18 + (bit32.bxor(v37lo, 2147483648) - 2147483648) * 16)
			v43 = (v42 + 40)
			mwrite("u32", v43, 0)
			v44 = (v18 + (bit32.bxor(v37lo, 2147483648) - 2147483648) * 16)
			v45 = (v44 + 56)
			mwrite("u32", v45, 0)
			v46 = (v18 + (bit32.bxor(v37lo, 2147483648) - 2147483648) * 16)
			v47 = (v46 + 72)
			mwrite("u32", v47, 0)
			v48 = (v18 + (bit32.bxor(v37lo, 2147483648) - 2147483648) * 16)
			v49 = (v48 + 88)
			mwrite("u32", v49, 0)
			v50 = (v18 + (bit32.bxor(v37lo, 2147483648) - 2147483648) * 16)
			v51 = (v50 + 104)
			mwrite("u32", v51, 0)
			v52 = (v18 + (bit32.bxor(v37lo, 2147483648) - 2147483648) * 16)
			v53 = (v52 + 120)
			mwrite("u32", v53, 0)
			v54lo, v54hi = bit32.band(v37lo + 8, 0xFFFFFFFF), bit32.band(v37hi + 0 + (v37lo + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v55 = (v54lo == v23lo and v54hi == v23hi)
			if v55 then
				_dispatchPc = 9
			else
				v37lo, v37hi = v54lo, v54hi
				_dispatchPc = 8
			end
		elseif _dispatchPc == 9 then
			mwrite("u32", v1, a2)
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			setnodevector(a0, a1, a3)
			v56 = ((bit32.bxor(a2, 2147483648) - 2147483648) < (bit32.bxor(v2, 2147483648) - 2147483648))
			if v56 then
				_dispatchPc = 11
			else
				_dispatchPc = 30
			end
		elseif _dispatchPc == 11 then
			mwrite("u32", v1, a2)
			v57 = (a1 + 24)
			v58 = (v0 + 8)
			v59lo, v59hi = a2, bit32.arshift(a2, 31)
			v60lo, v60hi = v59lo, v59hi
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v61 = mread("ptr", v57)
			v62 = (v61 + (bit32.bxor(v60lo, 2147483648) - 2147483648) * 16)
			v63 = (v62 + 8)
			v64 = mread("u32", v63)
			v65 = (v64 == 0)
			v66lo, v66hi = bit32.band(v60lo + 1, 0xFFFFFFFF), bit32.band(v60hi + 0 + (v60lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			if v65 then
				_dispatchPc = 25
			else
				_dispatchPc = 13
			end
		elseif _dispatchPc == 13 then
			v67 = mread("u32", v1)
			v68 = bit32.band(v60lo, 4294967295)
			v69 = (v67 > v68)
			if v69 then
				v98 = v62
				_dispatchPc = 21
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			v70 = bit32.band(v66lo, 4294967295)
			v71 = (bit32.bxor(v70, 2147483648) - 2147483648)
			v72 = (v66lo == 0 and v66hi == 0)
			if v72 then
				_dispatchPc = 16
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 15 then
			v74lo, v74hi = string.unpack("<I4I4", string.pack("<d", v71))
			v75lo, v75hi = _i64_lshr(v74lo, v74hi, 32)
			v76lo, v76hi = bit32.band(v75lo + v74lo, 0xFFFFFFFF), bit32.band(v75hi + v74hi + (v75lo + v74lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v77 = mread("ptr", v6)
			v78 = bit32.band(v76lo, 4294967295)
			v79 = mread("u8", v3)
			v80 = v79
			v81 = bit32.band(bit32.lshift(4294967295, v80), 4294967295)
			v82 = bit32.bxor(v81, 4294967295)
			v83 = bit32.bor(v82, 1)
			v84 = (v78 % v83)
			v85lo, v85hi = v84, 0
			v86 = (v77 + (bit32.bxor(v85lo, 2147483648) - 2147483648) * 40)
			v87 = v86
			_dispatchPc = 17
		elseif _dispatchPc == 16 then
			v73 = mread("ptr", v6)
			v87 = v73
			_dispatchPc = 17
		elseif _dispatchPc == 17 then
			v88 = v87
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			v89 = (v88 + 24)
			v90 = mread("u32", v89)
			v91 = (v90 == 3)
			if v91 then
				_dispatchPc = 19
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 19 then
			v92 = (v88 + 16)
			v93 = mread("f64", v92)
			v94 = (v93 == v71)
			if v94 then
				v98 = v88
				_dispatchPc = 21
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 20 then
			v95 = (v88 + 32)
			v96 = mread("ptr", v95)
			v97 = (v96 == 0)
			if v97 then
				__v[204] = v71
				_dispatchPc = 23
			else
				v88 = v96
				_dispatchPc = 18
			end
		elseif _dispatchPc == 21 then
			v99 = (v98 == luaO_nilobject_)
			if v99 then
				_dispatchPc = 22
			else
				__v[208] = v98
				_dispatchPc = 24
			end
		elseif _dispatchPc == 22 then
			__v[200] = bit32.band(v66lo, 4294967295)
			__v[202] = (bit32.bxor(__v[200], 2147483648) - 2147483648)
			__v[204] = __v[202]
			_dispatchPc = 23
		elseif _dispatchPc == 23 then
			llvm_lifetime_start_p0(v0)
			mwrite("f64", v0, __v[204])
			mwrite("u32", v58, 3)
			__v[206] = newkey(a0, a1, v0)
			llvm_lifetime_end_p0(v0)
			__v[208] = __v[206]
			_dispatchPc = 24
		elseif _dispatchPc == 24 then
			__v[210], __v[211] = mread("u32", v62), mread("u32", (v62 + 4))
			mwrite("u32", __v[208], __v[210])
			mwrite("u32", (__v[208] + 4), __v[211])
			__v[212] = mread("u32", v63)
			__v[214] = (__v[208] + 8)
			mwrite("u32", __v[214], __v[212])
			_dispatchPc = 25
		elseif _dispatchPc == 25 then
			__v[216] = bit32.band(v66lo, 4294967295)
			__v[218] = (v2 == __v[216])
			if __v[218] then
				_dispatchPc = 26
			else
				v60lo, v60hi = v66lo, v66hi
				_dispatchPc = 12
			end
		elseif _dispatchPc == 26 then
			__v[220] = ((bit32.bxor(a2, 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
			if __v[220] then
				_dispatchPc = 28
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 27 then
			__v[232] = luaM_toobig(a0)
			__v[234] = __v[232]
			_dispatchPc = 29
		elseif _dispatchPc == 28 then
			__v[222] = mread("ptr", v57)
			__v[224], __v[225] = v2, bit32.arshift(v2, 31)
			__v[226], __v[227] = _i64_shl(__v[224], __v[225], 4)
			__v[228], __v[229] = _i64_shl(v59lo, v59hi, 4)
			__v[230] = luaM_realloc_(a0, __v[222], __v[226], __v[227], __v[228], __v[229])
			__v[234] = __v[230]
			_dispatchPc = 29
		elseif _dispatchPc == 29 then
			mwrite("ptr", v57, __v[234])
			_dispatchPc = 30
		elseif _dispatchPc == 30 then
			__v[236] = bit32.band(bit32.lshift(1, v5), 4294967295)
			__v[238] = (v4 == 31)
			if __v[238] then
				_dispatchPc = 40
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 31 then
			__v[240] = (a1 + 10)
			__v[242], __v[243] = __v[236], 0
			__v[244], __v[245] = __v[242], __v[243]
			_dispatchPc = 32
		elseif _dispatchPc == 32 then
			__v[246], __v[247] = bit32.band(__v[244] + 4294967295, 0xFFFFFFFF), bit32.band(__v[245] + 4294967295 + (__v[244] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[248], __v[249] = bit32.band(__v[246], 4294967295), bit32.band(__v[247], 0)
			__v[250] = (v7 + (bit32.bxor(__v[248], 2147483648) - 2147483648) * 40)
			__v[252] = (__v[250] + 8)
			__v[254] = mread("u32", __v[252])
			__v[256] = (__v[254] == 0)
			if __v[256] then
				_dispatchPc = 39
			else
				_dispatchPc = 33
			end
		elseif _dispatchPc == 33 then
			__v[258] = (__v[250] + 16)
			__v[260] = luaH_get(a1, __v[258])
			mwrite("u8", __v[240], 0)
			__v[262] = (__v[260] == luaO_nilobject_)
			if __v[262] then
				_dispatchPc = 34
			else
				__v[276] = __v[260]
				_dispatchPc = 38
			end
		elseif _dispatchPc == 34 then
			__v[264] = (__v[250] + 24)
			__v[266] = mread("u32", __v[264])
			if __v[266] == 0 then
				__v[272] = _str
				_dispatchPc = 36
			elseif __v[266] == 3 then
				_dispatchPc = 35
			else
				_dispatchPc = 37
			end
		elseif _dispatchPc == 35 then
			__v[268] = mread("f64", __v[258])
			__v[270] = (__v[268] == __v[268] and 0.0 == 0.0)
			if __v[270] then
				_dispatchPc = 37
			else
				__v[272] = _str_1
				_dispatchPc = 36
			end
		elseif _dispatchPc == 36 then
			luaG_runerror(a0, __v[272])
			_dispatchPc = 37
		elseif _dispatchPc == 37 then
			__v[274] = newkey(a0, a1, __v[258])
			__v[276] = __v[274]
			_dispatchPc = 38
		elseif _dispatchPc == 38 then
			__v[278], __v[279] = mread("u32", __v[250]), mread("u32", (__v[250] + 4))
			mwrite("u32", __v[276], __v[278])
			mwrite("u32", (__v[276] + 4), __v[279])
			__v[280] = mread("u32", __v[252])
			__v[282] = (__v[276] + 8)
			mwrite("u32", __v[282], __v[280])
			_dispatchPc = 39
		elseif _dispatchPc == 39 then
			__v[284] = bit32.band(__v[244], 4294967295)
			__v[286] = ((bit32.bxor(__v[284], 2147483648) - 2147483648) > (bit32.bxor(1, 2147483648) - 2147483648))
			if __v[286] then
				__v[244], __v[245] = __v[246], __v[247]
				_dispatchPc = 32
			else
				_dispatchPc = 40
			end
		elseif _dispatchPc == 40 then
			__v[288] = (v7 == dummynode_)
			if __v[288] then
				_dispatchPc = 42
			else
				_dispatchPc = 41
			end
		elseif _dispatchPc == 41 then
			__v[290], __v[291] = __v[236], bit32.arshift(__v[236], 31)
			__v[292], __v[293] = _i64_mul(__v[290], __v[291], 40, 0)
			__v[294] = luaM_realloc_(a0, v7, __v[292], __v[293], 0, 0)
			_dispatchPc = 42
		elseif _dispatchPc == 42 then
			return
		end
	end
end
_functab[535] = resize
mwrite("u32", _mfunctab + 1764, 535)

-- ptr (ptr, i32, i32)
function luaH_new(a0: ptr, a1: number, a2: number): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: boolean, v8lo: number, v8hi: number, v9lo: number, v9hi: number, v10: ptr, v11: ptr, v12: ptr, v13: number, v14: boolean, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17lo: number, v17hi: number, v18lo: number, v18hi: number, v19: boolean, v20lo: number, v20hi: number, v21lo: number, v21hi: number, v22: ptr, v23: ptr, v24lo: number, v24hi: number, v25lo: number, v25hi: number, v26: boolean, v27lo: number, v27hi: number, v28lo: number, v28hi: number, v29: boolean, v30lo: number, v30hi: number, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: ptr, v40: ptr, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47lo: number, v47hi: number, v48: boolean
	v0 = luaM_realloc_(a0, 0, 0, 0, 64, 0)
	luaC_link(a0, v0, 5)
	v1 = (v0 + 16)
	mwrite("ptr", v1, 0)
	v2 = (v0 + 10)
	mwrite("u8", v2, 255)
	v3 = (v0 + 24)
	mwrite("ptr", v3, 0)
	v4 = (v0 + 56)
	mwrite("u32", v4, 0)
	v5 = (v0 + 11)
	mwrite("u8", v5, 0)
	v6 = (v0 + 32)
	mwrite("ptr", v6, dummynode_)
	v7 = ((bit32.bxor(a1, 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
	if v7 then
		v8lo, v8hi = a1, bit32.arshift(a1, 31)
		v9lo, v9hi = _i64_shl(v8lo, v8hi, 4)
		v10 = luaM_realloc_(a0, 0, 0, 0, v9lo, v9hi)
		v12 = v10
	else
		v11 = luaM_toobig(a0)
		v12 = v11
	end
	mwrite("ptr", v3, v12)
	v13 = mread("u32", v4)
	v14 = ((bit32.bxor(v13, 2147483648) - 2147483648) < (bit32.bxor(a1, 2147483648) - 2147483648))
	if v14 then
		v15lo, v15hi = v13, bit32.arshift(v13, 31)
		v16lo, v16hi = a1, bit32.arshift(a1, 31)
		v17lo, v17hi = bit32.band(v16lo - v15lo, 0xFFFFFFFF), bit32.band(v16hi - v15hi - (v16lo < v15lo and 1 or 0), 0xFFFFFFFF)
		v18lo, v18hi = bit32.band(v17lo, 7), bit32.band(v17hi, 0)
		v19 = (v18lo == 0 and v18hi == 0)
		if v19 then
			v27lo, v27hi = v15lo, v15hi
		else
			v20lo, v20hi, v21lo, v21hi = v15lo, v15hi, 0, 0
			while true do
				v22 = (v12 + (bit32.bxor(v20lo, 2147483648) - 2147483648) * 16)
				v23 = (v22 + 8)
				mwrite("u32", v23, 0)
				v24lo, v24hi = bit32.band(v20lo + 1, 0xFFFFFFFF), bit32.band(v20hi + 0 + (v20lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v25lo, v25hi = bit32.band(v21lo + 1, 0xFFFFFFFF), bit32.band(v21hi + 0 + (v21lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v26 = (v25lo == v18lo and v25hi == v18hi)
				if v26 then
					v27lo, v27hi = v24lo, v24hi
					break
				end
				v20lo, v20hi, v21lo, v21hi = v24lo, v24hi, v25lo, v25hi
			end
		end
		v28lo, v28hi = bit32.band(v15lo - v16lo, 0xFFFFFFFF), bit32.band(v15hi - v16hi - (v15lo < v16lo and 1 or 0), 0xFFFFFFFF)
		v29 = (v28hi > 4294967295 or (v28hi == 4294967295 and v28lo > 4294967288))
		if v29 then
		else
			v30lo, v30hi = v27lo, v27hi
			while true do
				v31 = (v12 + (bit32.bxor(v30lo, 2147483648) - 2147483648) * 16)
				v32 = (v31 + 8)
				mwrite("u32", v32, 0)
				v33 = (v12 + (bit32.bxor(v30lo, 2147483648) - 2147483648) * 16)
				v34 = (v33 + 24)
				mwrite("u32", v34, 0)
				v35 = (v12 + (bit32.bxor(v30lo, 2147483648) - 2147483648) * 16)
				v36 = (v35 + 40)
				mwrite("u32", v36, 0)
				v37 = (v12 + (bit32.bxor(v30lo, 2147483648) - 2147483648) * 16)
				v38 = (v37 + 56)
				mwrite("u32", v38, 0)
				v39 = (v12 + (bit32.bxor(v30lo, 2147483648) - 2147483648) * 16)
				v40 = (v39 + 72)
				mwrite("u32", v40, 0)
				v41 = (v12 + (bit32.bxor(v30lo, 2147483648) - 2147483648) * 16)
				v42 = (v41 + 88)
				mwrite("u32", v42, 0)
				v43 = (v12 + (bit32.bxor(v30lo, 2147483648) - 2147483648) * 16)
				v44 = (v43 + 104)
				mwrite("u32", v44, 0)
				v45 = (v12 + (bit32.bxor(v30lo, 2147483648) - 2147483648) * 16)
				v46 = (v45 + 120)
				mwrite("u32", v46, 0)
				v47lo, v47hi = bit32.band(v30lo + 8, 0xFFFFFFFF), bit32.band(v30hi + 0 + (v30lo + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v48 = (v47lo == v16lo and v47hi == v16hi)
				if v48 then
					break
				end
				v30lo, v30hi = v47lo, v47hi
			end
		end
	end
	mwrite("u32", v4, a1)
	setnodevector(a0, v0, a2)
	return v0
end
_functab[65] = luaH_new
mwrite("u32", _mfunctab + 1768, 65)

-- void (ptr, ptr, i32)
function setnodevector(a0: ptr, a1: ptr, a2: number): unknown
	local v0: boolean, v1: ptr, v2: number, v3: number, v4: number, v5: boolean, v6: boolean, v7: ptr, v8: ptr, v9: number, v10lo: number, v10hi: number, v11lo: number, v11hi: number, v12: ptr, v13: ptr, v14: boolean, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17: boolean, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20lo: number, v20hi: number, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: ptr, v40: ptr, v41lo: number, v41hi: number, v42lo: number, v42hi: number, v43: boolean, v44: boolean, v45lo: number, v45hi: number, v46: boolean, v47lo: number, v47hi: number, v48lo: number, v48hi: number, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54lo: number, v54hi: number, v55lo: number, v55hi: number, v56: boolean, v57: ptr, v58lo: number, v58hi: number, v59lo: number, v59hi: number, v60: ptr, v61: number, v62: ptr, v63: number, v64lo: number, v64hi: number, v65: ptr, v66: ptr, v67: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a2 == 0)
			if v0 then
				_dispatchPc = 13
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v2 = bit32.band((a2 + 4294967295), 4294967295)
			v3 = luaO_log2(v2)
			v4 = bit32.band((v3 + 1), 4294967295)
			v5 = ((bit32.bxor(v3, 2147483648) - 2147483648) > (bit32.bxor(25, 2147483648) - 2147483648))
			if v5 then
				_dispatchPc = 2
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			luaG_runerror(a0, _str_4)
			v6 = (v4 == 31)
			if v6 then
				_dispatchPc = 11
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v9 = bit32.band(bit32.lshift(1, v4), 4294967295)
			v10lo, v10hi = v9, bit32.arshift(v9, 31)
			v11lo, v11hi = _i64_mul(v10lo, v10hi, 40, 0)
			v12 = luaM_realloc_(a0, 0, 0, 0, v11lo, v11hi)
			v13 = (a1 + 32)
			mwrite("ptr", v13, v12)
			v14 = (v4 == 31)
			if v14 then
				v59lo, v59hi, v60 = 2147483648, 4294967295, v12
				_dispatchPc = 12
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v15lo, v15hi = v9, 0
			v16lo, v16hi = bit32.band(v15lo, 3), bit32.band(v15hi, 0)
			v17 = (v4 < 2)
			if v17 then
				v45lo, v45hi = 0, 0
				_dispatchPc = 8
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v18lo, v18hi = bit32.band(v15lo, 2147483644), bit32.band(v15hi, 0)
			v19lo, v19hi, v20lo, v20hi = 0, 0, 0, 0
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v21 = mread("ptr", v13)
			v22 = (v21 + (bit32.bxor(v19lo, 2147483648) - 2147483648) * 40)
			v23 = (v22 + 32)
			mwrite("ptr", v23, 0)
			v24 = (v22 + 24)
			mwrite("u32", v24, 0)
			v25 = (v22 + 8)
			mwrite("u32", v25, 0)
			v26 = mread("ptr", v13)
			v27 = (v26 + (bit32.bxor(v19lo, 2147483648) - 2147483648) * 40)
			v28 = (v27 + 72)
			mwrite("ptr", v28, 0)
			v29 = (v27 + 64)
			mwrite("u32", v29, 0)
			v30 = (v27 + 48)
			mwrite("u32", v30, 0)
			v31 = mread("ptr", v13)
			v32 = (v31 + (bit32.bxor(v19lo, 2147483648) - 2147483648) * 40)
			v33 = (v32 + 112)
			mwrite("ptr", v33, 0)
			v34 = (v32 + 104)
			mwrite("u32", v34, 0)
			v35 = (v32 + 88)
			mwrite("u32", v35, 0)
			v36 = mread("ptr", v13)
			v37 = (v36 + (bit32.bxor(v19lo, 2147483648) - 2147483648) * 40)
			v38 = (v37 + 152)
			mwrite("ptr", v38, 0)
			v39 = (v37 + 144)
			mwrite("u32", v39, 0)
			v40 = (v37 + 128)
			mwrite("u32", v40, 0)
			v41lo, v41hi = bit32.band(v19lo + 4, 0xFFFFFFFF), bit32.band(v19hi + 0 + (v19lo + 4 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v42lo, v42hi = bit32.band(v20lo + 4, 0xFFFFFFFF), bit32.band(v20hi + 0 + (v20lo + 4 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v43 = (v42lo == v18lo and v42hi == v18hi)
			if v43 then
				_dispatchPc = 7
			else
				v19lo, v19hi, v20lo, v20hi = v41lo, v41hi, v42lo, v42hi
				_dispatchPc = 6
			end
		elseif _dispatchPc == 7 then
			v44 = (v16lo == 0 and v16hi == 0)
			if v44 then
				_dispatchPc = 10
			else
				v45lo, v45hi = v41lo, v41hi
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v46 = (v16lo ~= 0 or v16hi ~= 0)
			llvm_assume(v46)
			v47lo, v47hi, v48lo, v48hi = v45lo, v45hi, 0, 0
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v49 = mread("ptr", v13)
			v50 = (v49 + (bit32.bxor(v47lo, 2147483648) - 2147483648) * 40)
			v51 = (v50 + 32)
			mwrite("ptr", v51, 0)
			v52 = (v50 + 24)
			mwrite("u32", v52, 0)
			v53 = (v50 + 8)
			mwrite("u32", v53, 0)
			v54lo, v54hi = bit32.band(v47lo + 1, 0xFFFFFFFF), bit32.band(v47hi + 0 + (v47lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v55lo, v55hi = bit32.band(v48lo + 1, 0xFFFFFFFF), bit32.band(v48hi + 0 + (v48lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v56 = (v55lo == v16lo and v55hi == v16hi)
			if v56 then
				_dispatchPc = 10
			else
				v47lo, v47hi, v48lo, v48hi = v54lo, v54hi, v55lo, v55hi
				_dispatchPc = 9
			end
		elseif _dispatchPc == 10 then
			v57 = mread("ptr", v13)
			v58lo, v58hi = v9, bit32.arshift(v9, 31)
			v59lo, v59hi, v60 = v58lo, v58hi, v57
			_dispatchPc = 12
		elseif _dispatchPc == 11 then
			v7 = luaM_toobig(a0)
			v8 = (a1 + 32)
			mwrite("ptr", v8, v7)
			v59lo, v59hi, v60 = 2147483648, 4294967295, v7
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v61 = bit32.band(v4, 255)
			v62, v63, v64lo, v64hi = v60, v61, v59lo, v59hi
			_dispatchPc = 14
		elseif _dispatchPc == 13 then
			v1 = (a1 + 32)
			mwrite("ptr", v1, dummynode_)
			v62, v63, v64lo, v64hi = dummynode_, 0, 0, 0
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			v65 = (a1 + 11)
			mwrite("u8", v65, v63)
			v66 = (v62 + (bit32.bxor(v64lo, 2147483648) - 2147483648) * 40)
			v67 = (a1 + 40)
			mwrite("ptr", v67, v66)
			return
		end
	end
end
_functab[536] = setnodevector
mwrite("u32", _mfunctab + 1772, 536)

-- void (ptr, ptr)
function luaH_free(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: number, v5: number, v6: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16: ptr, v17: ptr
	v0 = (a1 + 32)
	v1 = mread("ptr", v0)
	v2 = (v1 == dummynode_)
	if v2 then
	else
		v3 = (a1 + 11)
		v4 = mread("u8", v3)
		v5 = v4
		v6 = bit32.band(bit32.lshift(1, v5), 4294967295)
		v7lo, v7hi = v6, bit32.arshift(v6, 31)
		v8lo, v8hi = _i64_mul(v7lo, v7hi, 40, 0)
		v9 = luaM_realloc_(a0, v1, v8lo, v8hi, 0, 0)
	end
	v10 = (a1 + 24)
	v11 = mread("ptr", v10)
	v12 = (a1 + 56)
	v13 = mread("u32", v12)
	v14lo, v14hi = v13, bit32.arshift(v13, 31)
	v15lo, v15hi = _i64_shl(v14lo, v14hi, 4)
	v16 = luaM_realloc_(a0, v11, v15lo, v15hi, 0, 0)
	v17 = luaM_realloc_(a0, a1, 64, 0, 0, 0)
	return
end
_functab[327] = luaH_free
mwrite("u32", _mfunctab + 1776, 327)

-- ptr (ptr, i32)
function luaH_getnum(a0: ptr, a1: number): ptr
	local v0: number, v1: ptr, v2: number, v3: boolean, v4: ptr, v5: ptr, v6lo: number, v6hi: number, v7: ptr, v8: number, v9: boolean, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15: ptr, v16: ptr, v17: number, v18: ptr, v19: number, v20: number, v21: number, v22: number, v23: number, v24: number, v25lo: number, v25hi: number, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: number, v31: boolean, v32: ptr, v33: number, v34: boolean, v35: ptr, v36: ptr, v37: boolean, v38: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = bit32.band((a1 + 4294967295), 4294967295)
			v1 = (a0 + 56)
			v2 = mread("u32", v1)
			v3 = (v0 < v2)
			if v3 then
				_dispatchPc = 8
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v8 = (bit32.bxor(a1, 2147483648) - 2147483648)
			v9 = (a1 == 0)
			if v9 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v12lo, v12hi = string.unpack("<I4I4", string.pack("<d", v8))
			v13lo, v13hi = _i64_lshr(v12lo, v12hi, 32)
			v14lo, v14hi = bit32.band(v13lo + v12lo, 0xFFFFFFFF), bit32.band(v13hi + v12hi + (v13lo + v12lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v15 = (a0 + 32)
			v16 = mread("ptr", v15)
			v17 = bit32.band(v14lo, 4294967295)
			v18 = (a0 + 11)
			v19 = mread("u8", v18)
			v20 = v19
			v21 = bit32.band(bit32.lshift(4294967295, v20), 4294967295)
			v22 = bit32.bxor(v21, 4294967295)
			v23 = bit32.bor(v22, 1)
			v24 = (v17 % v23)
			v25lo, v25hi = v24, 0
			v26 = (v16 + (bit32.bxor(v25lo, 2147483648) - 2147483648) * 40)
			v27 = v26
			_dispatchPc = 4
		elseif _dispatchPc == 3 then
			v10 = (a0 + 32)
			v11 = mread("ptr", v10)
			v27 = v11
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v28 = v27
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v29 = (v28 + 24)
			v30 = mread("u32", v29)
			v31 = (v30 == 3)
			if v31 then
				_dispatchPc = 6
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 6 then
			v32 = (v28 + 16)
			v33 = mread("f64", v32)
			v34 = (v33 == v8)
			if v34 then
				v38 = v28
				_dispatchPc = 9
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v35 = (v28 + 32)
			v36 = mread("ptr", v35)
			v37 = (v36 == 0)
			if v37 then
				v38 = luaO_nilobject_
				_dispatchPc = 9
			else
				v28 = v36
				_dispatchPc = 5
			end
		elseif _dispatchPc == 8 then
			v4 = (a0 + 24)
			v5 = mread("ptr", v4)
			v6lo, v6hi = v0, bit32.arshift(v0, 31)
			v7 = (v5 + (bit32.bxor(v6lo, 2147483648) - 2147483648) * 16)
			v38 = v7
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			return v38
		end
	end
end
_functab[63] = luaH_getnum
mwrite("u32", _mfunctab + 1780, 63)

-- ptr (ptr, ptr)
function luaH_getstr(a0: ptr, a1: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: ptr, v5: number, v6: number, v7: number, v8: number, v9: number, v10lo: number, v10hi: number, v11: ptr, v12: ptr, v13: ptr, v14: number, v15: boolean, v16: ptr, v17: ptr, v18: boolean, v19: ptr, v20: ptr, v21: boolean, v22: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 32)
			v1 = mread("ptr", v0)
			v2 = (a1 + 12)
			v3 = mread("u32", v2)
			v4 = (a0 + 11)
			v5 = mread("u8", v4)
			v6 = v5
			v7 = bit32.band(bit32.lshift(4294967295, v6), 4294967295)
			v8 = bit32.bxor(v7, 4294967295)
			v9 = bit32.band(v3, v8)
			v10lo, v10hi = v9, 0
			v11 = (v1 + (bit32.bxor(v10lo, 2147483648) - 2147483648) * 40)
			v12 = v11
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			v13 = (v12 + 24)
			v14 = mread("u32", v13)
			v15 = (v14 == 4)
			if v15 then
				_dispatchPc = 2
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v16 = (v12 + 16)
			v17 = mread("ptr", v16)
			v18 = (v17 == a1)
			if v18 then
				v22 = v12
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v19 = (v12 + 32)
			v20 = mread("ptr", v19)
			v21 = (v20 == 0)
			if v21 then
				v22 = luaO_nilobject_
				_dispatchPc = 4
			else
				v12 = v20
				_dispatchPc = 1
			end
		elseif _dispatchPc == 4 then
			return v22
		end
	end
end
_functab[537] = luaH_getstr
mwrite("u32", _mfunctab + 1784, 537)

-- ptr (ptr, ptr)
function luaH_get(a0: ptr, a1: ptr): ptr
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: ptr, v8: number, v9: number, v10: number, v11: number, v12: number, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: ptr, v17: number, v18: boolean, v19: ptr, v20: ptr, v21: boolean, v22: ptr, v23: ptr, v24: boolean, v25: number, v26: number, v27: number, v28: boolean, v29: number, v30: ptr, v31: number, v32: boolean, v33: ptr, v34: ptr, v35lo: number, v35hi: number, v36: ptr, v37: boolean, v38: ptr, v39: ptr, v40lo: number, v40hi: number, v41lo: number, v41hi: number, v42lo: number, v42hi: number, v43: ptr, v44: ptr, v45: number, v46: ptr, v47: number, v48: number, v49: number, v50: number, v51: number, v52: number, v53lo: number, v53hi: number, v54: ptr, v55: ptr, v56: ptr, v57: ptr, v58: number, v59: boolean, v60: ptr, v61: number, v62: boolean, v63: ptr, v64: ptr, v65: boolean, v66: boolean, v67: ptr, v68: ptr, v69lo: number, v69hi: number, v70lo: number, v70hi: number, v71lo: number, v71hi: number, v72: ptr, v73: ptr, v74: number, v75: ptr, v76: number, v77: number, v78: number, v79: number, v80: number, v81: number, v82lo: number, v82hi: number, v83: ptr, v84: ptr, v85: ptr, v86: number, v87: ptr, v88: number, v89: number, v90: number, v91: number, v92: number, v93lo: number, v93hi: number, v94: ptr, v95: ptr, v96: ptr, v97: ptr, v98lo: number, v98hi: number, v99: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a1 + 8)
			v1 = mread("u32", v0)
			if v1 == 0 then
				__v[262] = luaO_nilobject_
				_dispatchPc = 24
			elseif v1 == 4 then
				_dispatchPc = 16
			elseif v1 == 3 then
				_dispatchPc = 3
			elseif v1 == 1 then
				_dispatchPc = 2
			elseif v1 == 2 then
				_dispatchPc = 1
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 1 then
			v95 = (a0 + 32)
			v96 = mread("ptr", v95)
			v97 = mread("ptr", a1)
			v98lo, v98hi = v97, 0
			v99 = bit32.band(v98lo, 4294967295)
			__v[200] = (a0 + 11)
			__v[202] = mread("u8", __v[200])
			__v[204] = __v[202]
			__v[206] = bit32.band(bit32.lshift(4294967295, __v[204]), 4294967295)
			__v[208] = bit32.bxor(__v[206], 4294967295)
			__v[210] = bit32.bor(__v[208], 1)
			__v[212] = (v99 % __v[210])
			__v[214], __v[215] = __v[212], 0
			__v[216] = (v96 + (bit32.bxor(__v[214], 2147483648) - 2147483648) * 40)
			__v[246] = __v[216]
			_dispatchPc = 21
		elseif _dispatchPc == 2 then
			v84 = (a0 + 32)
			v85 = mread("ptr", v84)
			v86 = mread("u32", a1)
			v87 = (a0 + 11)
			v88 = mread("u8", v87)
			v89 = v88
			v90 = bit32.band(bit32.lshift(4294967295, v89), 4294967295)
			v91 = bit32.bxor(v90, 4294967295)
			v92 = bit32.band(v86, v91)
			v93lo, v93hi = v92, 0
			v94 = (v85 + (bit32.bxor(v93lo, 2147483648) - 2147483648) * 40)
			__v[246] = v94
			_dispatchPc = 21
		elseif _dispatchPc == 3 then
			v25 = mread("f64", a1)
			v26 = bit32.band(bit32.band(v25), 4294967295)
			v27 = (bit32.bxor(v26, 2147483648) - 2147483648)
			v28 = (v25 == v27)
			if v28 then
				_dispatchPc = 7
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v66 = (v25 == 0.0)
			if v66 then
				_dispatchPc = 6
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v69lo, v69hi = string.unpack("<I4I4", string.pack("<d", v25))
			v70lo, v70hi = _i64_lshr(v69lo, v69hi, 32)
			v71lo, v71hi = bit32.band(v70lo + v69lo, 0xFFFFFFFF), bit32.band(v70hi + v69hi + (v70lo + v69lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v72 = (a0 + 32)
			v73 = mread("ptr", v72)
			v74 = bit32.band(v71lo, 4294967295)
			v75 = (a0 + 11)
			v76 = mread("u8", v75)
			v77 = v76
			v78 = bit32.band(bit32.lshift(4294967295, v77), 4294967295)
			v79 = bit32.bxor(v78, 4294967295)
			v80 = bit32.bor(v79, 1)
			v81 = (v74 % v80)
			v82lo, v82hi = v81, 0
			v83 = (v73 + (bit32.bxor(v82lo, 2147483648) - 2147483648) * 40)
			__v[246] = v83
			_dispatchPc = 21
		elseif _dispatchPc == 6 then
			v67 = (a0 + 32)
			v68 = mread("ptr", v67)
			__v[246] = v68
			_dispatchPc = 21
		elseif _dispatchPc == 7 then
			v29 = bit32.band((v26 + 4294967295), 4294967295)
			v30 = (a0 + 56)
			v31 = mread("u32", v30)
			v32 = (v29 < v31)
			if v32 then
				_dispatchPc = 15
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v37 = (v26 == 0)
			if v37 then
				_dispatchPc = 10
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v40lo, v40hi = string.unpack("<I4I4", string.pack("<d", v27))
			v41lo, v41hi = _i64_lshr(v40lo, v40hi, 32)
			v42lo, v42hi = bit32.band(v41lo + v40lo, 0xFFFFFFFF), bit32.band(v41hi + v40hi + (v41lo + v40lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v43 = (a0 + 32)
			v44 = mread("ptr", v43)
			v45 = bit32.band(v42lo, 4294967295)
			v46 = (a0 + 11)
			v47 = mread("u8", v46)
			v48 = v47
			v49 = bit32.band(bit32.lshift(4294967295, v48), 4294967295)
			v50 = bit32.bxor(v49, 4294967295)
			v51 = bit32.bor(v50, 1)
			v52 = (v45 % v51)
			v53lo, v53hi = v52, 0
			v54 = (v44 + (bit32.bxor(v53lo, 2147483648) - 2147483648) * 40)
			v55 = v54
			_dispatchPc = 11
		elseif _dispatchPc == 10 then
			v38 = (a0 + 32)
			v39 = mread("ptr", v38)
			v55 = v39
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v56 = v55
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v57 = (v56 + 24)
			v58 = mread("u32", v57)
			v59 = (v58 == 3)
			if v59 then
				_dispatchPc = 13
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 13 then
			v60 = (v56 + 16)
			v61 = mread("f64", v60)
			v62 = (v61 == v27)
			if v62 then
				__v[262] = v56
				_dispatchPc = 24
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			v63 = (v56 + 32)
			v64 = mread("ptr", v63)
			v65 = (v64 == 0)
			if v65 then
				__v[262] = luaO_nilobject_
				_dispatchPc = 24
			else
				v56 = v64
				_dispatchPc = 12
			end
		elseif _dispatchPc == 15 then
			v33 = (a0 + 24)
			v34 = mread("ptr", v33)
			v35lo, v35hi = v29, bit32.arshift(v29, 31)
			v36 = (v34 + (bit32.bxor(v35lo, 2147483648) - 2147483648) * 16)
			__v[262] = v36
			_dispatchPc = 24
		elseif _dispatchPc == 16 then
			v2 = mread("ptr", a1)
			v3 = (a0 + 32)
			v4 = mread("ptr", v3)
			v5 = (v2 + 12)
			v6 = mread("u32", v5)
			v7 = (a0 + 11)
			v8 = mread("u8", v7)
			v9 = v8
			v10 = bit32.band(bit32.lshift(4294967295, v9), 4294967295)
			v11 = bit32.bxor(v10, 4294967295)
			v12 = bit32.band(v6, v11)
			v13lo, v13hi = v12, 0
			v14 = (v4 + (bit32.bxor(v13lo, 2147483648) - 2147483648) * 40)
			v15 = v14
			_dispatchPc = 17
		elseif _dispatchPc == 17 then
			v16 = (v15 + 24)
			v17 = mread("u32", v16)
			v18 = (v17 == 4)
			if v18 then
				_dispatchPc = 18
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 18 then
			v19 = (v15 + 16)
			v20 = mread("ptr", v19)
			v21 = (v20 == v2)
			if v21 then
				__v[262] = v15
				_dispatchPc = 24
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 19 then
			v22 = (v15 + 32)
			v23 = mread("ptr", v22)
			v24 = (v23 == 0)
			if v24 then
				__v[262] = luaO_nilobject_
				_dispatchPc = 24
			else
				v15 = v23
				_dispatchPc = 17
			end
		elseif _dispatchPc == 20 then
			__v[218] = (a0 + 32)
			__v[220] = mread("ptr", __v[218])
			__v[222] = mread("ptr", a1)
			__v[224], __v[225] = __v[222], 0
			__v[226] = bit32.band(__v[224], 4294967295)
			__v[228] = (a0 + 11)
			__v[230] = mread("u8", __v[228])
			__v[232] = __v[230]
			__v[234] = bit32.band(bit32.lshift(4294967295, __v[232]), 4294967295)
			__v[236] = bit32.bxor(__v[234], 4294967295)
			__v[238] = bit32.bor(__v[236], 1)
			__v[240] = (__v[226] % __v[238])
			__v[242], __v[243] = __v[240], 0
			__v[244] = (__v[220] + (bit32.bxor(__v[242], 2147483648) - 2147483648) * 40)
			__v[246] = __v[244]
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			__v[248] = __v[246]
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			__v[250] = (__v[248] + 16)
			__v[252] = luaO_rawequalObj(__v[250], a1)
			__v[254] = (__v[252] == 0)
			if __v[254] then
				_dispatchPc = 23
			else
				__v[262] = __v[248]
				_dispatchPc = 24
			end
		elseif _dispatchPc == 23 then
			__v[256] = (__v[248] + 32)
			__v[258] = mread("ptr", __v[256])
			__v[260] = (__v[258] == 0)
			if __v[260] then
				__v[262] = luaO_nilobject_
				_dispatchPc = 24
			else
				__v[248] = __v[258]
				_dispatchPc = 22
			end
		elseif _dispatchPc == 24 then
			return __v[262]
		end
	end
end
_functab[61] = luaH_get
mwrite("u32", _mfunctab + 1788, 61)

-- ptr (ptr, ptr, ptr)
function luaH_set(a0: ptr, a1: ptr, a2: ptr): ptr
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: number, v5: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = luaH_get(a1, a2)
			v1 = (a1 + 10)
			mwrite("u8", v1, 0)
			v2 = (v0 == luaO_nilobject_)
			if v2 then
				_dispatchPc = 1
			else
				v9 = v0
				_dispatchPc = 5
			end
		elseif _dispatchPc == 1 then
			v3 = (a2 + 8)
			v4 = mread("u32", v3)
			if v4 == 0 then
				v7 = _str
				_dispatchPc = 3
			elseif v4 == 3 then
				_dispatchPc = 2
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 2 then
			v5 = mread("f64", a2)
			v6 = (v5 == v5 and 0.0 == 0.0)
			if v6 then
				_dispatchPc = 4
			else
				v7 = _str_1
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			luaG_runerror(a0, v7)
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v8 = newkey(a0, a1, a2)
			v9 = v8
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			return v9
		end
	end
end
_functab[72] = luaH_set
mwrite("u32", _mfunctab + 1792, 72)

-- ptr (ptr, ptr, ptr)
function newkey(a0: ptr, a1: ptr, a2: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: number, v9: number, v10: boolean, v11: ptr, v12lo: number, v12hi: number, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15: ptr, v16: number, v17: number, v18: number, v19: number, v20: number, v21: number, v22: number, v23lo: number, v23hi: number, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: number, v29: number, v30: number, v31: number, v32: number, v33: number, v34lo: number, v34hi: number, v35: ptr, v36: ptr, v37: number, v38: number, v39: number, v40: number, v41: number, v42: number, v43lo: number, v43hi: number, v44: ptr, v45: ptr, v46: ptr, v47lo: number, v47hi: number, v48: number, v49: number, v50: number, v51: number, v52: number, v53: number, v54: number, v55lo: number, v55hi: number, v56: ptr, v57: ptr, v58: ptr, v59lo: number, v59hi: number, v60: number, v61: number, v62: number, v63: number, v64: number, v65: number, v66: number, v67lo: number, v67hi: number, v68: ptr, v69: ptr, v70: ptr, v71: ptr, v72: number, v73: boolean, v74: boolean, v75: boolean, v76: ptr, v77: ptr, v78: ptr, v79: boolean, v80: ptr, v81: number, v82: boolean, v83: number, v84lo: number, v84hi: number, v85: number, v86: number, v87: number, v88: boolean, v89: boolean, v90: number, v91: boolean, v92: ptr, v93lo: number, v93hi: number, v94lo: number, v94hi: number, v95lo: number, v95hi: number, v96lo: number, v96hi: number, v97: boolean, v98lo: number, v98hi: number, v99lo: number, v99hi: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 16
			v0 = _msp
			_msp += 108
			v1 = (a2 + 8)
			v2 = (a1 + 32)
			v3 = (a1 + 11)
			v4 = (a1 + 40)
			v5 = (a1 + 56)
			v6 = (a1 + 24)
			v7 = (a1 + 10)
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			v8 = mread("u32", v1)
			if v8 == 3 then
				_dispatchPc = 5
			elseif v8 == 4 then
				_dispatchPc = 4
			elseif v8 == 1 then
				_dispatchPc = 3
			elseif v8 == 2 then
				_dispatchPc = 2
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 2 then
			v45 = mread("ptr", v2)
			v46 = mread("ptr", a2)
			v47lo, v47hi = v46, 0
			v48 = bit32.band(v47lo, 4294967295)
			v49 = mread("u8", v3)
			v50 = v49
			v51 = bit32.band(bit32.lshift(4294967295, v50), 4294967295)
			v52 = bit32.bxor(v51, 4294967295)
			v53 = bit32.bor(v52, 1)
			v54 = (v48 % v53)
			v55lo, v55hi = v54, 0
			v56 = (v45 + (bit32.bxor(v55lo, 2147483648) - 2147483648) * 40)
			v69, v70 = v45, v56
			_dispatchPc = 9
		elseif _dispatchPc == 3 then
			v36 = mread("ptr", v2)
			v37 = mread("u32", a2)
			v38 = mread("u8", v3)
			v39 = v38
			v40 = bit32.band(bit32.lshift(4294967295, v39), 4294967295)
			v41 = bit32.bxor(v40, 4294967295)
			v42 = bit32.band(v37, v41)
			v43lo, v43hi = v42, 0
			v44 = (v36 + (bit32.bxor(v43lo, 2147483648) - 2147483648) * 40)
			v69, v70 = v36, v44
			_dispatchPc = 9
		elseif _dispatchPc == 4 then
			v25 = mread("ptr", v2)
			v26 = mread("ptr", a2)
			v27 = (v26 + 12)
			v28 = mread("u32", v27)
			v29 = mread("u8", v3)
			v30 = v29
			v31 = bit32.band(bit32.lshift(4294967295, v30), 4294967295)
			v32 = bit32.bxor(v31, 4294967295)
			v33 = bit32.band(v28, v32)
			v34lo, v34hi = v33, 0
			v35 = (v25 + (bit32.bxor(v34lo, 2147483648) - 2147483648) * 40)
			v69, v70 = v25, v35
			_dispatchPc = 9
		elseif _dispatchPc == 5 then
			v9 = mread("f64", a2)
			v10 = (v9 == 0.0)
			if v10 then
				_dispatchPc = 7
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v12lo, v12hi = string.unpack("<I4I4", string.pack("<d", v9))
			v13lo, v13hi = _i64_lshr(v12lo, v12hi, 32)
			v14lo, v14hi = bit32.band(v13lo + v12lo, 0xFFFFFFFF), bit32.band(v13hi + v12hi + (v13lo + v12lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v15 = mread("ptr", v2)
			v16 = bit32.band(v14lo, 4294967295)
			v17 = mread("u8", v3)
			v18 = v17
			v19 = bit32.band(bit32.lshift(4294967295, v18), 4294967295)
			v20 = bit32.bxor(v19, 4294967295)
			v21 = bit32.bor(v20, 1)
			v22 = (v16 % v21)
			v23lo, v23hi = v22, 0
			v24 = (v15 + (bit32.bxor(v23lo, 2147483648) - 2147483648) * 40)
			v69, v70 = v15, v24
			_dispatchPc = 9
		elseif _dispatchPc == 7 then
			v11 = mread("ptr", v2)
			v69, v70 = v11, v11
			_dispatchPc = 9
		elseif _dispatchPc == 8 then
			v57 = mread("ptr", v2)
			v58 = mread("ptr", a2)
			v59lo, v59hi = v58, 0
			v60 = bit32.band(v59lo, 4294967295)
			v61 = mread("u8", v3)
			v62 = v61
			v63 = bit32.band(bit32.lshift(4294967295, v62), 4294967295)
			v64 = bit32.bxor(v63, 4294967295)
			v65 = bit32.bor(v64, 1)
			v66 = (v60 % v65)
			v67lo, v67hi = v66, 0
			v68 = (v57 + (bit32.bxor(v67lo, 2147483648) - 2147483648) * 40)
			v69, v70 = v57, v68
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v71 = (v70 + 8)
			v72 = mread("u32", v71)
			v73 = (v72 ~= 0)
			v74 = (v70 == dummynode_)
			v75 = (v74 or v73)
			if v75 then
				_dispatchPc = 10
			else
				__v[650] = v70
				_dispatchPc = 56
			end
		elseif _dispatchPc == 10 then
			v76 = mread("ptr", v4)
			v77 = v76
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v78 = (v77 - 40)
			mwrite("ptr", v4, v78)
			v79 = (v77 > v69)
			if v79 then
				_dispatchPc = 44
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			llvm_lifetime_start_p0(v0)
			llvm_memset_p0_i64(v0, 0, 108, 0, false)
			v83 = mread("u32", v5)
			v84lo, v84hi, v85, v86, v87 = 0, 0, 1, 0, 1
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			v88 = ((bit32.bxor(v87, 2147483648) - 2147483648) > (bit32.bxor(v83, 2147483648) - 2147483648))
			if v88 then
				_dispatchPc = 14
			else
				v90 = v87
				_dispatchPc = 15
			end
		elseif _dispatchPc == 14 then
			v89 = ((bit32.bxor(v85, 2147483648) - 2147483648) > (bit32.bxor(v83, 2147483648) - 2147483648))
			if v89 then
				__v[340] = v86
				_dispatchPc = 24
			else
				v90 = v83
				_dispatchPc = 15
			end
		elseif _dispatchPc == 15 then
			v91 = ((bit32.bxor(v85, 2147483648) - 2147483648) > (bit32.bxor(v90, 2147483648) - 2147483648))
			if v91 then
				__v[322], __v[324] = v85, 0
				_dispatchPc = 23
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v92 = mread("ptr", v6)
			v93lo, v93hi = v85, bit32.arshift(v85, 31)
			v94lo, v94hi = v90, bit32.arshift(v90, 31)
			v95lo, v95hi = bit32.band(v94lo - v93lo, 0xFFFFFFFF), bit32.band(v94hi - v93hi - (v94lo < v93lo and 1 or 0), 0xFFFFFFFF)
			v96lo, v96hi = bit32.band(v95lo + 1, 0xFFFFFFFF), bit32.band(v95hi + 0 + (v95lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v97 = (v96hi < 0 or (v96hi == 0 and v96lo < 8))
			if v97 then
				__v[294], __v[295], __v[296] = v93lo, v93hi, 0
				_dispatchPc = 20
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			v98lo, v98hi = bit32.band(v96lo, 4294967288), bit32.band(v96hi, 4294967295)
			v99lo, v99hi = bit32.band(v98lo + v93lo, 0xFFFFFFFF), bit32.band(v98hi + v93hi + (v98lo + v93lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[200], __v[201], __v[202], __v[204] = 0, 0, {0, 0, 0, 0}, {0, 0, 0, 0}
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			__v[206], __v[207] = bit32.band(__v[200] + v93lo, 0xFFFFFFFF), bit32.band(__v[201] + v93hi + (__v[200] + v93lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[208] = (v92 + (bit32.bxor(__v[206], 2147483648) - 2147483648) * 16)
			__v[210] = (v92 + (bit32.bxor(__v[206], 2147483648) - 2147483648) * 16)
			__v[212] = (v92 + (bit32.bxor(__v[206], 2147483648) - 2147483648) * 16)
			__v[214] = (v92 + (bit32.bxor(__v[206], 2147483648) - 2147483648) * 16)
			__v[216] = (v92 + (bit32.bxor(__v[206], 2147483648) - 2147483648) * 16)
			__v[218] = (v92 + (bit32.bxor(__v[206], 2147483648) - 2147483648) * 16)
			__v[220] = (v92 + (bit32.bxor(__v[206], 2147483648) - 2147483648) * 16)
			__v[222] = (v92 + (bit32.bxor(__v[206], 2147483648) - 2147483648) * 16)
			__v[224] = (__v[208] - 8)
			__v[226] = (__v[210] + 8)
			__v[228] = (__v[212] + 24)
			__v[230] = (__v[214] + 40)
			__v[232] = (__v[216] + 56)
			__v[234] = (__v[218] + 72)
			__v[236] = (__v[220] + 88)
			__v[238] = (__v[222] + 104)
			__v[240] = mread("u32", __v[224])
			__v[242] = mread("u32", __v[226])
			__v[244] = mread("u32", __v[228])
			__v[246] = mread("u32", __v[230])
			__v[248] = table.clone({})
			__v[248][0 + 1] = __v[240]
			__v[250] = table.clone(__v[248])
			__v[250][1 + 1] = __v[242]
			__v[252] = table.clone(__v[250])
			__v[252][2 + 1] = __v[244]
			__v[254] = table.clone(__v[252])
			__v[254][3 + 1] = __v[246]
			__v[256] = mread("u32", __v[232])
			__v[258] = mread("u32", __v[234])
			__v[260] = mread("u32", __v[236])
			__v[262] = mread("u32", __v[238])
			__v[264] = table.clone({})
			__v[264][0 + 1] = __v[256]
			__v[266] = table.clone(__v[264])
			__v[266][1 + 1] = __v[258]
			__v[268] = table.clone(__v[266])
			__v[268][2 + 1] = __v[260]
			__v[270] = table.clone(__v[268])
			__v[270][3 + 1] = __v[262]
			__v[272] = {(__v[254][1] ~= 0), (__v[254][2] ~= 0), (__v[254][3] ~= 0), (__v[254][4] ~= 0)}
			__v[274] = {(__v[270][1] ~= 0), (__v[270][2] ~= 0), (__v[270][3] ~= 0), (__v[270][4] ~= 0)}
			__v[276] = {(__v[272][1] and 1 or 0), (__v[272][2] and 1 or 0), (__v[272][3] and 1 or 0), (__v[272][4] and 1 or 0)}
			__v[278] = {(__v[274][1] and 1 or 0), (__v[274][2] and 1 or 0), (__v[274][3] and 1 or 0), (__v[274][4] and 1 or 0)}
			__v[280] = {bit32.band((__v[202][1] + __v[276][1]), 4294967295), bit32.band((__v[202][2] + __v[276][2]), 4294967295), bit32.band((__v[202][3] + __v[276][3]), 4294967295), bit32.band((__v[202][4] + __v[276][4]), 4294967295)}
			__v[282] = {bit32.band((__v[204][1] + __v[278][1]), 4294967295), bit32.band((__v[204][2] + __v[278][2]), 4294967295), bit32.band((__v[204][3] + __v[278][3]), 4294967295), bit32.band((__v[204][4] + __v[278][4]), 4294967295)}
			__v[284], __v[285] = bit32.band(__v[200] + 8, 0xFFFFFFFF), bit32.band(__v[201] + 0 + (__v[200] + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[286] = (__v[284] == v98lo and __v[285] == v98hi)
			if __v[286] then
				_dispatchPc = 19
			else
				__v[200], __v[201], __v[202], __v[204] = __v[284], __v[285], __v[280], __v[282]
				_dispatchPc = 18
			end
		elseif _dispatchPc == 19 then
			__v[288] = {bit32.band((__v[282][1] + __v[280][1]), 4294967295), bit32.band((__v[282][2] + __v[280][2]), 4294967295), bit32.band((__v[282][3] + __v[280][3]), 4294967295), bit32.band((__v[282][4] + __v[280][4]), 4294967295)}
			__v[290] = llvm_vector_reduce_add_v4i32(__v[288])
			__v[292] = (v96lo == v98lo and v96hi == v98hi)
			if __v[292] then
				__v[318] = __v[290]
				_dispatchPc = 22
			else
				__v[294], __v[295], __v[296] = v99lo, v99hi, __v[290]
				_dispatchPc = 20
			end
		elseif _dispatchPc == 20 then
			__v[298], __v[299], __v[300] = __v[294], __v[295], __v[296]
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			__v[302] = (v92 + (bit32.bxor(__v[298], 2147483648) - 2147483648) * 16)
			__v[304] = (__v[302] - 8)
			__v[306] = mread("u32", __v[304])
			__v[308] = (__v[306] ~= 0)
			__v[310] = (__v[308] and 1 or 0)
			__v[312] = bit32.band((__v[300] + __v[310]), 4294967295)
			__v[314], __v[315] = bit32.band(__v[298] + 1, 0xFFFFFFFF), bit32.band(__v[299] + 0 + (__v[298] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[316] = (__v[298] == v94lo and __v[299] == v94hi)
			if __v[316] then
				__v[318] = __v[312]
				_dispatchPc = 22
			else
				__v[298], __v[299], __v[300] = __v[314], __v[315], __v[312]
				_dispatchPc = 21
			end
		elseif _dispatchPc == 22 then
			__v[320] = bit32.band((v90 + 1), 4294967295)
			__v[322], __v[324] = __v[320], __v[318]
			_dispatchPc = 23
		elseif _dispatchPc == 23 then
			__v[326] = (v0 + (bit32.bxor(v84lo, 2147483648) - 2147483648) * 4)
			__v[328] = mread("u32", __v[326])
			__v[330] = bit32.band((__v[328] + __v[324]), 4294967295)
			mwrite("u32", __v[326], __v[330])
			__v[332] = bit32.band((__v[324] + v86), 4294967295)
			__v[334], __v[335] = bit32.band(v84lo + 1, 0xFFFFFFFF), bit32.band(v84hi + 0 + (v84lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[336] = bit32.band(bit32.lshift(v87, 1), 4294967295)
			__v[338] = (__v[334] == 27 and __v[335] == 0)
			if __v[338] then
				__v[340] = __v[332]
				_dispatchPc = 24
			else
				v84lo, v84hi, v85, v86, v87 = __v[334], __v[335], __v[322], __v[332], __v[336]
				_dispatchPc = 13
			end
		elseif _dispatchPc == 24 then
			__v[342] = mread("u8", v3)
			__v[344] = __v[342]
			__v[346] = bit32.band(bit32.lshift(4294967295, __v[344]), 4294967295)
			__v[348] = bit32.bxor(__v[346], 4294967295)
			__v[350], __v[351] = __v[348], 0
			__v[352], __v[353], __v[354], __v[356] = __v[350], __v[351], 0, 0
			_dispatchPc = 25
		elseif _dispatchPc == 25 then
			__v[358] = mread("ptr", v2)
			__v[360] = (__v[358] + (bit32.bxor(__v[352], 2147483648) - 2147483648) * 40)
			__v[362] = (__v[360] + 8)
			__v[364] = mread("u32", __v[362])
			__v[366] = (__v[364] == 0)
			if __v[366] then
				__v[406], __v[408] = __v[356], __v[354]
				_dispatchPc = 31
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 26 then
			__v[368] = (__v[360] + 24)
			__v[370] = mread("u32", __v[368])
			__v[372] = (__v[370] == 3)
			if __v[372] then
				_dispatchPc = 27
			else
				__v[400] = 0
				_dispatchPc = 30
			end
		elseif _dispatchPc == 27 then
			__v[374] = (__v[360] + 16)
			__v[376] = mread("f64", __v[374])
			__v[378] = bit32.band(bit32.band(__v[376]), 4294967295)
			__v[380] = (bit32.bxor(__v[378], 2147483648) - 2147483648)
			__v[382] = (__v[376] ~= __v[380])
			if __v[382] then
				__v[400] = 0
				_dispatchPc = 30
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 28 then
			__v[384] = bit32.band((__v[378] + 4294967295), 4294967295)
			__v[386] = (__v[384] < 67108864)
			if __v[386] then
				_dispatchPc = 29
			else
				__v[400] = 0
				_dispatchPc = 30
			end
		elseif _dispatchPc == 29 then
			__v[388] = luaO_log2(__v[384])
			__v[390], __v[391] = __v[388], bit32.arshift(__v[388], 31)
			__v[392] = (v0 + (bit32.bxor(__v[390], 2147483648) - 2147483648) * 4)
			__v[394] = (__v[392] + 4)
			__v[396] = mread("u32", __v[394])
			__v[398] = bit32.band((__v[396] + 1), 4294967295)
			mwrite("u32", __v[394], __v[398])
			__v[400] = 1
			_dispatchPc = 30
		elseif _dispatchPc == 30 then
			__v[402] = bit32.band((__v[400] + __v[356]), 4294967295)
			__v[404] = bit32.band((__v[354] + 1), 4294967295)
			__v[406], __v[408] = __v[402], __v[404]
			_dispatchPc = 31
		elseif _dispatchPc == 31 then
			__v[410], __v[411] = bit32.band(__v[352] + 4294967295, 0xFFFFFFFF), bit32.band(__v[353] + 4294967295 + (__v[352] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[412] = (__v[352] == 0 and __v[353] == 0)
			if __v[412] then
				_dispatchPc = 32
			else
				__v[352], __v[353], __v[354], __v[356] = __v[410], __v[411], __v[408], __v[406]
				_dispatchPc = 25
			end
		elseif _dispatchPc == 32 then
			__v[414] = bit32.band((__v[406] + __v[340]), 4294967295)
			__v[416] = mread("u32", v1)
			__v[418] = (__v[416] == 3)
			if __v[418] then
				_dispatchPc = 33
			else
				__v[444] = 0
				_dispatchPc = 36
			end
		elseif _dispatchPc == 33 then
			__v[420] = mread("f64", a2)
			__v[422] = bit32.band(bit32.band(__v[420]), 4294967295)
			__v[424] = (bit32.bxor(__v[422], 2147483648) - 2147483648)
			__v[426] = (__v[420] ~= __v[424])
			if __v[426] then
				__v[444] = 0
				_dispatchPc = 36
			else
				_dispatchPc = 34
			end
		elseif _dispatchPc == 34 then
			__v[428] = bit32.band((__v[422] + 4294967295), 4294967295)
			__v[430] = (__v[428] < 67108864)
			if __v[430] then
				_dispatchPc = 35
			else
				__v[444] = 0
				_dispatchPc = 36
			end
		elseif _dispatchPc == 35 then
			__v[432] = luaO_log2(__v[428])
			__v[434], __v[435] = __v[432], bit32.arshift(__v[432], 31)
			__v[436] = (v0 + (bit32.bxor(__v[434], 2147483648) - 2147483648) * 4)
			__v[438] = (__v[436] + 4)
			__v[440] = mread("u32", __v[438])
			__v[442] = bit32.band((__v[440] + 1), 4294967295)
			mwrite("u32", __v[438], __v[442])
			__v[444] = 1
			_dispatchPc = 36
		elseif _dispatchPc == 36 then
			__v[446] = bit32.band((__v[414] + __v[444]), 4294967295)
			__v[448] = ((bit32.bxor(__v[446], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[448] then
				__v[450], __v[451], __v[452], __v[454], __v[456], __v[458], __v[460] = 0, 0, 0, 0, 0, 0, 1
				_dispatchPc = 37
			else
				__v[490], __v[492] = 0, 0
				_dispatchPc = 39
			end
		elseif _dispatchPc == 37 then
			__v[462] = (v0 + (bit32.bxor(__v[450], 2147483648) - 2147483648) * 4)
			__v[464] = mread("u32", __v[462])
			__v[466] = ((bit32.bxor(__v[464], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			__v[468] = bit32.band((__v[464] + __v[458]), 4294967295)
			__v[470] = ((bit32.bxor(__v[468], 2147483648) - 2147483648) > (bit32.bxor(__v[452], 2147483648) - 2147483648))
			__v[472] = (if __v[466] then __v[468] else __v[458])
			__v[474] = (if __v[466] then __v[470] else false)
			__v[476] = (if __v[474] then __v[468] else __v[456])
			__v[478] = (if __v[474] then __v[460] else __v[454])
			__v[480] = (__v[472] == __v[446])
			if __v[480] then
				__v[490], __v[492] = __v[476], __v[478]
				_dispatchPc = 39
			else
				_dispatchPc = 38
			end
		elseif _dispatchPc == 38 then
			__v[482], __v[483] = bit32.band(__v[450] + 1, 0xFFFFFFFF), bit32.band(__v[451] + 0 + (__v[450] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[484] = bit32.band(bit32.lshift(__v[460], 1), 4294967295)
			__v[486] = bit32.band(__v[460], 2147483647)
			__v[488] = (__v[486] < __v[446])
			if __v[488] then
				__v[450], __v[451], __v[452], __v[454], __v[456], __v[458], __v[460] = __v[482], __v[483], __v[486], __v[478], __v[476], __v[472], __v[484]
				_dispatchPc = 37
			else
				__v[490], __v[492] = __v[476], __v[478]
				_dispatchPc = 39
			end
		elseif _dispatchPc == 39 then
			__v[494] = bit32.band((__v[340] + 1), 4294967295)
			__v[496] = bit32.band((__v[494] + __v[408]), 4294967295)
			__v[498] = bit32.band((__v[496] - __v[490]), 4294967295)
			resize(a0, a1, __v[492], __v[498])
			llvm_lifetime_end_p0(v0)
			__v[500] = luaH_get(a1, a2)
			mwrite("u8", v7, 0)
			__v[502] = (__v[500] == luaO_nilobject_)
			if __v[502] then
				_dispatchPc = 40
			else
				__v[680] = __v[500]
				_dispatchPc = 60
			end
		elseif _dispatchPc == 40 then
			__v[504] = mread("u32", v1)
			if __v[504] == 0 then
				__v[510] = _str
				_dispatchPc = 42
			elseif __v[504] == 3 then
				_dispatchPc = 41
			else
				_dispatchPc = 43
			end
		elseif _dispatchPc == 41 then
			__v[506] = mread("f64", a2)
			__v[508] = (__v[506] == __v[506] and 0.0 == 0.0)
			if __v[508] then
				_dispatchPc = 43
			else
				__v[510] = _str_1
				_dispatchPc = 42
			end
		elseif _dispatchPc == 42 then
			luaG_runerror(a0, __v[510])
			_dispatchPc = 43
		elseif _dispatchPc == 43 then
			_dispatchPc = 1
		elseif _dispatchPc == 44 then
			v80 = (v77 - 16)
			v81 = mread("u32", v80)
			v82 = (v81 == 0)
			if v82 then
				_dispatchPc = 45
			else
				v77 = v78
				_dispatchPc = 11
			end
		elseif _dispatchPc == 45 then
			__v[512] = (v70 + 8)
			__v[514] = (v70 + 16)
			__v[516] = (v70 + 24)
			__v[518] = mread("u32", __v[516])
			if __v[518] == 3 then
				_dispatchPc = 49
			elseif __v[518] == 4 then
				_dispatchPc = 48
			elseif __v[518] == 1 then
				_dispatchPc = 47
			elseif __v[518] == 2 then
				_dispatchPc = 46
			else
				_dispatchPc = 51
			end
		elseif _dispatchPc == 46 then
			__v[584] = mread("ptr", __v[514])
			__v[586], __v[587] = __v[584], 0
			__v[588] = bit32.band(__v[586], 4294967295)
			__v[590] = mread("u8", v3)
			__v[592] = __v[590]
			__v[594] = bit32.band(bit32.lshift(4294967295, __v[592]), 4294967295)
			__v[596] = bit32.bxor(__v[594], 4294967295)
			__v[598] = bit32.bor(__v[596], 1)
			__v[600] = (__v[588] % __v[598])
			__v[602], __v[603] = __v[600], 0
			__v[604] = (v69 + (bit32.bxor(__v[602], 2147483648) - 2147483648) * 40)
			__v[628] = __v[604]
			_dispatchPc = 52
		elseif _dispatchPc == 47 then
			__v[568] = mread("u32", __v[514])
			__v[570] = mread("u8", v3)
			__v[572] = __v[570]
			__v[574] = bit32.band(bit32.lshift(4294967295, __v[572]), 4294967295)
			__v[576] = bit32.bxor(__v[574], 4294967295)
			__v[578] = bit32.band(__v[568], __v[576])
			__v[580], __v[581] = __v[578], 0
			__v[582] = (v69 + (bit32.bxor(__v[580], 2147483648) - 2147483648) * 40)
			__v[628] = __v[582]
			_dispatchPc = 52
		elseif _dispatchPc == 48 then
			__v[548] = mread("ptr", __v[514])
			__v[550] = (__v[548] + 12)
			__v[552] = mread("u32", __v[550])
			__v[554] = mread("u8", v3)
			__v[556] = __v[554]
			__v[558] = bit32.band(bit32.lshift(4294967295, __v[556]), 4294967295)
			__v[560] = bit32.bxor(__v[558], 4294967295)
			__v[562] = bit32.band(__v[552], __v[560])
			__v[564], __v[565] = __v[562], 0
			__v[566] = (v69 + (bit32.bxor(__v[564], 2147483648) - 2147483648) * 40)
			__v[628] = __v[566]
			_dispatchPc = 52
		elseif _dispatchPc == 49 then
			__v[520] = mread("f64", __v[514])
			__v[522] = (__v[520] == 0.0)
			if __v[522] then
				__v[628] = v69
				_dispatchPc = 52
			else
				_dispatchPc = 50
			end
		elseif _dispatchPc == 50 then
			__v[524], __v[525] = string.unpack("<I4I4", string.pack("<d", __v[520]))
			__v[526], __v[527] = _i64_lshr(__v[524], __v[525], 32)
			__v[528], __v[529] = bit32.band(__v[526] + __v[524], 0xFFFFFFFF), bit32.band(__v[527] + __v[525] + (__v[526] + __v[524] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[530] = bit32.band(__v[528], 4294967295)
			__v[532] = mread("u8", v3)
			__v[534] = __v[532]
			__v[536] = bit32.band(bit32.lshift(4294967295, __v[534]), 4294967295)
			__v[538] = bit32.bxor(__v[536], 4294967295)
			__v[540] = bit32.bor(__v[538], 1)
			__v[542] = (__v[530] % __v[540])
			__v[544], __v[545] = __v[542], 0
			__v[546] = (v69 + (bit32.bxor(__v[544], 2147483648) - 2147483648) * 40)
			__v[628] = __v[546]
			_dispatchPc = 52
		elseif _dispatchPc == 51 then
			__v[606] = mread("ptr", __v[514])
			__v[608], __v[609] = __v[606], 0
			__v[610] = bit32.band(__v[608], 4294967295)
			__v[612] = mread("u8", v3)
			__v[614] = __v[612]
			__v[616] = bit32.band(bit32.lshift(4294967295, __v[614]), 4294967295)
			__v[618] = bit32.bxor(__v[616], 4294967295)
			__v[620] = bit32.bor(__v[618], 1)
			__v[622] = (__v[610] % __v[620])
			__v[624], __v[625] = __v[622], 0
			__v[626] = (v69 + (bit32.bxor(__v[624], 2147483648) - 2147483648) * 40)
			__v[628] = __v[626]
			_dispatchPc = 52
		elseif _dispatchPc == 52 then
			__v[630] = (__v[628] == v70)
			if __v[630] then
				_dispatchPc = 55
			else
				__v[632] = __v[628]
				_dispatchPc = 53
			end
		elseif _dispatchPc == 53 then
			__v[634] = (__v[632] + 32)
			__v[636] = mread("ptr", __v[634])
			__v[638] = (__v[636] == v70)
			if __v[638] then
				_dispatchPc = 54
			else
				__v[632] = __v[636]
				_dispatchPc = 53
			end
		elseif _dispatchPc == 54 then
			__v[640] = (__v[632] + 32)
			mwrite("ptr", __v[640], v78)
			llvm_memcpy_p0_p0_i64(v78, v70, 40, 0, false)
			__v[642] = (v70 + 32)
			mwrite("ptr", __v[642], 0)
			mwrite("u32", __v[512], 0)
			__v[650] = v70
			_dispatchPc = 56
		elseif _dispatchPc == 55 then
			__v[644] = (v70 + 32)
			__v[646] = mread("ptr", __v[644])
			__v[648] = (v77 - 8)
			mwrite("ptr", __v[648], __v[646])
			mwrite("ptr", __v[644], v78)
			__v[650] = v78
			_dispatchPc = 56
		elseif _dispatchPc == 56 then
			__v[652] = (__v[650] + 16)
			__v[654], __v[655] = mread("u32", a2), mread("u32", (a2 + 4))
			mwrite("u32", __v[652], __v[654])
			mwrite("u32", (__v[652] + 4), __v[655])
			__v[656] = mread("u32", v1)
			__v[658] = (__v[650] + 24)
			mwrite("u32", __v[658], __v[656])
			__v[660] = ((bit32.bxor(__v[656], 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
			if __v[660] then
				_dispatchPc = 57
			else
				__v[680] = __v[650]
				_dispatchPc = 60
			end
		elseif _dispatchPc == 57 then
			__v[662] = mread("ptr", a2)
			__v[664] = (__v[662] + 9)
			__v[666] = mread("u8", __v[664])
			__v[668] = bit32.band(__v[666], 3)
			__v[670] = (__v[668] == 0)
			if __v[670] then
				__v[680] = __v[650]
				_dispatchPc = 60
			else
				_dispatchPc = 58
			end
		elseif _dispatchPc == 58 then
			__v[672] = (a1 + 9)
			__v[674] = mread("u8", __v[672])
			__v[676] = bit32.band(__v[674], 4)
			__v[678] = (__v[676] == 0)
			if __v[678] then
				__v[680] = __v[650]
				_dispatchPc = 60
			else
				_dispatchPc = 59
			end
		elseif _dispatchPc == 59 then
			luaC_barrierback(a0, a1)
			__v[680] = __v[650]
			_dispatchPc = 60
		elseif _dispatchPc == 60 then
			return __v[680]
		end
	end
end
_functab[538] = newkey
mwrite("u32", _mfunctab + 1796, 538)

-- ptr (ptr, ptr, i32)
function luaH_setnum(a0: ptr, a1: ptr, a2: number): ptr
	local v0: ptr, v1: number, v2: ptr, v3: number, v4: boolean, v5: ptr, v6: ptr, v7lo: number, v7hi: number, v8: ptr, v9: number, v10: boolean, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16: ptr, v17: ptr, v18: number, v19: ptr, v20: number, v21: number, v22: number, v23: number, v24: number, v25: number, v26lo: number, v26hi: number, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: number, v32: boolean, v33: ptr, v34: number, v35: boolean, v36: ptr, v37: ptr, v38: boolean, v39: ptr, v40: boolean, v41: number, v42: number, v43: ptr, v44: ptr, v45: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 16
			v1 = bit32.band((a2 + 4294967295), 4294967295)
			v2 = (a1 + 56)
			v3 = mread("u32", v2)
			v4 = (v1 < v3)
			if v4 then
				_dispatchPc = 8
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v9 = (bit32.bxor(a2, 2147483648) - 2147483648)
			v10 = (a2 == 0)
			if v10 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v13lo, v13hi = string.unpack("<I4I4", string.pack("<d", v9))
			v14lo, v14hi = _i64_lshr(v13lo, v13hi, 32)
			v15lo, v15hi = bit32.band(v14lo + v13lo, 0xFFFFFFFF), bit32.band(v14hi + v13hi + (v14lo + v13lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v16 = (a1 + 32)
			v17 = mread("ptr", v16)
			v18 = bit32.band(v15lo, 4294967295)
			v19 = (a1 + 11)
			v20 = mread("u8", v19)
			v21 = v20
			v22 = bit32.band(bit32.lshift(4294967295, v21), 4294967295)
			v23 = bit32.bxor(v22, 4294967295)
			v24 = bit32.bor(v23, 1)
			v25 = (v18 % v24)
			v26lo, v26hi = v25, 0
			v27 = (v17 + (bit32.bxor(v26lo, 2147483648) - 2147483648) * 40)
			v28 = v27
			_dispatchPc = 4
		elseif _dispatchPc == 3 then
			v11 = (a1 + 32)
			v12 = mread("ptr", v11)
			v28 = v12
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v29 = v28
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v30 = (v29 + 24)
			v31 = mread("u32", v30)
			v32 = (v31 == 3)
			if v32 then
				_dispatchPc = 6
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 6 then
			v33 = (v29 + 16)
			v34 = mread("f64", v33)
			v35 = (v34 == v9)
			if v35 then
				v39 = v29
				_dispatchPc = 9
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v36 = (v29 + 32)
			v37 = mread("ptr", v36)
			v38 = (v37 == 0)
			if v38 then
				v42 = v9
				_dispatchPc = 11
			else
				v29 = v37
				_dispatchPc = 5
			end
		elseif _dispatchPc == 8 then
			v5 = (a1 + 24)
			v6 = mread("ptr", v5)
			v7lo, v7hi = v1, bit32.arshift(v1, 31)
			v8 = (v6 + (bit32.bxor(v7lo, 2147483648) - 2147483648) * 16)
			v39 = v8
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v40 = (v39 == luaO_nilobject_)
			if v40 then
				_dispatchPc = 10
			else
				v45 = v39
				_dispatchPc = 12
			end
		elseif _dispatchPc == 10 then
			v41 = (bit32.bxor(a2, 2147483648) - 2147483648)
			v42 = v41
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			llvm_lifetime_start_p0(v0)
			mwrite("f64", v0, v42)
			v43 = (v0 + 8)
			mwrite("u32", v43, 3)
			v44 = newkey(a0, a1, v0)
			llvm_lifetime_end_p0(v0)
			v45 = v44
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			return v45
		end
	end
end
_functab[75] = luaH_setnum
mwrite("u32", _mfunctab + 1800, 75)

-- ptr (ptr, ptr, ptr)
function luaH_setstr(a0: ptr, a1: ptr, a2: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: ptr, v6: number, v7: number, v8: number, v9: number, v10: number, v11lo: number, v11hi: number, v12: ptr, v13: ptr, v14: ptr, v15: number, v16: boolean, v17: ptr, v18: ptr, v19: boolean, v20: ptr, v21: ptr, v22: boolean, v23: boolean, v24: ptr, v25: ptr, v26: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 16
			v1 = (a1 + 32)
			v2 = mread("ptr", v1)
			v3 = (a2 + 12)
			v4 = mread("u32", v3)
			v5 = (a1 + 11)
			v6 = mread("u8", v5)
			v7 = v6
			v8 = bit32.band(bit32.lshift(4294967295, v7), 4294967295)
			v9 = bit32.bxor(v8, 4294967295)
			v10 = bit32.band(v4, v9)
			v11lo, v11hi = v10, 0
			v12 = (v2 + (bit32.bxor(v11lo, 2147483648) - 2147483648) * 40)
			v13 = v12
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			v14 = (v13 + 24)
			v15 = mread("u32", v14)
			v16 = (v15 == 4)
			if v16 then
				_dispatchPc = 2
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v17 = (v13 + 16)
			v18 = mread("ptr", v17)
			v19 = (v18 == a2)
			if v19 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v20 = (v13 + 32)
			v21 = mread("ptr", v20)
			v22 = (v21 == 0)
			if v22 then
				_dispatchPc = 5
			else
				v13 = v21
				_dispatchPc = 1
			end
		elseif _dispatchPc == 4 then
			v23 = (v13 == luaO_nilobject_)
			if v23 then
				_dispatchPc = 5
			else
				v26 = v13
				_dispatchPc = 6
			end
		elseif _dispatchPc == 5 then
			llvm_lifetime_start_p0(v0)
			mwrite("ptr", v0, a2)
			v24 = (v0 + 8)
			mwrite("u32", v24, 4)
			v25 = newkey(a0, a1, v0)
			llvm_lifetime_end_p0(v0)
			v26 = v25
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			return v26
		end
	end
end
_functab[303] = luaH_setstr
mwrite("u32", _mfunctab + 1804, 303)

-- i32 (ptr)
function luaH_getn(a0: ptr): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: ptr, v5: number, v6lo: number, v6hi: number, v7: ptr, v8: ptr, v9: number, v10: boolean, v11: boolean, v12: number, v13: number, v14: number, v15: number, v16: number, v17lo: number, v17hi: number, v18: ptr, v19: ptr, v20: number, v21: boolean, v22: number, v23: number, v24: number, v25: boolean, v26: ptr, v27: ptr, v28: boolean, v29: number, v30: ptr, v31: ptr, v32: number, v33: number, v34: number, v35: boolean, v36: ptr, v37lo: number, v37hi: number, v38: ptr, v39: number, v40: boolean, v41lo: number, v41hi: number, v42lo: number, v42hi: number, v43lo: number, v43hi: number, v44: number, v45: number, v46: number, v47: number, v48: number, v49: number, v50: number, v51lo: number, v51hi: number, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: number, v57: boolean, v58: ptr, v59: number, v60: boolean, v61: ptr, v62: ptr, v63: boolean, v64: ptr, v65: ptr, v66: number, v67: boolean, v68: number, v69: boolean, v70: number, v71: boolean, v72: number, v73: number, v74: boolean, v75: ptr, v76lo: number, v76hi: number, v77: ptr, v78: number, v79: boolean, v80lo: number, v80hi: number, v81lo: number, v81hi: number, v82lo: number, v82hi: number, v83: number, v84: number, v85: number, v86: number, v87: number, v88: number, v89: number, v90lo: number, v90hi: number, v91: ptr, v92: ptr, v93: ptr, v94: ptr, v95: number, v96: boolean, v97: ptr, v98: number, v99: boolean
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 56)
			v1 = mread("u32", v0)
			v2 = (v1 == 0)
			if v2 then
				_dispatchPc = 4
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v3 = (a0 + 24)
			v4 = mread("ptr", v3)
			v5 = bit32.band((v1 + 4294967295), 4294967295)
			v6lo, v6hi = v5, 0
			v7 = (v4 + (bit32.bxor(v6lo, 2147483648) - 2147483648) * 16)
			v8 = (v7 + 8)
			v9 = mread("u32", v8)
			v10 = (v9 == 0)
			if v10 then
				_dispatchPc = 2
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 2 then
			v11 = (v1 == 1)
			if v11 then
				__v[300] = 0
				_dispatchPc = 35
			else
				v12, v13 = 0, v1
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v14 = bit32.band((v12 + v13), 4294967295)
			v15 = bit32.rshift(v14, 1)
			v16 = bit32.band((v15 + 4294967295), 4294967295)
			v17lo, v17hi = v16, 0
			v18 = (v4 + (bit32.bxor(v17lo, 2147483648) - 2147483648) * 16)
			v19 = (v18 + 8)
			v20 = mread("u32", v19)
			v21 = (v20 == 0)
			v22 = (if v21 then v15 else v13)
			v23 = (if v21 then v12 else v15)
			v24 = bit32.band((v22 - v23), 4294967295)
			v25 = (v24 > 1)
			if v25 then
				v12, v13 = v23, v22
				_dispatchPc = 3
			else
				__v[300] = v23
				_dispatchPc = 35
			end
		elseif _dispatchPc == 4 then
			v26 = (a0 + 32)
			v27 = mread("ptr", v26)
			v28 = (v27 == dummynode_)
			if v28 then
				__v[300] = v1
				_dispatchPc = 35
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v29 = bit32.band((v1 + 1), 4294967295)
			v30 = (a0 + 11)
			v31 = (a0 + 24)
			v32, v33 = v29, v1
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v34 = bit32.band((v32 + 4294967295), 4294967295)
			v35 = (v34 < v1)
			if v35 then
				_dispatchPc = 13
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v39 = (bit32.bxor(v32, 2147483648) - 2147483648)
			v40 = (v32 == 0)
			if v40 then
				v53 = v27
				_dispatchPc = 9
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v41lo, v41hi = string.unpack("<I4I4", string.pack("<d", v39))
			v42lo, v42hi = _i64_lshr(v41lo, v41hi, 32)
			v43lo, v43hi = bit32.band(v42lo + v41lo, 0xFFFFFFFF), bit32.band(v42hi + v41hi + (v42lo + v41lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v44 = bit32.band(v43lo, 4294967295)
			v45 = mread("u8", v30)
			v46 = v45
			v47 = bit32.band(bit32.lshift(4294967295, v46), 4294967295)
			v48 = bit32.bxor(v47, 4294967295)
			v49 = bit32.bor(v48, 1)
			v50 = (v44 % v49)
			v51lo, v51hi = v50, 0
			v52 = (v27 + (bit32.bxor(v51lo, 2147483648) - 2147483648) * 40)
			v53 = v52
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v54 = v53
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			v55 = (v54 + 24)
			v56 = mread("u32", v55)
			v57 = (v56 == 3)
			if v57 then
				_dispatchPc = 11
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 11 then
			v58 = (v54 + 16)
			v59 = mread("f64", v58)
			v60 = (v59 == v39)
			if v60 then
				v64 = v54
				_dispatchPc = 14
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			v61 = (v54 + 32)
			v62 = mread("ptr", v61)
			v63 = (v62 == 0)
			if v63 then
				v64 = luaO_nilobject_
				_dispatchPc = 14
			else
				v54 = v62
				_dispatchPc = 10
			end
		elseif _dispatchPc == 13 then
			v36 = mread("ptr", v31)
			v37lo, v37hi = v34, bit32.arshift(v34, 31)
			v38 = (v36 + (bit32.bxor(v37lo, 2147483648) - 2147483648) * 16)
			v64 = v38
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			v65 = (v64 + 8)
			v66 = mread("u32", v65)
			v67 = (v66 == 0)
			if v67 then
				_dispatchPc = 25
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 15 then
			v70 = bit32.band(bit32.lshift(v32, 1), 4294967295)
			v71 = (v70 > 2147483645)
			if v71 then
				v72 = 1
				_dispatchPc = 16
			else
				v32, v33 = v70, v32
				_dispatchPc = 6
			end
		elseif _dispatchPc == 16 then
			v73 = bit32.band((v72 + 4294967295), 4294967295)
			v74 = (v73 < v1)
			if v74 then
				_dispatchPc = 23
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			v78 = (bit32.bxor(v72, 2147483648) - 2147483648)
			v79 = (v72 == 0)
			if v79 then
				v92 = v27
				_dispatchPc = 19
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			v80lo, v80hi = string.unpack("<I4I4", string.pack("<d", v78))
			v81lo, v81hi = _i64_lshr(v80lo, v80hi, 32)
			v82lo, v82hi = bit32.band(v81lo + v80lo, 0xFFFFFFFF), bit32.band(v81hi + v80hi + (v81lo + v80lo >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v83 = bit32.band(v82lo, 4294967295)
			v84 = mread("u8", v30)
			v85 = v84
			v86 = bit32.band(bit32.lshift(4294967295, v85), 4294967295)
			v87 = bit32.bxor(v86, 4294967295)
			v88 = bit32.bor(v87, 1)
			v89 = (v83 % v88)
			v90lo, v90hi = v89, 0
			v91 = (v27 + (bit32.bxor(v90lo, 2147483648) - 2147483648) * 40)
			v92 = v91
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			v93 = v92
			_dispatchPc = 20
		elseif _dispatchPc == 20 then
			v94 = (v93 + 24)
			v95 = mread("u32", v94)
			v96 = (v95 == 3)
			if v96 then
				_dispatchPc = 21
			else
				_dispatchPc = 22
			end
		elseif _dispatchPc == 21 then
			v97 = (v93 + 16)
			v98 = mread("f64", v97)
			v99 = (v98 == v78)
			if v99 then
				__v[206] = v93
				_dispatchPc = 24
			else
				_dispatchPc = 22
			end
		elseif _dispatchPc == 22 then
			__v[200] = (v93 + 32)
			__v[202] = mread("ptr", __v[200])
			__v[204] = (__v[202] == 0)
			if __v[204] then
				__v[206] = luaO_nilobject_
				_dispatchPc = 24
			else
				v93 = __v[202]
				_dispatchPc = 20
			end
		elseif _dispatchPc == 23 then
			v75 = mread("ptr", v31)
			v76lo, v76hi = v73, bit32.arshift(v73, 31)
			v77 = (v75 + (bit32.bxor(v76lo, 2147483648) - 2147483648) * 16)
			__v[206] = v77
			_dispatchPc = 24
		elseif _dispatchPc == 24 then
			__v[208] = (__v[206] + 8)
			__v[210] = mread("u32", __v[208])
			__v[212] = (__v[210] == 0)
			__v[214] = bit32.band((v72 + 1), 4294967295)
			if __v[212] then
				__v[300] = v73
				_dispatchPc = 35
			else
				v72 = __v[214]
				_dispatchPc = 16
			end
		elseif _dispatchPc == 25 then
			v68 = bit32.band((v32 - v33), 4294967295)
			v69 = (v68 > 1)
			if v69 then
				__v[216], __v[218] = v33, v32
				_dispatchPc = 26
			else
				__v[300] = v33
				_dispatchPc = 35
			end
		elseif _dispatchPc == 26 then
			__v[220] = bit32.band((__v[218] + __v[216]), 4294967295)
			__v[222] = bit32.rshift(__v[220], 1)
			__v[224] = bit32.band((__v[222] + 4294967295), 4294967295)
			__v[226] = (__v[224] < v1)
			if __v[226] then
				_dispatchPc = 33
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 27 then
			__v[234] = __v[222]
			__v[236] = (__v[222] == 0)
			if __v[236] then
				__v[262] = v27
				_dispatchPc = 29
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 28 then
			__v[238], __v[239] = string.unpack("<I4I4", string.pack("<d", __v[234]))
			__v[240], __v[241] = _i64_lshr(__v[238], __v[239], 32)
			__v[242], __v[243] = bit32.band(__v[240] + __v[238], 0xFFFFFFFF), bit32.band(__v[241] + __v[239] + (__v[240] + __v[238] >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[244] = bit32.band(__v[242], 4294967295)
			__v[246] = mread("u8", v30)
			__v[248] = __v[246]
			__v[250] = bit32.band(bit32.lshift(4294967295, __v[248]), 4294967295)
			__v[252] = bit32.bxor(__v[250], 4294967295)
			__v[254] = bit32.bor(__v[252], 1)
			__v[256] = (__v[244] % __v[254])
			__v[258], __v[259] = __v[256], 0
			__v[260] = (v27 + (bit32.bxor(__v[258], 2147483648) - 2147483648) * 40)
			__v[262] = __v[260]
			_dispatchPc = 29
		elseif _dispatchPc == 29 then
			__v[264] = __v[262]
			_dispatchPc = 30
		elseif _dispatchPc == 30 then
			__v[266] = (__v[264] + 24)
			__v[268] = mread("u32", __v[266])
			__v[270] = (__v[268] == 3)
			if __v[270] then
				_dispatchPc = 31
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 31 then
			__v[272] = (__v[264] + 16)
			__v[274] = mread("f64", __v[272])
			__v[276] = (__v[274] == __v[234])
			if __v[276] then
				__v[284] = __v[264]
				_dispatchPc = 34
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 32 then
			__v[278] = (__v[264] + 32)
			__v[280] = mread("ptr", __v[278])
			__v[282] = (__v[280] == 0)
			if __v[282] then
				__v[284] = luaO_nilobject_
				_dispatchPc = 34
			else
				__v[264] = __v[280]
				_dispatchPc = 30
			end
		elseif _dispatchPc == 33 then
			__v[228] = mread("ptr", v31)
			__v[230], __v[231] = __v[224], 0
			__v[232] = (__v[228] + (bit32.bxor(__v[230], 2147483648) - 2147483648) * 16)
			__v[284] = __v[232]
			_dispatchPc = 34
		elseif _dispatchPc == 34 then
			__v[286] = (__v[284] + 8)
			__v[288] = mread("u32", __v[286])
			__v[290] = (__v[288] == 0)
			__v[292] = (if __v[290] then __v[222] else __v[218])
			__v[294] = (if __v[290] then __v[216] else __v[222])
			__v[296] = bit32.band((__v[292] - __v[294]), 4294967295)
			__v[298] = (__v[296] > 1)
			if __v[298] then
				__v[216], __v[218] = __v[294], __v[292]
				_dispatchPc = 26
			else
				__v[300] = __v[294]
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			return __v[300]
		end
	end
end
_functab[37] = luaH_getn
mwrite("u32", _mfunctab + 1808, 37)

mwrite("u8", _str + 0, 116)
mwrite("u8", _str + 1, 97)
mwrite("u8", _str + 2, 98)
mwrite("u8", _str + 3, 108)
mwrite("u8", _str + 4, 101)
mwrite("u8", _str + 5, 32)
mwrite("u8", _str + 6, 105)
mwrite("u8", _str + 7, 110)
mwrite("u8", _str + 8, 100)
mwrite("u8", _str + 9, 101)
mwrite("u8", _str + 10, 120)
mwrite("u8", _str + 11, 32)
mwrite("u8", _str + 12, 105)
mwrite("u8", _str + 13, 115)
mwrite("u8", _str + 14, 32)
mwrite("u8", _str + 15, 110)
mwrite("u8", _str + 16, 105)
mwrite("u8", _str + 17, 108)
mwrite("u8", _str_1 + 0, 116)
mwrite("u8", _str_1 + 1, 97)
mwrite("u8", _str_1 + 2, 98)
mwrite("u8", _str_1 + 3, 108)
mwrite("u8", _str_1 + 4, 101)
mwrite("u8", _str_1 + 5, 32)
mwrite("u8", _str_1 + 6, 105)
mwrite("u8", _str_1 + 7, 110)
mwrite("u8", _str_1 + 8, 100)
mwrite("u8", _str_1 + 9, 101)
mwrite("u8", _str_1 + 10, 120)
mwrite("u8", _str_1 + 11, 32)
mwrite("u8", _str_1 + 12, 105)
mwrite("u8", _str_1 + 13, 115)
mwrite("u8", _str_1 + 14, 32)
mwrite("u8", _str_1 + 15, 78)
mwrite("u8", _str_1 + 16, 97)
mwrite("u8", _str_1 + 17, 78)
mwrite("u8", _str_2 + 0, 105)
mwrite("u8", _str_2 + 1, 110)
mwrite("u8", _str_2 + 2, 118)
mwrite("u8", _str_2 + 3, 97)
mwrite("u8", _str_2 + 4, 108)
mwrite("u8", _str_2 + 5, 105)
mwrite("u8", _str_2 + 6, 100)
mwrite("u8", _str_2 + 7, 32)
mwrite("u8", _str_2 + 8, 107)
mwrite("u8", _str_2 + 9, 101)
mwrite("u8", _str_2 + 10, 121)
mwrite("u8", _str_2 + 11, 32)
mwrite("u8", _str_2 + 12, 116)
mwrite("u8", _str_2 + 13, 111)
mwrite("u8", _str_2 + 14, 32)
mwrite("u8", _str_2 + 15, 39)
mwrite("u8", _str_2 + 16, 110)
mwrite("u8", _str_2 + 17, 101)
mwrite("u8", _str_2 + 18, 120)
mwrite("u8", _str_2 + 19, 116)
mwrite("u8", _str_2 + 20, 39)
mwrite("u8", _str_4 + 0, 116)
mwrite("u8", _str_4 + 1, 97)
mwrite("u8", _str_4 + 2, 98)
mwrite("u8", _str_4 + 3, 108)
mwrite("u8", _str_4 + 4, 101)
mwrite("u8", _str_4 + 5, 32)
mwrite("u8", _str_4 + 6, 111)
mwrite("u8", _str_4 + 7, 118)
mwrite("u8", _str_4 + 8, 101)
mwrite("u8", _str_4 + 9, 114)
mwrite("u8", _str_4 + 10, 102)
mwrite("u8", _str_4 + 11, 108)
mwrite("u8", _str_4 + 12, 111)
mwrite("u8", _str_4 + 13, 119)
