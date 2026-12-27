--!native
--!optimize 2

type ptr = number

local _str_1 = _mglobals + 12479
local _str_2 = _mglobals + 12489
local _str_3 = _mglobals + 12498
local _str_4 = _mglobals + 12549
local _str_5 = _mglobals + 12554
local _str_6 = _mglobals + 12563
local _str_7 = _mglobals + 12564
local _str_8 = _mglobals + 12566
local _str_9 = _mglobals + 12606
local _str_10 = _mglobals + 12608
local _str_11 = _mglobals + 12650
local _str_12 = _mglobals + 12655
local _str_13 = _mglobals + 12661
local _str_14 = _mglobals + 12666
local _str_15 = _mglobals + 12672
local _str_16 = _mglobals + 12675
local _str_17 = _mglobals + 12679
local _str_18 = _mglobals + 12685
local _str_19 = _mglobals + 12689
local _str_20 = _mglobals + 12695
local _str_22 = _mglobals + 12697
local _str_23 = _mglobals + 12706
local _str_24 = _mglobals + 12712
local _str_26 = _mglobals + 12718
local _str_27 = _mglobals + 12722
local _str_28 = _mglobals + 12727
local _str_29 = _mglobals + 12733
local _str_30 = _mglobals + 12739
local _str_31 = _mglobals + 12749
local _str_32 = _mglobals + 12752
local _str_33 = _mglobals + 12755
local _str_34 = _mglobals + 12758
local _str_35 = _mglobals + 12761
local _str_36 = _mglobals + 12764
local _str_37 = _mglobals + 12767
local _str_38 = _mglobals + 12770
local _str_39 = _mglobals + 12773
local _str_40 = _mglobals + 12776
local _str_41 = _mglobals + 12782
local _str_42 = _mglobals + 12806
local _str_43 = _mglobals + 12827
local _str_44 = _mglobals + 12841
local _str_45 = _mglobals + 12864

