--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 4371
local _str_1 = _mglobals + 4375
local _str_2 = _mglobals + 4381
local _str_3 = _mglobals + 4384
local _str_4 = _mglobals + 4389
local _str_5 = _mglobals + 4396
local _str_6 = _mglobals + 4400
local _str_7 = _mglobals + 4406
local _str_8 = _mglobals + 4410
local _str_9 = _mglobals + 4419
local _str_10 = _mglobals + 4422
local _str_11 = _mglobals + 4425
local _str_12 = _mglobals + 4431
local _str_13 = _mglobals + 4435
local _str_14 = _mglobals + 4439
local _str_15 = _mglobals + 4442
local _str_16 = _mglobals + 4449
local _str_17 = _mglobals + 4456
local _str_18 = _mglobals + 4461
local _str_19 = _mglobals + 4466
local _str_20 = _mglobals + 4472
local _str_21 = _mglobals + 4478
local _str_22 = _mglobals + 4481
local _str_23 = _mglobals + 4485
local _str_24 = _mglobals + 4488
local _str_25 = _mglobals + 4491
local _str_26 = _mglobals + 4494
local _str_27 = _mglobals + 4497
local _str_28 = _mglobals + 4506
local _str_29 = _mglobals + 4513
local _str_30 = _mglobals + 4522
luaX_tokens = _mglobals + 4528
local _str_31 = _mglobals + 4784
local _str_32 = _mglobals + 4793
local _str_33 = _mglobals + 4796
local _str_34 = _mglobals + 4806
local _str_35 = _mglobals + 4819
local _str_36 = _mglobals + 4844
local _str_38 = _mglobals + 4874
local _str_39 = _mglobals + 4899
local _str_40 = _mglobals + 4922
local _str_41 = _mglobals + 4946
local _str_42 = _mglobals + 4979
local _str_43 = _mglobals + 4997
local _str_46 = _mglobals + 5023

