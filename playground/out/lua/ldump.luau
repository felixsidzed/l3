--!native
--!optimize 2

type ptr = number


-- i32 (ptr, ptr, ptr, ptr, i32)
function luaU_dump(a0: ptr, a1: ptr, a2: ptr, a3: ptr, a4: number): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: number
	_msp += (-_msp) % 1
	v0 = _msp
	_msp += 12
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 32
	llvm_lifetime_start_p0(v1)
	mwrite("ptr", v1, a0)
	v2 = (v1 + 8)
	mwrite("ptr", v2, a2)
	v3 = (v1 + 16)
	mwrite("ptr", v3, a3)
	v4 = (v1 + 24)
	mwrite("u32", v4, a4)
	v5 = (v1 + 28)
	llvm_lifetime_start_p0(v0)
	luaU_header(v0)
	v6 = _functab[a2](a0, v0, 12, 0, a3)
	mwrite("u32", v5, v6)
	llvm_lifetime_end_p0(v0)
	DumpFunction(a1, 0, v1)
	v7 = mread("u32", v5)
	llvm_lifetime_end_p0(v1)
	return v7
end
_functab[89] = luaU_dump
mwrite("u32", _mfunctab + 952, 89)

-- void (ptr, ptr, ptr)
function DumpFunction(a0: ptr, a1: ptr, a2: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: boolean, v28: ptr, v29: number, v30: boolean, v31: boolean, v32: boolean, v33: ptr, v34: number, v35: boolean, v36: ptr, v37: ptr, v38: ptr, v39: ptr, v40: ptr, v41: number, v42: number, v43: ptr, v44: ptr, v45lo: number, v45hi: number, v46lo: number, v46hi: number, v47: ptr, v48: number, v49: boolean, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: number, v56: boolean, v57lo: number, v57hi: number, v58: ptr, v59: ptr, v60: ptr, v61: number, v62: number, v63: number, v64: ptr, v65: number, v66: ptr, v67: boolean, v68: ptr, v69: ptr, v70: ptr, v71: ptr, v72: ptr, v73: number, v74: ptr, v75: number, v76: boolean, v77: number, v78: ptr, v79: ptr, v80: ptr, v81: number, v82: ptr, v83: number, v84: boolean, v85: number, v86: ptr, v87: ptr, v88: ptr, v89: ptr, v90: ptr, v91: number, v92: ptr, v93: number, v94: boolean, v95: number, v96: ptr, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 4
			v0 = _msp
			_msp += 4
			_msp += (-_msp) % 1
			v1 = _msp
			_msp += 1
			_msp += (-_msp) % 1
			v2 = _msp
			_msp += 1
			_msp += (-_msp) % 8
			v3 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v4 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v5 = _msp
			_msp += 8
			_msp += (-_msp) % 4
			v6 = _msp
			_msp += 4
			_msp += (-_msp) % 8
			v7 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v8 = _msp
			_msp += 8
			_msp += (-_msp) % 4
			v9 = _msp
			_msp += 4
			_msp += (-_msp) % 4
			v10 = _msp
			_msp += 4
			_msp += (-_msp) % 4
			v11 = _msp
			_msp += 4
			_msp += (-_msp) % 8
			v12 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v13 = _msp
			_msp += 8
			_msp += (-_msp) % 4
			v14 = _msp
			_msp += 4
			_msp += (-_msp) % 4
			v15 = _msp
			_msp += 4
			_msp += (-_msp) % 4
			v16 = _msp
			_msp += 4
			_msp += (-_msp) % 1
			v17 = _msp
			_msp += 1
			_msp += (-_msp) % 1
			v18 = _msp
			_msp += 1
			_msp += (-_msp) % 1
			v19 = _msp
			_msp += 1
			_msp += (-_msp) % 1
			v20 = _msp
			_msp += 1
			_msp += (-_msp) % 4
			v21 = _msp
			_msp += 4
			_msp += (-_msp) % 4
			v22 = _msp
			_msp += 4
			_msp += (-_msp) % 8
			v23 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v24 = _msp
			_msp += 8
			v25 = (a0 + 64)
			v26 = mread("ptr", v25)
			v27 = (v26 == a1)
			if v27 then
				_dispatchPc = 6
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v28 = (a2 + 24)
			v29 = mread("u32", v28)
			v30 = (v29 ~= 0)
			v31 = (v26 == 0)
			v32 = (v31 or v30)
			if v32 then
				_dispatchPc = 6
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v43 = (v26 + 24)
			llvm_lifetime_start_p0(v24)
			v44 = (v26 + 16)
			v45lo, v45hi = mread("u32", v44), mread("u32", (v44 + 4))
			v46lo, v46hi = bit32.band(v45lo + 1, 0xFFFFFFFF), bit32.band(v45hi + 0 + (v45lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v24, v46lo)
			mwrite("u32", (v24 + 4), v46hi)
			v47 = (a2 + 28)
			v48 = mread("u32", v47)
			v49 = (v48 == 0)
			if v49 then
				_dispatchPc = 3
			else
				v62 = v48
				_dispatchPc = 5
			end
		elseif _dispatchPc == 3 then
			v50 = (a2 + 8)
			v51 = mread("ptr", v50)
			v52 = mread("ptr", a2)
			v53 = (a2 + 16)
			v54 = mread("ptr", v53)
			v55 = _functab[v51](v52, v24, 8, 0, v54)
			mwrite("u32", v47, v55)
			v56 = (v55 == 0)
			if v56 then
				_dispatchPc = 4
			else
				v62 = v55
				_dispatchPc = 5
			end
		elseif _dispatchPc == 4 then
			v57lo, v57hi = mread("u32", v24), mread("u32", (v24 + 4))
			v58 = mread("ptr", v50)
			v59 = mread("ptr", a2)
			v60 = mread("ptr", v53)
			v61 = _functab[v58](v59, v43, v57lo, v57hi, v60)
			mwrite("u32", v47, v61)
			v62 = v61
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			llvm_lifetime_end_p0(v24)
			v63 = v62
			_dispatchPc = 9
		elseif _dispatchPc == 6 then
			llvm_lifetime_start_p0(v23)
			mwrite("u32", v23, 0)
			mwrite("u32", (v23 + 4), 0)
			v33 = (a2 + 28)
			v34 = mread("u32", v33)
			v35 = (v34 == 0)
			if v35 then
				_dispatchPc = 7
			else
				v42 = v34
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			v36 = (a2 + 8)
			v37 = mread("ptr", v36)
			v38 = mread("ptr", a2)
			v39 = (a2 + 16)
			v40 = mread("ptr", v39)
			v41 = _functab[v37](v38, v23, 8, 0, v40)
			mwrite("u32", v33, v41)
			v42 = v41
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			llvm_lifetime_end_p0(v23)
			v63 = v42
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v64 = (a0 + 96)
			v65 = mread("u32", v64)
			llvm_lifetime_start_p0(v22)
			mwrite("u32", v22, v65)
			v66 = (a2 + 28)
			v67 = (v63 == 0)
			if v67 then
				_dispatchPc = 11
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			llvm_lifetime_end_p0(v22)
			llvm_lifetime_start_p0(v21)
			v77 = v63
			_dispatchPc = 12
		elseif _dispatchPc == 11 then
			v68 = (a2 + 8)
			v69 = mread("ptr", v68)
			v70 = mread("ptr", a2)
			v71 = (a2 + 16)
			v72 = mread("ptr", v71)
			v73 = _functab[v69](v70, v22, 4, 0, v72)
			mwrite("u32", v66, v73)
			llvm_lifetime_end_p0(v22)
			v74 = (a0 + 100)
			v75 = mread("u32", v74)
			llvm_lifetime_start_p0(v21)
			mwrite("u32", v21, v75)
			v76 = (v73 == 0)
			if v76 then
				_dispatchPc = 13
			else
				v77 = v73
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			llvm_lifetime_end_p0(v21)
			llvm_lifetime_start_p0(v20)
			v85 = v77
			_dispatchPc = 14
		elseif _dispatchPc == 13 then
			v78 = mread("ptr", v68)
			v79 = mread("ptr", a2)
			v80 = mread("ptr", v71)
			v81 = _functab[v78](v79, v21, 4, 0, v80)
			mwrite("u32", v66, v81)
			llvm_lifetime_end_p0(v21)
			v82 = (a0 + 112)
			v83 = mread("u8", v82)
			llvm_lifetime_start_p0(v20)
			mwrite("u8", v20, v83)
			v84 = (v81 == 0)
			if v84 then
				_dispatchPc = 15
			else
				v85 = v81
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			llvm_lifetime_end_p0(v20)
			llvm_lifetime_start_p0(v19)
			v95 = v85
			_dispatchPc = 16
		elseif _dispatchPc == 15 then
			v86 = (a2 + 8)
			v87 = mread("ptr", v86)
			v88 = mread("ptr", a2)
			v89 = (a2 + 16)
			v90 = mread("ptr", v89)
			v91 = _functab[v87](v88, v20, 1, 0, v90)
			mwrite("u32", v66, v91)
			llvm_lifetime_end_p0(v20)
			v92 = (a0 + 113)
			v93 = mread("u8", v92)
			llvm_lifetime_start_p0(v19)
			mwrite("u8", v19, v93)
			v94 = (v91 == 0)
			if v94 then
				_dispatchPc = 17
			else
				v95 = v91
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			llvm_lifetime_end_p0(v19)
			llvm_lifetime_start_p0(v18)
			__v[210] = v95
			_dispatchPc = 18
		elseif _dispatchPc == 17 then
			v96 = (a2 + 8)
			v97 = mread("ptr", v96)
			v98 = mread("ptr", a2)
			v99 = (a2 + 16)
			__v[200] = mread("ptr", v99)
			__v[202] = _functab[v97](v98, v19, 1, 0, __v[200])
			mwrite("u32", v66, __v[202])
			llvm_lifetime_end_p0(v19)
			__v[204] = (a0 + 114)
			__v[206] = mread("u8", __v[204])
			llvm_lifetime_start_p0(v18)
			mwrite("u8", v18, __v[206])
			__v[208] = (__v[202] == 0)
			if __v[208] then
				_dispatchPc = 19
			else
				__v[210] = __v[202]
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			llvm_lifetime_end_p0(v18)
			llvm_lifetime_start_p0(v17)
			__v[230] = __v[210]
			_dispatchPc = 20
		elseif _dispatchPc == 19 then
			__v[212] = (a2 + 8)
			__v[214] = mread("ptr", __v[212])
			__v[216] = mread("ptr", a2)
			__v[218] = (a2 + 16)
			__v[220] = mread("ptr", __v[218])
			__v[222] = _functab[__v[214]](__v[216], v18, 1, 0, __v[220])
			mwrite("u32", v66, __v[222])
			llvm_lifetime_end_p0(v18)
			__v[224] = (a0 + 115)
			__v[226] = mread("u8", __v[224])
			llvm_lifetime_start_p0(v17)
			mwrite("u8", v17, __v[226])
			__v[228] = (__v[222] == 0)
			if __v[228] then
				_dispatchPc = 21
			else
				__v[230] = __v[222]
				_dispatchPc = 20
			end
		elseif _dispatchPc == 20 then
			llvm_lifetime_end_p0(v17)
			llvm_lifetime_start_p0(v16)
			__v[254] = __v[230]
			_dispatchPc = 22
		elseif _dispatchPc == 21 then
			__v[232] = (a2 + 8)
			__v[234] = mread("ptr", __v[232])
			__v[236] = mread("ptr", a2)
			__v[238] = (a2 + 16)
			__v[240] = mread("ptr", __v[238])
			__v[242] = _functab[__v[234]](__v[236], v17, 1, 0, __v[240])
			mwrite("u32", v66, __v[242])
			llvm_lifetime_end_p0(v17)
			__v[244] = (a0 + 24)
			__v[246] = mread("ptr", __v[244])
			__v[248] = (a0 + 80)
			__v[250] = mread("u32", __v[248])
			llvm_lifetime_start_p0(v16)
			mwrite("u32", v16, __v[250])
			__v[252] = (__v[242] == 0)
			if __v[252] then
				_dispatchPc = 23
			else
				__v[254] = __v[242]
				_dispatchPc = 22
			end
		elseif _dispatchPc == 22 then
			llvm_lifetime_end_p0(v16)
			__v[270] = __v[254]
			_dispatchPc = 24
		elseif _dispatchPc == 23 then
			__v[256] = (a2 + 8)
			__v[258] = mread("ptr", __v[256])
			__v[260] = mread("ptr", a2)
			__v[262] = (a2 + 16)
			__v[264] = mread("ptr", __v[262])
			__v[266] = _functab[__v[258]](__v[260], v16, 4, 0, __v[264])
			mwrite("u32", v66, __v[266])
			llvm_lifetime_end_p0(v16)
			__v[268] = (__v[266] == 0)
			if __v[268] then
				_dispatchPc = 25
			else
				__v[270] = __v[266]
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			__v[272] = (a0 + 76)
			__v[274] = mread("u32", __v[272])
			llvm_lifetime_start_p0(v0)
			__v[302], __v[304] = __v[270], __v[274]
			_dispatchPc = 27
		elseif _dispatchPc == 25 then
			__v[276], __v[277] = __v[250], bit32.arshift(__v[250], 31)
			__v[278], __v[279] = _i64_shl(__v[276], __v[277], 2)
			__v[280] = mread("ptr", __v[256])
			__v[282] = mread("ptr", a2)
			__v[284] = mread("ptr", __v[262])
			__v[286] = _functab[__v[280]](__v[282], __v[246], __v[278], __v[279], __v[284])
			mwrite("u32", v66, __v[286])
			__v[288] = (a0 + 76)
			__v[290] = mread("u32", __v[288])
			llvm_lifetime_start_p0(v0)
			mwrite("u32", v0, __v[290])
			__v[292] = (__v[286] == 0)
			if __v[292] then
				_dispatchPc = 26
			else
				__v[302], __v[304] = __v[286], __v[290]
				_dispatchPc = 27
			end
		elseif _dispatchPc == 26 then
			__v[294] = mread("ptr", __v[256])
			__v[296] = mread("ptr", a2)
			__v[298] = mread("ptr", __v[262])
			__v[300] = _functab[__v[294]](__v[296], v0, 4, 0, __v[298])
			mwrite("u32", v66, __v[300])
			__v[302], __v[304] = __v[300], __v[290]
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			llvm_lifetime_end_p0(v0)
			__v[306] = ((bit32.bxor(__v[304], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[306] then
				_dispatchPc = 28
			else
				__v[466] = __v[302]
				_dispatchPc = 47
			end
		elseif _dispatchPc == 28 then
			__v[308] = (a0 + 16)
			__v[310] = (a2 + 8)
			__v[312] = (a2 + 16)
			__v[314], __v[315] = __v[304], 0
			__v[316], __v[318], __v[320], __v[322], __v[324], __v[326], __v[327] = __v[302], __v[302], __v[302], __v[302], __v[302], 0, 0
			_dispatchPc = 29
		elseif _dispatchPc == 29 then
			__v[328] = mread("ptr", __v[308])
			__v[330] = (__v[328] + (bit32.bxor(__v[326], 2147483648) - 2147483648) * 16)
			__v[332] = (__v[330] + 8)
			__v[334] = mread("u32", __v[332])
			llvm_lifetime_start_p0(v1)
			__v[336] = bit32.band(__v[334], 255)
			mwrite("u8", v1, __v[336])
			__v[338] = (__v[324] == 0)
			if __v[338] then
				_dispatchPc = 30
			else
				__v[350], __v[352], __v[354], __v[356], __v[358], __v[360] = __v[316], __v[318], __v[320], __v[322], __v[334], __v[324]
				_dispatchPc = 31
			end
		elseif _dispatchPc == 30 then
			__v[340] = mread("ptr", __v[310])
			__v[342] = mread("ptr", a2)
			__v[344] = mread("ptr", __v[312])
			__v[346] = _functab[__v[340]](__v[342], v1, 1, 0, __v[344])
			mwrite("u32", v66, __v[346])
			__v[348] = mread("u32", __v[332])
			__v[350], __v[352], __v[354], __v[356], __v[358], __v[360] = __v[346], __v[346], __v[346], __v[346], __v[348], __v[346]
			_dispatchPc = 31
		elseif _dispatchPc == 31 then
			llvm_lifetime_end_p0(v1)
			if __v[358] == 4 then
				_dispatchPc = 38
			elseif __v[358] == 1 then
				_dispatchPc = 35
			elseif __v[358] == 3 then
				_dispatchPc = 32
			else
				__v[452], __v[454], __v[456], __v[458], __v[460] = __v[350], __v[352], __v[354], __v[356], __v[360]
				_dispatchPc = 46
			end
		elseif _dispatchPc == 32 then
			__v[382] = mread("f64", __v[330])
			llvm_lifetime_start_p0(v3)
			mwrite("f64", v3, __v[382])
			__v[384] = (__v[356] == 0)
			if __v[384] then
				_dispatchPc = 33
			else
				__v[394], __v[396], __v[398], __v[400] = __v[350], __v[352], __v[354], __v[356]
				_dispatchPc = 34
			end
		elseif _dispatchPc == 33 then
			__v[386] = mread("ptr", __v[310])
			__v[388] = mread("ptr", a2)
			__v[390] = mread("ptr", __v[312])
			__v[392] = _functab[__v[386]](__v[388], v3, 8, 0, __v[390])
			mwrite("u32", v66, __v[392])
			__v[394], __v[396], __v[398], __v[400] = __v[392], __v[392], __v[392], __v[392]
			_dispatchPc = 34
		elseif _dispatchPc == 34 then
			llvm_lifetime_end_p0(v3)
			__v[452], __v[454], __v[456], __v[458], __v[460] = __v[394], __v[396], __v[398], __v[400], __v[400]
			_dispatchPc = 46
		elseif _dispatchPc == 35 then
			__v[362] = mread("u32", __v[330])
			llvm_lifetime_start_p0(v2)
			__v[364] = bit32.band(__v[362], 255)
			mwrite("u8", v2, __v[364])
			__v[366] = (__v[354] == 0)
			if __v[366] then
				_dispatchPc = 36
			else
				__v[376], __v[378], __v[380] = __v[350], __v[352], __v[354]
				_dispatchPc = 37
			end
		elseif _dispatchPc == 36 then
			__v[368] = mread("ptr", __v[310])
			__v[370] = mread("ptr", a2)
			__v[372] = mread("ptr", __v[312])
			__v[374] = _functab[__v[368]](__v[370], v2, 1, 0, __v[372])
			mwrite("u32", v66, __v[374])
			__v[376], __v[378], __v[380] = __v[374], __v[374], __v[374]
			_dispatchPc = 37
		elseif _dispatchPc == 37 then
			llvm_lifetime_end_p0(v2)
			__v[452], __v[454], __v[456], __v[458], __v[460] = __v[376], __v[378], __v[380], __v[380], __v[380]
			_dispatchPc = 46
		elseif _dispatchPc == 38 then
			__v[402] = mread("ptr", __v[330])
			__v[404] = (__v[402] == 0)
			if __v[404] then
				_dispatchPc = 43
			else
				_dispatchPc = 39
			end
		elseif _dispatchPc == 39 then
			__v[418] = (__v[402] + 24)
			llvm_lifetime_start_p0(v5)
			__v[420] = (__v[402] + 16)
			__v[422], __v[423] = mread("u32", __v[420]), mread("u32", (__v[420] + 4))
			__v[424], __v[425] = bit32.band(__v[422] + 1, 0xFFFFFFFF), bit32.band(__v[423] + 0 + (__v[422] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v5, __v[424])
			mwrite("u32", (v5 + 4), __v[425])
			__v[426] = (__v[352] == 0)
			if __v[426] then
				_dispatchPc = 40
			else
				__v[448], __v[450] = __v[350], __v[352]
				_dispatchPc = 42
			end
		elseif _dispatchPc == 40 then
			__v[428] = mread("ptr", __v[310])
			__v[430] = mread("ptr", a2)
			__v[432] = mread("ptr", __v[312])
			__v[434] = _functab[__v[428]](__v[430], v5, 8, 0, __v[432])
			mwrite("u32", v66, __v[434])
			__v[436] = (__v[434] == 0)
			if __v[436] then
				_dispatchPc = 41
			else
				__v[448], __v[450] = __v[434], __v[434]
				_dispatchPc = 42
			end
		elseif _dispatchPc == 41 then
			__v[438], __v[439] = mread("u32", v5), mread("u32", (v5 + 4))
			__v[440] = mread("ptr", __v[310])
			__v[442] = mread("ptr", a2)
			__v[444] = mread("ptr", __v[312])
			__v[446] = _functab[__v[440]](__v[442], __v[418], __v[438], __v[439], __v[444])
			mwrite("u32", v66, __v[446])
			__v[448], __v[450] = __v[446], __v[446]
			_dispatchPc = 42
		elseif _dispatchPc == 42 then
			llvm_lifetime_end_p0(v5)
			__v[452], __v[454], __v[456], __v[458], __v[460] = __v[448], __v[450], __v[450], __v[450], __v[450]
			_dispatchPc = 46
		elseif _dispatchPc == 43 then
			llvm_lifetime_start_p0(v4)
			mwrite("u32", v4, 0)
			mwrite("u32", (v4 + 4), 0)
			__v[406] = (__v[350] == 0)
			if __v[406] then
				_dispatchPc = 44
			else
				__v[416] = __v[350]
				_dispatchPc = 45
			end
		elseif _dispatchPc == 44 then
			__v[408] = mread("ptr", __v[310])
			__v[410] = mread("ptr", a2)
			__v[412] = mread("ptr", __v[312])
			__v[414] = _functab[__v[408]](__v[410], v4, 8, 0, __v[412])
			mwrite("u32", v66, __v[414])
			__v[416] = __v[414]
			_dispatchPc = 45
		elseif _dispatchPc == 45 then
			llvm_lifetime_end_p0(v4)
			__v[452], __v[454], __v[456], __v[458], __v[460] = __v[416], __v[416], __v[416], __v[416], __v[416]
			_dispatchPc = 46
		elseif _dispatchPc == 46 then
			__v[462], __v[463] = bit32.band(__v[326] + 1, 0xFFFFFFFF), bit32.band(__v[327] + 0 + (__v[326] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[464] = (__v[462] == __v[314] and __v[463] == __v[315])
			if __v[464] then
				__v[466] = __v[452]
				_dispatchPc = 47
			else
				__v[316], __v[318], __v[320], __v[322], __v[324], __v[326], __v[327] = __v[452], __v[454], __v[456], __v[458], __v[460], __v[462], __v[463]
				_dispatchPc = 29
			end
		elseif _dispatchPc == 47 then
			__v[468] = (a0 + 88)
			__v[470] = mread("u32", __v[468])
			llvm_lifetime_start_p0(v6)
			mwrite("u32", v6, __v[470])
			__v[472] = (__v[466] == 0)
			if __v[472] then
				_dispatchPc = 48
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 48 then
			__v[474] = (a2 + 8)
			__v[476] = mread("ptr", __v[474])
			__v[478] = mread("ptr", a2)
			__v[480] = (a2 + 16)
			__v[482] = mread("ptr", __v[480])
			__v[484] = _functab[__v[476]](__v[478], v6, 4, 0, __v[482])
			mwrite("u32", v66, __v[484])
			_dispatchPc = 49
		elseif _dispatchPc == 49 then
			llvm_lifetime_end_p0(v6)
			__v[486] = ((bit32.bxor(__v[470], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[486] then
				_dispatchPc = 50
			else
				_dispatchPc = 52
			end
		elseif _dispatchPc == 50 then
			__v[488] = (a0 + 32)
			__v[490], __v[491] = __v[470], 0
			__v[492], __v[493] = 0, 0
			_dispatchPc = 51
		elseif _dispatchPc == 51 then
			__v[494] = mread("ptr", __v[488])
			__v[496] = (__v[494] + (bit32.bxor(__v[492], 2147483648) - 2147483648) * 8)
			__v[498] = mread("ptr", __v[496])
			__v[500] = mread("ptr", v25)
			DumpFunction(__v[498], __v[500], a2)
			__v[502], __v[503] = bit32.band(__v[492] + 1, 0xFFFFFFFF), bit32.band(__v[493] + 0 + (__v[492] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[504] = (__v[502] == __v[490] and __v[503] == __v[491])
			if __v[504] then
				_dispatchPc = 52
			else
				__v[492], __v[493] = __v[502], __v[503]
				_dispatchPc = 51
			end
		elseif _dispatchPc == 52 then
			__v[506] = (a2 + 24)
			__v[508] = mread("u32", __v[506])
			__v[510] = (__v[508] == 0)
			if __v[510] then
				_dispatchPc = 53
			else
				__v[516] = 0
				_dispatchPc = 54
			end
		elseif _dispatchPc == 53 then
			__v[512] = (a0 + 84)
			__v[514] = mread("u32", __v[512])
			__v[516] = __v[514]
			_dispatchPc = 54
		elseif _dispatchPc == 54 then
			__v[518] = (a0 + 40)
			__v[520] = mread("ptr", __v[518])
			llvm_lifetime_start_p0(v15)
			mwrite("u32", v15, __v[516])
			__v[522] = mread("u32", v66)
			__v[524] = (__v[522] == 0)
			if __v[524] then
				_dispatchPc = 56
			else
				_dispatchPc = 55
			end
		elseif _dispatchPc == 55 then
			llvm_lifetime_end_p0(v15)
			__v[552] = __v[522]
			_dispatchPc = 58
		elseif _dispatchPc == 56 then
			__v[526] = (a2 + 8)
			__v[528] = mread("ptr", __v[526])
			__v[530] = mread("ptr", a2)
			__v[532] = (a2 + 16)
			__v[534] = mread("ptr", __v[532])
			__v[536] = _functab[__v[528]](__v[530], v15, 4, 0, __v[534])
			mwrite("u32", v66, __v[536])
			llvm_lifetime_end_p0(v15)
			__v[538] = (__v[536] == 0)
			if __v[538] then
				_dispatchPc = 57
			else
				__v[552] = __v[536]
				_dispatchPc = 58
			end
		elseif _dispatchPc == 57 then
			__v[540], __v[541] = __v[516], bit32.arshift(__v[516], 31)
			__v[542], __v[543] = _i64_shl(__v[540], __v[541], 2)
			__v[544] = mread("ptr", __v[526])
			__v[546] = mread("ptr", a2)
			__v[548] = mread("ptr", __v[532])
			__v[550] = _functab[__v[544]](__v[546], __v[520], __v[542], __v[543], __v[548])
			mwrite("u32", v66, __v[550])
			__v[552] = __v[550]
			_dispatchPc = 58
		elseif _dispatchPc == 58 then
			__v[554] = mread("u32", __v[506])
			__v[556] = (__v[554] == 0)
			if __v[556] then
				_dispatchPc = 59
			else
				__v[562] = 0
				_dispatchPc = 60
			end
		elseif _dispatchPc == 59 then
			__v[558] = (a0 + 92)
			__v[560] = mread("u32", __v[558])
			__v[562] = __v[560]
			_dispatchPc = 60
		elseif _dispatchPc == 60 then
			llvm_lifetime_start_p0(v14)
			mwrite("u32", v14, __v[562])
			__v[564] = (__v[552] == 0)
			if __v[564] then
				_dispatchPc = 61
			else
				__v[578] = __v[552]
				_dispatchPc = 62
			end
		elseif _dispatchPc == 61 then
			__v[566] = (a2 + 8)
			__v[568] = mread("ptr", __v[566])
			__v[570] = mread("ptr", a2)
			__v[572] = (a2 + 16)
			__v[574] = mread("ptr", __v[572])
			__v[576] = _functab[__v[568]](__v[570], v14, 4, 0, __v[574])
			mwrite("u32", v66, __v[576])
			__v[578] = __v[576]
			_dispatchPc = 62
		elseif _dispatchPc == 62 then
			llvm_lifetime_end_p0(v14)
			__v[580] = ((bit32.bxor(__v[562], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[580] then
				_dispatchPc = 63
			else
				__v[690] = __v[578]
				_dispatchPc = 77
			end
		elseif _dispatchPc == 63 then
			__v[582] = (a0 + 48)
			__v[584] = (a2 + 8)
			__v[586] = (a2 + 16)
			__v[588], __v[589] = __v[562], 0
			__v[590], __v[592], __v[593] = __v[578], 0, 0
			_dispatchPc = 64
		elseif _dispatchPc == 64 then
			__v[594] = mread("ptr", __v[582])
			__v[596] = (__v[594] + (bit32.bxor(__v[592], 2147483648) - 2147483648) * 16)
			__v[598] = mread("ptr", __v[596])
			__v[600] = (__v[598] == 0)
			if __v[600] then
				_dispatchPc = 69
			else
				_dispatchPc = 65
			end
		elseif _dispatchPc == 65 then
			__v[614] = (__v[598] + 24)
			llvm_lifetime_start_p0(v13)
			__v[616] = (__v[598] + 16)
			__v[618], __v[619] = mread("u32", __v[616]), mread("u32", (__v[616] + 4))
			__v[620], __v[621] = bit32.band(__v[618] + 1, 0xFFFFFFFF), bit32.band(__v[619] + 0 + (__v[618] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v13, __v[620])
			mwrite("u32", (v13 + 4), __v[621])
			__v[622] = (__v[590] == 0)
			if __v[622] then
				_dispatchPc = 66
			else
				__v[644] = __v[590]
				_dispatchPc = 68
			end
		elseif _dispatchPc == 66 then
			__v[624] = mread("ptr", __v[584])
			__v[626] = mread("ptr", a2)
			__v[628] = mread("ptr", __v[586])
			__v[630] = _functab[__v[624]](__v[626], v13, 8, 0, __v[628])
			mwrite("u32", v66, __v[630])
			__v[632] = (__v[630] == 0)
			if __v[632] then
				_dispatchPc = 67
			else
				__v[644] = __v[630]
				_dispatchPc = 68
			end
		elseif _dispatchPc == 67 then
			__v[634], __v[635] = mread("u32", v13), mread("u32", (v13 + 4))
			__v[636] = mread("ptr", __v[584])
			__v[638] = mread("ptr", a2)
			__v[640] = mread("ptr", __v[586])
			__v[642] = _functab[__v[636]](__v[638], __v[614], __v[634], __v[635], __v[640])
			mwrite("u32", v66, __v[642])
			__v[644] = __v[642]
			_dispatchPc = 68
		elseif _dispatchPc == 68 then
			llvm_lifetime_end_p0(v13)
			__v[646] = __v[644]
			_dispatchPc = 72
		elseif _dispatchPc == 69 then
			llvm_lifetime_start_p0(v12)
			mwrite("u32", v12, 0)
			mwrite("u32", (v12 + 4), 0)
			__v[602] = (__v[590] == 0)
			if __v[602] then
				_dispatchPc = 70
			else
				__v[612] = __v[590]
				_dispatchPc = 71
			end
		elseif _dispatchPc == 70 then
			__v[604] = mread("ptr", __v[584])
			__v[606] = mread("ptr", a2)
			__v[608] = mread("ptr", __v[586])
			__v[610] = _functab[__v[604]](__v[606], v12, 8, 0, __v[608])
			mwrite("u32", v66, __v[610])
			__v[612] = __v[610]
			_dispatchPc = 71
		elseif _dispatchPc == 71 then
			llvm_lifetime_end_p0(v12)
			__v[646] = __v[612]
			_dispatchPc = 72
		elseif _dispatchPc == 72 then
			__v[648] = mread("ptr", __v[582])
			__v[650] = (__v[648] + (bit32.bxor(__v[592], 2147483648) - 2147483648) * 16)
			__v[652] = (__v[650] + 8)
			__v[654] = mread("u32", __v[652])
			llvm_lifetime_start_p0(v11)
			mwrite("u32", v11, __v[654])
			__v[656] = (__v[646] == 0)
			if __v[656] then
				_dispatchPc = 74
			else
				_dispatchPc = 73
			end
		elseif _dispatchPc == 73 then
			llvm_lifetime_end_p0(v11)
			llvm_lifetime_start_p0(v10)
			__v[684] = __v[646]
			_dispatchPc = 76
		elseif _dispatchPc == 74 then
			__v[658] = mread("ptr", __v[584])
			__v[660] = mread("ptr", a2)
			__v[662] = mread("ptr", __v[586])
			__v[664] = _functab[__v[658]](__v[660], v11, 4, 0, __v[662])
			mwrite("u32", v66, __v[664])
			__v[666] = mread("ptr", __v[582])
			llvm_lifetime_end_p0(v11)
			__v[668] = (__v[666] + (bit32.bxor(__v[592], 2147483648) - 2147483648) * 16)
			__v[670] = (__v[668] + 12)
			__v[672] = mread("u32", __v[670])
			llvm_lifetime_start_p0(v10)
			mwrite("u32", v10, __v[672])
			__v[674] = (__v[664] == 0)
			if __v[674] then
				_dispatchPc = 75
			else
				__v[684] = __v[664]
				_dispatchPc = 76
			end
		elseif _dispatchPc == 75 then
			__v[676] = mread("ptr", __v[584])
			__v[678] = mread("ptr", a2)
			__v[680] = mread("ptr", __v[586])
			__v[682] = _functab[__v[676]](__v[678], v10, 4, 0, __v[680])
			mwrite("u32", v66, __v[682])
			__v[684] = __v[682]
			_dispatchPc = 76
		elseif _dispatchPc == 76 then
			llvm_lifetime_end_p0(v10)
			__v[686], __v[687] = bit32.band(__v[592] + 1, 0xFFFFFFFF), bit32.band(__v[593] + 0 + (__v[592] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[688] = (__v[686] == __v[588] and __v[687] == __v[589])
			if __v[688] then
				__v[690] = __v[684]
				_dispatchPc = 77
			else
				__v[590], __v[592], __v[593] = __v[684], __v[686], __v[687]
				_dispatchPc = 64
			end
		elseif _dispatchPc == 77 then
			__v[692] = mread("u32", __v[506])
			__v[694] = (__v[692] == 0)
			if __v[694] then
				_dispatchPc = 78
			else
				__v[700] = 0
				_dispatchPc = 79
			end
		elseif _dispatchPc == 78 then
			__v[696] = (a0 + 72)
			__v[698] = mread("u32", __v[696])
			__v[700] = __v[698]
			_dispatchPc = 79
		elseif _dispatchPc == 79 then
			llvm_lifetime_start_p0(v9)
			mwrite("u32", v9, __v[700])
			__v[702] = (__v[690] == 0)
			if __v[702] then
				_dispatchPc = 80
			else
				__v[716] = __v[690]
				_dispatchPc = 81
			end
		elseif _dispatchPc == 80 then
			__v[704] = (a2 + 8)
			__v[706] = mread("ptr", __v[704])
			__v[708] = mread("ptr", a2)
			__v[710] = (a2 + 16)
			__v[712] = mread("ptr", __v[710])
			__v[714] = _functab[__v[706]](__v[708], v9, 4, 0, __v[712])
			mwrite("u32", v66, __v[714])
			__v[716] = __v[714]
			_dispatchPc = 81
		elseif _dispatchPc == 81 then
			llvm_lifetime_end_p0(v9)
			__v[718] = ((bit32.bxor(__v[700], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[718] then
				_dispatchPc = 82
			else
				_dispatchPc = 92
			end
		elseif _dispatchPc == 82 then
			__v[720] = (a0 + 56)
			__v[722] = (a2 + 8)
			__v[724] = (a2 + 16)
			__v[726], __v[727] = __v[700], 0
			__v[728], __v[730], __v[732], __v[733] = __v[716], __v[716], 0, 0
			_dispatchPc = 83
		elseif _dispatchPc == 83 then
			__v[734] = mread("ptr", __v[720])
			__v[736] = (__v[734] + (bit32.bxor(__v[732], 2147483648) - 2147483648) * 8)
			__v[738] = mread("ptr", __v[736])
			__v[740] = (__v[738] == 0)
			if __v[740] then
				_dispatchPc = 88
			else
				_dispatchPc = 84
			end
		elseif _dispatchPc == 84 then
			__v[754] = (__v[738] + 24)
			llvm_lifetime_start_p0(v8)
			__v[756] = (__v[738] + 16)
			__v[758], __v[759] = mread("u32", __v[756]), mread("u32", (__v[756] + 4))
			__v[760], __v[761] = bit32.band(__v[758] + 1, 0xFFFFFFFF), bit32.band(__v[759] + 0 + (__v[758] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v8, __v[760])
			mwrite("u32", (v8 + 4), __v[761])
			__v[762] = (__v[730] == 0)
			if __v[762] then
				_dispatchPc = 85
			else
				__v[784], __v[786] = __v[728], __v[730]
				_dispatchPc = 87
			end
		elseif _dispatchPc == 85 then
			__v[764] = mread("ptr", __v[722])
			__v[766] = mread("ptr", a2)
			__v[768] = mread("ptr", __v[724])
			__v[770] = _functab[__v[764]](__v[766], v8, 8, 0, __v[768])
			mwrite("u32", v66, __v[770])
			__v[772] = (__v[770] == 0)
			if __v[772] then
				_dispatchPc = 86
			else
				__v[784], __v[786] = __v[770], __v[770]
				_dispatchPc = 87
			end
		elseif _dispatchPc == 86 then
			__v[774], __v[775] = mread("u32", v8), mread("u32", (v8 + 4))
			__v[776] = mread("ptr", __v[722])
			__v[778] = mread("ptr", a2)
			__v[780] = mread("ptr", __v[724])
			__v[782] = _functab[__v[776]](__v[778], __v[754], __v[774], __v[775], __v[780])
			mwrite("u32", v66, __v[782])
			__v[784], __v[786] = __v[782], __v[782]
			_dispatchPc = 87
		elseif _dispatchPc == 87 then
			llvm_lifetime_end_p0(v8)
			__v[788], __v[790] = __v[784], __v[786]
			_dispatchPc = 91
		elseif _dispatchPc == 88 then
			llvm_lifetime_start_p0(v7)
			mwrite("u32", v7, 0)
			mwrite("u32", (v7 + 4), 0)
			__v[742] = (__v[728] == 0)
			if __v[742] then
				_dispatchPc = 89
			else
				__v[752] = __v[728]
				_dispatchPc = 90
			end
		elseif _dispatchPc == 89 then
			__v[744] = mread("ptr", __v[722])
			__v[746] = mread("ptr", a2)
			__v[748] = mread("ptr", __v[724])
			__v[750] = _functab[__v[744]](__v[746], v7, 8, 0, __v[748])
			mwrite("u32", v66, __v[750])
			__v[752] = __v[750]
			_dispatchPc = 90
		elseif _dispatchPc == 90 then
			llvm_lifetime_end_p0(v7)
			__v[788], __v[790] = __v[752], __v[752]
			_dispatchPc = 91
		elseif _dispatchPc == 91 then
			__v[792], __v[793] = bit32.band(__v[732] + 1, 0xFFFFFFFF), bit32.band(__v[733] + 0 + (__v[732] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[794] = (__v[792] == __v[726] and __v[793] == __v[727])
			if __v[794] then
				_dispatchPc = 92
			else
				__v[728], __v[730], __v[732], __v[733] = __v[788], __v[790], __v[792], __v[793]
				_dispatchPc = 83
			end
		elseif _dispatchPc == 92 then
			return
		end
	end
end
_functab[309] = DumpFunction
mwrite("u32", _mfunctab + 956, 309)