-- void (ptr, i32)
function luaU_print(a0: ptr, a1: number): unknown
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: boolean, v11: ptr, v12: ptr, v13: number, v14: ptr, v15: number, v16: boolean, v17: ptr, v18: number, v19: number, v20: ptr, v21: number, v22: number, v23: ptr, v24: number, v25: boolean, v26: ptr, v27: boolean, v28: ptr, v29: ptr, v30: number, v31: number, v32: boolean, v33: ptr, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40: ptr, v41: number, v42: boolean, v43: ptr, v44: ptr, v45: number, v46: boolean, v47: ptr, v48: number, v49: boolean, v50: ptr, v51: number, v52: ptr, v53: ptr, v54: number, v55: boolean, v56: ptr, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: number, v62lo: number, v62hi: number, v63: ptr, v64: number, v65: number, v66: number, v67: number, v68: number, v69: number, v70: number, v71: number, v72: ptr, v73: boolean, v74: number, v75: number, v76: ptr, v77: number, v78: number, v79: number, v80: boolean, v81: number, v82: number, v83: number, v84: number, v85lo: number, v85hi: number, v86: ptr, v87: ptr, v88: number, v89: ptr, v90: number, v91: number, v92: number, v93: number, v94: number, v95: boolean, v96: number, v97: number, v98: boolean, v99: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 88)
			v1 = mread("u32", v0)
			v2 = (a0 + 64)
			v3 = mread("ptr", v2)
			v4 = (v3 + 24)
			v5 = mread("u8", v4)
			if v5 == 64 or v5 == 61 then
				_dispatchPc = 1
			elseif v5 == 27 then
				v7 = _str_1
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			v6 = (v3 + 25)
			v7 = v6
			_dispatchPc = 3
		elseif _dispatchPc == 2 then
			v7 = _str_2
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v8 = (a0 + 96)
			v9 = mread("u32", v8)
			v10 = (v9 == 0)
			v11 = (if v10 then _str_4 else _str_5)
			v12 = (a0 + 100)
			v13 = mread("u32", v12)
			v14 = (a0 + 80)
			v15 = mread("u32", v14)
			v16 = (v15 == 1)
			v17 = (if v16 then _str_6 else _str_7)
			v18 = bit32.band(bit32.lshift(v15, 2), 4294967295)
			v19 = printf(_str_3, v11, v7, v9, v13, v15, v17, v18, a0)
			v20 = (a0 + 113)
			v21 = mread("u8", v20)
			v22 = v21
			v23 = (a0 + 114)
			v24 = mread("u8", v23)
			v25 = (v24 == 0)
			v26 = (if v25 then _str_6 else _str_9)
			v27 = (v21 == 1)
			v28 = (if v27 then _str_6 else _str_7)
			v29 = (a0 + 115)
			v30 = mread("u8", v29)
			v31 = v30
			v32 = (v30 == 1)
			v33 = (if v32 then _str_6 else _str_7)
			v34 = (a0 + 112)
			v35 = mread("u8", v34)
			v36 = v35
			v37 = (v35 == 1)
			v38 = (if v37 then _str_6 else _str_7)
			v39 = printf(_str_8, v22, v26, v28, v31, v33, v36, v38)
			v40 = (a0 + 92)
			v41 = mread("u32", v40)
			v42 = (v41 == 1)
			v43 = (if v42 then _str_6 else _str_7)
			v44 = (a0 + 76)
			v45 = mread("u32", v44)
			v46 = (v45 == 1)
			v47 = (if v46 then _str_6 else _str_7)
			v48 = mread("u32", v0)
			v49 = (v48 == 1)
			v50 = (if v49 then _str_6 else _str_7)
			v51 = printf(_str_10, v41, v43, v45, v47, v48, v50)
			v52 = (a0 + 24)
			v53 = mread("ptr", v52)
			v54 = mread("u32", v14)
			v55 = ((bit32.bxor(v54, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v55 then
				_dispatchPc = 4
			else
				_dispatchPc = 42
			end
		elseif _dispatchPc == 4 then
			v56 = (a0 + 40)
			v57 = (a0 + 32)
			v58 = (a0 + 16)
			v59 = (a0 + 72)
			v60 = (a0 + 56)
			v61 = 0
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v62lo, v62hi = v61, bit32.arshift(v61, 31)
			v63 = (v53 + (bit32.bxor(v62lo, 2147483648) - 2147483648) * 4)
			v64 = mread("u32", v63)
			v65 = bit32.band(v64, 63)
			v66 = bit32.rshift(v64, 6)
			v67 = bit32.band(v66, 255)
			v68 = bit32.rshift(v64, 23)
			v69 = bit32.rshift(v64, 14)
			v70 = bit32.band(v69, 511)
			v71 = bit32.band((v69 + 4294836225), 4294967295)
			v72 = mread("ptr", v56)
			v73 = (v72 == 0)
			if v73 then
				_dispatchPc = 8
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v76 = (v72 + (bit32.bxor(v62lo, 2147483648) - 2147483648) * 4)
			v77 = mread("u32", v76)
			v78 = bit32.band((v61 + 1), 4294967295)
			v79 = printf(_str_11, v78)
			v80 = ((bit32.bxor(v77, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v80 then
				_dispatchPc = 7
			else
				v82 = v78
				_dispatchPc = 9
			end
		elseif _dispatchPc == 7 then
			v81 = printf(_str_12, v77)
			v84 = v78
			_dispatchPc = 10
		elseif _dispatchPc == 8 then
			v74 = bit32.band((v61 + 1), 4294967295)
			v75 = printf(_str_11, v74)
			v82 = v74
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v83 = printf(_str_13)
			v84 = v82
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			v85lo, v85hi = v65, 0
			v86 = (luaP_opnames + (bit32.bxor(v85lo, 2147483648) - 2147483648) * 8)
			v87 = mread("ptr", v86)
			v88 = printf(_str_14, v87)
			v89 = (luaP_opmodes + (bit32.bxor(v85lo, 2147483648) - 2147483648))
			v90 = mread("u8", v89)
			v91 = v90
			v92 = bit32.band(v91, 3)
			if v92 == 0 then
				_dispatchPc = 17
			elseif v92 == 1 then
				_dispatchPc = 14
			elseif v92 == 2 then
				_dispatchPc = 11
			elseif v92 == 3 then
				_dispatchPc = 21
			else
				_dispatchPc = 55
			end
		elseif _dispatchPc == 11 then
			__v[228] = (v65 == 22)
			if __v[228] then
				_dispatchPc = 13
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			__v[232] = printf(_str_17, v67, v71)
			_dispatchPc = 21
		elseif _dispatchPc == 13 then
			__v[230] = printf(_str_15, v71)
			_dispatchPc = 26
		elseif _dispatchPc == 14 then
			__v[218] = bit32.band(v91, 48)
			__v[220] = (__v[218] == 48)
			if __v[220] then
				_dispatchPc = 16
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 15 then
			__v[226] = printf(_str_17, v67, v69)
			_dispatchPc = 21
		elseif _dispatchPc == 16 then
			__v[222] = bit32.bxor(v69, 4294967295)
			__v[224] = printf(_str_17, v67, __v[222])
			_dispatchPc = 21
		elseif _dispatchPc == 17 then
			v93 = printf(_str_15, v67)
			v94 = bit32.band(v90, 48)
			v95 = (v94 == 0)
			if v95 then
				_dispatchPc = 19
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			v96 = bit32.band(v68, 255)
			v97 = bit32.bxor(v96, 4294967295)
			v98 = ((bit32.bxor(v64, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			v99 = (if v98 then v97 else v68)
			__v[200] = printf(_str_16, v99)
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			__v[202] = bit32.band(v90, 12)
			__v[204] = (__v[202] == 0)
			if __v[204] then
				_dispatchPc = 21
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 20 then
			__v[206] = bit32.band(v64, 4194304)
			__v[208] = (__v[206] == 0)
			__v[210] = bit32.band(v69, 255)
			__v[212] = bit32.bxor(__v[210], 4294967295)
			__v[214] = (if __v[208] then v70 else __v[212])
			__v[216] = printf(_str_16, __v[214])
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			if v65 == 1 then
				_dispatchPc = 40
			elseif v65 == 4 or v65 == 8 then
				_dispatchPc = 37
			elseif v65 == 5 or v65 == 7 then
				_dispatchPc = 36
			elseif v65 == 6 or v65 == 11 then
				_dispatchPc = 34
			elseif v65 == 9 or v65 == 12 or v65 == 13 or v65 == 14 or v65 == 15 or v65 == 17 or v65 == 23 or v65 == 24 or v65 == 25 then
				_dispatchPc = 27
			elseif v65 == 22 or v65 == 31 or v65 == 32 then
				_dispatchPc = 26
			elseif v65 == 36 then
				_dispatchPc = 25
			elseif v65 == 34 then
				_dispatchPc = 22
			else
				__v[330] = v61
				_dispatchPc = 41
			end
		elseif _dispatchPc == 22 then
			__v[318] = (v70 == 0)
			if __v[318] then
				_dispatchPc = 24
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			__v[328] = printf(_str_24, v70)
			__v[330] = v61
			_dispatchPc = 41
		elseif _dispatchPc == 24 then
			__v[320], __v[321] = v84, bit32.arshift(v84, 31)
			__v[322] = (v53 + (bit32.bxor(__v[320], 2147483648) - 2147483648) * 4)
			__v[324] = mread("u32", __v[322])
			__v[326] = printf(_str_24, __v[324])
			__v[330] = v84
			_dispatchPc = 41
		elseif _dispatchPc == 25 then
			__v[308] = mread("ptr", v57)
			__v[310], __v[311] = v69, 0
			__v[312] = (__v[308] + (bit32.bxor(__v[310], 2147483648) - 2147483648) * 8)
			__v[314] = mread("ptr", __v[312])
			__v[316] = printf(_str_23, __v[314])
			__v[330] = v61
			_dispatchPc = 41
		elseif _dispatchPc == 26 then
			__v[302] = bit32.band((v61 + 2), 4294967295)
			__v[304] = bit32.band((__v[302] + v71), 4294967295)
			__v[306] = printf(_str_22, __v[304])
			__v[330] = v61
			_dispatchPc = 41
		elseif _dispatchPc == 27 then
			__v[274] = bit32.band(v64, 4194304)
			__v[276] = (__v[274] == 0)
			__v[278] = bit32.band(v64, 2151677952)
			__v[280] = (__v[278] == 0)
			if __v[280] then
				__v[330] = v61
				_dispatchPc = 41
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 28 then
			__v[282] = ((bit32.bxor(v64, 2147483648) - 2147483648) > (bit32.bxor(4294967295, 2147483648) - 2147483648))
			__v[284] = printf(_str_18)
			if __v[282] then
				_dispatchPc = 30
			else
				_dispatchPc = 29
			end
		elseif _dispatchPc == 29 then
			__v[286] = bit32.band(v68, 255)
			PrintConstant(a0, __v[286])
			_dispatchPc = 31
		elseif _dispatchPc == 30 then
			__v[288] = mread("ptr", stdout)
			__v[290] = putc(45, __v[288])
			_dispatchPc = 31
		elseif _dispatchPc == 31 then
			__v[292] = mread("ptr", stdout)
			__v[294] = putc(32, __v[292])
			if __v[276] then
				_dispatchPc = 33
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 32 then
			__v[296] = bit32.band(v69, 255)
			PrintConstant(a0, __v[296])
			__v[330] = v61
			_dispatchPc = 41
		elseif _dispatchPc == 33 then
			__v[298] = mread("ptr", stdout)
			__v[300] = putc(45, __v[298])
			__v[330] = v61
			_dispatchPc = 41
		elseif _dispatchPc == 34 then
			__v[266] = bit32.band(v64, 4194304)
			__v[268] = (__v[266] == 0)
			if __v[268] then
				__v[330] = v61
				_dispatchPc = 41
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			__v[270] = printf(_str_18)
			__v[272] = bit32.band(v69, 255)
			PrintConstant(a0, __v[272])
			__v[330] = v61
			_dispatchPc = 41
		elseif _dispatchPc == 36 then
			__v[254] = mread("ptr", v58)
			__v[256], __v[257] = v69, 0
			__v[258] = (__v[254] + (bit32.bxor(__v[256], 2147483648) - 2147483648) * 16)
			__v[260] = mread("ptr", __v[258])
			__v[262] = (__v[260] + 24)
			__v[264] = printf(_str_19, __v[262])
			__v[330] = v61
			_dispatchPc = 41
		elseif _dispatchPc == 37 then
			__v[236] = mread("u32", v59)
			__v[238] = ((bit32.bxor(__v[236], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[238] then
				_dispatchPc = 38
			else
				__v[250] = _str_20
				_dispatchPc = 39
			end
		elseif _dispatchPc == 38 then
			__v[240] = mread("ptr", v60)
			__v[242], __v[243] = v68, 0
			__v[244] = (__v[240] + (bit32.bxor(__v[242], 2147483648) - 2147483648) * 8)
			__v[246] = mread("ptr", __v[244])
			__v[248] = (__v[246] + 24)
			__v[250] = __v[248]
			_dispatchPc = 39
		elseif _dispatchPc == 39 then
			__v[252] = printf(_str_19, __v[250])
			__v[330] = v61
			_dispatchPc = 41
		elseif _dispatchPc == 40 then
			__v[234] = printf(_str_18)
			PrintConstant(a0, v69)
			__v[330] = v61
			_dispatchPc = 41
		elseif _dispatchPc == 41 then
			__v[332] = mread("ptr", stdout)
			__v[334] = putc(10, __v[332])
			__v[336] = bit32.band((__v[330] + 1), 4294967295)
			__v[338] = ((bit32.bxor(__v[336], 2147483648) - 2147483648) < (bit32.bxor(v54, 2147483648) - 2147483648))
			if __v[338] then
				v61 = __v[336]
				_dispatchPc = 5
			else
				_dispatchPc = 42
			end
		elseif _dispatchPc == 42 then
			__v[340] = (a1 == 0)
			if __v[340] then
				_dispatchPc = 51
			else
				_dispatchPc = 43
			end
		elseif _dispatchPc == 43 then
			__v[342] = mread("u32", v44)
			__v[344] = printf(_str_41, __v[342], a0)
			__v[346] = ((bit32.bxor(__v[342], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[346] then
				__v[348] = 0
				_dispatchPc = 44
			else
				_dispatchPc = 45
			end
		elseif _dispatchPc == 44 then
			__v[350] = bit32.band((__v[348] + 1), 4294967295)
			__v[352] = printf(_str_11, __v[350])
			PrintConstant(a0, __v[348])
			__v[354] = mread("ptr", stdout)
			__v[356] = putc(10, __v[354])
			__v[358] = (__v[350] == __v[342])
			if __v[358] then
				_dispatchPc = 45
			else
				__v[348] = __v[350]
				_dispatchPc = 44
			end
		elseif _dispatchPc == 45 then
			__v[360] = mread("u32", v40)
			__v[362] = printf(_str_42, __v[360], a0)
			__v[364] = ((bit32.bxor(__v[360], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[364] then
				_dispatchPc = 46
			else
				_dispatchPc = 48
			end
		elseif _dispatchPc == 46 then
			__v[366] = (a0 + 48)
			__v[368], __v[369] = __v[360], 0
			__v[370], __v[371] = 0, 0
			_dispatchPc = 47
		elseif _dispatchPc == 47 then
			__v[372] = mread("ptr", __v[366])
			__v[374] = (__v[372] + (bit32.bxor(__v[370], 2147483648) - 2147483648) * 16)
			__v[376] = mread("ptr", __v[374])
			__v[378] = (__v[376] + 24)
			__v[380] = (__v[374] + 8)
			__v[382] = mread("u32", __v[380])
			__v[384] = bit32.band((__v[382] + 1), 4294967295)
			__v[386] = (__v[374] + 12)
			__v[388] = mread("u32", __v[386])
			__v[390] = bit32.band((__v[388] + 1), 4294967295)
			__v[392] = bit32.band(__v[370], 4294967295)
			__v[394] = printf(_str_43, __v[392], __v[378], __v[384], __v[390])
			__v[396], __v[397] = bit32.band(__v[370] + 1, 0xFFFFFFFF), bit32.band(__v[371] + 0 + (__v[370] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[398] = (__v[396] == __v[368] and __v[397] == __v[369])
			if __v[398] then
				_dispatchPc = 48
			else
				__v[370], __v[371] = __v[396], __v[397]
				_dispatchPc = 47
			end
		elseif _dispatchPc == 48 then
			__v[400] = (a0 + 72)
			__v[402] = mread("u32", __v[400])
			__v[404] = printf(_str_44, __v[402], a0)
			__v[406] = (a0 + 56)
			__v[408] = mread("ptr", __v[406])
			__v[410] = (__v[408] ~= 0)
			__v[412] = ((bit32.bxor(__v[402], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			__v[414] = (__v[412] and __v[410])
			if __v[414] then
				_dispatchPc = 49
			else
				_dispatchPc = 51
			end
		elseif _dispatchPc == 49 then
			__v[416], __v[417] = __v[402], 0
			__v[418], __v[419] = 0, 0
			_dispatchPc = 50
		elseif _dispatchPc == 50 then
			__v[420] = mread("ptr", __v[406])
			__v[422] = (__v[420] + (bit32.bxor(__v[418], 2147483648) - 2147483648) * 8)
			__v[424] = mread("ptr", __v[422])
			__v[426] = (__v[424] + 24)
			__v[428] = bit32.band(__v[418], 4294967295)
			__v[430] = printf(_str_45, __v[428], __v[426])
			__v[432], __v[433] = bit32.band(__v[418] + 1, 0xFFFFFFFF), bit32.band(__v[419] + 0 + (__v[418] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[434] = (__v[432] == __v[416] and __v[433] == __v[417])
			if __v[434] then
				_dispatchPc = 51
			else
				__v[418], __v[419] = __v[432], __v[433]
				_dispatchPc = 50
			end
		elseif _dispatchPc == 51 then
			__v[436] = ((bit32.bxor(v1, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[436] then
				_dispatchPc = 52
			else
				_dispatchPc = 54
			end
		elseif _dispatchPc == 52 then
			__v[438] = (a0 + 32)
			__v[440], __v[441] = v1, 0
			__v[442], __v[443] = 0, 0
			_dispatchPc = 53
		elseif _dispatchPc == 53 then
			__v[444] = mread("ptr", __v[438])
			__v[446] = (__v[444] + (bit32.bxor(__v[442], 2147483648) - 2147483648) * 8)
			__v[448] = mread("ptr", __v[446])
			luaU_print(__v[448], a1)
			__v[450], __v[451] = bit32.band(__v[442] + 1, 0xFFFFFFFF), bit32.band(__v[443] + 0 + (__v[442] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[452] = (__v[450] == __v[440] and __v[451] == __v[441])
			if __v[452] then
				_dispatchPc = 54
			else
				__v[442], __v[443] = __v[450], __v[451]
				_dispatchPc = 53
			end
		elseif _dispatchPc == 54 then
			return
		elseif _dispatchPc == 55 then
			--   unreachable
		end
	end
end
_functab[571] = luaU_print
mwrite("u32", _mfunctab + 2000, 571)

-- void (ptr, i32)
function PrintConstant(a0: ptr, a1: number): unknown
	local v0: ptr, v1: ptr, v2lo: number, v2hi: number, v3: ptr, v4: ptr, v5: number, v6: number, v7: number, v8: boolean, v9: ptr, v10: number, v11: number, v12: number, v13: ptr, v14: ptr, v15: ptr, v16lo: number, v16hi: number, v17: ptr, v18: number, v19: boolean, v20lo: number, v20hi: number, v21: ptr, v22: number, v23: number, v24: number, v25: number, v26: number, v27: number, v28: number, v29: number, v30: number, v31: number, v32: number, v33: ptr, v34: ptr, v35lo: number, v35hi: number, v36: ptr, v37: number, v38: number, v39: boolean, v40: ptr, v41: number, v42: number, v43: number, v44lo: number, v44hi: number, v45: boolean, v46: ptr, v47: number, v48: number
	v0 = (a0 + 16)
	v1 = mread("ptr", v0)
	v2lo, v2hi = a1, bit32.arshift(a1, 31)
	v3 = (v1 + (bit32.bxor(v2lo, 2147483648) - 2147483648) * 16)
	v4 = (v3 + 8)
	v5 = mread("u32", v4)
	if v5 == 0 then
		v6 = printf(_str_26)
	elseif v5 == 1 then
		v7 = mread("u32", v3)
		v8 = (v7 == 0)
		v9 = (if v8 then _str_28 else _str_27)
		v10 = printf(v9)
	elseif v5 == 3 then
		v11 = mread("f64", v3)
		v12 = printf(_str_29, v11)
	elseif v5 == 4 then
		v13 = mread("ptr", v3)
		v14 = (v13 + 24)
		v15 = (v13 + 16)
		v16lo, v16hi = mread("u32", v15), mread("u32", (v15 + 4))
		v17 = mread("ptr", stdout)
		v18 = putc(34, v17)
		v19 = (v16lo == 0 and v16hi == 0)
		if v19 then
		else
			v20lo, v20hi = 0, 0
			repeat
				v21 = (v14 + (bit32.bxor(v20lo, 2147483648) - 2147483648))
				v22 = mread("u8", v21)
				v23 = bit32.band(bit32.arshift(bit32.lshift(v22, 24), 24), 4294967295)
				if v22 == 34 then
					v24 = printf(_str_31)
				elseif v22 == 92 then
					v25 = printf(_str_32)
				elseif v22 == 7 then
					v26 = printf(_str_33)
				elseif v22 == 8 then
					v27 = printf(_str_34)
				elseif v22 == 12 then
					v28 = printf(_str_35)
				elseif v22 == 10 then
					v29 = printf(_str_36)
				elseif v22 == 13 then
					v30 = printf(_str_37)
				elseif v22 == 9 then
					v31 = printf(_str_38)
				elseif v22 == 11 then
					v32 = printf(_str_39)
				else
					v33 = __ctype_b_loc()
					v34 = mread("ptr", v33)
					v35lo, v35hi = v22, 0
					v36 = (v34 + (bit32.bxor(v35lo, 2147483648) - 2147483648) * 2)
					v37 = mread("u16", v36)
					v38 = bit32.band(v37, 16384)
					v39 = (v38 == 0)
					if v39 then
						v42 = v22
						v43 = printf(_str_40, v42)
					else
						v40 = mread("ptr", stdout)
						v41 = putc(v23, v40)
					end
				end
				v44lo, v44hi = bit32.band(v20lo + 1, 0xFFFFFFFF), bit32.band(v20hi + 0 + (v20lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v45 = (v44lo == v16lo and v44hi == v16hi)
				if not (v45) then
					v20lo, v20hi = v44lo, v44hi
				else
				end
			until v45
		end
		v46 = mread("ptr", stdout)
		v47 = putc(34, v46)
	else
		v48 = printf(_str_30, v5)
	end
	return
end
_functab[573] = PrintConstant
mwrite("u32", _mfunctab + 2004, 573)

mwrite("u8", _str_1 + 0, 40)
mwrite("u8", _str_1 + 1, 98)
mwrite("u8", _str_1 + 2, 115)
mwrite("u8", _str_1 + 3, 116)
mwrite("u8", _str_1 + 4, 114)
mwrite("u8", _str_1 + 5, 105)
mwrite("u8", _str_1 + 6, 110)
mwrite("u8", _str_1 + 7, 103)
mwrite("u8", _str_1 + 8, 41)
mwrite("u8", _str_2 + 0, 40)
mwrite("u8", _str_2 + 1, 115)
mwrite("u8", _str_2 + 2, 116)
mwrite("u8", _str_2 + 3, 114)
mwrite("u8", _str_2 + 4, 105)
mwrite("u8", _str_2 + 5, 110)
mwrite("u8", _str_2 + 6, 103)
mwrite("u8", _str_2 + 7, 41)
mwrite("u8", _str_3 + 0, 10)
mwrite("u8", _str_3 + 1, 37)
mwrite("u8", _str_3 + 2, 115)
mwrite("u8", _str_3 + 3, 32)
mwrite("u8", _str_3 + 4, 60)
mwrite("u8", _str_3 + 5, 37)
mwrite("u8", _str_3 + 6, 115)
mwrite("u8", _str_3 + 7, 58)
mwrite("u8", _str_3 + 8, 37)
mwrite("u8", _str_3 + 9, 100)
mwrite("u8", _str_3 + 10, 44)
mwrite("u8", _str_3 + 11, 37)
mwrite("u8", _str_3 + 12, 100)
mwrite("u8", _str_3 + 13, 62)
mwrite("u8", _str_3 + 14, 32)
mwrite("u8", _str_3 + 15, 40)
mwrite("u8", _str_3 + 16, 37)
mwrite("u8", _str_3 + 17, 100)
mwrite("u8", _str_3 + 18, 32)
mwrite("u8", _str_3 + 19, 105)
mwrite("u8", _str_3 + 20, 110)
mwrite("u8", _str_3 + 21, 115)
mwrite("u8", _str_3 + 22, 116)
mwrite("u8", _str_3 + 23, 114)
mwrite("u8", _str_3 + 24, 117)
mwrite("u8", _str_3 + 25, 99)
mwrite("u8", _str_3 + 26, 116)
mwrite("u8", _str_3 + 27, 105)
mwrite("u8", _str_3 + 28, 111)
mwrite("u8", _str_3 + 29, 110)
mwrite("u8", _str_3 + 30, 37)
mwrite("u8", _str_3 + 31, 115)
mwrite("u8", _str_3 + 32, 44)
mwrite("u8", _str_3 + 33, 32)
mwrite("u8", _str_3 + 34, 37)
mwrite("u8", _str_3 + 35, 100)
mwrite("u8", _str_3 + 36, 32)
mwrite("u8", _str_3 + 37, 98)
mwrite("u8", _str_3 + 38, 121)
mwrite("u8", _str_3 + 39, 116)
mwrite("u8", _str_3 + 40, 101)
mwrite("u8", _str_3 + 41, 115)
mwrite("u8", _str_3 + 42, 32)
mwrite("u8", _str_3 + 43, 97)
mwrite("u8", _str_3 + 44, 116)
mwrite("u8", _str_3 + 45, 32)
mwrite("u8", _str_3 + 46, 37)
mwrite("u8", _str_3 + 47, 112)
mwrite("u8", _str_3 + 48, 41)
mwrite("u8", _str_3 + 49, 10)
mwrite("u8", _str_4 + 0, 109)
mwrite("u8", _str_4 + 1, 97)
mwrite("u8", _str_4 + 2, 105)
mwrite("u8", _str_4 + 3, 110)
mwrite("u8", _str_5 + 0, 102)
mwrite("u8", _str_5 + 1, 117)
mwrite("u8", _str_5 + 2, 110)
mwrite("u8", _str_5 + 3, 99)
mwrite("u8", _str_5 + 4, 116)
mwrite("u8", _str_5 + 5, 105)
mwrite("u8", _str_5 + 6, 111)
mwrite("u8", _str_5 + 7, 110)
mwrite("u8", _str_7 + 0, 115)
mwrite("u8", _str_8 + 0, 37)
mwrite("u8", _str_8 + 1, 100)
mwrite("u8", _str_8 + 2, 37)
mwrite("u8", _str_8 + 3, 115)
mwrite("u8", _str_8 + 4, 32)
mwrite("u8", _str_8 + 5, 112)
mwrite("u8", _str_8 + 6, 97)
mwrite("u8", _str_8 + 7, 114)
mwrite("u8", _str_8 + 8, 97)
mwrite("u8", _str_8 + 9, 109)
mwrite("u8", _str_8 + 10, 37)
mwrite("u8", _str_8 + 11, 115)
mwrite("u8", _str_8 + 12, 44)
mwrite("u8", _str_8 + 13, 32)
mwrite("u8", _str_8 + 14, 37)
mwrite("u8", _str_8 + 15, 100)
mwrite("u8", _str_8 + 16, 32)
mwrite("u8", _str_8 + 17, 115)
mwrite("u8", _str_8 + 18, 108)
mwrite("u8", _str_8 + 19, 111)
mwrite("u8", _str_8 + 20, 116)
mwrite("u8", _str_8 + 21, 37)
mwrite("u8", _str_8 + 22, 115)
mwrite("u8", _str_8 + 23, 44)
mwrite("u8", _str_8 + 24, 32)
mwrite("u8", _str_8 + 25, 37)
mwrite("u8", _str_8 + 26, 100)
mwrite("u8", _str_8 + 27, 32)
mwrite("u8", _str_8 + 28, 117)
mwrite("u8", _str_8 + 29, 112)
mwrite("u8", _str_8 + 30, 118)
mwrite("u8", _str_8 + 31, 97)
mwrite("u8", _str_8 + 32, 108)
mwrite("u8", _str_8 + 33, 117)
mwrite("u8", _str_8 + 34, 101)
mwrite("u8", _str_8 + 35, 37)
mwrite("u8", _str_8 + 36, 115)
mwrite("u8", _str_8 + 37, 44)
mwrite("u8", _str_8 + 38, 32)
mwrite("u8", _str_9 + 0, 43)
mwrite("u8", _str_10 + 0, 37)
mwrite("u8", _str_10 + 1, 100)
mwrite("u8", _str_10 + 2, 32)
mwrite("u8", _str_10 + 3, 108)
mwrite("u8", _str_10 + 4, 111)
mwrite("u8", _str_10 + 5, 99)
mwrite("u8", _str_10 + 6, 97)
mwrite("u8", _str_10 + 7, 108)
mwrite("u8", _str_10 + 8, 37)
mwrite("u8", _str_10 + 9, 115)
mwrite("u8", _str_10 + 10, 44)
mwrite("u8", _str_10 + 11, 32)
mwrite("u8", _str_10 + 12, 37)
mwrite("u8", _str_10 + 13, 100)
mwrite("u8", _str_10 + 14, 32)
mwrite("u8", _str_10 + 15, 99)
mwrite("u8", _str_10 + 16, 111)
mwrite("u8", _str_10 + 17, 110)
mwrite("u8", _str_10 + 18, 115)
mwrite("u8", _str_10 + 19, 116)
mwrite("u8", _str_10 + 20, 97)
mwrite("u8", _str_10 + 21, 110)
mwrite("u8", _str_10 + 22, 116)
mwrite("u8", _str_10 + 23, 37)
mwrite("u8", _str_10 + 24, 115)
mwrite("u8", _str_10 + 25, 44)
mwrite("u8", _str_10 + 26, 32)
mwrite("u8", _str_10 + 27, 37)
mwrite("u8", _str_10 + 28, 100)
mwrite("u8", _str_10 + 29, 32)
mwrite("u8", _str_10 + 30, 102)
mwrite("u8", _str_10 + 31, 117)
mwrite("u8", _str_10 + 32, 110)
mwrite("u8", _str_10 + 33, 99)
mwrite("u8", _str_10 + 34, 116)
mwrite("u8", _str_10 + 35, 105)
mwrite("u8", _str_10 + 36, 111)
mwrite("u8", _str_10 + 37, 110)
mwrite("u8", _str_10 + 38, 37)
mwrite("u8", _str_10 + 39, 115)
mwrite("u8", _str_10 + 40, 10)
mwrite("u8", _str_11 + 0, 9)
mwrite("u8", _str_11 + 1, 37)
mwrite("u8", _str_11 + 2, 100)
mwrite("u8", _str_11 + 3, 9)
mwrite("u8", _str_12 + 0, 91)
mwrite("u8", _str_12 + 1, 37)
mwrite("u8", _str_12 + 2, 100)
mwrite("u8", _str_12 + 3, 93)
mwrite("u8", _str_12 + 4, 9)
mwrite("u8", _str_13 + 0, 91)
mwrite("u8", _str_13 + 1, 45)
mwrite("u8", _str_13 + 2, 93)
mwrite("u8", _str_13 + 3, 9)
mwrite("u8", _str_14 + 0, 37)
mwrite("u8", _str_14 + 1, 45)
mwrite("u8", _str_14 + 2, 57)
mwrite("u8", _str_14 + 3, 115)
mwrite("u8", _str_14 + 4, 9)
mwrite("u8", _str_15 + 0, 37)
mwrite("u8", _str_15 + 1, 100)
mwrite("u8", _str_16 + 0, 32)
mwrite("u8", _str_16 + 1, 37)
mwrite("u8", _str_16 + 2, 100)
mwrite("u8", _str_17 + 0, 37)
mwrite("u8", _str_17 + 1, 100)
mwrite("u8", _str_17 + 2, 32)
mwrite("u8", _str_17 + 3, 37)
mwrite("u8", _str_17 + 4, 100)
mwrite("u8", _str_18 + 0, 9)
mwrite("u8", _str_18 + 1, 59)
mwrite("u8", _str_18 + 2, 32)
mwrite("u8", _str_19 + 0, 9)
mwrite("u8", _str_19 + 1, 59)
mwrite("u8", _str_19 + 2, 32)
mwrite("u8", _str_19 + 3, 37)
mwrite("u8", _str_19 + 4, 115)
mwrite("u8", _str_20 + 0, 45)
mwrite("u8", _str_22 + 0, 9)
mwrite("u8", _str_22 + 1, 59)
mwrite("u8", _str_22 + 2, 32)
mwrite("u8", _str_22 + 3, 116)
mwrite("u8", _str_22 + 4, 111)
mwrite("u8", _str_22 + 5, 32)
mwrite("u8", _str_22 + 6, 37)
mwrite("u8", _str_22 + 7, 100)
mwrite("u8", _str_23 + 0, 9)
mwrite("u8", _str_23 + 1, 59)
mwrite("u8", _str_23 + 2, 32)
mwrite("u8", _str_23 + 3, 37)
mwrite("u8", _str_23 + 4, 112)
mwrite("u8", _str_24 + 0, 9)
mwrite("u8", _str_24 + 1, 59)
mwrite("u8", _str_24 + 2, 32)
mwrite("u8", _str_24 + 3, 37)
mwrite("u8", _str_24 + 4, 100)
mwrite("u8", _str_26 + 0, 110)
mwrite("u8", _str_26 + 1, 105)
mwrite("u8", _str_26 + 2, 108)
mwrite("u8", _str_27 + 0, 116)
mwrite("u8", _str_27 + 1, 114)
mwrite("u8", _str_27 + 2, 117)
mwrite("u8", _str_27 + 3, 101)
mwrite("u8", _str_28 + 0, 102)
mwrite("u8", _str_28 + 1, 97)
mwrite("u8", _str_28 + 2, 108)
mwrite("u8", _str_28 + 3, 115)
mwrite("u8", _str_28 + 4, 101)
mwrite("u8", _str_29 + 0, 37)
mwrite("u8", _str_29 + 1, 46)
mwrite("u8", _str_29 + 2, 49)
mwrite("u8", _str_29 + 3, 52)
mwrite("u8", _str_29 + 4, 103)
mwrite("u8", _str_30 + 0, 63)
mwrite("u8", _str_30 + 1, 32)
mwrite("u8", _str_30 + 2, 116)
mwrite("u8", _str_30 + 3, 121)
mwrite("u8", _str_30 + 4, 112)
mwrite("u8", _str_30 + 5, 101)
mwrite("u8", _str_30 + 6, 61)
mwrite("u8", _str_30 + 7, 37)
mwrite("u8", _str_30 + 8, 100)
mwrite("u8", _str_31 + 0, 92)
mwrite("u8", _str_31 + 1, 34)
mwrite("u8", _str_32 + 0, 92)
mwrite("u8", _str_32 + 1, 92)
mwrite("u8", _str_33 + 0, 92)
mwrite("u8", _str_33 + 1, 97)
mwrite("u8", _str_34 + 0, 92)
mwrite("u8", _str_34 + 1, 98)
mwrite("u8", _str_35 + 0, 92)
mwrite("u8", _str_35 + 1, 102)
mwrite("u8", _str_36 + 0, 92)
mwrite("u8", _str_36 + 1, 110)
mwrite("u8", _str_37 + 0, 92)
mwrite("u8", _str_37 + 1, 114)
mwrite("u8", _str_38 + 0, 92)
mwrite("u8", _str_38 + 1, 116)
mwrite("u8", _str_39 + 0, 92)
mwrite("u8", _str_39 + 1, 118)
mwrite("u8", _str_40 + 0, 92)
mwrite("u8", _str_40 + 1, 37)
mwrite("u8", _str_40 + 2, 48)
mwrite("u8", _str_40 + 3, 51)
mwrite("u8", _str_40 + 4, 117)
mwrite("u8", _str_41 + 0, 99)
mwrite("u8", _str_41 + 1, 111)
mwrite("u8", _str_41 + 2, 110)
mwrite("u8", _str_41 + 3, 115)
mwrite("u8", _str_41 + 4, 116)
mwrite("u8", _str_41 + 5, 97)
mwrite("u8", _str_41 + 6, 110)
mwrite("u8", _str_41 + 7, 116)
mwrite("u8", _str_41 + 8, 115)
mwrite("u8", _str_41 + 9, 32)
mwrite("u8", _str_41 + 10, 40)
mwrite("u8", _str_41 + 11, 37)
mwrite("u8", _str_41 + 12, 100)
mwrite("u8", _str_41 + 13, 41)
mwrite("u8", _str_41 + 14, 32)
mwrite("u8", _str_41 + 15, 102)
mwrite("u8", _str_41 + 16, 111)
mwrite("u8", _str_41 + 17, 114)
mwrite("u8", _str_41 + 18, 32)
mwrite("u8", _str_41 + 19, 37)
mwrite("u8", _str_41 + 20, 112)
mwrite("u8", _str_41 + 21, 58)
mwrite("u8", _str_41 + 22, 10)
mwrite("u8", _str_42 + 0, 108)
mwrite("u8", _str_42 + 1, 111)
mwrite("u8", _str_42 + 2, 99)
mwrite("u8", _str_42 + 3, 97)
mwrite("u8", _str_42 + 4, 108)
mwrite("u8", _str_42 + 5, 115)
mwrite("u8", _str_42 + 6, 32)
mwrite("u8", _str_42 + 7, 40)
mwrite("u8", _str_42 + 8, 37)
mwrite("u8", _str_42 + 9, 100)
mwrite("u8", _str_42 + 10, 41)
mwrite("u8", _str_42 + 11, 32)
mwrite("u8", _str_42 + 12, 102)
mwrite("u8", _str_42 + 13, 111)
mwrite("u8", _str_42 + 14, 114)
mwrite("u8", _str_42 + 15, 32)
mwrite("u8", _str_42 + 16, 37)
mwrite("u8", _str_42 + 17, 112)
mwrite("u8", _str_42 + 18, 58)
mwrite("u8", _str_42 + 19, 10)
mwrite("u8", _str_43 + 0, 9)
mwrite("u8", _str_43 + 1, 37)
mwrite("u8", _str_43 + 2, 100)
mwrite("u8", _str_43 + 3, 9)
mwrite("u8", _str_43 + 4, 37)
mwrite("u8", _str_43 + 5, 115)
mwrite("u8", _str_43 + 6, 9)
mwrite("u8", _str_43 + 7, 37)
mwrite("u8", _str_43 + 8, 100)
mwrite("u8", _str_43 + 9, 9)
mwrite("u8", _str_43 + 10, 37)
mwrite("u8", _str_43 + 11, 100)
mwrite("u8", _str_43 + 12, 10)
mwrite("u8", _str_44 + 0, 117)
mwrite("u8", _str_44 + 1, 112)
mwrite("u8", _str_44 + 2, 118)
mwrite("u8", _str_44 + 3, 97)
mwrite("u8", _str_44 + 4, 108)
mwrite("u8", _str_44 + 5, 117)
mwrite("u8", _str_44 + 6, 101)
mwrite("u8", _str_44 + 7, 115)
mwrite("u8", _str_44 + 8, 32)
mwrite("u8", _str_44 + 9, 40)
mwrite("u8", _str_44 + 10, 37)
mwrite("u8", _str_44 + 11, 100)
mwrite("u8", _str_44 + 12, 41)
mwrite("u8", _str_44 + 13, 32)
mwrite("u8", _str_44 + 14, 102)
mwrite("u8", _str_44 + 15, 111)
mwrite("u8", _str_44 + 16, 114)
mwrite("u8", _str_44 + 17, 32)
mwrite("u8", _str_44 + 18, 37)
mwrite("u8", _str_44 + 19, 112)
mwrite("u8", _str_44 + 20, 58)
mwrite("u8", _str_44 + 21, 10)
mwrite("u8", _str_45 + 0, 9)
mwrite("u8", _str_45 + 1, 37)
mwrite("u8", _str_45 + 2, 100)
mwrite("u8", _str_45 + 3, 9)
mwrite("u8", _str_45 + 4, 37)
mwrite("u8", _str_45 + 5, 115)
mwrite("u8", _str_45 + 6, 10)