-- void (ptr)
function luaX_init(a0: ptr): unknown
	local v0lo: number, v0hi: number, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: number, v7: number, v8lo: number, v8hi: number, v9: ptr, v10: number, v11: boolean
	v0lo, v0hi = 0, 0
	while true do
		v1 = (luaX_tokens + (bit32.bxor(v0lo, 2147483648) - 2147483648) * 8)
		v2 = mread("ptr", v1)
		v3lo, v3hi = strlen(v2)
		v4 = luaS_newlstr(a0, v2, v3lo, v3hi)
		v5 = (v4 + 9)
		v6 = mread("u8", v5)
		v7 = bit32.bor(v6, 32)
		mwrite("u8", v5, v7)
		v8lo, v8hi = bit32.band(v0lo + 1, 0xFFFFFFFF), bit32.band(v0hi + 0 + (v0lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
		v9 = (v4 + 10)
		v10 = bit32.band(v8lo, 255)
		mwrite("u8", v9, v10)
		v11 = (v8lo == 21 and v8hi == 0)
		if v11 then
			break
		end
		v0lo, v0hi = v8lo, v8hi
	end
	return
end
_functab[373] = luaX_init
mwrite("u32", _mfunctab + 1180, 373)

-- ptr (ptr, i32)
function luaX_token2str(a0: ptr, a1: number): ptr
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: number, v6: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13: ptr, v14: ptr, v15: ptr, v16: ptr
	v0 = ((bit32.bxor(a1, 2147483648) - 2147483648) < (bit32.bxor(257, 2147483648) - 2147483648))
	if v0 then
		v1 = __ctype_b_loc()
		v2 = mread("ptr", v1)
		v3lo, v3hi = a1, bit32.arshift(a1, 31)
		v4 = (v2 + (bit32.bxor(v3lo, 2147483648) - 2147483648) * 2)
		v5 = mread("u16", v4)
		v6 = bit32.band(v5, 2)
		v7 = (v6 == 0)
		v8 = (a0 + 56)
		v9 = mread("ptr", v8)
		if v7 then
			v11 = luaO_pushfstring(v9, _str_32, a1)
			v16 = v11
		else
			v10 = luaO_pushfstring(v9, _str_31, a1)
			v16 = v10
		end
	else
		v12lo, v12hi = a1, 0
		v13 = (luaX_tokens + (bit32.bxor(v12lo, 2147483648) - 2147483648) * 8)
		v14 = (v13 - 2056)
		v15 = mread("ptr", v14)
		v16 = v15
	end
	return v16
end
_functab[374] = luaX_token2str
mwrite("u32", _mfunctab + 1184, 374)

-- void (ptr, ptr, i32)
function luaX_lexerror(a0: ptr, a1: ptr, a2: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: number, v8: ptr, v9: boolean, v10: ptr, v11: number, v12: boolean, v13: ptr, v14: ptr, v15: ptr, v16: boolean, v17: ptr, v18: ptr, v19lo: number, v19hi: number, v20: ptr, v21: number, v22: number, v23: boolean, v24: ptr, v25: ptr, v26lo: number, v26hi: number, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr
	_msp += (-_msp) % 16
	v0 = _msp
	_msp += 80
	llvm_lifetime_start_p0(v0)
	v1 = (a0 + 80)
	v2 = mread("ptr", v1)
	v3 = (v2 + 24)
	luaO_chunkid(v0, v3, 80, 0)
	v4 = (a0 + 56)
	v5 = mread("ptr", v4)
	v6 = (a0 + 4)
	v7 = mread("u32", v6)
	v8 = luaO_pushfstring(v5, _str_33, v0, v7, a1)
	v9 = (a2 == 0)
	if v9 then
	else
		v10 = mread("ptr", v4)
		v11 = bit32.band((a2 + 4294967012), 4294967295)
		v12 = (v11 < 3)
		if v12 then
			save(a0, 0)
			v13 = (a0 + 72)
			v14 = mread("ptr", v13)
			v15 = mread("ptr", v14)
			v30 = v15
		else
			v16 = ((bit32.bxor(a2, 2147483648) - 2147483648) < (bit32.bxor(257, 2147483648) - 2147483648))
			if v16 then
				v17 = __ctype_b_loc()
				v18 = mread("ptr", v17)
				v19lo, v19hi = a2, bit32.arshift(a2, 31)
				v20 = (v18 + (bit32.bxor(v19lo, 2147483648) - 2147483648) * 2)
				v21 = mread("u16", v20)
				v22 = bit32.band(v21, 2)
				v23 = (v22 == 0)
				if v23 then
					v25 = luaO_pushfstring(v10, _str_32, a2)
					v30 = v25
				else
					v24 = luaO_pushfstring(v10, _str_31, a2)
					v30 = v24
				end
			else
				v26lo, v26hi = a2, 0
				v27 = (luaX_tokens + (bit32.bxor(v26lo, 2147483648) - 2147483648) * 8)
				v28 = (v27 - 2056)
				v29 = mread("ptr", v28)
				v30 = v29
			end
		end
		v31 = luaO_pushfstring(v10, _str_34, v8, v30)
	end
	v32 = mread("ptr", v4)
	luaD_throw(v32, 3)
	llvm_lifetime_end_p0(v0)
	return
end
_functab[375] = luaX_lexerror
mwrite("u32", _mfunctab + 1188, 375)

-- void (ptr, ptr)
function luaX_syntaxerror(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: number
	v0 = (a0 + 16)
	v1 = mread("u32", v0)
	luaX_lexerror(a0, a1, v1)
	return
end
_functab[218] = luaX_syntaxerror
mwrite("u32", _mfunctab + 1192, 218)

-- ptr (ptr, ptr, i64)
function luaX_newstring(a0: ptr, a1: ptr, loa2: number, hia2: number): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: boolean, v11: ptr, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16lo: number, v16hi: number, v17: boolean
	v0 = (a0 + 56)
	v1 = mread("ptr", v0)
	v2 = luaS_newlstr(v1, a1, loa2, hia2)
	v3 = (a0 + 48)
	v4 = mread("ptr", v3)
	v5 = (v4 + 8)
	v6 = mread("ptr", v5)
	v7 = luaH_setstr(v1, v6, v2)
	v8 = (v7 + 8)
	v9 = mread("u32", v8)
	v10 = (v9 == 0)
	if v10 then
		mwrite("u32", v7, 1)
		mwrite("u32", v8, 1)
		v11 = (v1 + 32)
		v12 = mread("ptr", v11)
		v13 = (v12 + 120)
		v14lo, v14hi = mread("u32", v13), mread("u32", (v13 + 4))
		v15 = (v12 + 112)
		v16lo, v16hi = mread("u32", v15), mread("u32", (v15 + 4))
		v17 = (v14hi < v16hi or (v14hi == v16hi and v14lo < v16lo))
		if v17 then
		else
			luaC_step(v1)
		end
	end
	return v2
end
_functab[376] = luaX_newstring
mwrite("u32", _mfunctab + 1196, 376)

-- void (ptr, ptr, ptr, ptr)
function luaX_setinput(a0: ptr, a1: ptr, a2: ptr, a3: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17lo: number, v17hi: number, v18lo: number, v18hi: number, v19: boolean, v20: ptr, v21: ptr, v22: ptr, v23: number, v24: number, v25: number, v26: number
	v0 = (a1 + 88)
	mwrite("u8", v0, 46)
	v1 = (a1 + 56)
	mwrite("ptr", v1, a0)
	v2 = (a1 + 32)
	mwrite("u32", v2, 287)
	v3 = (a1 + 64)
	mwrite("ptr", v3, a2)
	v4 = (a1 + 48)
	mwrite("ptr", v4, 0)
	v5 = (a1 + 4)
	mwrite("u32", v5, 1)
	v6 = (a1 + 8)
	mwrite("u32", v6, 1)
	v7 = (a1 + 80)
	mwrite("ptr", v7, a3)
	v8 = (a1 + 72)
	v9 = mread("ptr", v8)
	v10 = mread("ptr", v9)
	v11 = (v9 + 16)
	v12lo, v12hi = mread("u32", v11), mread("u32", (v11 + 4))
	v13 = luaM_realloc_(a0, v10, v12lo, v12hi, 32, 0)
	v14 = mread("ptr", v8)
	mwrite("ptr", v14, v13)
	v15 = (v14 + 16)
	mwrite("u32", v15, 32)
	mwrite("u32", (v15 + 4), 0)
	v16 = mread("ptr", v3)
	v17lo, v17hi = mread("u32", v16), mread("u32", (v16 + 4))
	v18lo, v18hi = bit32.band(v17lo + 4294967295, 0xFFFFFFFF), bit32.band(v17hi + 4294967295 + (v17lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	mwrite("u32", v16, v18lo)
	mwrite("u32", (v16 + 4), v18hi)
	v19 = (v17lo == 0 and v17hi == 0)
	if v19 then
		v25 = luaZ_fill(v16)
		v26 = v25
	else
		v20 = (v16 + 8)
		v21 = mread("ptr", v20)
		v22 = (v21 + 1)
		mwrite("ptr", v20, v22)
		v23 = mread("u8", v21)
		v24 = v23
		v26 = v24
	end
	mwrite("u32", a1, v26)
	return
end
_functab[377] = luaX_setinput
mwrite("u32", _mfunctab + 1200, 377)

-- void (ptr)
function luaX_next(a0: ptr): unknown
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4: number, v5: boolean, v6: ptr, v7: ptr, v8: number
	v0 = (a0 + 4)
	v1 = mread("u32", v0)
	v2 = (a0 + 8)
	mwrite("u32", v2, v1)
	v3 = (a0 + 32)
	v4 = mread("u32", v3)
	v5 = (v4 == 287)
	v6 = (a0 + 16)
	if v5 then
		v7 = (a0 + 24)
		v8 = llex(a0, v7)
		mwrite("u32", v6, v8)
	else
		llvm_memcpy_p0_p0_i64(v6, v3, 16, 0, false)
		mwrite("u32", v3, 287)
	end
	return
end
_functab[379] = luaX_next
mwrite("u32", _mfunctab + 1204, 379)

-- i32 (ptr, ptr)
function llex(a0: ptr, a1: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: number, v9: number, v10: ptr, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13: boolean, v14: ptr, v15: ptr, v16: ptr, v17: number, v18: number, v19: number, v20: number, v21: boolean, v22: ptr, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25: boolean, v26: ptr, v27: ptr, v28: ptr, v29: number, v30: number, v31: number, v32: number, v33: boolean, v34: number, v35: number, v36: ptr, v37: ptr, v38: boolean, v39: number, v40: ptr, v41: ptr, v42: number, v43: ptr, v44lo: number, v44hi: number, v45lo: number, v45hi: number, v46: boolean, v47: ptr, v48: ptr, v49: ptr, v50: number, v51: number, v52: number, v53: number, v54: number, v55: boolean, v56: boolean, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: number, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69: ptr, v70: ptr, v71lo: number, v71hi: number, v72lo: number, v72hi: number, v73: boolean, v74: ptr, v75: ptr, v76: ptr, v77: number, v78: number, v79: number, v80: number, v81: boolean, v82: ptr, v83lo: number, v83hi: number, v84lo: number, v84hi: number, v85: boolean, v86: ptr, v87: ptr, v88: ptr, v89: number, v90: number, v91: number, v92: number, v93: ptr, v94lo: number, v94hi: number, v95lo: number, v95hi: number, v96: boolean, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 16
			v0 = _msp
			_msp += 80
			_msp += (-_msp) % 16
			v1 = _msp
			_msp += 80
			_msp += (-_msp) % 16
			v2 = _msp
			_msp += 80
			_msp += (-_msp) % 16
			v3 = _msp
			_msp += 80
			v4 = (a0 + 72)
			v5 = mread("ptr", v4)
			v6 = (v5 + 8)
			mwrite("u32", v6, 0)
			mwrite("u32", (v6 + 4), 0)
			v7 = (a0 + 64)
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			v8 = mread("u32", a0)
			v9 = v8
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			if v9 == 10 or v9 == 13 then
				_dispatchPc = 126
			elseif v9 == 45 then
				_dispatchPc = 109
			elseif v9 == 91 then
				_dispatchPc = 97
			elseif v9 == 61 then
				_dispatchPc = 100
			elseif v9 == 60 then
				_dispatchPc = 89
			elseif v9 == 62 then
				_dispatchPc = 81
			elseif v9 == 126 then
				_dispatchPc = 73
			elseif v9 == 34 or v9 == 39 then
				_dispatchPc = 17
			elseif v9 == 46 then
				_dispatchPc = 3
			elseif v9 == 4294967295 then
				__v[954] = 287
				_dispatchPc = 150
			else
				_dispatchPc = 128
			end
		elseif _dispatchPc == 3 then
			save(a0, 46)
			__v[704] = mread("ptr", v7)
			__v[706], __v[707] = mread("u32", __v[704]), mread("u32", (__v[704] + 4))
			__v[708], __v[709] = bit32.band(__v[706] + 4294967295, 0xFFFFFFFF), bit32.band(__v[707] + 4294967295 + (__v[706] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[704], __v[708])
			mwrite("u32", (__v[704] + 4), __v[709])
			__v[710] = (__v[706] == 0 and __v[707] == 0)
			if __v[710] then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			__v[712] = (__v[704] + 8)
			__v[714] = mread("ptr", __v[712])
			__v[716] = (__v[714] + 1)
			mwrite("ptr", __v[712], __v[716])
			__v[718] = mread("u8", __v[714])
			__v[720] = __v[718]
			__v[724] = __v[720]
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			__v[722] = luaZ_fill(__v[704])
			__v[724] = __v[722]
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			mwrite("u32", a0, __v[724])
			__v[726] = bit32.band(__v[724], 255)
			if __v[726] == 46 or __v[726] == 0 then
				_dispatchPc = 7
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 7 then
			save(a0, __v[724])
			__v[728] = mread("ptr", v7)
			__v[730], __v[731] = mread("u32", __v[728]), mread("u32", (__v[728] + 4))
			__v[732], __v[733] = bit32.band(__v[730] + 4294967295, 0xFFFFFFFF), bit32.band(__v[731] + 4294967295 + (__v[730] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[728], __v[732])
			mwrite("u32", (__v[728] + 4), __v[733])
			__v[734] = (__v[730] == 0 and __v[731] == 0)
			if __v[734] then
				_dispatchPc = 9
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			__v[736] = (__v[728] + 8)
			__v[738] = mread("ptr", __v[736])
			__v[740] = (__v[738] + 1)
			mwrite("ptr", __v[736], __v[740])
			__v[742] = mread("u8", __v[738])
			__v[744] = __v[742]
			__v[748] = __v[744]
			_dispatchPc = 10
		elseif _dispatchPc == 9 then
			__v[746] = luaZ_fill(__v[728])
			__v[748] = __v[746]
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			mwrite("u32", a0, __v[748])
			__v[750] = bit32.band(__v[748], 255)
			if __v[750] == 46 or __v[750] == 0 then
				_dispatchPc = 11
			else
				__v[954] = 278
				_dispatchPc = 150
			end
		elseif _dispatchPc == 11 then
			save(a0, __v[748])
			__v[752] = mread("ptr", v7)
			__v[754], __v[755] = mread("u32", __v[752]), mread("u32", (__v[752] + 4))
			__v[756], __v[757] = bit32.band(__v[754] + 4294967295, 0xFFFFFFFF), bit32.band(__v[755] + 4294967295 + (__v[754] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[752], __v[756])
			mwrite("u32", (__v[752] + 4), __v[757])
			__v[758] = (__v[754] == 0 and __v[755] == 0)
			if __v[758] then
				_dispatchPc = 13
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			__v[760] = (__v[752] + 8)
			__v[762] = mread("ptr", __v[760])
			__v[764] = (__v[762] + 1)
			mwrite("ptr", __v[760], __v[764])
			__v[766] = mread("u8", __v[762])
			__v[768] = __v[766]
			__v[772] = __v[768]
			_dispatchPc = 14
		elseif _dispatchPc == 13 then
			__v[770] = luaZ_fill(__v[752])
			__v[772] = __v[770]
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			mwrite("u32", a0, __v[772])
			__v[954] = 279
			_dispatchPc = 150
		elseif _dispatchPc == 15 then
			__v[774] = __ctype_b_loc()
			__v[776] = mread("ptr", __v[774])
			__v[778], __v[779] = __v[724], bit32.arshift(__v[724], 31)
			__v[780] = (__v[776] + (bit32.bxor(__v[778], 2147483648) - 2147483648) * 2)
			__v[782] = mread("u16", __v[780])
			__v[784] = bit32.band(__v[782], 2048)
			__v[786] = (__v[784] == 0)
			if __v[786] then
				__v[954] = 46
				_dispatchPc = 150
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			read_numeral(a0, a1)
			__v[954] = 284
			_dispatchPc = 150
		elseif _dispatchPc == 17 then
			save(a0, v9)
			__v[324] = mread("ptr", v7)
			__v[326], __v[327] = mread("u32", __v[324]), mread("u32", (__v[324] + 4))
			__v[328], __v[329] = bit32.band(__v[326] + 4294967295, 0xFFFFFFFF), bit32.band(__v[327] + 4294967295 + (__v[326] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[324], __v[328])
			mwrite("u32", (__v[324] + 4), __v[329])
			__v[330] = (__v[326] == 0 and __v[327] == 0)
			if __v[330] then
				_dispatchPc = 19
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			__v[332] = (__v[324] + 8)
			__v[334] = mread("ptr", __v[332])
			__v[336] = (__v[334] + 1)
			mwrite("ptr", __v[332], __v[336])
			__v[338] = mread("u8", __v[334])
			__v[340] = __v[338]
			__v[344] = __v[340]
			_dispatchPc = 20
		elseif _dispatchPc == 19 then
			__v[342] = luaZ_fill(__v[324])
			__v[344] = __v[342]
			_dispatchPc = 20
		elseif _dispatchPc == 20 then
			mwrite("u32", a0, __v[344])
			__v[346] = (__v[344] == v9)
			if __v[346] then
				_dispatchPc = 66
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			__v[348] = (a0 + 80)
			__v[350] = (a0 + 56)
			__v[352] = (a0 + 4)
			__v[356] = __v[344]
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			if __v[356] == 4294967295 then
				_dispatchPc = 59
			elseif __v[356] == 10 or __v[356] == 13 then
				_dispatchPc = 58
			elseif __v[356] == 92 then
				_dispatchPc = 23
			else
				_dispatchPc = 61
			end
		elseif _dispatchPc == 23 then
			__v[394] = mread("ptr", v7)
			__v[396], __v[397] = mread("u32", __v[394]), mread("u32", (__v[394] + 4))
			__v[398], __v[399] = bit32.band(__v[396] + 4294967295, 0xFFFFFFFF), bit32.band(__v[397] + 4294967295 + (__v[396] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[394], __v[398])
			mwrite("u32", (__v[394] + 4), __v[399])
			__v[400] = (__v[396] == 0 and __v[397] == 0)
			if __v[400] then
				_dispatchPc = 25
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			__v[402] = (__v[394] + 8)
			__v[404] = mread("ptr", __v[402])
			__v[406] = (__v[404] + 1)
			mwrite("ptr", __v[402], __v[406])
			__v[408] = mread("u8", __v[404])
			__v[410] = __v[408]
			__v[414] = __v[410]
			_dispatchPc = 26
		elseif _dispatchPc == 25 then
			__v[412] = luaZ_fill(__v[394])
			__v[414] = __v[412]
			_dispatchPc = 26
		elseif _dispatchPc == 26 then
			mwrite("u32", a0, __v[414])
			if __v[414] == 97 then
				__v[584] = 7
				_dispatchPc = 34
			elseif __v[414] == 98 then
				_dispatchPc = 33
			elseif __v[414] == 102 then
				_dispatchPc = 32
			elseif __v[414] == 110 then
				_dispatchPc = 31
			elseif __v[414] == 114 then
				_dispatchPc = 30
			elseif __v[414] == 116 then
				_dispatchPc = 29
			elseif __v[414] == 118 then
				_dispatchPc = 28
			elseif __v[414] == 10 or __v[414] == 13 then
				_dispatchPc = 27
			elseif __v[414] == 4294967295 then
				_dispatchPc = 60
			else
				_dispatchPc = 38
			end
		elseif _dispatchPc == 27 then
			save(a0, 10)
			inclinenumber(a0)
			_dispatchPc = 60
		elseif _dispatchPc == 28 then
			__v[584] = 11
			_dispatchPc = 34
		elseif _dispatchPc == 29 then
			__v[584] = 9
			_dispatchPc = 34
		elseif _dispatchPc == 30 then
			__v[584] = 13
			_dispatchPc = 34
		elseif _dispatchPc == 31 then
			__v[584] = 10
			_dispatchPc = 34
		elseif _dispatchPc == 32 then
			__v[584] = 12
			_dispatchPc = 34
		elseif _dispatchPc == 33 then
			__v[584] = 8
			_dispatchPc = 34
		elseif _dispatchPc == 34 then
			save(a0, __v[584])
			__v[586] = mread("ptr", v7)
			__v[588], __v[589] = mread("u32", __v[586]), mread("u32", (__v[586] + 4))
			__v[590], __v[591] = bit32.band(__v[588] + 4294967295, 0xFFFFFFFF), bit32.band(__v[589] + 4294967295 + (__v[588] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[586], __v[590])
			mwrite("u32", (__v[586] + 4), __v[591])
			__v[592] = (__v[588] == 0 and __v[589] == 0)
			if __v[592] then
				_dispatchPc = 36
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			__v[594] = (__v[586] + 8)
			__v[596] = mread("ptr", __v[594])
			__v[598] = (__v[596] + 1)
			mwrite("ptr", __v[594], __v[598])
			__v[600] = mread("u8", __v[596])
			__v[602] = __v[600]
			__v[606] = __v[602]
			_dispatchPc = 37
		elseif _dispatchPc == 36 then
			__v[604] = luaZ_fill(__v[586])
			__v[606] = __v[604]
			_dispatchPc = 37
		elseif _dispatchPc == 37 then
			mwrite("u32", a0, __v[606])
			_dispatchPc = 60
		elseif _dispatchPc == 38 then
			__v[416] = __ctype_b_loc()
			__v[418] = mread("ptr", __v[416])
			__v[420], __v[421] = __v[414], bit32.arshift(__v[414], 31)
			__v[422] = (__v[418] + (bit32.bxor(__v[420], 2147483648) - 2147483648) * 2)
			__v[424] = mread("u16", __v[422])
			__v[426] = bit32.band(__v[424], 2048)
			__v[428] = (__v[426] == 0)
			if __v[428] then
				_dispatchPc = 54
			else
				_dispatchPc = 39
			end
		elseif _dispatchPc == 39 then
			__v[430] = bit32.band((__v[414] + 4294967248), 4294967295)
			__v[432] = mread("ptr", v7)
			__v[434], __v[435] = mread("u32", __v[432]), mread("u32", (__v[432] + 4))
			__v[436], __v[437] = bit32.band(__v[434] + 4294967295, 0xFFFFFFFF), bit32.band(__v[435] + 4294967295 + (__v[434] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[432], __v[436])
			mwrite("u32", (__v[432] + 4), __v[437])
			__v[438] = (__v[434] == 0 and __v[435] == 0)
			if __v[438] then
				_dispatchPc = 41
			else
				_dispatchPc = 40
			end
		elseif _dispatchPc == 40 then
			__v[462] = (__v[432] + 8)
			__v[464] = mread("ptr", __v[462])
			__v[466] = (__v[464] + 1)
			mwrite("ptr", __v[462], __v[466])
			__v[468] = mread("u8", __v[464])
			__v[470] = __v[468]
			__v[476], __v[478] = __v[418], __v[470]
			_dispatchPc = 42
		elseif _dispatchPc == 41 then
			__v[472] = luaZ_fill(__v[432])
			__v[474] = mread("ptr", __v[416])
			__v[476], __v[478] = __v[474], __v[472]
			_dispatchPc = 42
		elseif _dispatchPc == 42 then
			mwrite("u32", a0, __v[478])
			__v[480], __v[481] = __v[478], bit32.arshift(__v[478], 31)
			__v[482] = (__v[476] + (bit32.bxor(__v[480], 2147483648) - 2147483648) * 2)
			__v[484] = mread("u16", __v[482])
			__v[486] = bit32.band(__v[484], 2048)
			__v[488] = (__v[486] == 0)
			if __v[488] then
				__v[560] = __v[430]
				_dispatchPc = 51
			else
				_dispatchPc = 43
			end
		elseif _dispatchPc == 43 then
			__v[490] = bit32.band(((__v[430] * bit32.rshift(10, 16)) % 65536 * 65536 + __v[430] * bit32.band(10, 65535)), 4294967295)
			__v[492] = bit32.band((__v[490] + 4294967248), 4294967295)
			__v[494] = bit32.band((__v[492] + __v[478]), 4294967295)
			__v[496] = mread("ptr", v7)
			__v[498], __v[499] = mread("u32", __v[496]), mread("u32", (__v[496] + 4))
			__v[500], __v[501] = bit32.band(__v[498] + 4294967295, 0xFFFFFFFF), bit32.band(__v[499] + 4294967295 + (__v[498] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[496], __v[500])
			mwrite("u32", (__v[496] + 4), __v[501])
			__v[502] = (__v[498] == 0 and __v[499] == 0)
			if __v[502] then
				_dispatchPc = 45
			else
				_dispatchPc = 44
			end
		elseif _dispatchPc == 44 then
			__v[504] = (__v[496] + 8)
			__v[506] = mread("ptr", __v[504])
			__v[508] = (__v[506] + 1)
			mwrite("ptr", __v[504], __v[508])
			__v[510] = mread("u8", __v[506])
			__v[512] = __v[510]
			__v[518], __v[520] = __v[476], __v[512]
			_dispatchPc = 46
		elseif _dispatchPc == 45 then
			__v[514] = luaZ_fill(__v[496])
			__v[516] = mread("ptr", __v[416])
			__v[518], __v[520] = __v[516], __v[514]
			_dispatchPc = 46
		elseif _dispatchPc == 46 then
			mwrite("u32", a0, __v[520])
			__v[522], __v[523] = __v[520], bit32.arshift(__v[520], 31)
			__v[524] = (__v[518] + (bit32.bxor(__v[522], 2147483648) - 2147483648) * 2)
			__v[526] = mread("u16", __v[524])
			__v[528] = bit32.band(__v[526], 2048)
			__v[530] = (__v[528] == 0)
			if __v[530] then
				__v[560] = __v[494]
				_dispatchPc = 51
			else
				_dispatchPc = 47
			end
		elseif _dispatchPc == 47 then
			__v[532] = bit32.band(((__v[494] * bit32.rshift(10, 16)) % 65536 * 65536 + __v[494] * bit32.band(10, 65535)), 4294967295)
			__v[534] = bit32.band((__v[532] + 4294967248), 4294967295)
			__v[536] = bit32.band((__v[534] + __v[520]), 4294967295)
			__v[538] = mread("ptr", v7)
			__v[540], __v[541] = mread("u32", __v[538]), mread("u32", (__v[538] + 4))
			__v[542], __v[543] = bit32.band(__v[540] + 4294967295, 0xFFFFFFFF), bit32.band(__v[541] + 4294967295 + (__v[540] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[538], __v[542])
			mwrite("u32", (__v[538] + 4), __v[543])
			__v[544] = (__v[540] == 0 and __v[541] == 0)
			if __v[544] then
				_dispatchPc = 49
			else
				_dispatchPc = 48
			end
		elseif _dispatchPc == 48 then
			__v[546] = (__v[538] + 8)
			__v[548] = mread("ptr", __v[546])
			__v[550] = (__v[548] + 1)
			mwrite("ptr", __v[546], __v[550])
			__v[552] = mread("u8", __v[548])
			__v[554] = __v[552]
			__v[558] = __v[554]
			_dispatchPc = 50
		elseif _dispatchPc == 49 then
			__v[556] = luaZ_fill(__v[538])
			__v[558] = __v[556]
			_dispatchPc = 50
		elseif _dispatchPc == 50 then
			mwrite("u32", a0, __v[558])
			__v[560] = __v[536]
			_dispatchPc = 51
		elseif _dispatchPc == 51 then
			__v[562] = ((bit32.bxor(__v[560], 2147483648) - 2147483648) > (bit32.bxor(255, 2147483648) - 2147483648))
			if __v[562] then
				_dispatchPc = 52
			else
				_dispatchPc = 53
			end
		elseif _dispatchPc == 52 then
			llvm_lifetime_start_p0(v0)
			__v[564] = mread("ptr", __v[348])
			__v[566] = (__v[564] + 24)
			luaO_chunkid(v0, __v[566], 80, 0)
			__v[568] = mread("ptr", __v[350])
			__v[570] = mread("u32", __v[352])
			__v[572] = luaO_pushfstring(__v[568], _str_33, v0, __v[570], _str_43)
			__v[574] = mread("ptr", __v[350])
			save(a0, 0)
			__v[576] = mread("ptr", v4)
			__v[578] = mread("ptr", __v[576])
			__v[580] = luaO_pushfstring(__v[574], _str_34, __v[572], __v[578])
			__v[582] = mread("ptr", __v[350])
			luaD_throw(__v[582], 3)
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 53
		elseif _dispatchPc == 53 then
			save(a0, __v[560])
			_dispatchPc = 60
		elseif _dispatchPc == 54 then
			save(a0, __v[414])
			__v[440] = mread("ptr", v7)
			__v[442], __v[443] = mread("u32", __v[440]), mread("u32", (__v[440] + 4))
			__v[444], __v[445] = bit32.band(__v[442] + 4294967295, 0xFFFFFFFF), bit32.band(__v[443] + 4294967295 + (__v[442] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[440], __v[444])
			mwrite("u32", (__v[440] + 4), __v[445])
			__v[446] = (__v[442] == 0 and __v[443] == 0)
			if __v[446] then
				_dispatchPc = 56
			else
				_dispatchPc = 55
			end
		elseif _dispatchPc == 55 then
			__v[448] = (__v[440] + 8)
			__v[450] = mread("ptr", __v[448])
			__v[452] = (__v[450] + 1)
			mwrite("ptr", __v[448], __v[452])
			__v[454] = mread("u8", __v[450])
			__v[456] = __v[454]
			__v[460] = __v[456]
			_dispatchPc = 57
		elseif _dispatchPc == 56 then
			__v[458] = luaZ_fill(__v[440])
			__v[460] = __v[458]
			_dispatchPc = 57
		elseif _dispatchPc == 57 then
			mwrite("u32", a0, __v[460])
			_dispatchPc = 60
		elseif _dispatchPc == 58 then
			llvm_lifetime_start_p0(v1)
			__v[374] = mread("ptr", __v[348])
			__v[376] = (__v[374] + 24)
			luaO_chunkid(v1, __v[376], 80, 0)
			__v[378] = mread("ptr", __v[350])
			__v[380] = mread("u32", __v[352])
			__v[382] = luaO_pushfstring(__v[378], _str_33, v1, __v[380], _str_42)
			__v[384] = mread("ptr", __v[350])
			save(a0, 0)
			__v[386] = mread("ptr", v4)
			__v[388] = mread("ptr", __v[386])
			__v[390] = luaO_pushfstring(__v[384], _str_34, __v[382], __v[388])
			__v[392] = mread("ptr", __v[350])
			luaD_throw(__v[392], 3)
			llvm_lifetime_end_p0(v1)
			_dispatchPc = 60
		elseif _dispatchPc == 59 then
			llvm_lifetime_start_p0(v2)
			__v[358] = mread("ptr", __v[348])
			__v[360] = (__v[358] + 24)
			luaO_chunkid(v2, __v[360], 80, 0)
			__v[362] = mread("ptr", __v[350])
			__v[364] = mread("u32", __v[352])
			__v[366] = luaO_pushfstring(__v[362], _str_33, v2, __v[364], _str_42)
			__v[368] = mread("ptr", __v[350])
			__v[370] = luaO_pushfstring(__v[368], _str_34, __v[366], _str_30)
			__v[372] = mread("ptr", __v[350])
			luaD_throw(__v[372], 3)
			llvm_lifetime_end_p0(v2)
			_dispatchPc = 60
		elseif _dispatchPc == 60 then
			__v[354] = mread("u32", a0)
			__v[630] = __v[354]
			_dispatchPc = 65
		elseif _dispatchPc == 61 then
			save(a0, __v[356])
			__v[608] = mread("ptr", v7)
			__v[610], __v[611] = mread("u32", __v[608]), mread("u32", (__v[608] + 4))
			__v[612], __v[613] = bit32.band(__v[610] + 4294967295, 0xFFFFFFFF), bit32.band(__v[611] + 4294967295 + (__v[610] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[608], __v[612])
			mwrite("u32", (__v[608] + 4), __v[613])
			__v[614] = (__v[610] == 0 and __v[611] == 0)
			if __v[614] then
				_dispatchPc = 63
			else
				_dispatchPc = 62
			end
		elseif _dispatchPc == 62 then
			__v[616] = (__v[608] + 8)
			__v[618] = mread("ptr", __v[616])
			__v[620] = (__v[618] + 1)
			mwrite("ptr", __v[616], __v[620])
			__v[622] = mread("u8", __v[618])
			__v[624] = __v[622]
			__v[628] = __v[624]
			_dispatchPc = 64
		elseif _dispatchPc == 63 then
			__v[626] = luaZ_fill(__v[608])
			__v[628] = __v[626]
			_dispatchPc = 64
		elseif _dispatchPc == 64 then
			mwrite("u32", a0, __v[628])
			__v[630] = __v[628]
			_dispatchPc = 65
		elseif _dispatchPc == 65 then
			__v[632] = (__v[630] == v9)
			if __v[632] then
				_dispatchPc = 66
			else
				__v[356] = __v[630]
				_dispatchPc = 22
			end
		elseif _dispatchPc == 66 then
			save(a0, v9)
			__v[634] = mread("ptr", v7)
			__v[636], __v[637] = mread("u32", __v[634]), mread("u32", (__v[634] + 4))
			__v[638], __v[639] = bit32.band(__v[636] + 4294967295, 0xFFFFFFFF), bit32.band(__v[637] + 4294967295 + (__v[636] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[634], __v[638])
			mwrite("u32", (__v[634] + 4), __v[639])
			__v[640] = (__v[636] == 0 and __v[637] == 0)
			if __v[640] then
				_dispatchPc = 68
			else
				_dispatchPc = 67
			end
		elseif _dispatchPc == 67 then
			__v[642] = (__v[634] + 8)
			__v[644] = mread("ptr", __v[642])
			__v[646] = (__v[644] + 1)
			mwrite("ptr", __v[642], __v[646])
			__v[648] = mread("u8", __v[644])
			__v[650] = __v[648]
			__v[654] = __v[650]
			_dispatchPc = 69
		elseif _dispatchPc == 68 then
			__v[652] = luaZ_fill(__v[634])
			__v[654] = __v[652]
			_dispatchPc = 69
		elseif _dispatchPc == 69 then
			mwrite("u32", a0, __v[654])
			__v[656] = mread("ptr", v4)
			__v[658] = mread("ptr", __v[656])
			__v[660] = (__v[658] + 1)
			__v[662] = (__v[656] + 8)
			__v[664], __v[665] = mread("u32", __v[662]), mread("u32", (__v[662] + 4))
			__v[666], __v[667] = bit32.band(__v[664] + 4294967294, 0xFFFFFFFF), bit32.band(__v[665] + 4294967295 + (__v[664] + 4294967294 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[668] = (a0 + 56)
			__v[670] = mread("ptr", __v[668])
			__v[672] = luaS_newlstr(__v[670], __v[660], __v[666], __v[667])
			__v[674] = (a0 + 48)
			__v[676] = mread("ptr", __v[674])
			__v[678] = (__v[676] + 8)
			__v[680] = mread("ptr", __v[678])
			__v[682] = luaH_setstr(__v[670], __v[680], __v[672])
			__v[684] = (__v[682] + 8)
			__v[686] = mread("u32", __v[684])
			__v[688] = (__v[686] == 0)
			if __v[688] then
				_dispatchPc = 70
			else
				_dispatchPc = 72
			end
		elseif _dispatchPc == 70 then
			mwrite("u32", __v[682], 1)
			mwrite("u32", __v[684], 1)
			__v[690] = (__v[670] + 32)
			__v[692] = mread("ptr", __v[690])
			__v[694] = (__v[692] + 120)
			__v[696], __v[697] = mread("u32", __v[694]), mread("u32", (__v[694] + 4))
			__v[698] = (__v[692] + 112)
			__v[700], __v[701] = mread("u32", __v[698]), mread("u32", (__v[698] + 4))
			__v[702] = (__v[697] < __v[701] or (__v[697] == __v[701] and __v[696] < __v[700]))
			if __v[702] then
				_dispatchPc = 72
			else
				_dispatchPc = 71
			end
		elseif _dispatchPc == 71 then
			luaC_step(__v[670])
			_dispatchPc = 72
		elseif _dispatchPc == 72 then
			mwrite("ptr", a1, __v[672])
			__v[954] = 286
			_dispatchPc = 150
		elseif _dispatchPc == 73 then
			__v[278] = mread("ptr", v7)
			__v[280], __v[281] = mread("u32", __v[278]), mread("u32", (__v[278] + 4))
			__v[282], __v[283] = bit32.band(__v[280] + 4294967295, 0xFFFFFFFF), bit32.band(__v[281] + 4294967295 + (__v[280] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[278], __v[282])
			mwrite("u32", (__v[278] + 4), __v[283])
			__v[284] = (__v[280] == 0 and __v[281] == 0)
			if __v[284] then
				_dispatchPc = 75
			else
				_dispatchPc = 74
			end
		elseif _dispatchPc == 74 then
			__v[286] = (__v[278] + 8)
			__v[288] = mread("ptr", __v[286])
			__v[290] = (__v[288] + 1)
			mwrite("ptr", __v[286], __v[290])
			__v[292] = mread("u8", __v[288])
			__v[294] = __v[292]
			__v[298] = __v[294]
			_dispatchPc = 76
		elseif _dispatchPc == 75 then
			__v[296] = luaZ_fill(__v[278])
			__v[298] = __v[296]
			_dispatchPc = 76
		elseif _dispatchPc == 76 then
			mwrite("u32", a0, __v[298])
			__v[300] = (__v[298] == 61)
			if __v[300] then
				_dispatchPc = 77
			else
				__v[954] = 126
				_dispatchPc = 150
			end
		elseif _dispatchPc == 77 then
			__v[302] = mread("ptr", v7)
			__v[304], __v[305] = mread("u32", __v[302]), mread("u32", (__v[302] + 4))
			__v[306], __v[307] = bit32.band(__v[304] + 4294967295, 0xFFFFFFFF), bit32.band(__v[305] + 4294967295 + (__v[304] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[302], __v[306])
			mwrite("u32", (__v[302] + 4), __v[307])
			__v[308] = (__v[304] == 0 and __v[305] == 0)
			if __v[308] then
				_dispatchPc = 79
			else
				_dispatchPc = 78
			end
		elseif _dispatchPc == 78 then
			__v[310] = (__v[302] + 8)
			__v[312] = mread("ptr", __v[310])
			__v[314] = (__v[312] + 1)
			mwrite("ptr", __v[310], __v[314])
			__v[316] = mread("u8", __v[312])
			__v[318] = __v[316]
			__v[322] = __v[318]
			_dispatchPc = 80
		elseif _dispatchPc == 79 then
			__v[320] = luaZ_fill(__v[302])
			__v[322] = __v[320]
			_dispatchPc = 80
		elseif _dispatchPc == 80 then
			mwrite("u32", a0, __v[322])
			__v[954] = 283
			_dispatchPc = 150
		elseif _dispatchPc == 81 then
			__v[232] = mread("ptr", v7)
			__v[234], __v[235] = mread("u32", __v[232]), mread("u32", (__v[232] + 4))
			__v[236], __v[237] = bit32.band(__v[234] + 4294967295, 0xFFFFFFFF), bit32.band(__v[235] + 4294967295 + (__v[234] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[232], __v[236])
			mwrite("u32", (__v[232] + 4), __v[237])
			__v[238] = (__v[234] == 0 and __v[235] == 0)
			if __v[238] then
				_dispatchPc = 83
			else
				_dispatchPc = 82
			end
		elseif _dispatchPc == 82 then
			__v[240] = (__v[232] + 8)
			__v[242] = mread("ptr", __v[240])
			__v[244] = (__v[242] + 1)
			mwrite("ptr", __v[240], __v[244])
			__v[246] = mread("u8", __v[242])
			__v[248] = __v[246]
			__v[252] = __v[248]
			_dispatchPc = 84
		elseif _dispatchPc == 83 then
			__v[250] = luaZ_fill(__v[232])
			__v[252] = __v[250]
			_dispatchPc = 84
		elseif _dispatchPc == 84 then
			mwrite("u32", a0, __v[252])
			__v[254] = (__v[252] == 61)
			if __v[254] then
				_dispatchPc = 85
			else
				__v[954] = 62
				_dispatchPc = 150
			end
		elseif _dispatchPc == 85 then
			__v[256] = mread("ptr", v7)
			__v[258], __v[259] = mread("u32", __v[256]), mread("u32", (__v[256] + 4))
			__v[260], __v[261] = bit32.band(__v[258] + 4294967295, 0xFFFFFFFF), bit32.band(__v[259] + 4294967295 + (__v[258] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[256], __v[260])
			mwrite("u32", (__v[256] + 4), __v[261])
			__v[262] = (__v[258] == 0 and __v[259] == 0)
			if __v[262] then
				_dispatchPc = 87
			else
				_dispatchPc = 86
			end
		elseif _dispatchPc == 86 then
			__v[264] = (__v[256] + 8)
			__v[266] = mread("ptr", __v[264])
			__v[268] = (__v[266] + 1)
			mwrite("ptr", __v[264], __v[268])
			__v[270] = mread("u8", __v[266])
			__v[272] = __v[270]
			__v[276] = __v[272]
			_dispatchPc = 88
		elseif _dispatchPc == 87 then
			__v[274] = luaZ_fill(__v[256])
			__v[276] = __v[274]
			_dispatchPc = 88
		elseif _dispatchPc == 88 then
			mwrite("u32", a0, __v[276])
			__v[954] = 281
			_dispatchPc = 150
		elseif _dispatchPc == 89 then
			v93 = mread("ptr", v7)
			v94lo, v94hi = mread("u32", v93), mread("u32", (v93 + 4))
			v95lo, v95hi = bit32.band(v94lo + 4294967295, 0xFFFFFFFF), bit32.band(v94hi + 4294967295 + (v94lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v93, v95lo)
			mwrite("u32", (v93 + 4), v95hi)
			v96 = (v94lo == 0 and v94hi == 0)
			if v96 then
				_dispatchPc = 91
			else
				_dispatchPc = 90
			end
		elseif _dispatchPc == 90 then
			v97 = (v93 + 8)
			v98 = mread("ptr", v97)
			v99 = (v98 + 1)
			mwrite("ptr", v97, v99)
			__v[200] = mread("u8", v98)
			__v[202] = __v[200]
			__v[206] = __v[202]
			_dispatchPc = 92
		elseif _dispatchPc == 91 then
			__v[204] = luaZ_fill(v93)
			__v[206] = __v[204]
			_dispatchPc = 92
		elseif _dispatchPc == 92 then
			mwrite("u32", a0, __v[206])
			__v[208] = (__v[206] == 61)
			if __v[208] then
				_dispatchPc = 93
			else
				__v[954] = 60
				_dispatchPc = 150
			end
		elseif _dispatchPc == 93 then
			__v[210] = mread("ptr", v7)
			__v[212], __v[213] = mread("u32", __v[210]), mread("u32", (__v[210] + 4))
			__v[214], __v[215] = bit32.band(__v[212] + 4294967295, 0xFFFFFFFF), bit32.band(__v[213] + 4294967295 + (__v[212] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[210], __v[214])
			mwrite("u32", (__v[210] + 4), __v[215])
			__v[216] = (__v[212] == 0 and __v[213] == 0)
			if __v[216] then
				_dispatchPc = 95
			else
				_dispatchPc = 94
			end
		elseif _dispatchPc == 94 then
			__v[218] = (__v[210] + 8)
			__v[220] = mread("ptr", __v[218])
			__v[222] = (__v[220] + 1)
			mwrite("ptr", __v[218], __v[222])
			__v[224] = mread("u8", __v[220])
			__v[226] = __v[224]
			__v[230] = __v[226]
			_dispatchPc = 96
		elseif _dispatchPc == 95 then
			__v[228] = luaZ_fill(__v[210])
			__v[230] = __v[228]
			_dispatchPc = 96
		elseif _dispatchPc == 96 then
			mwrite("u32", a0, __v[230])
			__v[954] = 282
			_dispatchPc = 150
		elseif _dispatchPc == 97 then
			v54 = skip_sep(a0)
			v55 = ((bit32.bxor(v54, 2147483648) - 2147483648) > (bit32.bxor(4294967295, 2147483648) - 2147483648))
			if v55 then
				_dispatchPc = 108
			else
				_dispatchPc = 98
			end
		elseif _dispatchPc == 98 then
			v56 = (v54 == 4294967295)
			if v56 then
				__v[954] = 91
				_dispatchPc = 150
			else
				_dispatchPc = 99
			end
		elseif _dispatchPc == 99 then
			llvm_lifetime_start_p0(v3)
			v57 = (a0 + 80)
			v58 = mread("ptr", v57)
			v59 = (v58 + 24)
			luaO_chunkid(v3, v59, 80, 0)
			v60 = (a0 + 56)
			v61 = mread("ptr", v60)
			v62 = (a0 + 4)
			v63 = mread("u32", v62)
			v64 = luaO_pushfstring(v61, _str_33, v3, v63, _str_36)
			v65 = mread("ptr", v60)
			save(a0, 0)
			v66 = mread("ptr", v4)
			v67 = mread("ptr", v66)
			v68 = luaO_pushfstring(v65, _str_34, v64, v67)
			v69 = mread("ptr", v60)
			luaD_throw(v69, 3)
			llvm_lifetime_end_p0(v3)
			_dispatchPc = 100
		elseif _dispatchPc == 100 then
			v70 = mread("ptr", v7)
			v71lo, v71hi = mread("u32", v70), mread("u32", (v70 + 4))
			v72lo, v72hi = bit32.band(v71lo + 4294967295, 0xFFFFFFFF), bit32.band(v71hi + 4294967295 + (v71lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v70, v72lo)
			mwrite("u32", (v70 + 4), v72hi)
			v73 = (v71lo == 0 and v71hi == 0)
			if v73 then
				_dispatchPc = 102
			else
				_dispatchPc = 101
			end
		elseif _dispatchPc == 101 then
			v74 = (v70 + 8)
			v75 = mread("ptr", v74)
			v76 = (v75 + 1)
			mwrite("ptr", v74, v76)
			v77 = mread("u8", v75)
			v78 = v77
			v80 = v78
			_dispatchPc = 103
		elseif _dispatchPc == 102 then
			v79 = luaZ_fill(v70)
			v80 = v79
			_dispatchPc = 103
		elseif _dispatchPc == 103 then
			mwrite("u32", a0, v80)
			v81 = (v80 == 61)
			if v81 then
				_dispatchPc = 104
			else
				__v[954] = 61
				_dispatchPc = 150
			end
		elseif _dispatchPc == 104 then
			v82 = mread("ptr", v7)
			v83lo, v83hi = mread("u32", v82), mread("u32", (v82 + 4))
			v84lo, v84hi = bit32.band(v83lo + 4294967295, 0xFFFFFFFF), bit32.band(v83hi + 4294967295 + (v83lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v82, v84lo)
			mwrite("u32", (v82 + 4), v84hi)
			v85 = (v83lo == 0 and v83hi == 0)
			if v85 then
				_dispatchPc = 106
			else
				_dispatchPc = 105
			end
		elseif _dispatchPc == 105 then
			v86 = (v82 + 8)
			v87 = mread("ptr", v86)
			v88 = (v87 + 1)
			mwrite("ptr", v86, v88)
			v89 = mread("u8", v87)
			v90 = v89
			v92 = v90
			_dispatchPc = 107
		elseif _dispatchPc == 106 then
			v91 = luaZ_fill(v82)
			v92 = v91
			_dispatchPc = 107
		elseif _dispatchPc == 107 then
			mwrite("u32", a0, v92)
			__v[954] = 280
			_dispatchPc = 150
		elseif _dispatchPc == 108 then
			read_long_string(a0, a1, v54)
			__v[954] = 286
			_dispatchPc = 150
		elseif _dispatchPc == 109 then
			v10 = mread("ptr", v7)
			v11lo, v11hi = mread("u32", v10), mread("u32", (v10 + 4))
			v12lo, v12hi = bit32.band(v11lo + 4294967295, 0xFFFFFFFF), bit32.band(v11hi + 4294967295 + (v11lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v10, v12lo)
			mwrite("u32", (v10 + 4), v12hi)
			v13 = (v11lo == 0 and v11hi == 0)
			if v13 then
				_dispatchPc = 111
			else
				_dispatchPc = 110
			end
		elseif _dispatchPc == 110 then
			v14 = (v10 + 8)
			v15 = mread("ptr", v14)
			v16 = (v15 + 1)
			mwrite("ptr", v14, v16)
			v17 = mread("u8", v15)
			v18 = v17
			v20 = v18
			_dispatchPc = 112
		elseif _dispatchPc == 111 then
			v19 = luaZ_fill(v10)
			v20 = v19
			_dispatchPc = 112
		elseif _dispatchPc == 112 then
			mwrite("u32", a0, v20)
			v21 = (v20 == 45)
			if v21 then
				_dispatchPc = 113
			else
				__v[954] = 45
				_dispatchPc = 150
			end
		elseif _dispatchPc == 113 then
			v22 = mread("ptr", v7)
			v23lo, v23hi = mread("u32", v22), mread("u32", (v22 + 4))
			v24lo, v24hi = bit32.band(v23lo + 4294967295, 0xFFFFFFFF), bit32.band(v23hi + 4294967295 + (v23lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v22, v24lo)
			mwrite("u32", (v22 + 4), v24hi)
			v25 = (v23lo == 0 and v23hi == 0)
			if v25 then
				_dispatchPc = 115
			else
				_dispatchPc = 114
			end
		elseif _dispatchPc == 114 then
			v26 = (v22 + 8)
			v27 = mread("ptr", v26)
			v28 = (v27 + 1)
			mwrite("ptr", v26, v28)
			v29 = mread("u8", v27)
			v30 = v29
			v32 = v30
			_dispatchPc = 116
		elseif _dispatchPc == 115 then
			v31 = luaZ_fill(v22)
			v32 = v31
			_dispatchPc = 116
		elseif _dispatchPc == 116 then
			mwrite("u32", a0, v32)
			v33 = (v32 == 91)
			if v33 then
				_dispatchPc = 117
			else
				v34 = v32
				_dispatchPc = 119
			end
		elseif _dispatchPc == 117 then
			v35 = skip_sep(a0)
			v36 = mread("ptr", v4)
			v37 = (v36 + 8)
			mwrite("u32", v37, 0)
			mwrite("u32", (v37 + 4), 0)
			v38 = ((bit32.bxor(v35, 2147483648) - 2147483648) > (bit32.bxor(4294967295, 2147483648) - 2147483648))
			if v38 then
				_dispatchPc = 125
			else
				_dispatchPc = 118
			end
		elseif _dispatchPc == 118 then
			v39 = mread("u32", a0)
			v34 = v39
			_dispatchPc = 119
		elseif _dispatchPc == 119 then
			v42 = v34
			_dispatchPc = 120
		elseif _dispatchPc == 120 then
			if v42 == 10 or v42 == 13 or v42 == 4294967295 then
				_dispatchPc = 127
			else
				_dispatchPc = 121
			end
		elseif _dispatchPc == 121 then
			v43 = mread("ptr", v7)
			v44lo, v44hi = mread("u32", v43), mread("u32", (v43 + 4))
			v45lo, v45hi = bit32.band(v44lo + 4294967295, 0xFFFFFFFF), bit32.band(v44hi + 4294967295 + (v44lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v43, v45lo)
			mwrite("u32", (v43 + 4), v45hi)
			v46 = (v44lo == 0 and v44hi == 0)
			if v46 then
				_dispatchPc = 123
			else
				_dispatchPc = 122
			end
		elseif _dispatchPc == 122 then
			v47 = (v43 + 8)
			v48 = mread("ptr", v47)
			v49 = (v48 + 1)
			mwrite("ptr", v47, v49)
			v50 = mread("u8", v48)
			v51 = v50
			v53 = v51
			_dispatchPc = 124
		elseif _dispatchPc == 123 then
			v52 = luaZ_fill(v43)
			v53 = v52
			_dispatchPc = 124
		elseif _dispatchPc == 124 then
			mwrite("u32", a0, v53)
			v42 = v53
			_dispatchPc = 120
		elseif _dispatchPc == 125 then
			read_long_string(a0, 0, v35)
			v40 = mread("ptr", v4)
			v41 = (v40 + 8)
			mwrite("u32", v41, 0)
			mwrite("u32", (v41 + 4), 0)
			_dispatchPc = 127
		elseif _dispatchPc == 126 then
			inclinenumber(a0)
			_dispatchPc = 127
		elseif _dispatchPc == 127 then
			_dispatchPc = 1
		elseif _dispatchPc == 128 then
			__v[788] = __ctype_b_loc()
			__v[790] = mread("ptr", __v[788])
			__v[792], __v[793] = v9, bit32.arshift(v9, 31)
			__v[794] = (__v[790] + (bit32.bxor(__v[792], 2147483648) - 2147483648) * 2)
			__v[796] = mread("u16", __v[794])
			__v[798] = __v[796]
			__v[800] = bit32.band(__v[798], 8192)
			__v[802] = (__v[800] == 0)
			if __v[802] then
				_dispatchPc = 133
			else
				_dispatchPc = 129
			end
		elseif _dispatchPc == 129 then
			__v[804] = mread("ptr", v7)
			__v[806], __v[807] = mread("u32", __v[804]), mread("u32", (__v[804] + 4))
			__v[808], __v[809] = bit32.band(__v[806] + 4294967295, 0xFFFFFFFF), bit32.band(__v[807] + 4294967295 + (__v[806] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[804], __v[808])
			mwrite("u32", (__v[804] + 4), __v[809])
			__v[810] = (__v[806] == 0 and __v[807] == 0)
			if __v[810] then
				_dispatchPc = 131
			else
				_dispatchPc = 130
			end
		elseif _dispatchPc == 130 then
			__v[812] = (__v[804] + 8)
			__v[814] = mread("ptr", __v[812])
			__v[816] = (__v[814] + 1)
			mwrite("ptr", __v[812], __v[816])
			__v[818] = mread("u8", __v[814])
			__v[820] = __v[818]
			__v[824] = __v[820]
			_dispatchPc = 132
		elseif _dispatchPc == 131 then
			__v[822] = luaZ_fill(__v[804])
			__v[824] = __v[822]
			_dispatchPc = 132
		elseif _dispatchPc == 132 then
			mwrite("u32", a0, __v[824])
			v9 = __v[824]
			_dispatchPc = 2
		elseif _dispatchPc == 133 then
			__v[826] = bit32.band(__v[798], 2048)
			__v[828] = (__v[826] == 0)
			if __v[828] then
				_dispatchPc = 135
			else
				_dispatchPc = 134
			end
		elseif _dispatchPc == 134 then
			read_numeral(a0, a1)
			__v[954] = 284
			_dispatchPc = 150
		elseif _dispatchPc == 135 then
			__v[830] = bit32.band(__v[798], 1024)
			__v[832] = (__v[830] ~= 0)
			__v[834] = (v9 == 95)
			__v[836] = (__v[834] or __v[832])
			if __v[836] then
				__v[838] = v9
				_dispatchPc = 140
			else
				_dispatchPc = 136
			end
		elseif _dispatchPc == 136 then
			__v[932] = mread("ptr", v7)
			__v[934], __v[935] = mread("u32", __v[932]), mread("u32", (__v[932] + 4))
			__v[936], __v[937] = bit32.band(__v[934] + 4294967295, 0xFFFFFFFF), bit32.band(__v[935] + 4294967295 + (__v[934] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[932], __v[936])
			mwrite("u32", (__v[932] + 4), __v[937])
			__v[938] = (__v[934] == 0 and __v[935] == 0)
			if __v[938] then
				_dispatchPc = 138
			else
				_dispatchPc = 137
			end
		elseif _dispatchPc == 137 then
			__v[940] = (__v[932] + 8)
			__v[942] = mread("ptr", __v[940])
			__v[944] = (__v[942] + 1)
			mwrite("ptr", __v[940], __v[944])
			__v[946] = mread("u8", __v[942])
			__v[948] = __v[946]
			__v[952] = __v[948]
			_dispatchPc = 139
		elseif _dispatchPc == 138 then
			__v[950] = luaZ_fill(__v[932])
			__v[952] = __v[950]
			_dispatchPc = 139
		elseif _dispatchPc == 139 then
			mwrite("u32", a0, __v[952])
			__v[954] = v9
			_dispatchPc = 150
		elseif _dispatchPc == 140 then
			save(a0, __v[838])
			__v[840] = mread("ptr", v7)
			__v[842], __v[843] = mread("u32", __v[840]), mread("u32", (__v[840] + 4))
			__v[844], __v[845] = bit32.band(__v[842] + 4294967295, 0xFFFFFFFF), bit32.band(__v[843] + 4294967295 + (__v[842] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[840], __v[844])
			mwrite("u32", (__v[840] + 4), __v[845])
			__v[846] = (__v[842] == 0 and __v[843] == 0)
			if __v[846] then
				_dispatchPc = 142
			else
				_dispatchPc = 141
			end
		elseif _dispatchPc == 141 then
			__v[848] = (__v[840] + 8)
			__v[850] = mread("ptr", __v[848])
			__v[852] = (__v[850] + 1)
			mwrite("ptr", __v[848], __v[852])
			__v[854] = mread("u8", __v[850])
			__v[856] = __v[854]
			__v[860] = __v[856]
			_dispatchPc = 143
		elseif _dispatchPc == 142 then
			__v[858] = luaZ_fill(__v[840])
			__v[860] = __v[858]
			_dispatchPc = 143
		elseif _dispatchPc == 143 then
			mwrite("u32", a0, __v[860])
			__v[862] = mread("ptr", __v[788])
			__v[864], __v[865] = __v[860], bit32.arshift(__v[860], 31)
			__v[866] = (__v[862] + (bit32.bxor(__v[864], 2147483648) - 2147483648) * 2)
			__v[868] = mread("u16", __v[866])
			__v[870] = bit32.band(__v[868], 8)
			__v[872] = (__v[870] ~= 0)
			__v[874] = (__v[860] == 95)
			__v[876] = (__v[874] or __v[872])
			if __v[876] then
				__v[838] = __v[860]
				_dispatchPc = 140
			else
				_dispatchPc = 144
			end
		elseif _dispatchPc == 144 then
			__v[878] = mread("ptr", v4)
			__v[880] = mread("ptr", __v[878])
			__v[882] = (__v[878] + 8)
			__v[884], __v[885] = mread("u32", __v[882]), mread("u32", (__v[882] + 4))
			__v[886] = (a0 + 56)
			__v[888] = mread("ptr", __v[886])
			__v[890] = luaS_newlstr(__v[888], __v[880], __v[884], __v[885])
			__v[892] = (a0 + 48)
			__v[894] = mread("ptr", __v[892])
			__v[896] = (__v[894] + 8)
			__v[898] = mread("ptr", __v[896])
			__v[900] = luaH_setstr(__v[888], __v[898], __v[890])
			__v[902] = (__v[900] + 8)
			__v[904] = mread("u32", __v[902])
			__v[906] = (__v[904] == 0)
			if __v[906] then
				_dispatchPc = 145
			else
				_dispatchPc = 147
			end
		elseif _dispatchPc == 145 then
			mwrite("u32", __v[900], 1)
			mwrite("u32", __v[902], 1)
			__v[908] = (__v[888] + 32)
			__v[910] = mread("ptr", __v[908])
			__v[912] = (__v[910] + 120)
			__v[914], __v[915] = mread("u32", __v[912]), mread("u32", (__v[912] + 4))
			__v[916] = (__v[910] + 112)
			__v[918], __v[919] = mread("u32", __v[916]), mread("u32", (__v[916] + 4))
			__v[920] = (__v[915] < __v[919] or (__v[915] == __v[919] and __v[914] < __v[918]))
			if __v[920] then
				_dispatchPc = 147
			else
				_dispatchPc = 146
			end
		elseif _dispatchPc == 146 then
			luaC_step(__v[888])
			_dispatchPc = 147
		elseif _dispatchPc == 147 then
			__v[922] = (__v[890] + 10)
			__v[924] = mread("u8", __v[922])
			__v[926] = (__v[924] == 0)
			if __v[926] then
				_dispatchPc = 149
			else
				_dispatchPc = 148
			end
		elseif _dispatchPc == 148 then
			__v[928] = __v[924]
			__v[930] = bit32.bor(__v[928], 256)
			__v[954] = __v[930]
			_dispatchPc = 150
		elseif _dispatchPc == 149 then
			mwrite("ptr", a1, __v[890])
			__v[954] = 285
			_dispatchPc = 150
		elseif _dispatchPc == 150 then
			return __v[954]
		end
	end
end
_functab[380] = llex
mwrite("u32", _mfunctab + 1208, 380)

-- void (ptr)
function luaX_lookahead(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: number
	v0 = (a0 + 32)
	v1 = (a0 + 40)
	v2 = llex(a0, v1)
	mwrite("u32", v0, v2)
	return
end
_functab[381] = luaX_lookahead
mwrite("u32", _mfunctab + 1212, 381)

-- void (ptr, i32)
function save(a0: ptr, a1: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6: ptr, v7lo: number, v7hi: number, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: number, v18: ptr, v19: ptr, v20lo: number, v20hi: number, v21lo: number, v21hi: number, v22lo: number, v22hi: number, v23: boolean, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30lo: number, v30hi: number, v31lo: number, v31hi: number, v32lo: number, v32hi: number, v33lo: number, v33hi: number, v34: ptr, v35: number, v36: ptr
	_msp += (-_msp) % 16
	v0 = _msp
	_msp += 80
	v1 = (a0 + 72)
	v2 = mread("ptr", v1)
	v3 = (v2 + 8)
	v4lo, v4hi = mread("u32", v3), mread("u32", (v3 + 4))
	v5lo, v5hi = bit32.band(v4lo + 1, 0xFFFFFFFF), bit32.band(v4hi + 0 + (v4lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	v6 = (v2 + 16)
	v7lo, v7hi = mread("u32", v6), mread("u32", (v6 + 4))
	v8 = (v5hi > v7hi or (v5hi == v7hi and v5lo > v7lo))
	if v8 then
		v10 = (v7hi > 2147483647 or (v7hi == 2147483647 and v7lo > 4294967293))
		if v10 then
			llvm_lifetime_start_p0(v0)
			v11 = (a0 + 80)
			v12 = mread("ptr", v11)
			v13 = (v12 + 24)
			luaO_chunkid(v0, v13, 80, 0)
			v14 = (a0 + 56)
			v15 = mread("ptr", v14)
			v16 = (a0 + 4)
			v17 = mread("u32", v16)
			v18 = luaO_pushfstring(v15, _str_33, v0, v17, _str_35)
			v19 = mread("ptr", v14)
			luaD_throw(v19, 3)
			llvm_lifetime_end_p0(v0)
			v20lo, v20hi = mread("u32", v6), mread("u32", (v6 + 4))
			v21lo, v21hi = v20lo, v20hi
		else
			v21lo, v21hi = v7lo, v7hi
		end
		v22lo, v22hi = _i64_shl(v21lo, v21hi, 1)
		v23 = (v22lo == 4294967294 and v22hi == 4294967295)
		v24 = (a0 + 56)
		v25 = mread("ptr", v24)
		if v23 then
			v28 = luaM_toobig(v25)
			v29 = v28
		else
			v26 = mread("ptr", v2)
			v27 = luaM_realloc_(v25, v26, v21lo, v21hi, v22lo, v22hi)
			v29 = v27
		end
		mwrite("ptr", v2, v29)
		mwrite("u32", v6, v22lo)
		mwrite("u32", (v6 + 4), v22hi)
		v30lo, v30hi = mread("u32", v3), mread("u32", (v3 + 4))
		v31lo, v31hi = bit32.band(v30lo + 1, 0xFFFFFFFF), bit32.band(v30hi + 0 + (v30lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
		v32lo, v32hi, v33lo, v33hi, v34 = v31lo, v31hi, v30lo, v30hi, v29
	else
		v9 = mread("ptr", v2)
		v32lo, v32hi, v33lo, v33hi, v34 = v5lo, v5hi, v4lo, v4hi, v9
	end
	v35 = bit32.band(a1, 255)
	mwrite("u32", v3, v32lo)
	mwrite("u32", (v3 + 4), v32hi)
	v36 = (v34 + (bit32.bxor(v33lo, 2147483648) - 2147483648))
	mwrite("u8", v36, v35)
	return
end
_functab[382] = save
mwrite("u32", _mfunctab + 1216, 382)

-- void (ptr)
function inclinenumber(a0: ptr): unknown
	local v0: number, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4lo: number, v4hi: number, v5: boolean, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: number, v11: number, v12: number, v13: boolean, v14: ptr, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17: boolean, v18: ptr, v19: ptr, v20: ptr, v21: number, v22: number, v23: number, v24: number, v25: ptr, v26: number, v27: number, v28: boolean, v29: ptr, v30: number
	v0 = mread("u32", a0)
	v1 = (a0 + 64)
	v2 = mread("ptr", v1)
	v3lo, v3hi = mread("u32", v2), mread("u32", (v2 + 4))
	v4lo, v4hi = bit32.band(v3lo + 4294967295, 0xFFFFFFFF), bit32.band(v3hi + 4294967295 + (v3lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	mwrite("u32", v2, v4lo)
	mwrite("u32", (v2 + 4), v4hi)
	v5 = (v3lo == 0 and v3hi == 0)
	if v5 then
		v11 = luaZ_fill(v2)
		v12 = v11
	else
		v6 = (v2 + 8)
		v7 = mread("ptr", v6)
		v8 = (v7 + 1)
		mwrite("ptr", v6, v8)
		v9 = mread("u8", v7)
		v10 = v9
		v12 = v10
	end
	mwrite("u32", a0, v12)
	if v12 == 10 or v12 == 13 then
		v13 = (v12 == v0)
		if v13 then
		else
			v14 = mread("ptr", v1)
			v15lo, v15hi = mread("u32", v14), mread("u32", (v14 + 4))
			v16lo, v16hi = bit32.band(v15lo + 4294967295, 0xFFFFFFFF), bit32.band(v15hi + 4294967295 + (v15lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v14, v16lo)
			mwrite("u32", (v14 + 4), v16hi)
			v17 = (v15lo == 0 and v15hi == 0)
			if v17 then
				v23 = luaZ_fill(v14)
				v24 = v23
			else
				v18 = (v14 + 8)
				v19 = mread("ptr", v18)
				v20 = (v19 + 1)
				mwrite("ptr", v18, v20)
				v21 = mread("u8", v19)
				v22 = v21
				v24 = v22
			end
			mwrite("u32", a0, v24)
		end
	end
	v25 = (a0 + 4)
	v26 = mread("u32", v25)
	v27 = bit32.band((v26 + 1), 4294967295)
	mwrite("u32", v25, v27)
	v28 = ((bit32.bxor(v26, 2147483648) - 2147483648) > (bit32.bxor(2147483643, 2147483648) - 2147483648))
	if v28 then
		v29 = (a0 + 16)
		v30 = mread("u32", v29)
		luaX_lexerror(a0, _str_38, v30)
	end
	return
end
_functab[383] = inclinenumber
mwrite("u32", _mfunctab + 1220, 383)

-- i32 (ptr)
function skip_sep(a0: ptr): number
	local v0: number, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4lo: number, v4hi: number, v5: boolean, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: number, v11: number, v12: number, v13: boolean, v14: number, v15: ptr, v16lo: number, v16hi: number, v17lo: number, v17hi: number, v18: boolean, v19: ptr, v20: ptr, v21: ptr, v22: number, v23: number, v24: number, v25: number, v26: number, v27: boolean, v28: number, v29: number, v30: boolean, v31: number, v32: number
	v0 = mread("u32", a0)
	save(a0, v0)
	v1 = (a0 + 64)
	v2 = mread("ptr", v1)
	v3lo, v3hi = mread("u32", v2), mread("u32", (v2 + 4))
	v4lo, v4hi = bit32.band(v3lo + 4294967295, 0xFFFFFFFF), bit32.band(v3hi + 4294967295 + (v3lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	mwrite("u32", v2, v4lo)
	mwrite("u32", (v2 + 4), v4hi)
	v5 = (v3lo == 0 and v3hi == 0)
	if v5 then
		v11 = luaZ_fill(v2)
		v12 = v11
	else
		v6 = (v2 + 8)
		v7 = mread("ptr", v6)
		v8 = (v7 + 1)
		mwrite("ptr", v6, v8)
		v9 = mread("u8", v7)
		v10 = v9
		v12 = v10
	end
	mwrite("u32", a0, v12)
	v13 = (v12 == 61)
	if v13 then
		v14 = 0
		repeat
			save(a0, 61)
			v15 = mread("ptr", v1)
			v16lo, v16hi = mread("u32", v15), mread("u32", (v15 + 4))
			v17lo, v17hi = bit32.band(v16lo + 4294967295, 0xFFFFFFFF), bit32.band(v16hi + 4294967295 + (v16lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v15, v17lo)
			mwrite("u32", (v15 + 4), v17hi)
			v18 = (v16lo == 0 and v16hi == 0)
			if v18 then
				v24 = luaZ_fill(v15)
				v25 = v24
			else
				v19 = (v15 + 8)
				v20 = mread("ptr", v19)
				v21 = (v20 + 1)
				mwrite("ptr", v19, v21)
				v22 = mread("u8", v20)
				v23 = v22
				v25 = v23
			end
			mwrite("u32", a0, v25)
			v26 = bit32.band((v14 + 1), 4294967295)
			v27 = (v25 == 61)
			if v27 then
				v14 = v26
			else
				v28, v29 = v25, v26
			end
		until not (v27)
	else
		v28, v29 = v12, 0
	end
	v30 = (v28 ~= v0)
	v31 = (v30 and 4294967295 or 0)
	v32 = bit32.bxor(v29, v31)
	return v32
end
_functab[384] = skip_sep
mwrite("u32", _mfunctab + 1224, 384)

-- void (ptr, ptr, i32)
function read_long_string(a0: ptr, a1: ptr, a2: number): unknown
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: number, v11: number, v12: number, v13: number, v14: boolean, v15: ptr, v16: boolean, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: number, v22: ptr, v23: ptr, v24: ptr, v25: number, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: number, v31: boolean, v32: number, v33: ptr, v34lo: number, v34hi: number, v35lo: number, v35hi: number, v36: boolean, v37: ptr, v38: ptr, v39: ptr, v40: number, v41: number, v42: number, v43: number, v44: number, v45: boolean, v46: number, v47: ptr, v48lo: number, v48hi: number, v49lo: number, v49hi: number, v50: boolean, v51: ptr, v52: ptr, v53: ptr, v54: number, v55: number, v56: number, v57: number, v58: ptr, v59: ptr, v60: ptr, v61lo: number, v61hi: number, v62lo: number, v62hi: number, v63: boolean, v64: ptr, v65: ptr, v66: ptr, v67: number, v68: number, v69: number, v70: number, v71: ptr, v72lo: number, v72hi: number, v73lo: number, v73hi: number, v74: boolean, v75: ptr, v76: ptr, v77: ptr, v78: number, v79: number, v80: number, v81: number, v82: ptr, v83: ptr, v84: number, v85lo: number, v85hi: number, v86: ptr, v87: ptr, v88lo: number, v88hi: number, v89: number, v90lo: number, v90hi: number, v91lo: number, v91hi: number, v92: ptr, v93: ptr, v94: ptr, v95: ptr, v96: ptr, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 16
			v0 = _msp
			_msp += 80
			v1 = mread("u32", a0)
			save(a0, v1)
			v2 = (a0 + 64)
			v3 = mread("ptr", v2)
			v4lo, v4hi = mread("u32", v3), mread("u32", (v3 + 4))
			v5lo, v5hi = bit32.band(v4lo + 4294967295, 0xFFFFFFFF), bit32.band(v4hi + 4294967295 + (v4lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v3, v5lo)
			mwrite("u32", (v3 + 4), v5hi)
			v6 = (v4lo == 0 and v4hi == 0)
			if v6 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v7 = (v3 + 8)
			v8 = mread("ptr", v7)
			v9 = (v8 + 1)
			mwrite("ptr", v7, v9)
			v10 = mread("u8", v8)
			v11 = v10
			v13 = v11
			_dispatchPc = 3
		elseif _dispatchPc == 2 then
			v12 = luaZ_fill(v3)
			v13 = v12
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			mwrite("u32", a0, v13)
			if v13 == 10 or v13 == 13 then
				_dispatchPc = 4
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 4 then
			inclinenumber(a0)
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v14 = (a1 == 0)
			v15 = (a0 + 72)
			v16 = (a2 == 0)
			v17 = (if v14 then _str_40 else _str_39)
			v18 = (a0 + 80)
			v19 = (a0 + 56)
			v20 = (a0 + 4)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v21 = mread("u32", a0)
			if v21 == 4294967295 then
				_dispatchPc = 25
			elseif v21 == 91 then
				_dispatchPc = 19
			elseif v21 == 93 then
				_dispatchPc = 9
			elseif v21 == 10 or v21 == 13 then
				_dispatchPc = 7
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 7 then
			save(a0, 10)
			inclinenumber(a0)
			if v14 then
				_dispatchPc = 8
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 8 then
			v58 = mread("ptr", v15)
			v59 = (v58 + 8)
			mwrite("u32", v59, 0)
			mwrite("u32", (v59 + 4), 0)
			_dispatchPc = 35
		elseif _dispatchPc == 9 then
			v44 = skip_sep(a0)
			v45 = (v44 == a2)
			if v45 then
				_dispatchPc = 10
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 10 then
			v46 = mread("u32", a0)
			save(a0, v46)
			v47 = mread("ptr", v2)
			v48lo, v48hi = mread("u32", v47), mread("u32", (v47 + 4))
			v49lo, v49hi = bit32.band(v48lo + 4294967295, 0xFFFFFFFF), bit32.band(v48hi + 4294967295 + (v48lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v47, v49lo)
			mwrite("u32", (v47 + 4), v49hi)
			v50 = (v48lo == 0 and v48hi == 0)
			if v50 then
				_dispatchPc = 12
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v51 = (v47 + 8)
			v52 = mread("ptr", v51)
			v53 = (v52 + 1)
			mwrite("ptr", v51, v53)
			v54 = mread("u8", v52)
			v55 = v54
			v57 = v55
			_dispatchPc = 13
		elseif _dispatchPc == 12 then
			v56 = luaZ_fill(v47)
			v57 = v56
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			mwrite("u32", a0, v57)
			if v14 then
				_dispatchPc = 18
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			v82 = mread("ptr", v15)
			v83 = mread("ptr", v82)
			v84 = bit32.band((a2 + 2), 4294967295)
			v85lo, v85hi = v84, 0
			v86 = (v83 + (bit32.bxor(v85lo, 2147483648) - 2147483648))
			v87 = (v82 + 8)
			v88lo, v88hi = mread("u32", v87), mread("u32", (v87 + 4))
			v89 = bit32.band(bit32.lshift(v84, 1), 4294967295)
			v90lo, v90hi = v89, 0
			v91lo, v91hi = bit32.band(v88lo - v90lo, 0xFFFFFFFF), bit32.band(v88hi - v90hi - (v88lo < v90lo and 1 or 0), 0xFFFFFFFF)
			v92 = mread("ptr", v19)
			v93 = luaS_newlstr(v92, v86, v91lo, v91hi)
			v94 = (a0 + 48)
			v95 = mread("ptr", v94)
			v96 = (v95 + 8)
			v97 = mread("ptr", v96)
			v98 = luaH_setstr(v92, v97, v93)
			v99 = (v98 + 8)
			__v[200] = mread("u32", v99)
			__v[202] = (__v[200] == 0)
			if __v[202] then
				_dispatchPc = 15
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 15 then
			mwrite("u32", v98, 1)
			mwrite("u32", v99, 1)
			__v[204] = (v92 + 32)
			__v[206] = mread("ptr", __v[204])
			__v[208] = (__v[206] + 120)
			__v[210], __v[211] = mread("u32", __v[208]), mread("u32", (__v[208] + 4))
			__v[212] = (__v[206] + 112)
			__v[214], __v[215] = mread("u32", __v[212]), mread("u32", (__v[212] + 4))
			__v[216] = (__v[211] < __v[215] or (__v[211] == __v[215] and __v[210] < __v[214]))
			if __v[216] then
				_dispatchPc = 17
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			luaC_step(v92)
			_dispatchPc = 17
		elseif _dispatchPc == 17 then
			mwrite("ptr", a1, v93)
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			return
		elseif _dispatchPc == 19 then
			v30 = skip_sep(a0)
			v31 = (v30 == a2)
			if v31 then
				_dispatchPc = 20
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 20 then
			v32 = mread("u32", a0)
			save(a0, v32)
			v33 = mread("ptr", v2)
			v34lo, v34hi = mread("u32", v33), mread("u32", (v33 + 4))
			v35lo, v35hi = bit32.band(v34lo + 4294967295, 0xFFFFFFFF), bit32.band(v34hi + 4294967295 + (v34lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v33, v35lo)
			mwrite("u32", (v33 + 4), v35hi)
			v36 = (v34lo == 0 and v34hi == 0)
			if v36 then
				_dispatchPc = 22
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			v37 = (v33 + 8)
			v38 = mread("ptr", v37)
			v39 = (v38 + 1)
			mwrite("ptr", v37, v39)
			v40 = mread("u8", v38)
			v41 = v40
			v43 = v41
			_dispatchPc = 23
		elseif _dispatchPc == 22 then
			v42 = luaZ_fill(v33)
			v43 = v42
			_dispatchPc = 23
		elseif _dispatchPc == 23 then
			mwrite("u32", a0, v43)
			if v16 then
				_dispatchPc = 24
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 24 then
			luaX_lexerror(a0, _str_41, 91)
			_dispatchPc = 35
		elseif _dispatchPc == 25 then
			llvm_lifetime_start_p0(v0)
			v22 = mread("ptr", v18)
			v23 = (v22 + 24)
			luaO_chunkid(v0, v23, 80, 0)
			v24 = mread("ptr", v19)
			v25 = mread("u32", v20)
			v26 = luaO_pushfstring(v24, _str_33, v0, v25, v17)
			v27 = mread("ptr", v19)
			v28 = luaO_pushfstring(v27, _str_34, v26, _str_30)
			v29 = mread("ptr", v19)
			luaD_throw(v29, 3)
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 35
		elseif _dispatchPc == 26 then
			if v14 then
				_dispatchPc = 31
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 27 then
			save(a0, v21)
			v60 = mread("ptr", v2)
			v61lo, v61hi = mread("u32", v60), mread("u32", (v60 + 4))
			v62lo, v62hi = bit32.band(v61lo + 4294967295, 0xFFFFFFFF), bit32.band(v61hi + 4294967295 + (v61lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v60, v62lo)
			mwrite("u32", (v60 + 4), v62hi)
			v63 = (v61lo == 0 and v61hi == 0)
			if v63 then
				_dispatchPc = 29
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 28 then
			v64 = (v60 + 8)
			v65 = mread("ptr", v64)
			v66 = (v65 + 1)
			mwrite("ptr", v64, v66)
			v67 = mread("u8", v65)
			v68 = v67
			v70 = v68
			_dispatchPc = 30
		elseif _dispatchPc == 29 then
			v69 = luaZ_fill(v60)
			v70 = v69
			_dispatchPc = 30
		elseif _dispatchPc == 30 then
			mwrite("u32", a0, v70)
			_dispatchPc = 35
		elseif _dispatchPc == 31 then
			v71 = mread("ptr", v2)
			v72lo, v72hi = mread("u32", v71), mread("u32", (v71 + 4))
			v73lo, v73hi = bit32.band(v72lo + 4294967295, 0xFFFFFFFF), bit32.band(v72hi + 4294967295 + (v72lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v71, v73lo)
			mwrite("u32", (v71 + 4), v73hi)
			v74 = (v72lo == 0 and v72hi == 0)
			if v74 then
				_dispatchPc = 33
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 32 then
			v75 = (v71 + 8)
			v76 = mread("ptr", v75)
			v77 = (v76 + 1)
			mwrite("ptr", v75, v77)
			v78 = mread("u8", v76)
			v79 = v78
			v81 = v79
			_dispatchPc = 34
		elseif _dispatchPc == 33 then
			v80 = luaZ_fill(v71)
			v81 = v80
			_dispatchPc = 34
		elseif _dispatchPc == 34 then
			mwrite("u32", a0, v81)
			_dispatchPc = 35
		elseif _dispatchPc == 35 then
			_dispatchPc = 6
		end
	end
end
_functab[385] = read_long_string
mwrite("u32", _mfunctab + 1228, 385)

-- void (ptr, ptr)
function read_numeral(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: number, v3: number, v4: ptr, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: number, v12: number, v13: number, v14: number, v15: ptr, v16: ptr, v17lo: number, v17hi: number, v18: ptr, v19: number, v20: number, v21: boolean, v22: boolean, v23: boolean, v24: number, v25: ptr, v26lo: number, v26hi: number, v27lo: number, v27hi: number, v28: boolean, v29: ptr, v30: ptr, v31: ptr, v32: number, v33: number, v34: number, v35: number, v36: number, v37lo: number, v37hi: number, v38: boolean, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41: boolean, v42: boolean, v43: ptr, v44lo: number, v44hi: number, v45lo: number, v45hi: number, v46: boolean, v47: ptr, v48: ptr, v49: ptr, v50: number, v51: number, v52: number, v53: number, v54: number, v55: ptr, v56lo: number, v56hi: number, v57: ptr, v58: number, v59: number, v60: boolean, v61: boolean, v62: boolean, v63: number, v64: ptr, v65lo: number, v65hi: number, v66lo: number, v66hi: number, v67: boolean, v68: ptr, v69: ptr, v70: ptr, v71: number, v72: number, v73: number, v74: number, v75: ptr, v76lo: number, v76hi: number, v77: ptr, v78: number, v79: number, v80: boolean, v81: boolean, v82: boolean, v83: ptr, v84: number, v85: ptr, v86: ptr, v87: ptr, v88lo: number, v88hi: number, v89: ptr, v90: boolean, v91: boolean, v92: boolean, v93lo: number, v93hi: number, v94lo: number, v94hi: number, v95lo: number, v95hi: number, v96lo: number, v96hi: number, v97lo: number, v97hi: number, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 16
			v0 = _msp
			_msp += 80
			v1 = (a0 + 64)
			v2 = mread("u32", a0)
			v3 = v2
			_dispatchPc = 1
		elseif _dispatchPc == 1 then
			save(a0, v3)
			v4 = mread("ptr", v1)
			v5lo, v5hi = mread("u32", v4), mread("u32", (v4 + 4))
			v6lo, v6hi = bit32.band(v5lo + 4294967295, 0xFFFFFFFF), bit32.band(v5hi + 4294967295 + (v5lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v4, v6lo)
			mwrite("u32", (v4 + 4), v6hi)
			v7 = (v5lo == 0 and v5hi == 0)
			if v7 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v8 = (v4 + 8)
			v9 = mread("ptr", v8)
			v10 = (v9 + 1)
			mwrite("ptr", v8, v10)
			v11 = mread("u8", v9)
			v12 = v11
			v14 = v12
			_dispatchPc = 4
		elseif _dispatchPc == 3 then
			v13 = luaZ_fill(v4)
			v14 = v13
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			mwrite("u32", a0, v14)
			v15 = __ctype_b_loc()
			v16 = mread("ptr", v15)
			v17lo, v17hi = v14, bit32.arshift(v14, 31)
			v18 = (v16 + (bit32.bxor(v17lo, 2147483648) - 2147483648) * 2)
			v19 = mread("u16", v18)
			v20 = bit32.band(v19, 2048)
			v21 = (v20 ~= 0)
			v22 = (v14 == 46)
			v23 = (v22 or v21)
			if v23 then
				v3 = v14
				_dispatchPc = 1
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v24 = bit32.band(v14, 255)
			if v24 == 69 or v24 == 101 or v24 == 0 then
				_dispatchPc = 6
			else
				v54 = v14
				_dispatchPc = 14
			end
		elseif _dispatchPc == 6 then
			save(a0, v14)
			v25 = mread("ptr", v1)
			v26lo, v26hi = mread("u32", v25), mread("u32", (v25 + 4))
			v27lo, v27hi = bit32.band(v26lo + 4294967295, 0xFFFFFFFF), bit32.band(v26hi + 4294967295 + (v26lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v25, v27lo)
			mwrite("u32", (v25 + 4), v27hi)
			v28 = (v26lo == 0 and v26hi == 0)
			if v28 then
				_dispatchPc = 8
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v29 = (v25 + 8)
			v30 = mread("ptr", v29)
			v31 = (v30 + 1)
			mwrite("ptr", v29, v31)
			v32 = mread("u8", v30)
			v33 = v32
			v35 = v33
			_dispatchPc = 9
		elseif _dispatchPc == 8 then
			v34 = luaZ_fill(v25)
			v35 = v34
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			mwrite("u32", a0, v35)
			v36 = bit32.band(v35, 255)
			v37lo, v37hi = v36, 0
			v38 = (v36 > 63)
			v39lo, v39hi = _i64_shl(1, 0, v37lo)
			v40lo, v40hi = bit32.band(v39lo, 1), bit32.band(v39hi, 10240)
			v41 = (v40lo == 0 and v40hi == 0)
			v42 = (if v38 then true else v41)
			if v42 then
				v54 = v35
				_dispatchPc = 14
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			save(a0, v35)
			v43 = mread("ptr", v1)
			v44lo, v44hi = mread("u32", v43), mread("u32", (v43 + 4))
			v45lo, v45hi = bit32.band(v44lo + 4294967295, 0xFFFFFFFF), bit32.band(v44hi + 4294967295 + (v44lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v43, v45lo)
			mwrite("u32", (v43 + 4), v45hi)
			v46 = (v44lo == 0 and v44hi == 0)
			if v46 then
				_dispatchPc = 12
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v47 = (v43 + 8)
			v48 = mread("ptr", v47)
			v49 = (v48 + 1)
			mwrite("ptr", v47, v49)
			v50 = mread("u8", v48)
			v51 = v50
			v53 = v51
			_dispatchPc = 13
		elseif _dispatchPc == 12 then
			v52 = luaZ_fill(v43)
			v53 = v52
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			mwrite("u32", a0, v53)
			v54 = v53
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			v55 = mread("ptr", v15)
			v56lo, v56hi = v54, bit32.arshift(v54, 31)
			v57 = (v55 + (bit32.bxor(v56lo, 2147483648) - 2147483648) * 2)
			v58 = mread("u16", v57)
			v59 = bit32.band(v58, 8)
			v60 = (v59 ~= 0)
			v61 = (v54 == 95)
			v62 = (v61 or v60)
			if v62 then
				v63 = v54
				_dispatchPc = 15
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 15 then
			save(a0, v63)
			v64 = mread("ptr", v1)
			v65lo, v65hi = mread("u32", v64), mread("u32", (v64 + 4))
			v66lo, v66hi = bit32.band(v65lo + 4294967295, 0xFFFFFFFF), bit32.band(v65hi + 4294967295 + (v65lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v64, v66lo)
			mwrite("u32", (v64 + 4), v66hi)
			v67 = (v65lo == 0 and v65hi == 0)
			if v67 then
				_dispatchPc = 17
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v68 = (v64 + 8)
			v69 = mread("ptr", v68)
			v70 = (v69 + 1)
			mwrite("ptr", v68, v70)
			v71 = mread("u8", v69)
			v72 = v71
			v74 = v72
			_dispatchPc = 18
		elseif _dispatchPc == 17 then
			v73 = luaZ_fill(v64)
			v74 = v73
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			mwrite("u32", a0, v74)
			v75 = mread("ptr", v15)
			v76lo, v76hi = v74, bit32.arshift(v74, 31)
			v77 = (v75 + (bit32.bxor(v76lo, 2147483648) - 2147483648) * 2)
			v78 = mread("u16", v77)
			v79 = bit32.band(v78, 8)
			v80 = (v79 ~= 0)
			v81 = (v74 == 95)
			v82 = (v81 or v80)
			if v82 then
				v63 = v74
				_dispatchPc = 15
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 19 then
			save(a0, 0)
			v83 = (a0 + 88)
			v84 = mread("u8", v83)
			v85 = (a0 + 72)
			v86 = mread("ptr", v85)
			v87 = (v86 + 8)
			v88lo, v88hi = mread("u32", v87), mread("u32", (v87 + 4))
			v89 = mread("ptr", v86)
			v90 = (v88lo == 0 and v88hi == 0)
			if v90 then
				__v[398] = v89
				_dispatchPc = 82
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 20 then
			v91 = (v88hi < 0 or (v88hi == 0 and v88lo < 8))
			if v91 then
				__v[380], __v[381] = v88lo, v88hi
				_dispatchPc = 77
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			v92 = (v88hi < 0 or (v88hi == 0 and v88lo < 16))
			if v92 then
				__v[308], __v[309] = 0, 0
				_dispatchPc = 58
			else
				_dispatchPc = 22
			end
		elseif _dispatchPc == 22 then
			v93lo, v93hi = bit32.band(v88lo, 8), bit32.band(v88hi, 0)
			v94lo, v94hi = bit32.band(v88lo, 4294967280), bit32.band(v88hi, 4294967295)
			v95lo, v95hi = bit32.band(v88lo, 15), bit32.band(v88hi, 0)
			v96lo, v96hi = 0, 0
			_dispatchPc = 23
		elseif _dispatchPc == 23 then
			v97lo, v97hi = bit32.band(v88lo - v96lo, 0xFFFFFFFF), bit32.band(v88hi - v96hi - (v88lo < v96lo and 1 or 0), 0xFFFFFFFF)
			v98 = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			v99 = (v98 - 16)
			__v[200] = nil
			__v[202] = {__v[200][16], __v[200][15], __v[200][14], __v[200][13], __v[200][12], __v[200][11], __v[200][10], __v[200][9], __v[200][8], __v[200][7], __v[200][6], __v[200][5], __v[200][4], __v[200][3], __v[200][2], __v[200][1]}
			__v[204] = {(__v[202][1] == 46), (__v[202][2] == 46), (__v[202][3] == 46), (__v[202][4] == 46), (__v[202][5] == 46), (__v[202][6] == 46), (__v[202][7] == 46), (__v[202][8] == 46), (__v[202][9] == 46), (__v[202][10] == 46), (__v[202][11] == 46), (__v[202][12] == 46), (__v[202][13] == 46), (__v[202][14] == 46), (__v[202][15] == 46), (__v[202][16] == 46)}
			__v[206] = __v[204][0 + 1]
			if __v[206] then
				_dispatchPc = 24
			else
				_dispatchPc = 25
			end
		elseif _dispatchPc == 24 then
			__v[208] = (v98 - 1)
			mwrite("u8", __v[208], v84)
			_dispatchPc = 25
		elseif _dispatchPc == 25 then
			__v[210] = __v[204][1 + 1]
			if __v[210] then
				_dispatchPc = 26
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 26 then
			__v[212] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[214] = (__v[212] - 2)
			mwrite("u8", __v[214], v84)
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			__v[216] = __v[204][2 + 1]
			if __v[216] then
				_dispatchPc = 28
			else
				_dispatchPc = 29
			end
		elseif _dispatchPc == 28 then
			__v[218] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[220] = (__v[218] - 3)
			mwrite("u8", __v[220], v84)
			_dispatchPc = 29
		elseif _dispatchPc == 29 then
			__v[222] = __v[204][3 + 1]
			if __v[222] then
				_dispatchPc = 30
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 30 then
			__v[224] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[226] = (__v[224] - 4)
			mwrite("u8", __v[226], v84)
			_dispatchPc = 31
		elseif _dispatchPc == 31 then
			__v[228] = __v[204][4 + 1]
			if __v[228] then
				_dispatchPc = 32
			else
				_dispatchPc = 33
			end
		elseif _dispatchPc == 32 then
			__v[230] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[232] = (__v[230] - 5)
			mwrite("u8", __v[232], v84)
			_dispatchPc = 33
		elseif _dispatchPc == 33 then
			__v[234] = __v[204][5 + 1]
			if __v[234] then
				_dispatchPc = 34
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 34 then
			__v[236] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[238] = (__v[236] - 6)
			mwrite("u8", __v[238], v84)
			_dispatchPc = 35
		elseif _dispatchPc == 35 then
			__v[240] = __v[204][6 + 1]
			if __v[240] then
				_dispatchPc = 36
			else
				_dispatchPc = 37
			end
		elseif _dispatchPc == 36 then
			__v[242] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[244] = (__v[242] - 7)
			mwrite("u8", __v[244], v84)
			_dispatchPc = 37
		elseif _dispatchPc == 37 then
			__v[246] = __v[204][7 + 1]
			if __v[246] then
				_dispatchPc = 38
			else
				_dispatchPc = 39
			end
		elseif _dispatchPc == 38 then
			__v[248] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[250] = (__v[248] - 8)
			mwrite("u8", __v[250], v84)
			_dispatchPc = 39
		elseif _dispatchPc == 39 then
			__v[252] = __v[204][8 + 1]
			if __v[252] then
				_dispatchPc = 40
			else
				_dispatchPc = 41
			end
		elseif _dispatchPc == 40 then
			__v[254] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[256] = (__v[254] - 9)
			mwrite("u8", __v[256], v84)
			_dispatchPc = 41
		elseif _dispatchPc == 41 then
			__v[258] = __v[204][9 + 1]
			if __v[258] then
				_dispatchPc = 42
			else
				_dispatchPc = 43
			end
		elseif _dispatchPc == 42 then
			__v[260] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[262] = (__v[260] - 10)
			mwrite("u8", __v[262], v84)
			_dispatchPc = 43
		elseif _dispatchPc == 43 then
			__v[264] = __v[204][10 + 1]
			if __v[264] then
				_dispatchPc = 44
			else
				_dispatchPc = 45
			end
		elseif _dispatchPc == 44 then
			__v[266] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[268] = (__v[266] - 11)
			mwrite("u8", __v[268], v84)
			_dispatchPc = 45
		elseif _dispatchPc == 45 then
			__v[270] = __v[204][11 + 1]
			if __v[270] then
				_dispatchPc = 46
			else
				_dispatchPc = 47
			end
		elseif _dispatchPc == 46 then
			__v[272] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[274] = (__v[272] - 12)
			mwrite("u8", __v[274], v84)
			_dispatchPc = 47
		elseif _dispatchPc == 47 then
			__v[276] = __v[204][12 + 1]
			if __v[276] then
				_dispatchPc = 48
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 48 then
			__v[278] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[280] = (__v[278] - 13)
			mwrite("u8", __v[280], v84)
			_dispatchPc = 49
		elseif _dispatchPc == 49 then
			__v[282] = __v[204][13 + 1]
			if __v[282] then
				_dispatchPc = 50
			else
				_dispatchPc = 51
			end
		elseif _dispatchPc == 50 then
			__v[284] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[286] = (__v[284] - 14)
			mwrite("u8", __v[286], v84)
			_dispatchPc = 51
		elseif _dispatchPc == 51 then
			__v[288] = __v[204][14 + 1]
			if __v[288] then
				_dispatchPc = 52
			else
				_dispatchPc = 53
			end
		elseif _dispatchPc == 52 then
			__v[290] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[292] = (__v[290] - 15)
			mwrite("u8", __v[292], v84)
			_dispatchPc = 53
		elseif _dispatchPc == 53 then
			__v[294] = __v[204][15 + 1]
			if __v[294] then
				_dispatchPc = 54
			else
				_dispatchPc = 55
			end
		elseif _dispatchPc == 54 then
			__v[296] = (v89 + (bit32.bxor(v97lo, 2147483648) - 2147483648))
			__v[298] = (__v[296] - 16)
			mwrite("u8", __v[298], v84)
			_dispatchPc = 55
		elseif _dispatchPc == 55 then
			__v[300], __v[301] = bit32.band(v96lo + 16, 0xFFFFFFFF), bit32.band(v96hi + 0 + (v96lo + 16 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[302] = (__v[300] == v94lo and __v[301] == v94hi)
			if __v[302] then
				_dispatchPc = 56
			else
				v96lo, v96hi = __v[300], __v[301]
				_dispatchPc = 23
			end
		elseif _dispatchPc == 56 then
			__v[304] = (v88lo == v94lo and v88hi == v94hi)
			if __v[304] then
				_dispatchPc = 81
			else
				_dispatchPc = 57
			end
		elseif _dispatchPc == 57 then
			__v[306] = (v93lo == 0 and v93hi == 0)
			if __v[306] then
				__v[380], __v[381] = v95lo, v95hi
				_dispatchPc = 77
			else
				__v[308], __v[309] = v94lo, v94hi
				_dispatchPc = 58
			end
		elseif _dispatchPc == 58 then
			__v[310], __v[311] = bit32.band(v88lo, 4294967288), bit32.band(v88hi, 4294967295)
			__v[312], __v[313] = bit32.band(v88lo, 7), bit32.band(v88hi, 0)
			__v[314], __v[315] = __v[308], __v[309]
			_dispatchPc = 59
		elseif _dispatchPc == 59 then
			__v[316], __v[317] = bit32.band(v88lo - __v[314], 0xFFFFFFFF), bit32.band(v88hi - __v[315] - (v88lo < __v[314] and 1 or 0), 0xFFFFFFFF)
			__v[318] = (v89 + (bit32.bxor(__v[316], 2147483648) - 2147483648))
			__v[320] = (__v[318] - 8)
			__v[322] = nil
			__v[324] = {__v[322][8], __v[322][7], __v[322][6], __v[322][5], __v[322][4], __v[322][3], __v[322][2], __v[322][1]}
			__v[326] = {(__v[324][1] == 46), (__v[324][2] == 46), (__v[324][3] == 46), (__v[324][4] == 46), (__v[324][5] == 46), (__v[324][6] == 46), (__v[324][7] == 46), (__v[324][8] == 46)}
			__v[328] = __v[326][0 + 1]
			if __v[328] then
				_dispatchPc = 60
			else
				_dispatchPc = 61
			end
		elseif _dispatchPc == 60 then
			__v[330] = (__v[318] - 1)
			mwrite("u8", __v[330], v84)
			_dispatchPc = 61
		elseif _dispatchPc == 61 then
			__v[332] = __v[326][1 + 1]
			if __v[332] then
				_dispatchPc = 62
			else
				_dispatchPc = 63
			end
		elseif _dispatchPc == 62 then
			__v[334] = (v89 + (bit32.bxor(__v[316], 2147483648) - 2147483648))
			__v[336] = (__v[334] - 2)
			mwrite("u8", __v[336], v84)
			_dispatchPc = 63
		elseif _dispatchPc == 63 then
			__v[338] = __v[326][2 + 1]
			if __v[338] then
				_dispatchPc = 64
			else
				_dispatchPc = 65
			end
		elseif _dispatchPc == 64 then
			__v[340] = (v89 + (bit32.bxor(__v[316], 2147483648) - 2147483648))
			__v[342] = (__v[340] - 3)
			mwrite("u8", __v[342], v84)
			_dispatchPc = 65
		elseif _dispatchPc == 65 then
			__v[344] = __v[326][3 + 1]
			if __v[344] then
				_dispatchPc = 66
			else
				_dispatchPc = 67
			end
		elseif _dispatchPc == 66 then
			__v[346] = (v89 + (bit32.bxor(__v[316], 2147483648) - 2147483648))
			__v[348] = (__v[346] - 4)
			mwrite("u8", __v[348], v84)
			_dispatchPc = 67
		elseif _dispatchPc == 67 then
			__v[350] = __v[326][4 + 1]
			if __v[350] then
				_dispatchPc = 68
			else
				_dispatchPc = 69
			end
		elseif _dispatchPc == 68 then
			__v[352] = (v89 + (bit32.bxor(__v[316], 2147483648) - 2147483648))
			__v[354] = (__v[352] - 5)
			mwrite("u8", __v[354], v84)
			_dispatchPc = 69
		elseif _dispatchPc == 69 then
			__v[356] = __v[326][5 + 1]
			if __v[356] then
				_dispatchPc = 70
			else
				_dispatchPc = 71
			end
		elseif _dispatchPc == 70 then
			__v[358] = (v89 + (bit32.bxor(__v[316], 2147483648) - 2147483648))
			__v[360] = (__v[358] - 6)
			mwrite("u8", __v[360], v84)
			_dispatchPc = 71
		elseif _dispatchPc == 71 then
			__v[362] = __v[326][6 + 1]
			if __v[362] then
				_dispatchPc = 72
			else
				_dispatchPc = 73
			end
		elseif _dispatchPc == 72 then
			__v[364] = (v89 + (bit32.bxor(__v[316], 2147483648) - 2147483648))
			__v[366] = (__v[364] - 7)
			mwrite("u8", __v[366], v84)
			_dispatchPc = 73
		elseif _dispatchPc == 73 then
			__v[368] = __v[326][7 + 1]
			if __v[368] then
				_dispatchPc = 74
			else
				_dispatchPc = 75
			end
		elseif _dispatchPc == 74 then
			__v[370] = (v89 + (bit32.bxor(__v[316], 2147483648) - 2147483648))
			__v[372] = (__v[370] - 8)
			mwrite("u8", __v[372], v84)
			_dispatchPc = 75
		elseif _dispatchPc == 75 then
			__v[374], __v[375] = bit32.band(__v[314] + 8, 0xFFFFFFFF), bit32.band(__v[315] + 0 + (__v[314] + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[376] = (__v[374] == __v[310] and __v[375] == __v[311])
			if __v[376] then
				_dispatchPc = 76
			else
				__v[314], __v[315] = __v[374], __v[375]
				_dispatchPc = 59
			end
		elseif _dispatchPc == 76 then
			__v[378] = (v88lo == __v[310] and v88hi == __v[311])
			if __v[378] then
				_dispatchPc = 81
			else
				__v[380], __v[381] = __v[312], __v[313]
				_dispatchPc = 77
			end
		elseif _dispatchPc == 77 then
			__v[382], __v[383] = __v[380], __v[381]
			_dispatchPc = 78
		elseif _dispatchPc == 78 then
			__v[384], __v[385] = bit32.band(__v[382] + 4294967295, 0xFFFFFFFF), bit32.band(__v[383] + 4294967295 + (__v[382] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[386] = (v89 + (bit32.bxor(__v[384], 2147483648) - 2147483648))
			__v[388] = mread("u8", __v[386])
			__v[390] = (__v[388] == 46)
			if __v[390] then
				_dispatchPc = 79
			else
				_dispatchPc = 80
			end
		elseif _dispatchPc == 79 then
			mwrite("u8", __v[386], v84)
			_dispatchPc = 80
		elseif _dispatchPc == 80 then
			__v[392] = (__v[384] == 0 and __v[385] == 0)
			if __v[392] then
				_dispatchPc = 81
			else
				__v[382], __v[383] = __v[384], __v[385]
				_dispatchPc = 78
			end
		elseif _dispatchPc == 81 then
			__v[394] = mread("ptr", v85)
			__v[396] = mread("ptr", __v[394])
			__v[398] = __v[396]
			_dispatchPc = 82
		elseif _dispatchPc == 82 then
			__v[400] = luaO_str2d(__v[398], a1)
			__v[402] = (__v[400] == 0)
			if __v[402] then
				_dispatchPc = 83
			else
				_dispatchPc = 212
			end
		elseif _dispatchPc == 83 then
			__v[404] = localeconv()
			__v[406] = mread("u8", v83)
			__v[408] = (__v[404] == 0)
			if __v[408] then
				__v[414] = 46
				_dispatchPc = 85
			else
				_dispatchPc = 84
			end
		elseif _dispatchPc == 84 then
			__v[410] = mread("ptr", __v[404])
			__v[412] = mread("u8", __v[410])
			__v[414] = __v[412]
			_dispatchPc = 85
		elseif _dispatchPc == 85 then
			mwrite("u8", v83, __v[414])
			__v[416] = mread("ptr", v85)
			__v[418] = (__v[416] + 8)
			__v[420], __v[421] = mread("u32", __v[418]), mread("u32", (__v[418] + 4))
			__v[422] = mread("ptr", __v[416])
			__v[424] = (__v[420] == 0 and __v[421] == 0)
			if __v[424] then
				__v[650] = __v[422]
				_dispatchPc = 148
			else
				_dispatchPc = 86
			end
		elseif _dispatchPc == 86 then
			__v[426] = (__v[421] < 0 or (__v[421] == 0 and __v[420] < 8))
			if __v[426] then
				__v[632], __v[633] = __v[420], __v[421]
				_dispatchPc = 143
			else
				_dispatchPc = 87
			end
		elseif _dispatchPc == 87 then
			__v[428] = (__v[421] < 0 or (__v[421] == 0 and __v[420] < 16))
			if __v[428] then
				__v[556], __v[557] = 0, 0
				_dispatchPc = 124
			else
				_dispatchPc = 88
			end
		elseif _dispatchPc == 88 then
			__v[430], __v[431] = bit32.band(__v[420], 8), bit32.band(__v[421], 0)
			__v[432], __v[433] = bit32.band(__v[420], 4294967280), bit32.band(__v[421], 4294967295)
			__v[434], __v[435] = bit32.band(__v[420], 15), bit32.band(__v[421], 0)
			__v[436] = table.clone({})
			__v[436][0 + 1] = __v[406]
			__v[438] = {__v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1], __v[436][1]}
			__v[440], __v[441] = 0, 0
			_dispatchPc = 89
		elseif _dispatchPc == 89 then
			__v[442], __v[443] = bit32.band(__v[420] - __v[440], 0xFFFFFFFF), bit32.band(__v[421] - __v[441] - (__v[420] < __v[440] and 1 or 0), 0xFFFFFFFF)
			__v[444] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[446] = (__v[444] - 16)
			__v[448] = nil
			__v[450] = {__v[448][16], __v[448][15], __v[448][14], __v[448][13], __v[448][12], __v[448][11], __v[448][10], __v[448][9], __v[448][8], __v[448][7], __v[448][6], __v[448][5], __v[448][4], __v[448][3], __v[448][2], __v[448][1]}
			__v[452] = {(__v[450][1] == __v[438][1]), (__v[450][2] == __v[438][2]), (__v[450][3] == __v[438][3]), (__v[450][4] == __v[438][4]), (__v[450][5] == __v[438][5]), (__v[450][6] == __v[438][6]), (__v[450][7] == __v[438][7]), (__v[450][8] == __v[438][8]), (__v[450][9] == __v[438][9]), (__v[450][10] == __v[438][10]), (__v[450][11] == __v[438][11]), (__v[450][12] == __v[438][12]), (__v[450][13] == __v[438][13]), (__v[450][14] == __v[438][14]), (__v[450][15] == __v[438][15]), (__v[450][16] == __v[438][16])}
			__v[454] = __v[452][0 + 1]
			if __v[454] then
				_dispatchPc = 90
			else
				_dispatchPc = 91
			end
		elseif _dispatchPc == 90 then
			__v[456] = (__v[444] - 1)
			mwrite("u8", __v[456], __v[414])
			_dispatchPc = 91
		elseif _dispatchPc == 91 then
			__v[458] = __v[452][1 + 1]
			if __v[458] then
				_dispatchPc = 92
			else
				_dispatchPc = 93
			end
		elseif _dispatchPc == 92 then
			__v[460] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[462] = (__v[460] - 2)
			mwrite("u8", __v[462], __v[414])
			_dispatchPc = 93
		elseif _dispatchPc == 93 then
			__v[464] = __v[452][2 + 1]
			if __v[464] then
				_dispatchPc = 94
			else
				_dispatchPc = 95
			end
		elseif _dispatchPc == 94 then
			__v[466] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[468] = (__v[466] - 3)
			mwrite("u8", __v[468], __v[414])
			_dispatchPc = 95
		elseif _dispatchPc == 95 then
			__v[470] = __v[452][3 + 1]
			if __v[470] then
				_dispatchPc = 96
			else
				_dispatchPc = 97
			end
		elseif _dispatchPc == 96 then
			__v[472] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[474] = (__v[472] - 4)
			mwrite("u8", __v[474], __v[414])
			_dispatchPc = 97
		elseif _dispatchPc == 97 then
			__v[476] = __v[452][4 + 1]
			if __v[476] then
				_dispatchPc = 98
			else
				_dispatchPc = 99
			end
		elseif _dispatchPc == 98 then
			__v[478] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[480] = (__v[478] - 5)
			mwrite("u8", __v[480], __v[414])
			_dispatchPc = 99
		elseif _dispatchPc == 99 then
			__v[482] = __v[452][5 + 1]
			if __v[482] then
				_dispatchPc = 100
			else
				_dispatchPc = 101
			end
		elseif _dispatchPc == 100 then
			__v[484] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[486] = (__v[484] - 6)
			mwrite("u8", __v[486], __v[414])
			_dispatchPc = 101
		elseif _dispatchPc == 101 then
			__v[488] = __v[452][6 + 1]
			if __v[488] then
				_dispatchPc = 102
			else
				_dispatchPc = 103
			end
		elseif _dispatchPc == 102 then
			__v[490] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[492] = (__v[490] - 7)
			mwrite("u8", __v[492], __v[414])
			_dispatchPc = 103
		elseif _dispatchPc == 103 then
			__v[494] = __v[452][7 + 1]
			if __v[494] then
				_dispatchPc = 104
			else
				_dispatchPc = 105
			end
		elseif _dispatchPc == 104 then
			__v[496] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[498] = (__v[496] - 8)
			mwrite("u8", __v[498], __v[414])
			_dispatchPc = 105
		elseif _dispatchPc == 105 then
			__v[500] = __v[452][8 + 1]
			if __v[500] then
				_dispatchPc = 106
			else
				_dispatchPc = 107
			end
		elseif _dispatchPc == 106 then
			__v[502] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[504] = (__v[502] - 9)
			mwrite("u8", __v[504], __v[414])
			_dispatchPc = 107
		elseif _dispatchPc == 107 then
			__v[506] = __v[452][9 + 1]
			if __v[506] then
				_dispatchPc = 108
			else
				_dispatchPc = 109
			end
		elseif _dispatchPc == 108 then
			__v[508] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[510] = (__v[508] - 10)
			mwrite("u8", __v[510], __v[414])
			_dispatchPc = 109
		elseif _dispatchPc == 109 then
			__v[512] = __v[452][10 + 1]
			if __v[512] then
				_dispatchPc = 110
			else
				_dispatchPc = 111
			end
		elseif _dispatchPc == 110 then
			__v[514] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[516] = (__v[514] - 11)
			mwrite("u8", __v[516], __v[414])
			_dispatchPc = 111
		elseif _dispatchPc == 111 then
			__v[518] = __v[452][11 + 1]
			if __v[518] then
				_dispatchPc = 112
			else
				_dispatchPc = 113
			end
		elseif _dispatchPc == 112 then
			__v[520] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[522] = (__v[520] - 12)
			mwrite("u8", __v[522], __v[414])
			_dispatchPc = 113
		elseif _dispatchPc == 113 then
			__v[524] = __v[452][12 + 1]
			if __v[524] then
				_dispatchPc = 114
			else
				_dispatchPc = 115
			end
		elseif _dispatchPc == 114 then
			__v[526] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[528] = (__v[526] - 13)
			mwrite("u8", __v[528], __v[414])
			_dispatchPc = 115
		elseif _dispatchPc == 115 then
			__v[530] = __v[452][13 + 1]
			if __v[530] then
				_dispatchPc = 116
			else
				_dispatchPc = 117
			end
		elseif _dispatchPc == 116 then
			__v[532] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[534] = (__v[532] - 14)
			mwrite("u8", __v[534], __v[414])
			_dispatchPc = 117
		elseif _dispatchPc == 117 then
			__v[536] = __v[452][14 + 1]
			if __v[536] then
				_dispatchPc = 118
			else
				_dispatchPc = 119
			end
		elseif _dispatchPc == 118 then
			__v[538] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[540] = (__v[538] - 15)
			mwrite("u8", __v[540], __v[414])
			_dispatchPc = 119
		elseif _dispatchPc == 119 then
			__v[542] = __v[452][15 + 1]
			if __v[542] then
				_dispatchPc = 120
			else
				_dispatchPc = 121
			end
		elseif _dispatchPc == 120 then
			__v[544] = (__v[422] + (bit32.bxor(__v[442], 2147483648) - 2147483648))
			__v[546] = (__v[544] - 16)
			mwrite("u8", __v[546], __v[414])
			_dispatchPc = 121
		elseif _dispatchPc == 121 then
			__v[548], __v[549] = bit32.band(__v[440] + 16, 0xFFFFFFFF), bit32.band(__v[441] + 0 + (__v[440] + 16 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[550] = (__v[548] == __v[432] and __v[549] == __v[433])
			if __v[550] then
				_dispatchPc = 122
			else
				__v[440], __v[441] = __v[548], __v[549]
				_dispatchPc = 89
			end
		elseif _dispatchPc == 122 then
			__v[552] = (__v[420] == __v[432] and __v[421] == __v[433])
			if __v[552] then
				_dispatchPc = 147
			else
				_dispatchPc = 123
			end
		elseif _dispatchPc == 123 then
			__v[554] = (__v[430] == 0 and __v[431] == 0)
			if __v[554] then
				__v[632], __v[633] = __v[434], __v[435]
				_dispatchPc = 143
			else
				__v[556], __v[557] = __v[432], __v[433]
				_dispatchPc = 124
			end
		elseif _dispatchPc == 124 then
			__v[558], __v[559] = bit32.band(__v[420], 4294967288), bit32.band(__v[421], 4294967295)
			__v[560], __v[561] = bit32.band(__v[420], 7), bit32.band(__v[421], 0)
			__v[562] = table.clone({})
			__v[562][0 + 1] = __v[406]
			__v[564] = {__v[562][1], __v[562][1], __v[562][1], __v[562][1], __v[562][1], __v[562][1], __v[562][1], __v[562][1]}
			__v[566], __v[567] = __v[556], __v[557]
			_dispatchPc = 125
		elseif _dispatchPc == 125 then
			__v[568], __v[569] = bit32.band(__v[420] - __v[566], 0xFFFFFFFF), bit32.band(__v[421] - __v[567] - (__v[420] < __v[566] and 1 or 0), 0xFFFFFFFF)
			__v[570] = (__v[422] + (bit32.bxor(__v[568], 2147483648) - 2147483648))
			__v[572] = (__v[570] - 8)
			__v[574] = nil
			__v[576] = {__v[574][8], __v[574][7], __v[574][6], __v[574][5], __v[574][4], __v[574][3], __v[574][2], __v[574][1]}
			__v[578] = {(__v[576][1] == __v[564][1]), (__v[576][2] == __v[564][2]), (__v[576][3] == __v[564][3]), (__v[576][4] == __v[564][4]), (__v[576][5] == __v[564][5]), (__v[576][6] == __v[564][6]), (__v[576][7] == __v[564][7]), (__v[576][8] == __v[564][8])}
			__v[580] = __v[578][0 + 1]
			if __v[580] then
				_dispatchPc = 126
			else
				_dispatchPc = 127
			end
		elseif _dispatchPc == 126 then
			__v[582] = (__v[570] - 1)
			mwrite("u8", __v[582], __v[414])
			_dispatchPc = 127
		elseif _dispatchPc == 127 then
			__v[584] = __v[578][1 + 1]
			if __v[584] then
				_dispatchPc = 128
			else
				_dispatchPc = 129
			end
		elseif _dispatchPc == 128 then
			__v[586] = (__v[422] + (bit32.bxor(__v[568], 2147483648) - 2147483648))
			__v[588] = (__v[586] - 2)
			mwrite("u8", __v[588], __v[414])
			_dispatchPc = 129
		elseif _dispatchPc == 129 then
			__v[590] = __v[578][2 + 1]
			if __v[590] then
				_dispatchPc = 130
			else
				_dispatchPc = 131
			end
		elseif _dispatchPc == 130 then
			__v[592] = (__v[422] + (bit32.bxor(__v[568], 2147483648) - 2147483648))
			__v[594] = (__v[592] - 3)
			mwrite("u8", __v[594], __v[414])
			_dispatchPc = 131
		elseif _dispatchPc == 131 then
			__v[596] = __v[578][3 + 1]
			if __v[596] then
				_dispatchPc = 132
			else
				_dispatchPc = 133
			end
		elseif _dispatchPc == 132 then
			__v[598] = (__v[422] + (bit32.bxor(__v[568], 2147483648) - 2147483648))
			__v[600] = (__v[598] - 4)
			mwrite("u8", __v[600], __v[414])
			_dispatchPc = 133
		elseif _dispatchPc == 133 then
			__v[602] = __v[578][4 + 1]
			if __v[602] then
				_dispatchPc = 134
			else
				_dispatchPc = 135
			end
		elseif _dispatchPc == 134 then
			__v[604] = (__v[422] + (bit32.bxor(__v[568], 2147483648) - 2147483648))
			__v[606] = (__v[604] - 5)
			mwrite("u8", __v[606], __v[414])
			_dispatchPc = 135
		elseif _dispatchPc == 135 then
			__v[608] = __v[578][5 + 1]
			if __v[608] then
				_dispatchPc = 136
			else
				_dispatchPc = 137
			end
		elseif _dispatchPc == 136 then
			__v[610] = (__v[422] + (bit32.bxor(__v[568], 2147483648) - 2147483648))
			__v[612] = (__v[610] - 6)
			mwrite("u8", __v[612], __v[414])
			_dispatchPc = 137
		elseif _dispatchPc == 137 then
			__v[614] = __v[578][6 + 1]
			if __v[614] then
				_dispatchPc = 138
			else
				_dispatchPc = 139
			end
		elseif _dispatchPc == 138 then
			__v[616] = (__v[422] + (bit32.bxor(__v[568], 2147483648) - 2147483648))
			__v[618] = (__v[616] - 7)
			mwrite("u8", __v[618], __v[414])
			_dispatchPc = 139
		elseif _dispatchPc == 139 then
			__v[620] = __v[578][7 + 1]
			if __v[620] then
				_dispatchPc = 140
			else
				_dispatchPc = 141
			end
		elseif _dispatchPc == 140 then
			__v[622] = (__v[422] + (bit32.bxor(__v[568], 2147483648) - 2147483648))
			__v[624] = (__v[622] - 8)
			mwrite("u8", __v[624], __v[414])
			_dispatchPc = 141
		elseif _dispatchPc == 141 then
			__v[626], __v[627] = bit32.band(__v[566] + 8, 0xFFFFFFFF), bit32.band(__v[567] + 0 + (__v[566] + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[628] = (__v[626] == __v[558] and __v[627] == __v[559])
			if __v[628] then
				_dispatchPc = 142
			else
				__v[566], __v[567] = __v[626], __v[627]
				_dispatchPc = 125
			end
		elseif _dispatchPc == 142 then
			__v[630] = (__v[420] == __v[558] and __v[421] == __v[559])
			if __v[630] then
				_dispatchPc = 147
			else
				__v[632], __v[633] = __v[560], __v[561]
				_dispatchPc = 143
			end
		elseif _dispatchPc == 143 then
			__v[634], __v[635] = __v[632], __v[633]
			_dispatchPc = 144
		elseif _dispatchPc == 144 then
			__v[636], __v[637] = bit32.band(__v[634] + 4294967295, 0xFFFFFFFF), bit32.band(__v[635] + 4294967295 + (__v[634] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[638] = (__v[422] + (bit32.bxor(__v[636], 2147483648) - 2147483648))
			__v[640] = mread("u8", __v[638])
			__v[642] = (__v[640] == __v[406])
			if __v[642] then
				_dispatchPc = 145
			else
				_dispatchPc = 146
			end
		elseif _dispatchPc == 145 then
			mwrite("u8", __v[638], __v[414])
			_dispatchPc = 146
		elseif _dispatchPc == 146 then
			__v[644] = (__v[636] == 0 and __v[637] == 0)
			if __v[644] then
				_dispatchPc = 147
			else
				__v[634], __v[635] = __v[636], __v[637]
				_dispatchPc = 144
			end
		elseif _dispatchPc == 147 then
			__v[646] = mread("ptr", v85)
			__v[648] = mread("ptr", __v[646])
			__v[650] = __v[648]
			_dispatchPc = 148
		elseif _dispatchPc == 148 then
			__v[652] = luaO_str2d(__v[650], a1)
			__v[654] = (__v[652] == 0)
			if __v[654] then
				_dispatchPc = 149
			else
				_dispatchPc = 212
			end
		elseif _dispatchPc == 149 then
			__v[656] = mread("u8", v83)
			__v[658] = mread("ptr", v85)
			__v[660] = (__v[658] + 8)
			__v[662], __v[663] = mread("u32", __v[660]), mread("u32", (__v[660] + 4))
			__v[664] = mread("ptr", __v[658])
			__v[666] = (__v[662] == 0 and __v[663] == 0)
			if __v[666] then
				_dispatchPc = 211
			else
				_dispatchPc = 150
			end
		elseif _dispatchPc == 150 then
			__v[668] = (__v[663] < 0 or (__v[663] == 0 and __v[662] < 8))
			if __v[668] then
				__v[874], __v[875] = __v[662], __v[663]
				_dispatchPc = 207
			else
				_dispatchPc = 151
			end
		elseif _dispatchPc == 151 then
			__v[670] = (__v[663] < 0 or (__v[663] == 0 and __v[662] < 16))
			if __v[670] then
				__v[798], __v[799] = 0, 0
				_dispatchPc = 188
			else
				_dispatchPc = 152
			end
		elseif _dispatchPc == 152 then
			__v[672], __v[673] = bit32.band(__v[662], 8), bit32.band(__v[663], 0)
			__v[674], __v[675] = bit32.band(__v[662], 4294967280), bit32.band(__v[663], 4294967295)
			__v[676], __v[677] = bit32.band(__v[662], 15), bit32.band(__v[663], 0)
			__v[678] = table.clone({})
			__v[678][0 + 1] = __v[656]
			__v[680] = {__v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1], __v[678][1]}
			__v[682], __v[683] = 0, 0
			_dispatchPc = 153
		elseif _dispatchPc == 153 then
			__v[684], __v[685] = bit32.band(__v[662] - __v[682], 0xFFFFFFFF), bit32.band(__v[663] - __v[683] - (__v[662] < __v[682] and 1 or 0), 0xFFFFFFFF)
			__v[686] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[688] = (__v[686] - 16)
			__v[690] = nil
			__v[692] = {__v[690][16], __v[690][15], __v[690][14], __v[690][13], __v[690][12], __v[690][11], __v[690][10], __v[690][9], __v[690][8], __v[690][7], __v[690][6], __v[690][5], __v[690][4], __v[690][3], __v[690][2], __v[690][1]}
			__v[694] = {(__v[692][1] == __v[680][1]), (__v[692][2] == __v[680][2]), (__v[692][3] == __v[680][3]), (__v[692][4] == __v[680][4]), (__v[692][5] == __v[680][5]), (__v[692][6] == __v[680][6]), (__v[692][7] == __v[680][7]), (__v[692][8] == __v[680][8]), (__v[692][9] == __v[680][9]), (__v[692][10] == __v[680][10]), (__v[692][11] == __v[680][11]), (__v[692][12] == __v[680][12]), (__v[692][13] == __v[680][13]), (__v[692][14] == __v[680][14]), (__v[692][15] == __v[680][15]), (__v[692][16] == __v[680][16])}
			__v[696] = __v[694][0 + 1]
			if __v[696] then
				_dispatchPc = 154
			else
				_dispatchPc = 155
			end
		elseif _dispatchPc == 154 then
			__v[698] = (__v[686] - 1)
			mwrite("u8", __v[698], 46)
			_dispatchPc = 155
		elseif _dispatchPc == 155 then
			__v[700] = __v[694][1 + 1]
			if __v[700] then
				_dispatchPc = 156
			else
				_dispatchPc = 157
			end
		elseif _dispatchPc == 156 then
			__v[702] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[704] = (__v[702] - 2)
			mwrite("u8", __v[704], 46)
			_dispatchPc = 157
		elseif _dispatchPc == 157 then
			__v[706] = __v[694][2 + 1]
			if __v[706] then
				_dispatchPc = 158
			else
				_dispatchPc = 159
			end
		elseif _dispatchPc == 158 then
			__v[708] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[710] = (__v[708] - 3)
			mwrite("u8", __v[710], 46)
			_dispatchPc = 159
		elseif _dispatchPc == 159 then
			__v[712] = __v[694][3 + 1]
			if __v[712] then
				_dispatchPc = 160
			else
				_dispatchPc = 161
			end
		elseif _dispatchPc == 160 then
			__v[714] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[716] = (__v[714] - 4)
			mwrite("u8", __v[716], 46)
			_dispatchPc = 161
		elseif _dispatchPc == 161 then
			__v[718] = __v[694][4 + 1]
			if __v[718] then
				_dispatchPc = 162
			else
				_dispatchPc = 163
			end
		elseif _dispatchPc == 162 then
			__v[720] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[722] = (__v[720] - 5)
			mwrite("u8", __v[722], 46)
			_dispatchPc = 163
		elseif _dispatchPc == 163 then
			__v[724] = __v[694][5 + 1]
			if __v[724] then
				_dispatchPc = 164
			else
				_dispatchPc = 165
			end
		elseif _dispatchPc == 164 then
			__v[726] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[728] = (__v[726] - 6)
			mwrite("u8", __v[728], 46)
			_dispatchPc = 165
		elseif _dispatchPc == 165 then
			__v[730] = __v[694][6 + 1]
			if __v[730] then
				_dispatchPc = 166
			else
				_dispatchPc = 167
			end
		elseif _dispatchPc == 166 then
			__v[732] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[734] = (__v[732] - 7)
			mwrite("u8", __v[734], 46)
			_dispatchPc = 167
		elseif _dispatchPc == 167 then
			__v[736] = __v[694][7 + 1]
			if __v[736] then
				_dispatchPc = 168
			else
				_dispatchPc = 169
			end
		elseif _dispatchPc == 168 then
			__v[738] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[740] = (__v[738] - 8)
			mwrite("u8", __v[740], 46)
			_dispatchPc = 169
		elseif _dispatchPc == 169 then
			__v[742] = __v[694][8 + 1]
			if __v[742] then
				_dispatchPc = 170
			else
				_dispatchPc = 171
			end
		elseif _dispatchPc == 170 then
			__v[744] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[746] = (__v[744] - 9)
			mwrite("u8", __v[746], 46)
			_dispatchPc = 171
		elseif _dispatchPc == 171 then
			__v[748] = __v[694][9 + 1]
			if __v[748] then
				_dispatchPc = 172
			else
				_dispatchPc = 173
			end
		elseif _dispatchPc == 172 then
			__v[750] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[752] = (__v[750] - 10)
			mwrite("u8", __v[752], 46)
			_dispatchPc = 173
		elseif _dispatchPc == 173 then
			__v[754] = __v[694][10 + 1]
			if __v[754] then
				_dispatchPc = 174
			else
				_dispatchPc = 175
			end
		elseif _dispatchPc == 174 then
			__v[756] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[758] = (__v[756] - 11)
			mwrite("u8", __v[758], 46)
			_dispatchPc = 175
		elseif _dispatchPc == 175 then
			__v[760] = __v[694][11 + 1]
			if __v[760] then
				_dispatchPc = 176
			else
				_dispatchPc = 177
			end
		elseif _dispatchPc == 176 then
			__v[762] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[764] = (__v[762] - 12)
			mwrite("u8", __v[764], 46)
			_dispatchPc = 177
		elseif _dispatchPc == 177 then
			__v[766] = __v[694][12 + 1]
			if __v[766] then
				_dispatchPc = 178
			else
				_dispatchPc = 179
			end
		elseif _dispatchPc == 178 then
			__v[768] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[770] = (__v[768] - 13)
			mwrite("u8", __v[770], 46)
			_dispatchPc = 179
		elseif _dispatchPc == 179 then
			__v[772] = __v[694][13 + 1]
			if __v[772] then
				_dispatchPc = 180
			else
				_dispatchPc = 181
			end
		elseif _dispatchPc == 180 then
			__v[774] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[776] = (__v[774] - 14)
			mwrite("u8", __v[776], 46)
			_dispatchPc = 181
		elseif _dispatchPc == 181 then
			__v[778] = __v[694][14 + 1]
			if __v[778] then
				_dispatchPc = 182
			else
				_dispatchPc = 183
			end
		elseif _dispatchPc == 182 then
			__v[780] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[782] = (__v[780] - 15)
			mwrite("u8", __v[782], 46)
			_dispatchPc = 183
		elseif _dispatchPc == 183 then
			__v[784] = __v[694][15 + 1]
			if __v[784] then
				_dispatchPc = 184
			else
				_dispatchPc = 185
			end
		elseif _dispatchPc == 184 then
			__v[786] = (__v[664] + (bit32.bxor(__v[684], 2147483648) - 2147483648))
			__v[788] = (__v[786] - 16)
			mwrite("u8", __v[788], 46)
			_dispatchPc = 185
		elseif _dispatchPc == 185 then
			__v[790], __v[791] = bit32.band(__v[682] + 16, 0xFFFFFFFF), bit32.band(__v[683] + 0 + (__v[682] + 16 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[792] = (__v[790] == __v[674] and __v[791] == __v[675])
			if __v[792] then
				_dispatchPc = 186
			else
				__v[682], __v[683] = __v[790], __v[791]
				_dispatchPc = 153
			end
		elseif _dispatchPc == 186 then
			__v[794] = (__v[662] == __v[674] and __v[663] == __v[675])
			if __v[794] then
				_dispatchPc = 211
			else
				_dispatchPc = 187
			end
		elseif _dispatchPc == 187 then
			__v[796] = (__v[672] == 0 and __v[673] == 0)
			if __v[796] then
				__v[874], __v[875] = __v[676], __v[677]
				_dispatchPc = 207
			else
				__v[798], __v[799] = __v[674], __v[675]
				_dispatchPc = 188
			end
		elseif _dispatchPc == 188 then
			__v[800], __v[801] = bit32.band(__v[662], 4294967288), bit32.band(__v[663], 4294967295)
			__v[802], __v[803] = bit32.band(__v[662], 7), bit32.band(__v[663], 0)
			__v[804] = table.clone({})
			__v[804][0 + 1] = __v[656]
			__v[806] = {__v[804][1], __v[804][1], __v[804][1], __v[804][1], __v[804][1], __v[804][1], __v[804][1], __v[804][1]}
			__v[808], __v[809] = __v[798], __v[799]
			_dispatchPc = 189
		elseif _dispatchPc == 189 then
			__v[810], __v[811] = bit32.band(__v[662] - __v[808], 0xFFFFFFFF), bit32.band(__v[663] - __v[809] - (__v[662] < __v[808] and 1 or 0), 0xFFFFFFFF)
			__v[812] = (__v[664] + (bit32.bxor(__v[810], 2147483648) - 2147483648))
			__v[814] = (__v[812] - 8)
			__v[816] = nil
			__v[818] = {__v[816][8], __v[816][7], __v[816][6], __v[816][5], __v[816][4], __v[816][3], __v[816][2], __v[816][1]}
			__v[820] = {(__v[818][1] == __v[806][1]), (__v[818][2] == __v[806][2]), (__v[818][3] == __v[806][3]), (__v[818][4] == __v[806][4]), (__v[818][5] == __v[806][5]), (__v[818][6] == __v[806][6]), (__v[818][7] == __v[806][7]), (__v[818][8] == __v[806][8])}
			__v[822] = __v[820][0 + 1]
			if __v[822] then
				_dispatchPc = 190
			else
				_dispatchPc = 191
			end
		elseif _dispatchPc == 190 then
			__v[824] = (__v[812] - 1)
			mwrite("u8", __v[824], 46)
			_dispatchPc = 191
		elseif _dispatchPc == 191 then
			__v[826] = __v[820][1 + 1]
			if __v[826] then
				_dispatchPc = 192
			else
				_dispatchPc = 193
			end
		elseif _dispatchPc == 192 then
			__v[828] = (__v[664] + (bit32.bxor(__v[810], 2147483648) - 2147483648))
			__v[830] = (__v[828] - 2)
			mwrite("u8", __v[830], 46)
			_dispatchPc = 193
		elseif _dispatchPc == 193 then
			__v[832] = __v[820][2 + 1]
			if __v[832] then
				_dispatchPc = 194
			else
				_dispatchPc = 195
			end
		elseif _dispatchPc == 194 then
			__v[834] = (__v[664] + (bit32.bxor(__v[810], 2147483648) - 2147483648))
			__v[836] = (__v[834] - 3)
			mwrite("u8", __v[836], 46)
			_dispatchPc = 195
		elseif _dispatchPc == 195 then
			__v[838] = __v[820][3 + 1]
			if __v[838] then
				_dispatchPc = 196
			else
				_dispatchPc = 197
			end
		elseif _dispatchPc == 196 then
			__v[840] = (__v[664] + (bit32.bxor(__v[810], 2147483648) - 2147483648))
			__v[842] = (__v[840] - 4)
			mwrite("u8", __v[842], 46)
			_dispatchPc = 197
		elseif _dispatchPc == 197 then
			__v[844] = __v[820][4 + 1]
			if __v[844] then
				_dispatchPc = 198
			else
				_dispatchPc = 199
			end
		elseif _dispatchPc == 198 then
			__v[846] = (__v[664] + (bit32.bxor(__v[810], 2147483648) - 2147483648))
			__v[848] = (__v[846] - 5)
			mwrite("u8", __v[848], 46)
			_dispatchPc = 199
		elseif _dispatchPc == 199 then
			__v[850] = __v[820][5 + 1]
			if __v[850] then
				_dispatchPc = 200
			else
				_dispatchPc = 201
			end
		elseif _dispatchPc == 200 then
			__v[852] = (__v[664] + (bit32.bxor(__v[810], 2147483648) - 2147483648))
			__v[854] = (__v[852] - 6)
			mwrite("u8", __v[854], 46)
			_dispatchPc = 201
		elseif _dispatchPc == 201 then
			__v[856] = __v[820][6 + 1]
			if __v[856] then
				_dispatchPc = 202
			else
				_dispatchPc = 203
			end
		elseif _dispatchPc == 202 then
			__v[858] = (__v[664] + (bit32.bxor(__v[810], 2147483648) - 2147483648))
			__v[860] = (__v[858] - 7)
			mwrite("u8", __v[860], 46)
			_dispatchPc = 203
		elseif _dispatchPc == 203 then
			__v[862] = __v[820][7 + 1]
			if __v[862] then
				_dispatchPc = 204
			else
				_dispatchPc = 205
			end
		elseif _dispatchPc == 204 then
			__v[864] = (__v[664] + (bit32.bxor(__v[810], 2147483648) - 2147483648))
			__v[866] = (__v[864] - 8)
			mwrite("u8", __v[866], 46)
			_dispatchPc = 205
		elseif _dispatchPc == 205 then
			__v[868], __v[869] = bit32.band(__v[808] + 8, 0xFFFFFFFF), bit32.band(__v[809] + 0 + (__v[808] + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[870] = (__v[868] == __v[800] and __v[869] == __v[801])
			if __v[870] then
				_dispatchPc = 206
			else
				__v[808], __v[809] = __v[868], __v[869]
				_dispatchPc = 189
			end
		elseif _dispatchPc == 206 then
			__v[872] = (__v[662] == __v[800] and __v[663] == __v[801])
			if __v[872] then
				_dispatchPc = 211
			else
				__v[874], __v[875] = __v[802], __v[803]
				_dispatchPc = 207
			end
		elseif _dispatchPc == 207 then
			__v[876], __v[877] = __v[874], __v[875]
			_dispatchPc = 208
		elseif _dispatchPc == 208 then
			__v[878], __v[879] = bit32.band(__v[876] + 4294967295, 0xFFFFFFFF), bit32.band(__v[877] + 4294967295 + (__v[876] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[880] = (__v[664] + (bit32.bxor(__v[878], 2147483648) - 2147483648))
			__v[882] = mread("u8", __v[880])
			__v[884] = (__v[882] == __v[656])
			if __v[884] then
				_dispatchPc = 209
			else
				_dispatchPc = 210
			end
		elseif _dispatchPc == 209 then
			mwrite("u8", __v[880], 46)
			_dispatchPc = 210
		elseif _dispatchPc == 210 then
			__v[886] = (__v[878] == 0 and __v[879] == 0)
			if __v[886] then
				_dispatchPc = 211
			else
				__v[876], __v[877] = __v[878], __v[879]
				_dispatchPc = 208
			end
		elseif _dispatchPc == 211 then
			llvm_lifetime_start_p0(v0)
			__v[888] = (a0 + 80)
			__v[890] = mread("ptr", __v[888])
			__v[892] = (__v[890] + 24)
			luaO_chunkid(v0, __v[892], 80, 0)
			__v[894] = (a0 + 56)
			__v[896] = mread("ptr", __v[894])
			__v[898] = (a0 + 4)
			__v[900] = mread("u32", __v[898])
			__v[902] = luaO_pushfstring(__v[896], _str_33, v0, __v[900], _str_46)
			__v[904] = mread("ptr", __v[894])
			save(a0, 0)
			__v[906] = mread("ptr", v85)
			__v[908] = mread("ptr", __v[906])
			__v[910] = luaO_pushfstring(__v[904], _str_34, __v[902], __v[908])
			__v[912] = mread("ptr", __v[894])
			luaD_throw(__v[912], 3)
			llvm_lifetime_end_p0(v0)
			_dispatchPc = 212
		elseif _dispatchPc == 212 then
			return
		end
	end
end
_functab[386] = read_numeral
mwrite("u32", _mfunctab + 1232, 386)

mwrite("u8", _str + 0, 97)
mwrite("u8", _str + 1, 110)
mwrite("u8", _str + 2, 100)
mwrite("u8", _str_1 + 0, 98)
mwrite("u8", _str_1 + 1, 114)
mwrite("u8", _str_1 + 2, 101)
mwrite("u8", _str_1 + 3, 97)
mwrite("u8", _str_1 + 4, 107)
mwrite("u8", _str_2 + 0, 100)
mwrite("u8", _str_2 + 1, 111)
mwrite("u8", _str_3 + 0, 101)
mwrite("u8", _str_3 + 1, 108)
mwrite("u8", _str_3 + 2, 115)
mwrite("u8", _str_3 + 3, 101)
mwrite("u8", _str_4 + 0, 101)
mwrite("u8", _str_4 + 1, 108)
mwrite("u8", _str_4 + 2, 115)
mwrite("u8", _str_4 + 3, 101)
mwrite("u8", _str_4 + 4, 105)
mwrite("u8", _str_4 + 5, 102)
mwrite("u8", _str_5 + 0, 101)
mwrite("u8", _str_5 + 1, 110)
mwrite("u8", _str_5 + 2, 100)
mwrite("u8", _str_6 + 0, 102)
mwrite("u8", _str_6 + 1, 97)
mwrite("u8", _str_6 + 2, 108)
mwrite("u8", _str_6 + 3, 115)
mwrite("u8", _str_6 + 4, 101)
mwrite("u8", _str_7 + 0, 102)
mwrite("u8", _str_7 + 1, 111)
mwrite("u8", _str_7 + 2, 114)
mwrite("u8", _str_8 + 0, 102)
mwrite("u8", _str_8 + 1, 117)
mwrite("u8", _str_8 + 2, 110)
mwrite("u8", _str_8 + 3, 99)
mwrite("u8", _str_8 + 4, 116)
mwrite("u8", _str_8 + 5, 105)
mwrite("u8", _str_8 + 6, 111)
mwrite("u8", _str_8 + 7, 110)
mwrite("u8", _str_9 + 0, 105)
mwrite("u8", _str_9 + 1, 102)
mwrite("u8", _str_10 + 0, 105)
mwrite("u8", _str_10 + 1, 110)
mwrite("u8", _str_11 + 0, 108)
mwrite("u8", _str_11 + 1, 111)
mwrite("u8", _str_11 + 2, 99)
mwrite("u8", _str_11 + 3, 97)
mwrite("u8", _str_11 + 4, 108)
mwrite("u8", _str_12 + 0, 110)
mwrite("u8", _str_12 + 1, 105)
mwrite("u8", _str_12 + 2, 108)
mwrite("u8", _str_13 + 0, 110)
mwrite("u8", _str_13 + 1, 111)
mwrite("u8", _str_13 + 2, 116)
mwrite("u8", _str_14 + 0, 111)
mwrite("u8", _str_14 + 1, 114)
mwrite("u8", _str_15 + 0, 114)
mwrite("u8", _str_15 + 1, 101)
mwrite("u8", _str_15 + 2, 112)
mwrite("u8", _str_15 + 3, 101)
mwrite("u8", _str_15 + 4, 97)
mwrite("u8", _str_15 + 5, 116)
mwrite("u8", _str_16 + 0, 114)
mwrite("u8", _str_16 + 1, 101)
mwrite("u8", _str_16 + 2, 116)
mwrite("u8", _str_16 + 3, 117)
mwrite("u8", _str_16 + 4, 114)
mwrite("u8", _str_16 + 5, 110)
mwrite("u8", _str_17 + 0, 116)
mwrite("u8", _str_17 + 1, 104)
mwrite("u8", _str_17 + 2, 101)
mwrite("u8", _str_17 + 3, 110)
mwrite("u8", _str_18 + 0, 116)
mwrite("u8", _str_18 + 1, 114)
mwrite("u8", _str_18 + 2, 117)
mwrite("u8", _str_18 + 3, 101)
mwrite("u8", _str_19 + 0, 117)
mwrite("u8", _str_19 + 1, 110)
mwrite("u8", _str_19 + 2, 116)
mwrite("u8", _str_19 + 3, 105)
mwrite("u8", _str_19 + 4, 108)
mwrite("u8", _str_20 + 0, 119)
mwrite("u8", _str_20 + 1, 104)
mwrite("u8", _str_20 + 2, 105)
mwrite("u8", _str_20 + 3, 108)
mwrite("u8", _str_20 + 4, 101)
mwrite("u8", _str_21 + 0, 46)
mwrite("u8", _str_21 + 1, 46)
mwrite("u8", _str_22 + 0, 46)
mwrite("u8", _str_22 + 1, 46)
mwrite("u8", _str_22 + 2, 46)
mwrite("u8", _str_23 + 0, 61)
mwrite("u8", _str_23 + 1, 61)
mwrite("u8", _str_24 + 0, 62)
mwrite("u8", _str_24 + 1, 61)
mwrite("u8", _str_25 + 0, 60)
mwrite("u8", _str_25 + 1, 61)
mwrite("u8", _str_26 + 0, 126)
mwrite("u8", _str_26 + 1, 61)
mwrite("u8", _str_27 + 0, 60)
mwrite("u8", _str_27 + 1, 110)
mwrite("u8", _str_27 + 2, 117)
mwrite("u8", _str_27 + 3, 109)
mwrite("u8", _str_27 + 4, 98)
mwrite("u8", _str_27 + 5, 101)
mwrite("u8", _str_27 + 6, 114)
mwrite("u8", _str_27 + 7, 62)
mwrite("u8", _str_28 + 0, 60)
mwrite("u8", _str_28 + 1, 110)
mwrite("u8", _str_28 + 2, 97)
mwrite("u8", _str_28 + 3, 109)
mwrite("u8", _str_28 + 4, 101)
mwrite("u8", _str_28 + 5, 62)
mwrite("u8", _str_29 + 0, 60)
mwrite("u8", _str_29 + 1, 115)
mwrite("u8", _str_29 + 2, 116)
mwrite("u8", _str_29 + 3, 114)
mwrite("u8", _str_29 + 4, 105)
mwrite("u8", _str_29 + 5, 110)
mwrite("u8", _str_29 + 6, 103)
mwrite("u8", _str_29 + 7, 62)
mwrite("u8", _str_30 + 0, 60)
mwrite("u8", _str_30 + 1, 101)
mwrite("u8", _str_30 + 2, 111)
mwrite("u8", _str_30 + 3, 102)
mwrite("u8", _str_30 + 4, 62)
mwrite("ptr", luaX_tokens + 0, _str)
mwrite("ptr", luaX_tokens + 8, _str_1)
mwrite("ptr", luaX_tokens + 16, _str_2)
mwrite("ptr", luaX_tokens + 24, _str_3)
mwrite("ptr", luaX_tokens + 32, _str_4)
mwrite("ptr", luaX_tokens + 40, _str_5)
mwrite("ptr", luaX_tokens + 48, _str_6)
mwrite("ptr", luaX_tokens + 56, _str_7)
mwrite("ptr", luaX_tokens + 64, _str_8)
mwrite("ptr", luaX_tokens + 72, _str_9)
mwrite("ptr", luaX_tokens + 80, _str_10)
mwrite("ptr", luaX_tokens + 88, _str_11)
mwrite("ptr", luaX_tokens + 96, _str_12)
mwrite("ptr", luaX_tokens + 104, _str_13)
mwrite("ptr", luaX_tokens + 112, _str_14)
mwrite("ptr", luaX_tokens + 120, _str_15)
mwrite("ptr", luaX_tokens + 128, _str_16)
mwrite("ptr", luaX_tokens + 136, _str_17)
mwrite("ptr", luaX_tokens + 144, _str_18)
mwrite("ptr", luaX_tokens + 152, _str_19)
mwrite("ptr", luaX_tokens + 160, _str_20)
mwrite("ptr", luaX_tokens + 168, _str_21)
mwrite("ptr", luaX_tokens + 176, _str_22)
mwrite("ptr", luaX_tokens + 184, _str_23)
mwrite("ptr", luaX_tokens + 192, _str_24)
mwrite("ptr", luaX_tokens + 200, _str_25)
mwrite("ptr", luaX_tokens + 208, _str_26)
mwrite("ptr", luaX_tokens + 216, _str_27)
mwrite("ptr", luaX_tokens + 224, _str_28)
mwrite("ptr", luaX_tokens + 232, _str_29)
mwrite("ptr", luaX_tokens + 240, _str_30)
mwrite("u8", _str_31 + 0, 99)
mwrite("u8", _str_31 + 1, 104)
mwrite("u8", _str_31 + 2, 97)
mwrite("u8", _str_31 + 3, 114)
mwrite("u8", _str_31 + 4, 40)
mwrite("u8", _str_31 + 5, 37)
mwrite("u8", _str_31 + 6, 100)
mwrite("u8", _str_31 + 7, 41)
mwrite("u8", _str_32 + 0, 37)
mwrite("u8", _str_32 + 1, 99)
mwrite("u8", _str_33 + 0, 37)
mwrite("u8", _str_33 + 1, 115)
mwrite("u8", _str_33 + 2, 58)
mwrite("u8", _str_33 + 3, 37)
mwrite("u8", _str_33 + 4, 100)
mwrite("u8", _str_33 + 5, 58)
mwrite("u8", _str_33 + 6, 32)
mwrite("u8", _str_33 + 7, 37)
mwrite("u8", _str_33 + 8, 115)
mwrite("u8", _str_34 + 0, 37)
mwrite("u8", _str_34 + 1, 115)
mwrite("u8", _str_34 + 2, 32)
mwrite("u8", _str_34 + 3, 110)
mwrite("u8", _str_34 + 4, 101)
mwrite("u8", _str_34 + 5, 97)
mwrite("u8", _str_34 + 6, 114)
mwrite("u8", _str_34 + 7, 32)
mwrite("u8", _str_34 + 8, 39)
mwrite("u8", _str_34 + 9, 37)
mwrite("u8", _str_34 + 10, 115)
mwrite("u8", _str_34 + 11, 39)
mwrite("u8", _str_35 + 0, 108)
mwrite("u8", _str_35 + 1, 101)
mwrite("u8", _str_35 + 2, 120)
mwrite("u8", _str_35 + 3, 105)
mwrite("u8", _str_35 + 4, 99)
mwrite("u8", _str_35 + 5, 97)
mwrite("u8", _str_35 + 6, 108)
mwrite("u8", _str_35 + 7, 32)
mwrite("u8", _str_35 + 8, 101)
mwrite("u8", _str_35 + 9, 108)
mwrite("u8", _str_35 + 10, 101)
mwrite("u8", _str_35 + 11, 109)
mwrite("u8", _str_35 + 12, 101)
mwrite("u8", _str_35 + 13, 110)
mwrite("u8", _str_35 + 14, 116)
mwrite("u8", _str_35 + 15, 32)
mwrite("u8", _str_35 + 16, 116)
mwrite("u8", _str_35 + 17, 111)
mwrite("u8", _str_35 + 18, 111)
mwrite("u8", _str_35 + 19, 32)
mwrite("u8", _str_35 + 20, 108)
mwrite("u8", _str_35 + 21, 111)
mwrite("u8", _str_35 + 22, 110)
mwrite("u8", _str_35 + 23, 103)
mwrite("u8", _str_36 + 0, 105)
mwrite("u8", _str_36 + 1, 110)
mwrite("u8", _str_36 + 2, 118)
mwrite("u8", _str_36 + 3, 97)
mwrite("u8", _str_36 + 4, 108)
mwrite("u8", _str_36 + 5, 105)
mwrite("u8", _str_36 + 6, 100)
mwrite("u8", _str_36 + 7, 32)
mwrite("u8", _str_36 + 8, 108)
mwrite("u8", _str_36 + 9, 111)
mwrite("u8", _str_36 + 10, 110)
mwrite("u8", _str_36 + 11, 103)
mwrite("u8", _str_36 + 12, 32)
mwrite("u8", _str_36 + 13, 115)
mwrite("u8", _str_36 + 14, 116)
mwrite("u8", _str_36 + 15, 114)
mwrite("u8", _str_36 + 16, 105)
mwrite("u8", _str_36 + 17, 110)
mwrite("u8", _str_36 + 18, 103)
mwrite("u8", _str_36 + 19, 32)
mwrite("u8", _str_36 + 20, 100)
mwrite("u8", _str_36 + 21, 101)
mwrite("u8", _str_36 + 22, 108)
mwrite("u8", _str_36 + 23, 105)
mwrite("u8", _str_36 + 24, 109)
mwrite("u8", _str_36 + 25, 105)
mwrite("u8", _str_36 + 26, 116)
mwrite("u8", _str_36 + 27, 101)
mwrite("u8", _str_36 + 28, 114)
mwrite("u8", _str_38 + 0, 99)
mwrite("u8", _str_38 + 1, 104)
mwrite("u8", _str_38 + 2, 117)
mwrite("u8", _str_38 + 3, 110)
mwrite("u8", _str_38 + 4, 107)
mwrite("u8", _str_38 + 5, 32)
mwrite("u8", _str_38 + 6, 104)
mwrite("u8", _str_38 + 7, 97)
mwrite("u8", _str_38 + 8, 115)
mwrite("u8", _str_38 + 9, 32)
mwrite("u8", _str_38 + 10, 116)
mwrite("u8", _str_38 + 11, 111)
mwrite("u8", _str_38 + 12, 111)
mwrite("u8", _str_38 + 13, 32)
mwrite("u8", _str_38 + 14, 109)
mwrite("u8", _str_38 + 15, 97)
mwrite("u8", _str_38 + 16, 110)
mwrite("u8", _str_38 + 17, 121)
mwrite("u8", _str_38 + 18, 32)
mwrite("u8", _str_38 + 19, 108)
mwrite("u8", _str_38 + 20, 105)
mwrite("u8", _str_38 + 21, 110)
mwrite("u8", _str_38 + 22, 101)
mwrite("u8", _str_38 + 23, 115)
mwrite("u8", _str_39 + 0, 117)
mwrite("u8", _str_39 + 1, 110)
mwrite("u8", _str_39 + 2, 102)
mwrite("u8", _str_39 + 3, 105)
mwrite("u8", _str_39 + 4, 110)
mwrite("u8", _str_39 + 5, 105)
mwrite("u8", _str_39 + 6, 115)
mwrite("u8", _str_39 + 7, 104)
mwrite("u8", _str_39 + 8, 101)
mwrite("u8", _str_39 + 9, 100)
mwrite("u8", _str_39 + 10, 32)
mwrite("u8", _str_39 + 11, 108)
mwrite("u8", _str_39 + 12, 111)
mwrite("u8", _str_39 + 13, 110)
mwrite("u8", _str_39 + 14, 103)
mwrite("u8", _str_39 + 15, 32)
mwrite("u8", _str_39 + 16, 115)
mwrite("u8", _str_39 + 17, 116)
mwrite("u8", _str_39 + 18, 114)
mwrite("u8", _str_39 + 19, 105)
mwrite("u8", _str_39 + 20, 110)
mwrite("u8", _str_39 + 21, 103)
mwrite("u8", _str_40 + 0, 117)
mwrite("u8", _str_40 + 1, 110)
mwrite("u8", _str_40 + 2, 102)
mwrite("u8", _str_40 + 3, 105)
mwrite("u8", _str_40 + 4, 110)
mwrite("u8", _str_40 + 5, 105)
mwrite("u8", _str_40 + 6, 115)
mwrite("u8", _str_40 + 7, 104)
mwrite("u8", _str_40 + 8, 101)
mwrite("u8", _str_40 + 9, 100)
mwrite("u8", _str_40 + 10, 32)
mwrite("u8", _str_40 + 11, 108)
mwrite("u8", _str_40 + 12, 111)
mwrite("u8", _str_40 + 13, 110)
mwrite("u8", _str_40 + 14, 103)
mwrite("u8", _str_40 + 15, 32)
mwrite("u8", _str_40 + 16, 99)
mwrite("u8", _str_40 + 17, 111)
mwrite("u8", _str_40 + 18, 109)
mwrite("u8", _str_40 + 19, 109)
mwrite("u8", _str_40 + 20, 101)
mwrite("u8", _str_40 + 21, 110)
mwrite("u8", _str_40 + 22, 116)
mwrite("u8", _str_41 + 0, 110)
mwrite("u8", _str_41 + 1, 101)
mwrite("u8", _str_41 + 2, 115)
mwrite("u8", _str_41 + 3, 116)
mwrite("u8", _str_41 + 4, 105)
mwrite("u8", _str_41 + 5, 110)
mwrite("u8", _str_41 + 6, 103)
mwrite("u8", _str_41 + 7, 32)
mwrite("u8", _str_41 + 8, 111)
mwrite("u8", _str_41 + 9, 102)
mwrite("u8", _str_41 + 10, 32)
mwrite("u8", _str_41 + 11, 91)
mwrite("u8", _str_41 + 12, 91)
mwrite("u8", _str_41 + 13, 46)
mwrite("u8", _str_41 + 14, 46)
mwrite("u8", _str_41 + 15, 46)
mwrite("u8", _str_41 + 16, 93)
mwrite("u8", _str_41 + 17, 93)
mwrite("u8", _str_41 + 18, 32)
mwrite("u8", _str_41 + 19, 105)
mwrite("u8", _str_41 + 20, 115)
mwrite("u8", _str_41 + 21, 32)
mwrite("u8", _str_41 + 22, 100)
mwrite("u8", _str_41 + 23, 101)
mwrite("u8", _str_41 + 24, 112)
mwrite("u8", _str_41 + 25, 114)
mwrite("u8", _str_41 + 26, 101)
mwrite("u8", _str_41 + 27, 99)
mwrite("u8", _str_41 + 28, 97)
mwrite("u8", _str_41 + 29, 116)
mwrite("u8", _str_41 + 30, 101)
mwrite("u8", _str_41 + 31, 100)
mwrite("u8", _str_42 + 0, 117)
mwrite("u8", _str_42 + 1, 110)
mwrite("u8", _str_42 + 2, 102)
mwrite("u8", _str_42 + 3, 105)
mwrite("u8", _str_42 + 4, 110)
mwrite("u8", _str_42 + 5, 105)
mwrite("u8", _str_42 + 6, 115)
mwrite("u8", _str_42 + 7, 104)
mwrite("u8", _str_42 + 8, 101)
mwrite("u8", _str_42 + 9, 100)
mwrite("u8", _str_42 + 10, 32)
mwrite("u8", _str_42 + 11, 115)
mwrite("u8", _str_42 + 12, 116)
mwrite("u8", _str_42 + 13, 114)
mwrite("u8", _str_42 + 14, 105)
mwrite("u8", _str_42 + 15, 110)
mwrite("u8", _str_42 + 16, 103)
mwrite("u8", _str_43 + 0, 101)
mwrite("u8", _str_43 + 1, 115)
mwrite("u8", _str_43 + 2, 99)
mwrite("u8", _str_43 + 3, 97)
mwrite("u8", _str_43 + 4, 112)
mwrite("u8", _str_43 + 5, 101)
mwrite("u8", _str_43 + 6, 32)
mwrite("u8", _str_43 + 7, 115)
mwrite("u8", _str_43 + 8, 101)
mwrite("u8", _str_43 + 9, 113)
mwrite("u8", _str_43 + 10, 117)
mwrite("u8", _str_43 + 11, 101)
mwrite("u8", _str_43 + 12, 110)
mwrite("u8", _str_43 + 13, 99)
mwrite("u8", _str_43 + 14, 101)
mwrite("u8", _str_43 + 15, 32)
mwrite("u8", _str_43 + 16, 116)
mwrite("u8", _str_43 + 17, 111)
mwrite("u8", _str_43 + 18, 111)
mwrite("u8", _str_43 + 19, 32)
mwrite("u8", _str_43 + 20, 108)
mwrite("u8", _str_43 + 21, 97)
mwrite("u8", _str_43 + 22, 114)
mwrite("u8", _str_43 + 23, 103)
mwrite("u8", _str_43 + 24, 101)
mwrite("u8", _str_46 + 0, 109)
mwrite("u8", _str_46 + 1, 97)
mwrite("u8", _str_46 + 2, 108)
mwrite("u8", _str_46 + 3, 102)
mwrite("u8", _str_46 + 4, 111)
mwrite("u8", _str_46 + 5, 114)
mwrite("u8", _str_46 + 6, 109)
mwrite("u8", _str_46 + 7, 101)
mwrite("u8", _str_46 + 8, 100)
mwrite("u8", _str_46 + 9, 32)
mwrite("u8", _str_46 + 10, 110)
mwrite("u8", _str_46 + 11, 117)
mwrite("u8", _str_46 + 12, 109)
mwrite("u8", _str_46 + 13, 98)
mwrite("u8", _str_46 + 14, 101)
mwrite("u8", _str_46 + 15, 114)
