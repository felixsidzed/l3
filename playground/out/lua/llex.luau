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
		v1 = (luaX_tokens + bit32.arshift(bit32.lshift(v0lo, 32 - 32), 32 - 32) * 8)
		v2 = mread("ptr", v1)
		v3lo, v3hi = strlen(v2)
		v4 = luaS_newlstr(a0, v2, v3lo, v3hi)
		v5 = (v4 + 9)
		v6 = mread("u8", v5)
		v7 = bit32.bor(v6, 32)
		mwrite("u8", v5, v7)
		v8lo, v8hi = bit32.band(v0lo + 1, 0xFFFFFFFF), bit32.band(v0hi + 0 + (v0lo + 1 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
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
_functab[296] = luaX_init
mwrite("u32", _mfunctab + 1180, 296)

-- ptr (ptr, i32)
function luaX_token2str(a0: ptr, a1: number): ptr
	local v0: boolean, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: number, v6: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13: ptr, v14: ptr, v15: ptr, v16: ptr
	v0 = (bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(257, 32 - 32), 32 - 32))
	if v0 then
		v1 = __ctype_b_loc()
		v2 = mread("ptr", v1)
		v3lo, v3hi = bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a1, 32 - 32), 32 - 32), 31)
		v4 = (v2 + bit32.arshift(bit32.lshift(v3lo, 32 - 32), 32 - 32) * 2)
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
		v13 = (luaX_tokens + bit32.arshift(bit32.lshift(v12lo, 32 - 32), 32 - 32) * 8)
		v14 = (v13 - 2056)
		v15 = mread("ptr", v14)
		v16 = v15
	end
	return v16
end
_functab[297] = luaX_token2str
mwrite("u32", _mfunctab + 1184, 297)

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
			v16 = (bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(257, 32 - 32), 32 - 32))
			if v16 then
				v17 = __ctype_b_loc()
				v18 = mread("ptr", v17)
				v19lo, v19hi = bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(a2, 32 - 32), 32 - 32), 31)
				v20 = (v18 + bit32.arshift(bit32.lshift(v19lo, 32 - 32), 32 - 32) * 2)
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
				v27 = (luaX_tokens + bit32.arshift(bit32.lshift(v26lo, 32 - 32), 32 - 32) * 8)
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
_functab[298] = luaX_lexerror
mwrite("u32", _mfunctab + 1188, 298)

-- void (ptr, ptr)
function luaX_syntaxerror(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: number
	v0 = (a0 + 16)
	v1 = mread("u32", v0)
	luaX_lexerror(a0, a1, v1)
	return
end
_functab[299] = luaX_syntaxerror
mwrite("u32", _mfunctab + 1192, 299)

-- ptr (ptr, ptr, i64)
function luaX_newstring(a0: ptr, a1: ptr, loa2: number, hia2: number): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: boolean, v11: ptr, v12: ptr, v13: ptr, v14lo: number, v14hi: number, v15: ptr, v16lo: number, v16hi: number, v17: boolean
	v0 = (a0 + 56)
	v1 = mread("ptr", v0)
	v2 = luaS_newlstr(v1, a1, a2)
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
_functab[300] = luaX_newstring
mwrite("u32", _mfunctab + 1196, 300)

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
	v18lo, v18hi = bit32.band(v17lo + 4294967295, 0xFFFFFFFF), bit32.band(v17hi + 4294967295 + (v17lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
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
_functab[301] = luaX_setinput
mwrite("u32", _mfunctab + 1200, 301)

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
_functab[302] = luaX_next
mwrite("u32", _mfunctab + 1204, 302)

-- i32 (ptr, ptr)
function llex(a0: ptr, a1: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: number, v9: number, v10: ptr, v11lo: number, v11hi: number, v12lo: number, v12hi: number, v13: boolean, v14: ptr, v15: ptr, v16: ptr, v17: number, v18: number, v19: number, v20: number, v21: boolean, v22: ptr, v23lo: number, v23hi: number, v24lo: number, v24hi: number, v25: boolean, v26: ptr, v27: ptr, v28: ptr, v29: number, v30: number, v31: number, v32: number, v33: boolean, v34: number, v35: number, v36: ptr, v37: ptr, v38: boolean, v39: number, v40: ptr, v41: ptr, v42: number, v43: ptr, v44lo: number, v44hi: number, v45lo: number, v45hi: number, v46: boolean, v47: ptr, v48: ptr, v49: ptr, v50: number, v51: number, v52: number, v53: number, v54: number, v55: boolean, v56: boolean, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: number, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69: ptr, v70: ptr, v71lo: number, v71hi: number, v72lo: number, v72hi: number, v73: boolean, v74: ptr, v75: ptr, v76: ptr, v77: number, v78: number, v79: number, v80: number, v81: boolean, v82: ptr, v83lo: number, v83hi: number, v84lo: number, v84hi: number, v85: boolean, v86: ptr, v87: ptr, v88: ptr, v89: number, v90: number, v91: number, v92: number, v93: ptr, v94lo: number, v94hi: number, v95lo: number, v95hi: number, v96: boolean, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	local __PC = 0
	while true do
		if __PC == 0 then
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
			__PC = 1
		elseif __PC == 1 then
			v8 = mread("u32", a0)
			v9 = v8
			__PC = 2
		elseif __PC == 2 then
			if v9 == 10 or v9 == 13 then
				__PC = 126
			elseif v9 == 45 then
				__PC = 109
			elseif v9 == 91 then
				__PC = 97
			elseif v9 == 61 then
				__PC = 100
			elseif v9 == 60 then
				__PC = 89
			elseif v9 == 62 then
				__PC = 81
			elseif v9 == 126 then
				__PC = 73
			elseif v9 == 34 or v9 == 39 then
				__PC = 17
			elseif v9 == 46 then
				__PC = 3
			elseif v9 == 4294967295 then
				__v[954] = 287
				__PC = 150
			else
				__PC = 128
			end
		elseif __PC == 3 then
			save(a0, 46)
			__v[704] = mread("ptr", v7)
			__v[706], __v[707] = mread("u32", __v[704]), mread("u32", (__v[704] + 4))
			__v[708], __v[709] = bit32.band(__v[706] + 4294967295, 0xFFFFFFFF), bit32.band(__v[707] + 4294967295 + (__v[706] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[704], __v[708])
			mwrite("u32", (__v[704] + 4), __v[709])
			__v[710] = (__v[706] == 0 and __v[707] == 0)
			if __v[710] then
				__PC = 5
			else
				__PC = 4
			end
		elseif __PC == 4 then
			__v[712] = (__v[704] + 8)
			__v[714] = mread("ptr", __v[712])
			__v[716] = (__v[714] + 1)
			mwrite("ptr", __v[712], __v[716])
			__v[718] = mread("u8", __v[714])
			__v[720] = __v[718]
			__v[724] = __v[720]
			__PC = 6
		elseif __PC == 5 then
			__v[722] = luaZ_fill(__v[704])
			__v[724] = __v[722]
			__PC = 6
		elseif __PC == 6 then
			mwrite("u32", a0, __v[724])
			__v[726] = bit32.band(__v[724], 255)
			if __v[726] == 46 or __v[726] == 0 then
				__PC = 7
			else
				__PC = 15
			end
		elseif __PC == 7 then
			save(a0, __v[724])
			__v[728] = mread("ptr", v7)
			__v[730], __v[731] = mread("u32", __v[728]), mread("u32", (__v[728] + 4))
			__v[732], __v[733] = bit32.band(__v[730] + 4294967295, 0xFFFFFFFF), bit32.band(__v[731] + 4294967295 + (__v[730] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[728], __v[732])
			mwrite("u32", (__v[728] + 4), __v[733])
			__v[734] = (__v[730] == 0 and __v[731] == 0)
			if __v[734] then
				__PC = 9
			else
				__PC = 8
			end
		elseif __PC == 8 then
			__v[736] = (__v[728] + 8)
			__v[738] = mread("ptr", __v[736])
			__v[740] = (__v[738] + 1)
			mwrite("ptr", __v[736], __v[740])
			__v[742] = mread("u8", __v[738])
			__v[744] = __v[742]
			__v[748] = __v[744]
			__PC = 10
		elseif __PC == 9 then
			__v[746] = luaZ_fill(__v[728])
			__v[748] = __v[746]
			__PC = 10
		elseif __PC == 10 then
			mwrite("u32", a0, __v[748])
			__v[750] = bit32.band(__v[748], 255)
			if __v[750] == 46 or __v[750] == 0 then
				__PC = 11
			else
				__v[954] = 278
				__PC = 150
			end
		elseif __PC == 11 then
			save(a0, __v[748])
			__v[752] = mread("ptr", v7)
			__v[754], __v[755] = mread("u32", __v[752]), mread("u32", (__v[752] + 4))
			__v[756], __v[757] = bit32.band(__v[754] + 4294967295, 0xFFFFFFFF), bit32.band(__v[755] + 4294967295 + (__v[754] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[752], __v[756])
			mwrite("u32", (__v[752] + 4), __v[757])
			__v[758] = (__v[754] == 0 and __v[755] == 0)
			if __v[758] then
				__PC = 13
			else
				__PC = 12
			end
		elseif __PC == 12 then
			__v[760] = (__v[752] + 8)
			__v[762] = mread("ptr", __v[760])
			__v[764] = (__v[762] + 1)
			mwrite("ptr", __v[760], __v[764])
			__v[766] = mread("u8", __v[762])
			__v[768] = __v[766]
			__v[772] = __v[768]
			__PC = 14
		elseif __PC == 13 then
			__v[770] = luaZ_fill(__v[752])
			__v[772] = __v[770]
			__PC = 14
		elseif __PC == 14 then
			mwrite("u32", a0, __v[772])
			__v[954] = 279
			__PC = 150
		elseif __PC == 15 then
			__v[774] = __ctype_b_loc()
			__v[776] = mread("ptr", __v[774])
			__v[778], __v[779] = bit32.arshift(bit32.lshift(__v[724], 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(__v[724], 32 - 32), 32 - 32), 31)
			__v[780] = (__v[776] + bit32.arshift(bit32.lshift(__v[778], 32 - 32), 32 - 32) * 2)
			__v[782] = mread("u16", __v[780])
			__v[784] = bit32.band(__v[782], 2048)
			__v[786] = (__v[784] == 0)
			if __v[786] then
				__v[954] = 46
				__PC = 150
			else
				__PC = 16
			end
		elseif __PC == 16 then
			read_numeral(a0, a1)
			__v[954] = 284
			__PC = 150
		elseif __PC == 17 then
			save(a0, v9)
			__v[324] = mread("ptr", v7)
			__v[326], __v[327] = mread("u32", __v[324]), mread("u32", (__v[324] + 4))
			__v[328], __v[329] = bit32.band(__v[326] + 4294967295, 0xFFFFFFFF), bit32.band(__v[327] + 4294967295 + (__v[326] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[324], __v[328])
			mwrite("u32", (__v[324] + 4), __v[329])
			__v[330] = (__v[326] == 0 and __v[327] == 0)
			if __v[330] then
				__PC = 19
			else
				__PC = 18
			end
		elseif __PC == 18 then
			__v[332] = (__v[324] + 8)
			__v[334] = mread("ptr", __v[332])
			__v[336] = (__v[334] + 1)
			mwrite("ptr", __v[332], __v[336])
			__v[338] = mread("u8", __v[334])
			__v[340] = __v[338]
			__v[344] = __v[340]
			__PC = 20
		elseif __PC == 19 then
			__v[342] = luaZ_fill(__v[324])
			__v[344] = __v[342]
			__PC = 20
		elseif __PC == 20 then
			mwrite("u32", a0, __v[344])
			__v[346] = (__v[344] == v9)
			if __v[346] then
				__PC = 66
			else
				__PC = 21
			end
		elseif __PC == 21 then
			__v[348] = (a0 + 80)
			__v[350] = (a0 + 56)
			__v[352] = (a0 + 4)
			__v[356] = __v[344]
			__PC = 22
		elseif __PC == 22 then
			if __v[356] == 4294967295 then
				__PC = 59
			elseif __v[356] == 10 or __v[356] == 13 then
				__PC = 58
			elseif __v[356] == 92 then
				__PC = 23
			else
				__PC = 61
			end
		elseif __PC == 23 then
			__v[394] = mread("ptr", v7)
			__v[396], __v[397] = mread("u32", __v[394]), mread("u32", (__v[394] + 4))
			__v[398], __v[399] = bit32.band(__v[396] + 4294967295, 0xFFFFFFFF), bit32.band(__v[397] + 4294967295 + (__v[396] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[394], __v[398])
			mwrite("u32", (__v[394] + 4), __v[399])
			__v[400] = (__v[396] == 0 and __v[397] == 0)
			if __v[400] then
				__PC = 25
			else
				__PC = 24
			end
		elseif __PC == 24 then
			__v[402] = (__v[394] + 8)
			__v[404] = mread("ptr", __v[402])
			__v[406] = (__v[404] + 1)
			mwrite("ptr", __v[402], __v[406])
			__v[408] = mread("u8", __v[404])
			__v[410] = __v[408]
			__v[414] = __v[410]
			__PC = 26
		elseif __PC == 25 then
			__v[412] = luaZ_fill(__v[394])
			__v[414] = __v[412]
			__PC = 26
		elseif __PC == 26 then
			mwrite("u32", a0, __v[414])
			if __v[414] == 97 then
				__v[584] = 7
				__PC = 34
			elseif __v[414] == 98 then
				__PC = 33
			elseif __v[414] == 102 then
				__PC = 32
			elseif __v[414] == 110 then
				__PC = 31
			elseif __v[414] == 114 then
				__PC = 30
			elseif __v[414] == 116 then
				__PC = 29
			elseif __v[414] == 118 then
				__PC = 28
			elseif __v[414] == 10 or __v[414] == 13 then
				__PC = 27
			elseif __v[414] == 4294967295 then
				__PC = 60
			else
				__PC = 38
			end
		elseif __PC == 27 then
			save(a0, 10)
			inclinenumber(a0)
			__PC = 60
		elseif __PC == 28 then
			__v[584] = 11
			__PC = 34
		elseif __PC == 29 then
			__v[584] = 9
			__PC = 34
		elseif __PC == 30 then
			__v[584] = 13
			__PC = 34
		elseif __PC == 31 then
			__v[584] = 10
			__PC = 34
		elseif __PC == 32 then
			__v[584] = 12
			__PC = 34
		elseif __PC == 33 then
			__v[584] = 8
			__PC = 34
		elseif __PC == 34 then
			save(a0, __v[584])
			__v[586] = mread("ptr", v7)
			__v[588], __v[589] = mread("u32", __v[586]), mread("u32", (__v[586] + 4))
			__v[590], __v[591] = bit32.band(__v[588] + 4294967295, 0xFFFFFFFF), bit32.band(__v[589] + 4294967295 + (__v[588] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[586], __v[590])
			mwrite("u32", (__v[586] + 4), __v[591])
			__v[592] = (__v[588] == 0 and __v[589] == 0)
			if __v[592] then
				__PC = 36
			else
				__PC = 35
			end
		elseif __PC == 35 then
			__v[594] = (__v[586] + 8)
			__v[596] = mread("ptr", __v[594])
			__v[598] = (__v[596] + 1)
			mwrite("ptr", __v[594], __v[598])
			__v[600] = mread("u8", __v[596])
			__v[602] = __v[600]
			__v[606] = __v[602]
			__PC = 37
		elseif __PC == 36 then
			__v[604] = luaZ_fill(__v[586])
			__v[606] = __v[604]
			__PC = 37
		elseif __PC == 37 then
			mwrite("u32", a0, __v[606])
			__PC = 60
		elseif __PC == 38 then
			__v[416] = __ctype_b_loc()
			__v[418] = mread("ptr", __v[416])
			__v[420], __v[421] = bit32.arshift(bit32.lshift(__v[414], 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(__v[414], 32 - 32), 32 - 32), 31)
			__v[422] = (__v[418] + bit32.arshift(bit32.lshift(__v[420], 32 - 32), 32 - 32) * 2)
			__v[424] = mread("u16", __v[422])
			__v[426] = bit32.band(__v[424], 2048)
			__v[428] = (__v[426] == 0)
			if __v[428] then
				__PC = 54
			else
				__PC = 39
			end
		elseif __PC == 39 then
			__v[430] = bit32.band((__v[414] + 4294967248), 4294967295)
			__v[432] = mread("ptr", v7)
			__v[434], __v[435] = mread("u32", __v[432]), mread("u32", (__v[432] + 4))
			__v[436], __v[437] = bit32.band(__v[434] + 4294967295, 0xFFFFFFFF), bit32.band(__v[435] + 4294967295 + (__v[434] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[432], __v[436])
			mwrite("u32", (__v[432] + 4), __v[437])
			__v[438] = (__v[434] == 0 and __v[435] == 0)
			if __v[438] then
				__PC = 41
			else
				__PC = 40
			end
		elseif __PC == 40 then
			__v[462] = (__v[432] + 8)
			__v[464] = mread("ptr", __v[462])
			__v[466] = (__v[464] + 1)
			mwrite("ptr", __v[462], __v[466])
			__v[468] = mread("u8", __v[464])
			__v[470] = __v[468]
			__v[476], __v[478] = __v[418], __v[470]
			__PC = 42
		elseif __PC == 41 then
			__v[472] = luaZ_fill(__v[432])
			__v[474] = mread("ptr", __v[416])
			__v[476], __v[478] = __v[474], __v[472]
			__PC = 42
		elseif __PC == 42 then
			mwrite("u32", a0, __v[478])
			__v[480], __v[481] = bit32.arshift(bit32.lshift(__v[478], 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(__v[478], 32 - 32), 32 - 32), 31)
			__v[482] = (__v[476] + bit32.arshift(bit32.lshift(__v[480], 32 - 32), 32 - 32) * 2)
			__v[484] = mread("u16", __v[482])
			__v[486] = bit32.band(__v[484], 2048)
			__v[488] = (__v[486] == 0)
			if __v[488] then
				__v[560] = __v[430]
				__PC = 51
			else
				__PC = 43
			end
		elseif __PC == 43 then
			__v[490] = bit32.band((__v[430] * 10), 4294967295)
			__v[492] = bit32.band((__v[490] + 4294967248), 4294967295)
			__v[494] = bit32.band((__v[492] + __v[478]), 4294967295)
			__v[496] = mread("ptr", v7)
			__v[498], __v[499] = mread("u32", __v[496]), mread("u32", (__v[496] + 4))
			__v[500], __v[501] = bit32.band(__v[498] + 4294967295, 0xFFFFFFFF), bit32.band(__v[499] + 4294967295 + (__v[498] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[496], __v[500])
			mwrite("u32", (__v[496] + 4), __v[501])
			__v[502] = (__v[498] == 0 and __v[499] == 0)
			if __v[502] then
				__PC = 45
			else
				__PC = 44
			end
		elseif __PC == 44 then
			__v[504] = (__v[496] + 8)
			__v[506] = mread("ptr", __v[504])
			__v[508] = (__v[506] + 1)
			mwrite("ptr", __v[504], __v[508])
			__v[510] = mread("u8", __v[506])
			__v[512] = __v[510]
			__v[518], __v[520] = __v[476], __v[512]
			__PC = 46
		elseif __PC == 45 then
			__v[514] = luaZ_fill(__v[496])
			__v[516] = mread("ptr", __v[416])
			__v[518], __v[520] = __v[516], __v[514]
			__PC = 46
		elseif __PC == 46 then
			mwrite("u32", a0, __v[520])
			__v[522], __v[523] = bit32.arshift(bit32.lshift(__v[520], 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(__v[520], 32 - 32), 32 - 32), 31)
			__v[524] = (__v[518] + bit32.arshift(bit32.lshift(__v[522], 32 - 32), 32 - 32) * 2)
			__v[526] = mread("u16", __v[524])
			__v[528] = bit32.band(__v[526], 2048)
			__v[530] = (__v[528] == 0)
			if __v[530] then
				__v[560] = __v[494]
				__PC = 51
			else
				__PC = 47
			end
		elseif __PC == 47 then
			__v[532] = bit32.band((__v[494] * 10), 4294967295)
			__v[534] = bit32.band((__v[532] + 4294967248), 4294967295)
			__v[536] = bit32.band((__v[534] + __v[520]), 4294967295)
			__v[538] = mread("ptr", v7)
			__v[540], __v[541] = mread("u32", __v[538]), mread("u32", (__v[538] + 4))
			__v[542], __v[543] = bit32.band(__v[540] + 4294967295, 0xFFFFFFFF), bit32.band(__v[541] + 4294967295 + (__v[540] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[538], __v[542])
			mwrite("u32", (__v[538] + 4), __v[543])
			__v[544] = (__v[540] == 0 and __v[541] == 0)
			if __v[544] then
				__PC = 49
			else
				__PC = 48
			end
		elseif __PC == 48 then
			__v[546] = (__v[538] + 8)
			__v[548] = mread("ptr", __v[546])
			__v[550] = (__v[548] + 1)
			mwrite("ptr", __v[546], __v[550])
			__v[552] = mread("u8", __v[548])
			__v[554] = __v[552]
			__v[558] = __v[554]
			__PC = 50
		elseif __PC == 49 then
			__v[556] = luaZ_fill(__v[538])
			__v[558] = __v[556]
			__PC = 50
		elseif __PC == 50 then
			mwrite("u32", a0, __v[558])
			__v[560] = __v[536]
			__PC = 51
		elseif __PC == 51 then
			__v[562] = (bit32.arshift(bit32.lshift(__v[560], 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(255, 32 - 32), 32 - 32))
			if __v[562] then
				__PC = 52
			else
				__PC = 53
			end
		elseif __PC == 52 then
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
			__PC = 53
		elseif __PC == 53 then
			save(a0, __v[560])
			__PC = 60
		elseif __PC == 54 then
			save(a0, __v[414])
			__v[440] = mread("ptr", v7)
			__v[442], __v[443] = mread("u32", __v[440]), mread("u32", (__v[440] + 4))
			__v[444], __v[445] = bit32.band(__v[442] + 4294967295, 0xFFFFFFFF), bit32.band(__v[443] + 4294967295 + (__v[442] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[440], __v[444])
			mwrite("u32", (__v[440] + 4), __v[445])
			__v[446] = (__v[442] == 0 and __v[443] == 0)
			if __v[446] then
				__PC = 56
			else
				__PC = 55
			end
		elseif __PC == 55 then
			__v[448] = (__v[440] + 8)
			__v[450] = mread("ptr", __v[448])
			__v[452] = (__v[450] + 1)
			mwrite("ptr", __v[448], __v[452])
			__v[454] = mread("u8", __v[450])
			__v[456] = __v[454]
			__v[460] = __v[456]
			__PC = 57
		elseif __PC == 56 then
			__v[458] = luaZ_fill(__v[440])
			__v[460] = __v[458]
			__PC = 57
		elseif __PC == 57 then
			mwrite("u32", a0, __v[460])
			__PC = 60
		elseif __PC == 58 then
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
			__PC = 60
		elseif __PC == 59 then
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
			__PC = 60
		elseif __PC == 60 then
			__v[354] = mread("u32", a0)
			__v[630] = __v[354]
			__PC = 65
		elseif __PC == 61 then
			save(a0, __v[356])
			__v[608] = mread("ptr", v7)
			__v[610], __v[611] = mread("u32", __v[608]), mread("u32", (__v[608] + 4))
			__v[612], __v[613] = bit32.band(__v[610] + 4294967295, 0xFFFFFFFF), bit32.band(__v[611] + 4294967295 + (__v[610] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[608], __v[612])
			mwrite("u32", (__v[608] + 4), __v[613])
			__v[614] = (__v[610] == 0 and __v[611] == 0)
			if __v[614] then
				__PC = 63
			else
				__PC = 62
			end
		elseif __PC == 62 then
			__v[616] = (__v[608] + 8)
			__v[618] = mread("ptr", __v[616])
			__v[620] = (__v[618] + 1)
			mwrite("ptr", __v[616], __v[620])
			__v[622] = mread("u8", __v[618])
			__v[624] = __v[622]
			__v[628] = __v[624]
			__PC = 64
		elseif __PC == 63 then
			__v[626] = luaZ_fill(__v[608])
			__v[628] = __v[626]
			__PC = 64
		elseif __PC == 64 then
			mwrite("u32", a0, __v[628])
			__v[630] = __v[628]
			__PC = 65
		elseif __PC == 65 then
			__v[632] = (__v[630] == v9)
			if __v[632] then
				__PC = 66
			else
				__v[356] = __v[630]
				__PC = 22
			end
		elseif __PC == 66 then
			save(a0, v9)
			__v[634] = mread("ptr", v7)
			__v[636], __v[637] = mread("u32", __v[634]), mread("u32", (__v[634] + 4))
			__v[638], __v[639] = bit32.band(__v[636] + 4294967295, 0xFFFFFFFF), bit32.band(__v[637] + 4294967295 + (__v[636] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[634], __v[638])
			mwrite("u32", (__v[634] + 4), __v[639])
			__v[640] = (__v[636] == 0 and __v[637] == 0)
			if __v[640] then
				__PC = 68
			else
				__PC = 67
			end
		elseif __PC == 67 then
			__v[642] = (__v[634] + 8)
			__v[644] = mread("ptr", __v[642])
			__v[646] = (__v[644] + 1)
			mwrite("ptr", __v[642], __v[646])
			__v[648] = mread("u8", __v[644])
			__v[650] = __v[648]
			__v[654] = __v[650]
			__PC = 69
		elseif __PC == 68 then
			__v[652] = luaZ_fill(__v[634])
			__v[654] = __v[652]
			__PC = 69
		elseif __PC == 69 then
			mwrite("u32", a0, __v[654])
			__v[656] = mread("ptr", v4)
			__v[658] = mread("ptr", __v[656])
			__v[660] = (__v[658] + 1)
			__v[662] = (__v[656] + 8)
			__v[664], __v[665] = mread("u32", __v[662]), mread("u32", (__v[662] + 4))
			__v[666], __v[667] = bit32.band(__v[664] + 4294967294, 0xFFFFFFFF), bit32.band(__v[665] + 4294967295 + (__v[664] + 4294967294 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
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
				__PC = 70
			else
				__PC = 72
			end
		elseif __PC == 70 then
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
				__PC = 72
			else
				__PC = 71
			end
		elseif __PC == 71 then
			luaC_step(__v[670])
			__PC = 72
		elseif __PC == 72 then
			mwrite("ptr", a1, __v[672])
			__v[954] = 286
			__PC = 150
		elseif __PC == 73 then
			__v[278] = mread("ptr", v7)
			__v[280], __v[281] = mread("u32", __v[278]), mread("u32", (__v[278] + 4))
			__v[282], __v[283] = bit32.band(__v[280] + 4294967295, 0xFFFFFFFF), bit32.band(__v[281] + 4294967295 + (__v[280] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[278], __v[282])
			mwrite("u32", (__v[278] + 4), __v[283])
			__v[284] = (__v[280] == 0 and __v[281] == 0)
			if __v[284] then
				__PC = 75
			else
				__PC = 74
			end
		elseif __PC == 74 then
			__v[286] = (__v[278] + 8)
			__v[288] = mread("ptr", __v[286])
			__v[290] = (__v[288] + 1)
			mwrite("ptr", __v[286], __v[290])
			__v[292] = mread("u8", __v[288])
			__v[294] = __v[292]
			__v[298] = __v[294]
			__PC = 76
		elseif __PC == 75 then
			__v[296] = luaZ_fill(__v[278])
			__v[298] = __v[296]
			__PC = 76
		elseif __PC == 76 then
			mwrite("u32", a0, __v[298])
			__v[300] = (__v[298] == 61)
			if __v[300] then
				__PC = 77
			else
				__v[954] = 126
				__PC = 150
			end
		elseif __PC == 77 then
			__v[302] = mread("ptr", v7)
			__v[304], __v[305] = mread("u32", __v[302]), mread("u32", (__v[302] + 4))
			__v[306], __v[307] = bit32.band(__v[304] + 4294967295, 0xFFFFFFFF), bit32.band(__v[305] + 4294967295 + (__v[304] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[302], __v[306])
			mwrite("u32", (__v[302] + 4), __v[307])
			__v[308] = (__v[304] == 0 and __v[305] == 0)
			if __v[308] then
				__PC = 79
			else
				__PC = 78
			end
		elseif __PC == 78 then
			__v[310] = (__v[302] + 8)
			__v[312] = mread("ptr", __v[310])
			__v[314] = (__v[312] + 1)
			mwrite("ptr", __v[310], __v[314])
			__v[316] = mread("u8", __v[312])
			__v[318] = __v[316]
			__v[322] = __v[318]
			__PC = 80
		elseif __PC == 79 then
			__v[320] = luaZ_fill(__v[302])
			__v[322] = __v[320]
			__PC = 80
		elseif __PC == 80 then
			mwrite("u32", a0, __v[322])
			__v[954] = 283
			__PC = 150
		elseif __PC == 81 then
			__v[232] = mread("ptr", v7)
			__v[234], __v[235] = mread("u32", __v[232]), mread("u32", (__v[232] + 4))
			__v[236], __v[237] = bit32.band(__v[234] + 4294967295, 0xFFFFFFFF), bit32.band(__v[235] + 4294967295 + (__v[234] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[232], __v[236])
			mwrite("u32", (__v[232] + 4), __v[237])
			__v[238] = (__v[234] == 0 and __v[235] == 0)
			if __v[238] then
				__PC = 83
			else
				__PC = 82
			end
		elseif __PC == 82 then
			__v[240] = (__v[232] + 8)
			__v[242] = mread("ptr", __v[240])
			__v[244] = (__v[242] + 1)
			mwrite("ptr", __v[240], __v[244])
			__v[246] = mread("u8", __v[242])
			__v[248] = __v[246]
			__v[252] = __v[248]
			__PC = 84
		elseif __PC == 83 then
			__v[250] = luaZ_fill(__v[232])
			__v[252] = __v[250]
			__PC = 84
		elseif __PC == 84 then
			mwrite("u32", a0, __v[252])
			__v[254] = (__v[252] == 61)
			if __v[254] then
				__PC = 85
			else
				__v[954] = 62
				__PC = 150
			end
		elseif __PC == 85 then
			__v[256] = mread("ptr", v7)
			__v[258], __v[259] = mread("u32", __v[256]), mread("u32", (__v[256] + 4))
			__v[260], __v[261] = bit32.band(__v[258] + 4294967295, 0xFFFFFFFF), bit32.band(__v[259] + 4294967295 + (__v[258] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[256], __v[260])
			mwrite("u32", (__v[256] + 4), __v[261])
			__v[262] = (__v[258] == 0 and __v[259] == 0)
			if __v[262] then
				__PC = 87
			else
				__PC = 86
			end
		elseif __PC == 86 then
			__v[264] = (__v[256] + 8)
			__v[266] = mread("ptr", __v[264])
			__v[268] = (__v[266] + 1)
			mwrite("ptr", __v[264], __v[268])
			__v[270] = mread("u8", __v[266])
			__v[272] = __v[270]
			__v[276] = __v[272]
			__PC = 88
		elseif __PC == 87 then
			__v[274] = luaZ_fill(__v[256])
			__v[276] = __v[274]
			__PC = 88
		elseif __PC == 88 then
			mwrite("u32", a0, __v[276])
			__v[954] = 281
			__PC = 150
		elseif __PC == 89 then
			v93 = mread("ptr", v7)
			v94lo, v94hi = mread("u32", v93), mread("u32", (v93 + 4))
			v95lo, v95hi = bit32.band(v94lo + 4294967295, 0xFFFFFFFF), bit32.band(v94hi + 4294967295 + (v94lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v93, v95lo)
			mwrite("u32", (v93 + 4), v95hi)
			v96 = (v94lo == 0 and v94hi == 0)
			if v96 then
				__PC = 91
			else
				__PC = 90
			end
		elseif __PC == 90 then
			v97 = (v93 + 8)
			v98 = mread("ptr", v97)
			v99 = (v98 + 1)
			mwrite("ptr", v97, v99)
			__v[200] = mread("u8", v98)
			__v[202] = __v[200]
			__v[206] = __v[202]
			__PC = 92
		elseif __PC == 91 then
			__v[204] = luaZ_fill(v93)
			__v[206] = __v[204]
			__PC = 92
		elseif __PC == 92 then
			mwrite("u32", a0, __v[206])
			__v[208] = (__v[206] == 61)
			if __v[208] then
				__PC = 93
			else
				__v[954] = 60
				__PC = 150
			end
		elseif __PC == 93 then
			__v[210] = mread("ptr", v7)
			__v[212], __v[213] = mread("u32", __v[210]), mread("u32", (__v[210] + 4))
			__v[214], __v[215] = bit32.band(__v[212] + 4294967295, 0xFFFFFFFF), bit32.band(__v[213] + 4294967295 + (__v[212] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[210], __v[214])
			mwrite("u32", (__v[210] + 4), __v[215])
			__v[216] = (__v[212] == 0 and __v[213] == 0)
			if __v[216] then
				__PC = 95
			else
				__PC = 94
			end
		elseif __PC == 94 then
			__v[218] = (__v[210] + 8)
			__v[220] = mread("ptr", __v[218])
			__v[222] = (__v[220] + 1)
			mwrite("ptr", __v[218], __v[222])
			__v[224] = mread("u8", __v[220])
			__v[226] = __v[224]
			__v[230] = __v[226]
			__PC = 96
		elseif __PC == 95 then
			__v[228] = luaZ_fill(__v[210])
			__v[230] = __v[228]
			__PC = 96
		elseif __PC == 96 then
			mwrite("u32", a0, __v[230])
			__v[954] = 282
			__PC = 150
		elseif __PC == 97 then
			v54 = skip_sep(a0)
			v55 = (bit32.arshift(bit32.lshift(v54, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294967295, 32 - 32), 32 - 32))
			if v55 then
				__PC = 108
			else
				__PC = 98
			end
		elseif __PC == 98 then
			v56 = (v54 == 4294967295)
			if v56 then
				__v[954] = 91
				__PC = 150
			else
				__PC = 99
			end
		elseif __PC == 99 then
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
			__PC = 100
		elseif __PC == 100 then
			v70 = mread("ptr", v7)
			v71lo, v71hi = mread("u32", v70), mread("u32", (v70 + 4))
			v72lo, v72hi = bit32.band(v71lo + 4294967295, 0xFFFFFFFF), bit32.band(v71hi + 4294967295 + (v71lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v70, v72lo)
			mwrite("u32", (v70 + 4), v72hi)
			v73 = (v71lo == 0 and v71hi == 0)
			if v73 then
				__PC = 102
			else
				__PC = 101
			end
		elseif __PC == 101 then
			v74 = (v70 + 8)
			v75 = mread("ptr", v74)
			v76 = (v75 + 1)
			mwrite("ptr", v74, v76)
			v77 = mread("u8", v75)
			v78 = v77
			v80 = v78
			__PC = 103
		elseif __PC == 102 then
			v79 = luaZ_fill(v70)
			v80 = v79
			__PC = 103
		elseif __PC == 103 then
			mwrite("u32", a0, v80)
			v81 = (v80 == 61)
			if v81 then
				__PC = 104
			else
				__v[954] = 61
				__PC = 150
			end
		elseif __PC == 104 then
			v82 = mread("ptr", v7)
			v83lo, v83hi = mread("u32", v82), mread("u32", (v82 + 4))
			v84lo, v84hi = bit32.band(v83lo + 4294967295, 0xFFFFFFFF), bit32.band(v83hi + 4294967295 + (v83lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v82, v84lo)
			mwrite("u32", (v82 + 4), v84hi)
			v85 = (v83lo == 0 and v83hi == 0)
			if v85 then
				__PC = 106
			else
				__PC = 105
			end
		elseif __PC == 105 then
			v86 = (v82 + 8)
			v87 = mread("ptr", v86)
			v88 = (v87 + 1)
			mwrite("ptr", v86, v88)
			v89 = mread("u8", v87)
			v90 = v89
			v92 = v90
			__PC = 107
		elseif __PC == 106 then
			v91 = luaZ_fill(v82)
			v92 = v91
			__PC = 107
		elseif __PC == 107 then
			mwrite("u32", a0, v92)
			__v[954] = 280
			__PC = 150
		elseif __PC == 108 then
			read_long_string(a0, a1, v54)
			__v[954] = 286
			__PC = 150
		elseif __PC == 109 then
			v10 = mread("ptr", v7)
			v11lo, v11hi = mread("u32", v10), mread("u32", (v10 + 4))
			v12lo, v12hi = bit32.band(v11lo + 4294967295, 0xFFFFFFFF), bit32.band(v11hi + 4294967295 + (v11lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v10, v12lo)
			mwrite("u32", (v10 + 4), v12hi)
			v13 = (v11lo == 0 and v11hi == 0)
			if v13 then
				__PC = 111
			else
				__PC = 110
			end
		elseif __PC == 110 then
			v14 = (v10 + 8)
			v15 = mread("ptr", v14)
			v16 = (v15 + 1)
			mwrite("ptr", v14, v16)
			v17 = mread("u8", v15)
			v18 = v17
			v20 = v18
			__PC = 112
		elseif __PC == 111 then
			v19 = luaZ_fill(v10)
			v20 = v19
			__PC = 112
		elseif __PC == 112 then
			mwrite("u32", a0, v20)
			v21 = (v20 == 45)
			if v21 then
				__PC = 113
			else
				__v[954] = 45
				__PC = 150
			end
		elseif __PC == 113 then
			v22 = mread("ptr", v7)
			v23lo, v23hi = mread("u32", v22), mread("u32", (v22 + 4))
			v24lo, v24hi = bit32.band(v23lo + 4294967295, 0xFFFFFFFF), bit32.band(v23hi + 4294967295 + (v23lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v22, v24lo)
			mwrite("u32", (v22 + 4), v24hi)
			v25 = (v23lo == 0 and v23hi == 0)
			if v25 then
				__PC = 115
			else
				__PC = 114
			end
		elseif __PC == 114 then
			v26 = (v22 + 8)
			v27 = mread("ptr", v26)
			v28 = (v27 + 1)
			mwrite("ptr", v26, v28)
			v29 = mread("u8", v27)
			v30 = v29
			v32 = v30
			__PC = 116
		elseif __PC == 115 then
			v31 = luaZ_fill(v22)
			v32 = v31
			__PC = 116
		elseif __PC == 116 then
			mwrite("u32", a0, v32)
			v33 = (v32 == 91)
			if v33 then
				__PC = 117
			else
				v34 = v32
				__PC = 119
			end
		elseif __PC == 117 then
			v35 = skip_sep(a0)
			v36 = mread("ptr", v4)
			v37 = (v36 + 8)
			mwrite("u32", v37, 0)
			mwrite("u32", (v37 + 4), 0)
			v38 = (bit32.arshift(bit32.lshift(v35, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294967295, 32 - 32), 32 - 32))
			if v38 then
				__PC = 125
			else
				__PC = 118
			end
		elseif __PC == 118 then
			v39 = mread("u32", a0)
			v34 = v39
			__PC = 119
		elseif __PC == 119 then
			v42 = v34
			__PC = 120
		elseif __PC == 120 then
			if v42 == 10 or v42 == 13 or v42 == 4294967295 then
				__PC = 127
			else
				__PC = 121
			end
		elseif __PC == 121 then
			v43 = mread("ptr", v7)
			v44lo, v44hi = mread("u32", v43), mread("u32", (v43 + 4))
			v45lo, v45hi = bit32.band(v44lo + 4294967295, 0xFFFFFFFF), bit32.band(v44hi + 4294967295 + (v44lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v43, v45lo)
			mwrite("u32", (v43 + 4), v45hi)
			v46 = (v44lo == 0 and v44hi == 0)
			if v46 then
				__PC = 123
			else
				__PC = 122
			end
		elseif __PC == 122 then
			v47 = (v43 + 8)
			v48 = mread("ptr", v47)
			v49 = (v48 + 1)
			mwrite("ptr", v47, v49)
			v50 = mread("u8", v48)
			v51 = v50
			v53 = v51
			__PC = 124
		elseif __PC == 123 then
			v52 = luaZ_fill(v43)
			v53 = v52
			__PC = 124
		elseif __PC == 124 then
			mwrite("u32", a0, v53)
			v42 = v53
			__PC = 120
		elseif __PC == 125 then
			read_long_string(a0, 0, v35)
			v40 = mread("ptr", v4)
			v41 = (v40 + 8)
			mwrite("u32", v41, 0)
			mwrite("u32", (v41 + 4), 0)
			__PC = 127
		elseif __PC == 126 then
			inclinenumber(a0)
			__PC = 127
		elseif __PC == 127 then
			__PC = 1
		elseif __PC == 128 then
			__v[788] = __ctype_b_loc()
			__v[790] = mread("ptr", __v[788])
			__v[792], __v[793] = bit32.arshift(bit32.lshift(v9, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v9, 32 - 32), 32 - 32), 31)
			__v[794] = (__v[790] + bit32.arshift(bit32.lshift(__v[792], 32 - 32), 32 - 32) * 2)
			__v[796] = mread("u16", __v[794])
			__v[798] = __v[796]
			__v[800] = bit32.band(__v[798], 8192)
			__v[802] = (__v[800] == 0)
			if __v[802] then
				__PC = 133
			else
				__PC = 129
			end
		elseif __PC == 129 then
			__v[804] = mread("ptr", v7)
			__v[806], __v[807] = mread("u32", __v[804]), mread("u32", (__v[804] + 4))
			__v[808], __v[809] = bit32.band(__v[806] + 4294967295, 0xFFFFFFFF), bit32.band(__v[807] + 4294967295 + (__v[806] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[804], __v[808])
			mwrite("u32", (__v[804] + 4), __v[809])
			__v[810] = (__v[806] == 0 and __v[807] == 0)
			if __v[810] then
				__PC = 131
			else
				__PC = 130
			end
		elseif __PC == 130 then
			__v[812] = (__v[804] + 8)
			__v[814] = mread("ptr", __v[812])
			__v[816] = (__v[814] + 1)
			mwrite("ptr", __v[812], __v[816])
			__v[818] = mread("u8", __v[814])
			__v[820] = __v[818]
			__v[824] = __v[820]
			__PC = 132
		elseif __PC == 131 then
			__v[822] = luaZ_fill(__v[804])
			__v[824] = __v[822]
			__PC = 132
		elseif __PC == 132 then
			mwrite("u32", a0, __v[824])
			v9 = __v[824]
			__PC = 2
		elseif __PC == 133 then
			__v[826] = bit32.band(__v[798], 2048)
			__v[828] = (__v[826] == 0)
			if __v[828] then
				__PC = 135
			else
				__PC = 134
			end
		elseif __PC == 134 then
			read_numeral(a0, a1)
			__v[954] = 284
			__PC = 150
		elseif __PC == 135 then
			__v[830] = bit32.band(__v[798], 1024)
			__v[832] = (__v[830] ~= 0)
			__v[834] = (v9 == 95)
			__v[836] = (__v[834] or __v[832])
			if __v[836] then
				__v[838] = v9
				__PC = 140
			else
				__PC = 136
			end
		elseif __PC == 136 then
			__v[932] = mread("ptr", v7)
			__v[934], __v[935] = mread("u32", __v[932]), mread("u32", (__v[932] + 4))
			__v[936], __v[937] = bit32.band(__v[934] + 4294967295, 0xFFFFFFFF), bit32.band(__v[935] + 4294967295 + (__v[934] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[932], __v[936])
			mwrite("u32", (__v[932] + 4), __v[937])
			__v[938] = (__v[934] == 0 and __v[935] == 0)
			if __v[938] then
				__PC = 138
			else
				__PC = 137
			end
		elseif __PC == 137 then
			__v[940] = (__v[932] + 8)
			__v[942] = mread("ptr", __v[940])
			__v[944] = (__v[942] + 1)
			mwrite("ptr", __v[940], __v[944])
			__v[946] = mread("u8", __v[942])
			__v[948] = __v[946]
			__v[952] = __v[948]
			__PC = 139
		elseif __PC == 138 then
			__v[950] = luaZ_fill(__v[932])
			__v[952] = __v[950]
			__PC = 139
		elseif __PC == 139 then
			mwrite("u32", a0, __v[952])
			__v[954] = v9
			__PC = 150
		elseif __PC == 140 then
			save(a0, __v[838])
			__v[840] = mread("ptr", v7)
			__v[842], __v[843] = mread("u32", __v[840]), mread("u32", (__v[840] + 4))
			__v[844], __v[845] = bit32.band(__v[842] + 4294967295, 0xFFFFFFFF), bit32.band(__v[843] + 4294967295 + (__v[842] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", __v[840], __v[844])
			mwrite("u32", (__v[840] + 4), __v[845])
			__v[846] = (__v[842] == 0 and __v[843] == 0)
			if __v[846] then
				__PC = 142
			else
				__PC = 141
			end
		elseif __PC == 141 then
			__v[848] = (__v[840] + 8)
			__v[850] = mread("ptr", __v[848])
			__v[852] = (__v[850] + 1)
			mwrite("ptr", __v[848], __v[852])
			__v[854] = mread("u8", __v[850])
			__v[856] = __v[854]
			__v[860] = __v[856]
			__PC = 143
		elseif __PC == 142 then
			__v[858] = luaZ_fill(__v[840])
			__v[860] = __v[858]
			__PC = 143
		elseif __PC == 143 then
			mwrite("u32", a0, __v[860])
			__v[862] = mread("ptr", __v[788])
			__v[864], __v[865] = bit32.arshift(bit32.lshift(__v[860], 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(__v[860], 32 - 32), 32 - 32), 31)
			__v[866] = (__v[862] + bit32.arshift(bit32.lshift(__v[864], 32 - 32), 32 - 32) * 2)
			__v[868] = mread("u16", __v[866])
			__v[870] = bit32.band(__v[868], 8)
			__v[872] = (__v[870] ~= 0)
			__v[874] = (__v[860] == 95)
			__v[876] = (__v[874] or __v[872])
			if __v[876] then
				__v[838] = __v[860]
				__PC = 140
			else
				__PC = 144
			end
		elseif __PC == 144 then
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
				__PC = 145
			else
				__PC = 147
			end
		elseif __PC == 145 then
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
				__PC = 147
			else
				__PC = 146
			end
		elseif __PC == 146 then
			luaC_step(__v[888])
			__PC = 147
		elseif __PC == 147 then
			__v[922] = (__v[890] + 10)
			__v[924] = mread("u8", __v[922])
			__v[926] = (__v[924] == 0)
			if __v[926] then
				__PC = 149
			else
				__PC = 148
			end
		elseif __PC == 148 then
			__v[928] = __v[924]
			__v[930] = bit32.bor(__v[928], 256)
			__v[954] = __v[930]
			__PC = 150
		elseif __PC == 149 then
			mwrite("ptr", a1, __v[890])
			__v[954] = 285
			__PC = 150
		elseif __PC == 150 then
			return __v[954]
		end
	end
end
_functab[303] = llex
mwrite("u32", _mfunctab + 1208, 303)

-- void (ptr)
function luaX_lookahead(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: number
	v0 = (a0 + 32)
	v1 = (a0 + 40)
	v2 = llex(a0, v1)
	mwrite("u32", v0, v2)
	return
end
_functab[304] = luaX_lookahead
mwrite("u32", _mfunctab + 1212, 304)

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
	v5lo, v5hi = bit32.band(v4lo + 1, 0xFFFFFFFF), bit32.band(v4hi + 0 + (v4lo + 1 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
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
		v31lo, v31hi = bit32.band(v30lo + 1, 0xFFFFFFFF), bit32.band(v30hi + 0 + (v30lo + 1 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
		v32lo, v32hi, v33lo, v33hi, v34 = v31lo, v31hi, v30lo, v30hi, v29
	else
		v9 = mread("ptr", v2)
		v32lo, v32hi, v33lo, v33hi, v34 = v5lo, v5hi, v4lo, v4hi, v9
	end
	v35 = bit32.band(a1, 255)
	mwrite("u32", v3, v32lo)
	mwrite("u32", (v3 + 4), v32hi)
	v36 = (v34 + bit32.arshift(bit32.lshift(v33lo, 32 - 32), 32 - 32))
	mwrite("u8", v36, v35)
	return
end
_functab[305] = save
mwrite("u32", _mfunctab + 1216, 305)

-- void (ptr)
function inclinenumber(a0: ptr): unknown
	local v0: number, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4lo: number, v4hi: number, v5: boolean, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: number, v11: number, v12: number, v13: boolean, v14: ptr, v15lo: number, v15hi: number, v16lo: number, v16hi: number, v17: boolean, v18: ptr, v19: ptr, v20: ptr, v21: number, v22: number, v23: number, v24: number, v25: ptr, v26: number, v27: number, v28: boolean, v29: ptr, v30: number
	v0 = mread("u32", a0)
	v1 = (a0 + 64)
	v2 = mread("ptr", v1)
	v3lo, v3hi = mread("u32", v2), mread("u32", (v2 + 4))
	v4lo, v4hi = bit32.band(v3lo + 4294967295, 0xFFFFFFFF), bit32.band(v3hi + 4294967295 + (v3lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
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
			v16lo, v16hi = bit32.band(v15lo + 4294967295, 0xFFFFFFFF), bit32.band(v15hi + 4294967295 + (v15lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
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
	v28 = (bit32.arshift(bit32.lshift(v26, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(2147483643, 32 - 32), 32 - 32))
	if v28 then
		v29 = (a0 + 16)
		v30 = mread("u32", v29)
		luaX_lexerror(a0, _str_38, v30)
	end
	return
end
_functab[306] = inclinenumber
mwrite("u32", _mfunctab + 1220, 306)

-- i32 (ptr)
function skip_sep(a0: ptr): number
	local v0: number, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4lo: number, v4hi: number, v5: boolean, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: number, v11: number, v12: number, v13: boolean, v14: number, v15: ptr, v16lo: number, v16hi: number, v17lo: number, v17hi: number, v18: boolean, v19: ptr, v20: ptr, v21: ptr, v22: number, v23: number, v24: number, v25: number, v26: number, v27: boolean, v28: number, v29: number, v30: boolean, v31: number, v32: number
	v0 = mread("u32", a0)
	save(a0, v0)
	v1 = (a0 + 64)
	v2 = mread("ptr", v1)
	v3lo, v3hi = mread("u32", v2), mread("u32", (v2 + 4))
	v4lo, v4hi = bit32.band(v3lo + 4294967295, 0xFFFFFFFF), bit32.band(v3hi + 4294967295 + (v3lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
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
			v17lo, v17hi = bit32.band(v16lo + 4294967295, 0xFFFFFFFF), bit32.band(v16hi + 4294967295 + (v16lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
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
_functab[307] = skip_sep
mwrite("u32", _mfunctab + 1224, 307)

-- void (ptr, ptr, i32)
function read_long_string(a0: ptr, a1: ptr, a2: number): unknown
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4lo: number, v4hi: number, v5lo: number, v5hi: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: number, v11: number, v12: number, v13: number, v14: boolean, v15: ptr, v16: boolean, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: number, v22: ptr, v23: ptr, v24: ptr, v25: number, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: number, v31: boolean, v32: number, v33: ptr, v34lo: number, v34hi: number, v35lo: number, v35hi: number, v36: boolean, v37: ptr, v38: ptr, v39: ptr, v40: number, v41: number, v42: number, v43: number, v44: number, v45: boolean, v46: number, v47: ptr, v48lo: number, v48hi: number, v49lo: number, v49hi: number, v50: boolean, v51: ptr, v52: ptr, v53: ptr, v54: number, v55: number, v56: number, v57: number, v58: ptr, v59: ptr, v60: ptr, v61lo: number, v61hi: number, v62lo: number, v62hi: number, v63: boolean, v64: ptr, v65: ptr, v66: ptr, v67: number, v68: number, v69: number, v70: number, v71: ptr, v72lo: number, v72hi: number, v73lo: number, v73hi: number, v74: boolean, v75: ptr, v76: ptr, v77: ptr, v78: number, v79: number, v80: number, v81: number, v82: ptr, v83: ptr, v84: number, v85lo: number, v85hi: number, v86: ptr, v87: ptr, v88lo: number, v88hi: number, v89: number, v90lo: number, v90hi: number, v91lo: number, v91hi: number, v92: ptr, v93: ptr, v94: ptr, v95: ptr, v96: ptr, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	local __PC = 0
	while true do
		if __PC == 0 then
			_msp += (-_msp) % 16
			v0 = _msp
			_msp += 80
			v1 = mread("u32", a0)
			save(a0, v1)
			v2 = (a0 + 64)
			v3 = mread("ptr", v2)
			v4lo, v4hi = mread("u32", v3), mread("u32", (v3 + 4))
			v5lo, v5hi = bit32.band(v4lo + 4294967295, 0xFFFFFFFF), bit32.band(v4hi + 4294967295 + (v4lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v3, v5lo)
			mwrite("u32", (v3 + 4), v5hi)
			v6 = (v4lo == 0 and v4hi == 0)
			if v6 then
				__PC = 2
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v7 = (v3 + 8)
			v8 = mread("ptr", v7)
			v9 = (v8 + 1)
			mwrite("ptr", v7, v9)
			v10 = mread("u8", v8)
			v11 = v10
			v13 = v11
			__PC = 3
		elseif __PC == 2 then
			v12 = luaZ_fill(v3)
			v13 = v12
			__PC = 3
		elseif __PC == 3 then
			mwrite("u32", a0, v13)
			if v13 == 10 or v13 == 13 then
				__PC = 4
			else
				__PC = 5
			end
		elseif __PC == 4 then
			inclinenumber(a0)
			__PC = 5
		elseif __PC == 5 then
			v14 = (a1 == 0)
			v15 = (a0 + 72)
			v16 = (a2 == 0)
			v17 = (if v14 then _str_40 else _str_39)
			v18 = (a0 + 80)
			v19 = (a0 + 56)
			v20 = (a0 + 4)
			__PC = 6
		elseif __PC == 6 then
			v21 = mread("u32", a0)
			if v21 == 4294967295 then
				__PC = 25
			elseif v21 == 91 then
				__PC = 19
			elseif v21 == 93 then
				__PC = 9
			elseif v21 == 10 or v21 == 13 then
				__PC = 7
			else
				__PC = 26
			end
		elseif __PC == 7 then
			save(a0, 10)
			inclinenumber(a0)
			if v14 then
				__PC = 8
			else
				__PC = 35
			end
		elseif __PC == 8 then
			v58 = mread("ptr", v15)
			v59 = (v58 + 8)
			mwrite("u32", v59, 0)
			mwrite("u32", (v59 + 4), 0)
			__PC = 35
		elseif __PC == 9 then
			v44 = skip_sep(a0)
			v45 = (v44 == a2)
			if v45 then
				__PC = 10
			else
				__PC = 35
			end
		elseif __PC == 10 then
			v46 = mread("u32", a0)
			save(a0, v46)
			v47 = mread("ptr", v2)
			v48lo, v48hi = mread("u32", v47), mread("u32", (v47 + 4))
			v49lo, v49hi = bit32.band(v48lo + 4294967295, 0xFFFFFFFF), bit32.band(v48hi + 4294967295 + (v48lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v47, v49lo)
			mwrite("u32", (v47 + 4), v49hi)
			v50 = (v48lo == 0 and v48hi == 0)
			if v50 then
				__PC = 12
			else
				__PC = 11
			end
		elseif __PC == 11 then
			v51 = (v47 + 8)
			v52 = mread("ptr", v51)
			v53 = (v52 + 1)
			mwrite("ptr", v51, v53)
			v54 = mread("u8", v52)
			v55 = v54
			v57 = v55
			__PC = 13
		elseif __PC == 12 then
			v56 = luaZ_fill(v47)
			v57 = v56
			__PC = 13
		elseif __PC == 13 then
			mwrite("u32", a0, v57)
			if v14 then
				__PC = 18
			else
				__PC = 14
			end
		elseif __PC == 14 then
			v82 = mread("ptr", v15)
			v83 = mread("ptr", v82)
			v84 = bit32.band((a2 + 2), 4294967295)
			v85lo, v85hi = v84, 0
			v86 = (v83 + bit32.arshift(bit32.lshift(v85lo, 32 - 32), 32 - 32))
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
				__PC = 15
			else
				__PC = 17
			end
		elseif __PC == 15 then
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
				__PC = 17
			else
				__PC = 16
			end
		elseif __PC == 16 then
			luaC_step(v92)
			__PC = 17
		elseif __PC == 17 then
			mwrite("ptr", a1, v93)
			__PC = 18
		elseif __PC == 18 then
			return
		elseif __PC == 19 then
			v30 = skip_sep(a0)
			v31 = (v30 == a2)
			if v31 then
				__PC = 20
			else
				__PC = 35
			end
		elseif __PC == 20 then
			v32 = mread("u32", a0)
			save(a0, v32)
			v33 = mread("ptr", v2)
			v34lo, v34hi = mread("u32", v33), mread("u32", (v33 + 4))
			v35lo, v35hi = bit32.band(v34lo + 4294967295, 0xFFFFFFFF), bit32.band(v34hi + 4294967295 + (v34lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v33, v35lo)
			mwrite("u32", (v33 + 4), v35hi)
			v36 = (v34lo == 0 and v34hi == 0)
			if v36 then
				__PC = 22
			else
				__PC = 21
			end
		elseif __PC == 21 then
			v37 = (v33 + 8)
			v38 = mread("ptr", v37)
			v39 = (v38 + 1)
			mwrite("ptr", v37, v39)
			v40 = mread("u8", v38)
			v41 = v40
			v43 = v41
			__PC = 23
		elseif __PC == 22 then
			v42 = luaZ_fill(v33)
			v43 = v42
			__PC = 23
		elseif __PC == 23 then
			mwrite("u32", a0, v43)
			if v16 then
				__PC = 24
			else
				__PC = 35
			end
		elseif __PC == 24 then
			luaX_lexerror(a0, _str_41, 91)
			__PC = 35
		elseif __PC == 25 then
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
			__PC = 35
		elseif __PC == 26 then
			if v14 then
				__PC = 31
			else
				__PC = 27
			end
		elseif __PC == 27 then
			save(a0, v21)
			v60 = mread("ptr", v2)
			v61lo, v61hi = mread("u32", v60), mread("u32", (v60 + 4))
			v62lo, v62hi = bit32.band(v61lo + 4294967295, 0xFFFFFFFF), bit32.band(v61hi + 4294967295 + (v61lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v60, v62lo)
			mwrite("u32", (v60 + 4), v62hi)
			v63 = (v61lo == 0 and v61hi == 0)
			if v63 then
				__PC = 29
			else
				__PC = 28
			end
		elseif __PC == 28 then
			v64 = (v60 + 8)
			v65 = mread("ptr", v64)
			v66 = (v65 + 1)
			mwrite("ptr", v64, v66)
			v67 = mread("u8", v65)
			v68 = v67
			v70 = v68
			__PC = 30
		elseif __PC == 29 then
			v69 = luaZ_fill(v60)
			v70 = v69
			__PC = 30
		elseif __PC == 30 then
			mwrite("u32", a0, v70)
			__PC = 35
		elseif __PC == 31 then
			v71 = mread("ptr", v2)
			v72lo, v72hi = mread("u32", v71), mread("u32", (v71 + 4))
			v73lo, v73hi = bit32.band(v72lo + 4294967295, 0xFFFFFFFF), bit32.band(v72hi + 4294967295 + (v72lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v71, v73lo)
			mwrite("u32", (v71 + 4), v73hi)
			v74 = (v72lo == 0 and v72hi == 0)
			if v74 then
				__PC = 33
			else
				__PC = 32
			end
		elseif __PC == 32 then
			v75 = (v71 + 8)
			v76 = mread("ptr", v75)
			v77 = (v76 + 1)
			mwrite("ptr", v75, v77)
			v78 = mread("u8", v76)
			v79 = v78
			v81 = v79
			__PC = 34
		elseif __PC == 33 then
			v80 = luaZ_fill(v71)
			v81 = v80
			__PC = 34
		elseif __PC == 34 then
			mwrite("u32", a0, v81)
			__PC = 35
		elseif __PC == 35 then
			__PC = 6
		end
	end
end
_functab[308] = read_long_string
mwrite("u32", _mfunctab + 1228, 308)

-- void (ptr, ptr)
function read_numeral(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: number, v3: number, v4: ptr, v5lo: number, v5hi: number, v6lo: number, v6hi: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: number, v12: number, v13: number, v14: number, v15: ptr, v16: ptr, v17lo: number, v17hi: number, v18: ptr, v19: number, v20: number, v21: boolean, v22: boolean, v23: boolean, v24: number, v25: ptr, v26lo: number, v26hi: number, v27lo: number, v27hi: number, v28: boolean, v29: ptr, v30: ptr, v31: ptr, v32: number, v33: number, v34: number, v35: number, v36: number, v37lo: number, v37hi: number, v38: boolean, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41: boolean, v42: boolean, v43: ptr, v44lo: number, v44hi: number, v45lo: number, v45hi: number, v46: boolean, v47: ptr, v48: ptr, v49: ptr, v50: number, v51: number, v52: number, v53: number, v54: number, v55: ptr, v56lo: number, v56hi: number, v57: ptr, v58: number, v59: number, v60: boolean, v61: boolean, v62: boolean, v63: number, v64: ptr, v65lo: number, v65hi: number, v66lo: number, v66hi: number, v67: boolean, v68: ptr, v69: ptr, v70: ptr, v71: number, v72: number, v73: number, v74: number, v75: ptr, v76lo: number, v76hi: number, v77: ptr, v78: number, v79: number, v80: boolean, v81: boolean, v82: boolean, v83: ptr, v84: number, v85: ptr, v86: ptr, v87: ptr, v88lo: number, v88hi: number, v89: ptr, v90: boolean, v91: boolean, v92: boolean, v93lo: number, v93hi: number, v94lo: number, v94hi: number, v95lo: number, v95hi: number, v96lo: number, v96hi: number, v97lo: number, v97hi: number, v98: ptr, v99: ptr
	local __v = {}
	local __PC = 0
	while true do
		if __PC == 0 then
			_msp += (-_msp) % 16
			v0 = _msp
			_msp += 80
			v1 = (a0 + 64)
			v2 = mread("u32", a0)
			v3 = v2
			__PC = 1
		elseif __PC == 1 then
			save(a0, v3)
			v4 = mread("ptr", v1)
			v5lo, v5hi = mread("u32", v4), mread("u32", (v4 + 4))
			v6lo, v6hi = bit32.band(v5lo + 4294967295, 0xFFFFFFFF), bit32.band(v5hi + 4294967295 + (v5lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v4, v6lo)
			mwrite("u32", (v4 + 4), v6hi)
			v7 = (v5lo == 0 and v5hi == 0)
			if v7 then
				__PC = 3
			else
				__PC = 2
			end
		elseif __PC == 2 then
			v8 = (v4 + 8)
			v9 = mread("ptr", v8)
			v10 = (v9 + 1)
			mwrite("ptr", v8, v10)
			v11 = mread("u8", v9)
			v12 = v11
			v14 = v12
			__PC = 4
		elseif __PC == 3 then
			v13 = luaZ_fill(v4)
			v14 = v13
			__PC = 4
		elseif __PC == 4 then
			mwrite("u32", a0, v14)
			v15 = __ctype_b_loc()
			v16 = mread("ptr", v15)
			v17lo, v17hi = bit32.arshift(bit32.lshift(v14, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v14, 32 - 32), 32 - 32), 31)
			v18 = (v16 + bit32.arshift(bit32.lshift(v17lo, 32 - 32), 32 - 32) * 2)
			v19 = mread("u16", v18)
			v20 = bit32.band(v19, 2048)
			v21 = (v20 ~= 0)
			v22 = (v14 == 46)
			v23 = (v22 or v21)
			if v23 then
				v3 = v14
				__PC = 1
			else
				__PC = 5
			end
		elseif __PC == 5 then
			v24 = bit32.band(v14, 255)
			if v24 == 69 or v24 == 101 or v24 == 0 then
				__PC = 6
			else
				v54 = v14
				__PC = 14
			end
		elseif __PC == 6 then
			save(a0, v14)
			v25 = mread("ptr", v1)
			v26lo, v26hi = mread("u32", v25), mread("u32", (v25 + 4))
			v27lo, v27hi = bit32.band(v26lo + 4294967295, 0xFFFFFFFF), bit32.band(v26hi + 4294967295 + (v26lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v25, v27lo)
			mwrite("u32", (v25 + 4), v27hi)
			v28 = (v26lo == 0 and v26hi == 0)
			if v28 then
				__PC = 8
			else
				__PC = 7
			end
		elseif __PC == 7 then
			v29 = (v25 + 8)
			v30 = mread("ptr", v29)
			v31 = (v30 + 1)
			mwrite("ptr", v29, v31)
			v32 = mread("u8", v30)
			v33 = v32
			v35 = v33
			__PC = 9
		elseif __PC == 8 then
			v34 = luaZ_fill(v25)
			v35 = v34
			__PC = 9
		elseif __PC == 9 then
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
				__PC = 14
			else
				__PC = 10
			end
		elseif __PC == 10 then
			save(a0, v35)
			v43 = mread("ptr", v1)
			v44lo, v44hi = mread("u32", v43), mread("u32", (v43 + 4))
			v45lo, v45hi = bit32.band(v44lo + 4294967295, 0xFFFFFFFF), bit32.band(v44hi + 4294967295 + (v44lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v43, v45lo)
			mwrite("u32", (v43 + 4), v45hi)
			v46 = (v44lo == 0 and v44hi == 0)
			if v46 then
				__PC = 12
			else
				__PC = 11
			end
		elseif __PC == 11 then
			v47 = (v43 + 8)
			v48 = mread("ptr", v47)
			v49 = (v48 + 1)
			mwrite("ptr", v47, v49)
			v50 = mread("u8", v48)
			v51 = v50
			v53 = v51
			__PC = 13
		elseif __PC == 12 then
			v52 = luaZ_fill(v43)
			v53 = v52
			__PC = 13
		elseif __PC == 13 then
			mwrite("u32", a0, v53)
			v54 = v53
			__PC = 14
		elseif __PC == 14 then
			v55 = mread("ptr", v15)
			v56lo, v56hi = bit32.arshift(bit32.lshift(v54, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v54, 32 - 32), 32 - 32), 31)
			v57 = (v55 + bit32.arshift(bit32.lshift(v56lo, 32 - 32), 32 - 32) * 2)
			v58 = mread("u16", v57)
			v59 = bit32.band(v58, 8)
			v60 = (v59 ~= 0)
			v61 = (v54 == 95)
			v62 = (v61 or v60)
			if v62 then
				v63 = v54
				__PC = 15
			else
				__PC = 19
			end
		elseif __PC == 15 then
			save(a0, v63)
			v64 = mread("ptr", v1)
			v65lo, v65hi = mread("u32", v64), mread("u32", (v64 + 4))
			v66lo, v66hi = bit32.band(v65lo + 4294967295, 0xFFFFFFFF), bit32.band(v65hi + 4294967295 + (v65lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			mwrite("u32", v64, v66lo)
			mwrite("u32", (v64 + 4), v66hi)
			v67 = (v65lo == 0 and v65hi == 0)
			if v67 then
				__PC = 17
			else
				__PC = 16
			end
		elseif __PC == 16 then
			v68 = (v64 + 8)
			v69 = mread("ptr", v68)
			v70 = (v69 + 1)
			mwrite("ptr", v68, v70)
			v71 = mread("u8", v69)
			v72 = v71
			v74 = v72
			__PC = 18
		elseif __PC == 17 then
			v73 = luaZ_fill(v64)
			v74 = v73
			__PC = 18
		elseif __PC == 18 then
			mwrite("u32", a0, v74)
			v75 = mread("ptr", v15)
			v76lo, v76hi = bit32.arshift(bit32.lshift(v74, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v74, 32 - 32), 32 - 32), 31)
			v77 = (v75 + bit32.arshift(bit32.lshift(v76lo, 32 - 32), 32 - 32) * 2)
			v78 = mread("u16", v77)
			v79 = bit32.band(v78, 8)
			v80 = (v79 ~= 0)
			v81 = (v74 == 95)
			v82 = (v81 or v80)
			if v82 then
				v63 = v74
				__PC = 15
			else
				__PC = 19
			end
		elseif __PC == 19 then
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
				__PC = 82
			else
				__PC = 20
			end
		elseif __PC == 20 then
			v91 = (v88hi < 0 or (v88hi == 0 and v88lo < 8))
			if v91 then
				__v[380], __v[381] = v88lo, v88hi
				__PC = 77
			else
				__PC = 21
			end
		elseif __PC == 21 then
			v92 = (v88hi < 0 or (v88hi == 0 and v88lo < 16))
			if v92 then
				__v[308], __v[309] = 0, 0
				__PC = 58
			else
				__PC = 22
			end
		elseif __PC == 22 then
			v93lo, v93hi = bit32.band(v88lo, 8), bit32.band(v88hi, 0)
			v94lo, v94hi = bit32.band(v88lo, 4294967280), bit32.band(v88hi, 4294967295)
			v95lo, v95hi = bit32.band(v88lo, 15), bit32.band(v88hi, 0)
			v96lo, v96hi = 0, 0
			__PC = 23
		elseif __PC == 23 then
			v97lo, v97hi = bit32.band(v88lo - v96lo, 0xFFFFFFFF), bit32.band(v88hi - v96hi - (v88lo < v96lo and 1 or 0), 0xFFFFFFFF)
			v98 = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			v99 = (v98 - 16)
			__v[200] = nil
			--   %127 = shufflevector <16 x i8> %126, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
			--   %128 = icmp eq <16 x i8> %127, splat (i8 46)
			__v[206] = __v[204][0 + 1]
			if __v[206] then
				__PC = 24
			else
				__PC = 25
			end
		elseif __PC == 24 then
			__v[208] = (v98 - 1)
			mwrite("u8", __v[208], v84)
			__PC = 25
		elseif __PC == 25 then
			__v[210] = __v[204][1 + 1]
			if __v[210] then
				__PC = 26
			else
				__PC = 27
			end
		elseif __PC == 26 then
			__v[212] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[214] = (__v[212] - 2)
			mwrite("u8", __v[214], v84)
			__PC = 27
		elseif __PC == 27 then
			__v[216] = __v[204][2 + 1]
			if __v[216] then
				__PC = 28
			else
				__PC = 29
			end
		elseif __PC == 28 then
			__v[218] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[220] = (__v[218] - 3)
			mwrite("u8", __v[220], v84)
			__PC = 29
		elseif __PC == 29 then
			__v[222] = __v[204][3 + 1]
			if __v[222] then
				__PC = 30
			else
				__PC = 31
			end
		elseif __PC == 30 then
			__v[224] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[226] = (__v[224] - 4)
			mwrite("u8", __v[226], v84)
			__PC = 31
		elseif __PC == 31 then
			__v[228] = __v[204][4 + 1]
			if __v[228] then
				__PC = 32
			else
				__PC = 33
			end
		elseif __PC == 32 then
			__v[230] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[232] = (__v[230] - 5)
			mwrite("u8", __v[232], v84)
			__PC = 33
		elseif __PC == 33 then
			__v[234] = __v[204][5 + 1]
			if __v[234] then
				__PC = 34
			else
				__PC = 35
			end
		elseif __PC == 34 then
			__v[236] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[238] = (__v[236] - 6)
			mwrite("u8", __v[238], v84)
			__PC = 35
		elseif __PC == 35 then
			__v[240] = __v[204][6 + 1]
			if __v[240] then
				__PC = 36
			else
				__PC = 37
			end
		elseif __PC == 36 then
			__v[242] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[244] = (__v[242] - 7)
			mwrite("u8", __v[244], v84)
			__PC = 37
		elseif __PC == 37 then
			__v[246] = __v[204][7 + 1]
			if __v[246] then
				__PC = 38
			else
				__PC = 39
			end
		elseif __PC == 38 then
			__v[248] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[250] = (__v[248] - 8)
			mwrite("u8", __v[250], v84)
			__PC = 39
		elseif __PC == 39 then
			__v[252] = __v[204][8 + 1]
			if __v[252] then
				__PC = 40
			else
				__PC = 41
			end
		elseif __PC == 40 then
			__v[254] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[256] = (__v[254] - 9)
			mwrite("u8", __v[256], v84)
			__PC = 41
		elseif __PC == 41 then
			__v[258] = __v[204][9 + 1]
			if __v[258] then
				__PC = 42
			else
				__PC = 43
			end
		elseif __PC == 42 then
			__v[260] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[262] = (__v[260] - 10)
			mwrite("u8", __v[262], v84)
			__PC = 43
		elseif __PC == 43 then
			__v[264] = __v[204][10 + 1]
			if __v[264] then
				__PC = 44
			else
				__PC = 45
			end
		elseif __PC == 44 then
			__v[266] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[268] = (__v[266] - 11)
			mwrite("u8", __v[268], v84)
			__PC = 45
		elseif __PC == 45 then
			__v[270] = __v[204][11 + 1]
			if __v[270] then
				__PC = 46
			else
				__PC = 47
			end
		elseif __PC == 46 then
			__v[272] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[274] = (__v[272] - 12)
			mwrite("u8", __v[274], v84)
			__PC = 47
		elseif __PC == 47 then
			__v[276] = __v[204][12 + 1]
			if __v[276] then
				__PC = 48
			else
				__PC = 49
			end
		elseif __PC == 48 then
			__v[278] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[280] = (__v[278] - 13)
			mwrite("u8", __v[280], v84)
			__PC = 49
		elseif __PC == 49 then
			__v[282] = __v[204][13 + 1]
			if __v[282] then
				__PC = 50
			else
				__PC = 51
			end
		elseif __PC == 50 then
			__v[284] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[286] = (__v[284] - 14)
			mwrite("u8", __v[286], v84)
			__PC = 51
		elseif __PC == 51 then
			__v[288] = __v[204][14 + 1]
			if __v[288] then
				__PC = 52
			else
				__PC = 53
			end
		elseif __PC == 52 then
			__v[290] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[292] = (__v[290] - 15)
			mwrite("u8", __v[292], v84)
			__PC = 53
		elseif __PC == 53 then
			__v[294] = __v[204][15 + 1]
			if __v[294] then
				__PC = 54
			else
				__PC = 55
			end
		elseif __PC == 54 then
			__v[296] = (v89 + bit32.arshift(bit32.lshift(v97lo, 32 - 32), 32 - 32))
			__v[298] = (__v[296] - 16)
			mwrite("u8", __v[298], v84)
			__PC = 55
		elseif __PC == 55 then
			__v[300], __v[301] = bit32.band(v96lo + 16, 0xFFFFFFFF), bit32.band(v96hi + 0 + (v96lo + 16 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[302] = (__v[300] == v94lo and __v[301] == v94hi)
			if __v[302] then
				__PC = 56
			else
				v96lo, v96hi = __v[300], __v[301]
				__PC = 23
			end
		elseif __PC == 56 then
			__v[304] = (v88lo == v94lo and v88hi == v94hi)
			if __v[304] then
				__PC = 81
			else
				__PC = 57
			end
		elseif __PC == 57 then
			__v[306] = (v93lo == 0 and v93hi == 0)
			if __v[306] then
				__v[380], __v[381] = v95lo, v95hi
				__PC = 77
			else
				__v[308], __v[309] = v94lo, v94hi
				__PC = 58
			end
		elseif __PC == 58 then
			__v[310], __v[311] = bit32.band(v88lo, 4294967288), bit32.band(v88hi, 4294967295)
			__v[312], __v[313] = bit32.band(v88lo, 7), bit32.band(v88hi, 0)
			__v[314], __v[315] = __v[308], __v[309]
			__PC = 59
		elseif __PC == 59 then
			__v[316], __v[317] = bit32.band(v88lo - __v[314], 0xFFFFFFFF), bit32.band(v88hi - __v[315] - (v88lo < __v[314] and 1 or 0), 0xFFFFFFFF)
			__v[318] = (v89 + bit32.arshift(bit32.lshift(__v[316], 32 - 32), 32 - 32))
			__v[320] = (__v[318] - 8)
			__v[322] = nil
			--   %224 = shufflevector <8 x i8> %223, <8 x i8> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
			--   %225 = icmp eq <8 x i8> %224, splat (i8 46)
			__v[328] = __v[326][0 + 1]
			if __v[328] then
				__PC = 60
			else
				__PC = 61
			end
		elseif __PC == 60 then
			__v[330] = (__v[318] - 1)
			mwrite("u8", __v[330], v84)
			__PC = 61
		elseif __PC == 61 then
			__v[332] = __v[326][1 + 1]
			if __v[332] then
				__PC = 62
			else
				__PC = 63
			end
		elseif __PC == 62 then
			__v[334] = (v89 + bit32.arshift(bit32.lshift(__v[316], 32 - 32), 32 - 32))
			__v[336] = (__v[334] - 2)
			mwrite("u8", __v[336], v84)
			__PC = 63
		elseif __PC == 63 then
			__v[338] = __v[326][2 + 1]
			if __v[338] then
				__PC = 64
			else
				__PC = 65
			end
		elseif __PC == 64 then
			__v[340] = (v89 + bit32.arshift(bit32.lshift(__v[316], 32 - 32), 32 - 32))
			__v[342] = (__v[340] - 3)
			mwrite("u8", __v[342], v84)
			__PC = 65
		elseif __PC == 65 then
			__v[344] = __v[326][3 + 1]
			if __v[344] then
				__PC = 66
			else
				__PC = 67
			end
		elseif __PC == 66 then
			__v[346] = (v89 + bit32.arshift(bit32.lshift(__v[316], 32 - 32), 32 - 32))
			__v[348] = (__v[346] - 4)
			mwrite("u8", __v[348], v84)
			__PC = 67
		elseif __PC == 67 then
			__v[350] = __v[326][4 + 1]
			if __v[350] then
				__PC = 68
			else
				__PC = 69
			end
		elseif __PC == 68 then
			__v[352] = (v89 + bit32.arshift(bit32.lshift(__v[316], 32 - 32), 32 - 32))
			__v[354] = (__v[352] - 5)
			mwrite("u8", __v[354], v84)
			__PC = 69
		elseif __PC == 69 then
			__v[356] = __v[326][5 + 1]
			if __v[356] then
				__PC = 70
			else
				__PC = 71
			end
		elseif __PC == 70 then
			__v[358] = (v89 + bit32.arshift(bit32.lshift(__v[316], 32 - 32), 32 - 32))
			__v[360] = (__v[358] - 6)
			mwrite("u8", __v[360], v84)
			__PC = 71
		elseif __PC == 71 then
			__v[362] = __v[326][6 + 1]
			if __v[362] then
				__PC = 72
			else
				__PC = 73
			end
		elseif __PC == 72 then
			__v[364] = (v89 + bit32.arshift(bit32.lshift(__v[316], 32 - 32), 32 - 32))
			__v[366] = (__v[364] - 7)
			mwrite("u8", __v[366], v84)
			__PC = 73
		elseif __PC == 73 then
			__v[368] = __v[326][7 + 1]
			if __v[368] then
				__PC = 74
			else
				__PC = 75
			end
		elseif __PC == 74 then
			__v[370] = (v89 + bit32.arshift(bit32.lshift(__v[316], 32 - 32), 32 - 32))
			__v[372] = (__v[370] - 8)
			mwrite("u8", __v[372], v84)
			__PC = 75
		elseif __PC == 75 then
			__v[374], __v[375] = bit32.band(__v[314] + 8, 0xFFFFFFFF), bit32.band(__v[315] + 0 + (__v[314] + 8 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[376] = (__v[374] == __v[310] and __v[375] == __v[311])
			if __v[376] then
				__PC = 76
			else
				__v[314], __v[315] = __v[374], __v[375]
				__PC = 59
			end
		elseif __PC == 76 then
			__v[378] = (v88lo == __v[310] and v88hi == __v[311])
			if __v[378] then
				__PC = 81
			else
				__v[380], __v[381] = __v[312], __v[313]
				__PC = 77
			end
		elseif __PC == 77 then
			__v[382], __v[383] = __v[380], __v[381]
			__PC = 78
		elseif __PC == 78 then
			__v[384], __v[385] = bit32.band(__v[382] + 4294967295, 0xFFFFFFFF), bit32.band(__v[383] + 4294967295 + (__v[382] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[386] = (v89 + bit32.arshift(bit32.lshift(__v[384], 32 - 32), 32 - 32))
			__v[388] = mread("u8", __v[386])
			__v[390] = (__v[388] == 46)
			if __v[390] then
				__PC = 79
			else
				__PC = 80
			end
		elseif __PC == 79 then
			mwrite("u8", __v[386], v84)
			__PC = 80
		elseif __PC == 80 then
			__v[392] = (__v[384] == 0 and __v[385] == 0)
			if __v[392] then
				__PC = 81
			else
				__v[382], __v[383] = __v[384], __v[385]
				__PC = 78
			end
		elseif __PC == 81 then
			__v[394] = mread("ptr", v85)
			__v[396] = mread("ptr", __v[394])
			__v[398] = __v[396]
			__PC = 82
		elseif __PC == 82 then
			__v[400] = luaO_str2d(__v[398], a1)
			__v[402] = (__v[400] == 0)
			if __v[402] then
				__PC = 83
			else
				__PC = 212
			end
		elseif __PC == 83 then
			__v[404] = localeconv()
			__v[406] = mread("u8", v83)
			__v[408] = (__v[404] == 0)
			if __v[408] then
				__v[414] = 46
				__PC = 85
			else
				__PC = 84
			end
		elseif __PC == 84 then
			__v[410] = mread("ptr", __v[404])
			__v[412] = mread("u8", __v[410])
			__v[414] = __v[412]
			__PC = 85
		elseif __PC == 85 then
			mwrite("u8", v83, __v[414])
			__v[416] = mread("ptr", v85)
			__v[418] = (__v[416] + 8)
			__v[420], __v[421] = mread("u32", __v[418]), mread("u32", (__v[418] + 4))
			__v[422] = mread("ptr", __v[416])
			__v[424] = (__v[420] == 0 and __v[421] == 0)
			if __v[424] then
				__v[650] = __v[422]
				__PC = 148
			else
				__PC = 86
			end
		elseif __PC == 86 then
			__v[426] = (__v[421] < 0 or (__v[421] == 0 and __v[420] < 8))
			if __v[426] then
				__v[632], __v[633] = __v[420], __v[421]
				__PC = 143
			else
				__PC = 87
			end
		elseif __PC == 87 then
			__v[428] = (__v[421] < 0 or (__v[421] == 0 and __v[420] < 16))
			if __v[428] then
				__v[556], __v[557] = 0, 0
				__PC = 124
			else
				__PC = 88
			end
		elseif __PC == 88 then
			__v[430], __v[431] = bit32.band(__v[420], 8), bit32.band(__v[421], 0)
			__v[432], __v[433] = bit32.band(__v[420], 4294967280), bit32.band(__v[421], 4294967295)
			__v[434], __v[435] = bit32.band(__v[420], 15), bit32.band(__v[421], 0)
			__v[436] = table.clone({})
			__v[436][0 + 1] = __v[406]
			--   %310 = shufflevector <16 x i8> %309, <16 x i8> poison, <16 x i32> zeroinitializer
			__v[440], __v[441] = 0, 0
			__PC = 89
		elseif __PC == 89 then
			__v[442], __v[443] = bit32.band(__v[420] - __v[440], 0xFFFFFFFF), bit32.band(__v[421] - __v[441] - (__v[420] < __v[440] and 1 or 0), 0xFFFFFFFF)
			__v[444] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[446] = (__v[444] - 16)
			__v[448] = nil
			--   %317 = shufflevector <16 x i8> %316, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
			--   %318 = icmp eq <16 x i8> %317, %310
			__v[454] = __v[452][0 + 1]
			if __v[454] then
				__PC = 90
			else
				__PC = 91
			end
		elseif __PC == 90 then
			__v[456] = (__v[444] - 1)
			mwrite("u8", __v[456], __v[414])
			__PC = 91
		elseif __PC == 91 then
			__v[458] = __v[452][1 + 1]
			if __v[458] then
				__PC = 92
			else
				__PC = 93
			end
		elseif __PC == 92 then
			__v[460] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[462] = (__v[460] - 2)
			mwrite("u8", __v[462], __v[414])
			__PC = 93
		elseif __PC == 93 then
			__v[464] = __v[452][2 + 1]
			if __v[464] then
				__PC = 94
			else
				__PC = 95
			end
		elseif __PC == 94 then
			__v[466] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[468] = (__v[466] - 3)
			mwrite("u8", __v[468], __v[414])
			__PC = 95
		elseif __PC == 95 then
			__v[470] = __v[452][3 + 1]
			if __v[470] then
				__PC = 96
			else
				__PC = 97
			end
		elseif __PC == 96 then
			__v[472] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[474] = (__v[472] - 4)
			mwrite("u8", __v[474], __v[414])
			__PC = 97
		elseif __PC == 97 then
			__v[476] = __v[452][4 + 1]
			if __v[476] then
				__PC = 98
			else
				__PC = 99
			end
		elseif __PC == 98 then
			__v[478] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[480] = (__v[478] - 5)
			mwrite("u8", __v[480], __v[414])
			__PC = 99
		elseif __PC == 99 then
			__v[482] = __v[452][5 + 1]
			if __v[482] then
				__PC = 100
			else
				__PC = 101
			end
		elseif __PC == 100 then
			__v[484] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[486] = (__v[484] - 6)
			mwrite("u8", __v[486], __v[414])
			__PC = 101
		elseif __PC == 101 then
			__v[488] = __v[452][6 + 1]
			if __v[488] then
				__PC = 102
			else
				__PC = 103
			end
		elseif __PC == 102 then
			__v[490] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[492] = (__v[490] - 7)
			mwrite("u8", __v[492], __v[414])
			__PC = 103
		elseif __PC == 103 then
			__v[494] = __v[452][7 + 1]
			if __v[494] then
				__PC = 104
			else
				__PC = 105
			end
		elseif __PC == 104 then
			__v[496] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[498] = (__v[496] - 8)
			mwrite("u8", __v[498], __v[414])
			__PC = 105
		elseif __PC == 105 then
			__v[500] = __v[452][8 + 1]
			if __v[500] then
				__PC = 106
			else
				__PC = 107
			end
		elseif __PC == 106 then
			__v[502] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[504] = (__v[502] - 9)
			mwrite("u8", __v[504], __v[414])
			__PC = 107
		elseif __PC == 107 then
			__v[506] = __v[452][9 + 1]
			if __v[506] then
				__PC = 108
			else
				__PC = 109
			end
		elseif __PC == 108 then
			__v[508] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[510] = (__v[508] - 10)
			mwrite("u8", __v[510], __v[414])
			__PC = 109
		elseif __PC == 109 then
			__v[512] = __v[452][10 + 1]
			if __v[512] then
				__PC = 110
			else
				__PC = 111
			end
		elseif __PC == 110 then
			__v[514] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[516] = (__v[514] - 11)
			mwrite("u8", __v[516], __v[414])
			__PC = 111
		elseif __PC == 111 then
			__v[518] = __v[452][11 + 1]
			if __v[518] then
				__PC = 112
			else
				__PC = 113
			end
		elseif __PC == 112 then
			__v[520] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[522] = (__v[520] - 12)
			mwrite("u8", __v[522], __v[414])
			__PC = 113
		elseif __PC == 113 then
			__v[524] = __v[452][12 + 1]
			if __v[524] then
				__PC = 114
			else
				__PC = 115
			end
		elseif __PC == 114 then
			__v[526] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[528] = (__v[526] - 13)
			mwrite("u8", __v[528], __v[414])
			__PC = 115
		elseif __PC == 115 then
			__v[530] = __v[452][13 + 1]
			if __v[530] then
				__PC = 116
			else
				__PC = 117
			end
		elseif __PC == 116 then
			__v[532] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[534] = (__v[532] - 14)
			mwrite("u8", __v[534], __v[414])
			__PC = 117
		elseif __PC == 117 then
			__v[536] = __v[452][14 + 1]
			if __v[536] then
				__PC = 118
			else
				__PC = 119
			end
		elseif __PC == 118 then
			__v[538] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[540] = (__v[538] - 15)
			mwrite("u8", __v[540], __v[414])
			__PC = 119
		elseif __PC == 119 then
			__v[542] = __v[452][15 + 1]
			if __v[542] then
				__PC = 120
			else
				__PC = 121
			end
		elseif __PC == 120 then
			__v[544] = (__v[422] + bit32.arshift(bit32.lshift(__v[442], 32 - 32), 32 - 32))
			__v[546] = (__v[544] - 16)
			mwrite("u8", __v[546], __v[414])
			__PC = 121
		elseif __PC == 121 then
			__v[548], __v[549] = bit32.band(__v[440] + 16, 0xFFFFFFFF), bit32.band(__v[441] + 0 + (__v[440] + 16 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[550] = (__v[548] == __v[432] and __v[549] == __v[433])
			if __v[550] then
				__PC = 122
			else
				__v[440], __v[441] = __v[548], __v[549]
				__PC = 89
			end
		elseif __PC == 122 then
			__v[552] = (__v[420] == __v[432] and __v[421] == __v[433])
			if __v[552] then
				__PC = 147
			else
				__PC = 123
			end
		elseif __PC == 123 then
			__v[554] = (__v[430] == 0 and __v[431] == 0)
			if __v[554] then
				__v[632], __v[633] = __v[434], __v[435]
				__PC = 143
			else
				__v[556], __v[557] = __v[432], __v[433]
				__PC = 124
			end
		elseif __PC == 124 then
			__v[558], __v[559] = bit32.band(__v[420], 4294967288), bit32.band(__v[421], 4294967295)
			__v[560], __v[561] = bit32.band(__v[420], 7), bit32.band(__v[421], 0)
			__v[562] = table.clone({})
			__v[562][0 + 1] = __v[406]
			--   %409 = shufflevector <8 x i8> %408, <8 x i8> poison, <8 x i32> zeroinitializer
			__v[566], __v[567] = __v[556], __v[557]
			__PC = 125
		elseif __PC == 125 then
			__v[568], __v[569] = bit32.band(__v[420] - __v[566], 0xFFFFFFFF), bit32.band(__v[421] - __v[567] - (__v[420] < __v[566] and 1 or 0), 0xFFFFFFFF)
			__v[570] = (__v[422] + bit32.arshift(bit32.lshift(__v[568], 32 - 32), 32 - 32))
			__v[572] = (__v[570] - 8)
			__v[574] = nil
			--   %416 = shufflevector <8 x i8> %415, <8 x i8> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
			--   %417 = icmp eq <8 x i8> %416, %409
			__v[580] = __v[578][0 + 1]
			if __v[580] then
				__PC = 126
			else
				__PC = 127
			end
		elseif __PC == 126 then
			__v[582] = (__v[570] - 1)
			mwrite("u8", __v[582], __v[414])
			__PC = 127
		elseif __PC == 127 then
			__v[584] = __v[578][1 + 1]
			if __v[584] then
				__PC = 128
			else
				__PC = 129
			end
		elseif __PC == 128 then
			__v[586] = (__v[422] + bit32.arshift(bit32.lshift(__v[568], 32 - 32), 32 - 32))
			__v[588] = (__v[586] - 2)
			mwrite("u8", __v[588], __v[414])
			__PC = 129
		elseif __PC == 129 then
			__v[590] = __v[578][2 + 1]
			if __v[590] then
				__PC = 130
			else
				__PC = 131
			end
		elseif __PC == 130 then
			__v[592] = (__v[422] + bit32.arshift(bit32.lshift(__v[568], 32 - 32), 32 - 32))
			__v[594] = (__v[592] - 3)
			mwrite("u8", __v[594], __v[414])
			__PC = 131
		elseif __PC == 131 then
			__v[596] = __v[578][3 + 1]
			if __v[596] then
				__PC = 132
			else
				__PC = 133
			end
		elseif __PC == 132 then
			__v[598] = (__v[422] + bit32.arshift(bit32.lshift(__v[568], 32 - 32), 32 - 32))
			__v[600] = (__v[598] - 4)
			mwrite("u8", __v[600], __v[414])
			__PC = 133
		elseif __PC == 133 then
			__v[602] = __v[578][4 + 1]
			if __v[602] then
				__PC = 134
			else
				__PC = 135
			end
		elseif __PC == 134 then
			__v[604] = (__v[422] + bit32.arshift(bit32.lshift(__v[568], 32 - 32), 32 - 32))
			__v[606] = (__v[604] - 5)
			mwrite("u8", __v[606], __v[414])
			__PC = 135
		elseif __PC == 135 then
			__v[608] = __v[578][5 + 1]
			if __v[608] then
				__PC = 136
			else
				__PC = 137
			end
		elseif __PC == 136 then
			__v[610] = (__v[422] + bit32.arshift(bit32.lshift(__v[568], 32 - 32), 32 - 32))
			__v[612] = (__v[610] - 6)
			mwrite("u8", __v[612], __v[414])
			__PC = 137
		elseif __PC == 137 then
			__v[614] = __v[578][6 + 1]
			if __v[614] then
				__PC = 138
			else
				__PC = 139
			end
		elseif __PC == 138 then
			__v[616] = (__v[422] + bit32.arshift(bit32.lshift(__v[568], 32 - 32), 32 - 32))
			__v[618] = (__v[616] - 7)
			mwrite("u8", __v[618], __v[414])
			__PC = 139
		elseif __PC == 139 then
			__v[620] = __v[578][7 + 1]
			if __v[620] then
				__PC = 140
			else
				__PC = 141
			end
		elseif __PC == 140 then
			__v[622] = (__v[422] + bit32.arshift(bit32.lshift(__v[568], 32 - 32), 32 - 32))
			__v[624] = (__v[622] - 8)
			mwrite("u8", __v[624], __v[414])
			__PC = 141
		elseif __PC == 141 then
			__v[626], __v[627] = bit32.band(__v[566] + 8, 0xFFFFFFFF), bit32.band(__v[567] + 0 + (__v[566] + 8 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[628] = (__v[626] == __v[558] and __v[627] == __v[559])
			if __v[628] then
				__PC = 142
			else
				__v[566], __v[567] = __v[626], __v[627]
				__PC = 125
			end
		elseif __PC == 142 then
			__v[630] = (__v[420] == __v[558] and __v[421] == __v[559])
			if __v[630] then
				__PC = 147
			else
				__v[632], __v[633] = __v[560], __v[561]
				__PC = 143
			end
		elseif __PC == 143 then
			__v[634], __v[635] = __v[632], __v[633]
			__PC = 144
		elseif __PC == 144 then
			__v[636], __v[637] = bit32.band(__v[634] + 4294967295, 0xFFFFFFFF), bit32.band(__v[635] + 4294967295 + (__v[634] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[638] = (__v[422] + bit32.arshift(bit32.lshift(__v[636], 32 - 32), 32 - 32))
			__v[640] = mread("u8", __v[638])
			__v[642] = (__v[640] == __v[406])
			if __v[642] then
				__PC = 145
			else
				__PC = 146
			end
		elseif __PC == 145 then
			mwrite("u8", __v[638], __v[414])
			__PC = 146
		elseif __PC == 146 then
			__v[644] = (__v[636] == 0 and __v[637] == 0)
			if __v[644] then
				__PC = 147
			else
				__v[634], __v[635] = __v[636], __v[637]
				__PC = 144
			end
		elseif __PC == 147 then
			__v[646] = mread("ptr", v85)
			__v[648] = mread("ptr", __v[646])
			__v[650] = __v[648]
			__PC = 148
		elseif __PC == 148 then
			__v[652] = luaO_str2d(__v[650], a1)
			__v[654] = (__v[652] == 0)
			if __v[654] then
				__PC = 149
			else
				__PC = 212
			end
		elseif __PC == 149 then
			__v[656] = mread("u8", v83)
			__v[658] = mread("ptr", v85)
			__v[660] = (__v[658] + 8)
			__v[662], __v[663] = mread("u32", __v[660]), mread("u32", (__v[660] + 4))
			__v[664] = mread("ptr", __v[658])
			__v[666] = (__v[662] == 0 and __v[663] == 0)
			if __v[666] then
				__PC = 211
			else
				__PC = 150
			end
		elseif __PC == 150 then
			__v[668] = (__v[663] < 0 or (__v[663] == 0 and __v[662] < 8))
			if __v[668] then
				__v[874], __v[875] = __v[662], __v[663]
				__PC = 207
			else
				__PC = 151
			end
		elseif __PC == 151 then
			__v[670] = (__v[663] < 0 or (__v[663] == 0 and __v[662] < 16))
			if __v[670] then
				__v[798], __v[799] = 0, 0
				__PC = 188
			else
				__PC = 152
			end
		elseif __PC == 152 then
			__v[672], __v[673] = bit32.band(__v[662], 8), bit32.band(__v[663], 0)
			__v[674], __v[675] = bit32.band(__v[662], 4294967280), bit32.band(__v[663], 4294967295)
			__v[676], __v[677] = bit32.band(__v[662], 15), bit32.band(__v[663], 0)
			__v[678] = table.clone({})
			__v[678][0 + 1] = __v[656]
			--   %495 = shufflevector <16 x i8> %494, <16 x i8> poison, <16 x i32> zeroinitializer
			__v[682], __v[683] = 0, 0
			__PC = 153
		elseif __PC == 153 then
			__v[684], __v[685] = bit32.band(__v[662] - __v[682], 0xFFFFFFFF), bit32.band(__v[663] - __v[683] - (__v[662] < __v[682] and 1 or 0), 0xFFFFFFFF)
			__v[686] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[688] = (__v[686] - 16)
			__v[690] = nil
			--   %502 = shufflevector <16 x i8> %501, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
			--   %503 = icmp eq <16 x i8> %502, %495
			__v[696] = __v[694][0 + 1]
			if __v[696] then
				__PC = 154
			else
				__PC = 155
			end
		elseif __PC == 154 then
			__v[698] = (__v[686] - 1)
			mwrite("u8", __v[698], 46)
			__PC = 155
		elseif __PC == 155 then
			__v[700] = __v[694][1 + 1]
			if __v[700] then
				__PC = 156
			else
				__PC = 157
			end
		elseif __PC == 156 then
			__v[702] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[704] = (__v[702] - 2)
			mwrite("u8", __v[704], 46)
			__PC = 157
		elseif __PC == 157 then
			__v[706] = __v[694][2 + 1]
			if __v[706] then
				__PC = 158
			else
				__PC = 159
			end
		elseif __PC == 158 then
			__v[708] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[710] = (__v[708] - 3)
			mwrite("u8", __v[710], 46)
			__PC = 159
		elseif __PC == 159 then
			__v[712] = __v[694][3 + 1]
			if __v[712] then
				__PC = 160
			else
				__PC = 161
			end
		elseif __PC == 160 then
			__v[714] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[716] = (__v[714] - 4)
			mwrite("u8", __v[716], 46)
			__PC = 161
		elseif __PC == 161 then
			__v[718] = __v[694][4 + 1]
			if __v[718] then
				__PC = 162
			else
				__PC = 163
			end
		elseif __PC == 162 then
			__v[720] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[722] = (__v[720] - 5)
			mwrite("u8", __v[722], 46)
			__PC = 163
		elseif __PC == 163 then
			__v[724] = __v[694][5 + 1]
			if __v[724] then
				__PC = 164
			else
				__PC = 165
			end
		elseif __PC == 164 then
			__v[726] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[728] = (__v[726] - 6)
			mwrite("u8", __v[728], 46)
			__PC = 165
		elseif __PC == 165 then
			__v[730] = __v[694][6 + 1]
			if __v[730] then
				__PC = 166
			else
				__PC = 167
			end
		elseif __PC == 166 then
			__v[732] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[734] = (__v[732] - 7)
			mwrite("u8", __v[734], 46)
			__PC = 167
		elseif __PC == 167 then
			__v[736] = __v[694][7 + 1]
			if __v[736] then
				__PC = 168
			else
				__PC = 169
			end
		elseif __PC == 168 then
			__v[738] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[740] = (__v[738] - 8)
			mwrite("u8", __v[740], 46)
			__PC = 169
		elseif __PC == 169 then
			__v[742] = __v[694][8 + 1]
			if __v[742] then
				__PC = 170
			else
				__PC = 171
			end
		elseif __PC == 170 then
			__v[744] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[746] = (__v[744] - 9)
			mwrite("u8", __v[746], 46)
			__PC = 171
		elseif __PC == 171 then
			__v[748] = __v[694][9 + 1]
			if __v[748] then
				__PC = 172
			else
				__PC = 173
			end
		elseif __PC == 172 then
			__v[750] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[752] = (__v[750] - 10)
			mwrite("u8", __v[752], 46)
			__PC = 173
		elseif __PC == 173 then
			__v[754] = __v[694][10 + 1]
			if __v[754] then
				__PC = 174
			else
				__PC = 175
			end
		elseif __PC == 174 then
			__v[756] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[758] = (__v[756] - 11)
			mwrite("u8", __v[758], 46)
			__PC = 175
		elseif __PC == 175 then
			__v[760] = __v[694][11 + 1]
			if __v[760] then
				__PC = 176
			else
				__PC = 177
			end
		elseif __PC == 176 then
			__v[762] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[764] = (__v[762] - 12)
			mwrite("u8", __v[764], 46)
			__PC = 177
		elseif __PC == 177 then
			__v[766] = __v[694][12 + 1]
			if __v[766] then
				__PC = 178
			else
				__PC = 179
			end
		elseif __PC == 178 then
			__v[768] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[770] = (__v[768] - 13)
			mwrite("u8", __v[770], 46)
			__PC = 179
		elseif __PC == 179 then
			__v[772] = __v[694][13 + 1]
			if __v[772] then
				__PC = 180
			else
				__PC = 181
			end
		elseif __PC == 180 then
			__v[774] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[776] = (__v[774] - 14)
			mwrite("u8", __v[776], 46)
			__PC = 181
		elseif __PC == 181 then
			__v[778] = __v[694][14 + 1]
			if __v[778] then
				__PC = 182
			else
				__PC = 183
			end
		elseif __PC == 182 then
			__v[780] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[782] = (__v[780] - 15)
			mwrite("u8", __v[782], 46)
			__PC = 183
		elseif __PC == 183 then
			__v[784] = __v[694][15 + 1]
			if __v[784] then
				__PC = 184
			else
				__PC = 185
			end
		elseif __PC == 184 then
			__v[786] = (__v[664] + bit32.arshift(bit32.lshift(__v[684], 32 - 32), 32 - 32))
			__v[788] = (__v[786] - 16)
			mwrite("u8", __v[788], 46)
			__PC = 185
		elseif __PC == 185 then
			__v[790], __v[791] = bit32.band(__v[682] + 16, 0xFFFFFFFF), bit32.band(__v[683] + 0 + (__v[682] + 16 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[792] = (__v[790] == __v[674] and __v[791] == __v[675])
			if __v[792] then
				__PC = 186
			else
				__v[682], __v[683] = __v[790], __v[791]
				__PC = 153
			end
		elseif __PC == 186 then
			__v[794] = (__v[662] == __v[674] and __v[663] == __v[675])
			if __v[794] then
				__PC = 211
			else
				__PC = 187
			end
		elseif __PC == 187 then
			__v[796] = (__v[672] == 0 and __v[673] == 0)
			if __v[796] then
				__v[874], __v[875] = __v[676], __v[677]
				__PC = 207
			else
				__v[798], __v[799] = __v[674], __v[675]
				__PC = 188
			end
		elseif __PC == 188 then
			__v[800], __v[801] = bit32.band(__v[662], 4294967288), bit32.band(__v[663], 4294967295)
			__v[802], __v[803] = bit32.band(__v[662], 7), bit32.band(__v[663], 0)
			__v[804] = table.clone({})
			__v[804][0 + 1] = __v[656]
			--   %594 = shufflevector <8 x i8> %593, <8 x i8> poison, <8 x i32> zeroinitializer
			__v[808], __v[809] = __v[798], __v[799]
			__PC = 189
		elseif __PC == 189 then
			__v[810], __v[811] = bit32.band(__v[662] - __v[808], 0xFFFFFFFF), bit32.band(__v[663] - __v[809] - (__v[662] < __v[808] and 1 or 0), 0xFFFFFFFF)
			__v[812] = (__v[664] + bit32.arshift(bit32.lshift(__v[810], 32 - 32), 32 - 32))
			__v[814] = (__v[812] - 8)
			__v[816] = nil
			--   %601 = shufflevector <8 x i8> %600, <8 x i8> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
			--   %602 = icmp eq <8 x i8> %601, %594
			__v[822] = __v[820][0 + 1]
			if __v[822] then
				__PC = 190
			else
				__PC = 191
			end
		elseif __PC == 190 then
			__v[824] = (__v[812] - 1)
			mwrite("u8", __v[824], 46)
			__PC = 191
		elseif __PC == 191 then
			__v[826] = __v[820][1 + 1]
			if __v[826] then
				__PC = 192
			else
				__PC = 193
			end
		elseif __PC == 192 then
			__v[828] = (__v[664] + bit32.arshift(bit32.lshift(__v[810], 32 - 32), 32 - 32))
			__v[830] = (__v[828] - 2)
			mwrite("u8", __v[830], 46)
			__PC = 193
		elseif __PC == 193 then
			__v[832] = __v[820][2 + 1]
			if __v[832] then
				__PC = 194
			else
				__PC = 195
			end
		elseif __PC == 194 then
			__v[834] = (__v[664] + bit32.arshift(bit32.lshift(__v[810], 32 - 32), 32 - 32))
			__v[836] = (__v[834] - 3)
			mwrite("u8", __v[836], 46)
			__PC = 195
		elseif __PC == 195 then
			__v[838] = __v[820][3 + 1]
			if __v[838] then
				__PC = 196
			else
				__PC = 197
			end
		elseif __PC == 196 then
			__v[840] = (__v[664] + bit32.arshift(bit32.lshift(__v[810], 32 - 32), 32 - 32))
			__v[842] = (__v[840] - 4)
			mwrite("u8", __v[842], 46)
			__PC = 197
		elseif __PC == 197 then
			__v[844] = __v[820][4 + 1]
			if __v[844] then
				__PC = 198
			else
				__PC = 199
			end
		elseif __PC == 198 then
			__v[846] = (__v[664] + bit32.arshift(bit32.lshift(__v[810], 32 - 32), 32 - 32))
			__v[848] = (__v[846] - 5)
			mwrite("u8", __v[848], 46)
			__PC = 199
		elseif __PC == 199 then
			__v[850] = __v[820][5 + 1]
			if __v[850] then
				__PC = 200
			else
				__PC = 201
			end
		elseif __PC == 200 then
			__v[852] = (__v[664] + bit32.arshift(bit32.lshift(__v[810], 32 - 32), 32 - 32))
			__v[854] = (__v[852] - 6)
			mwrite("u8", __v[854], 46)
			__PC = 201
		elseif __PC == 201 then
			__v[856] = __v[820][6 + 1]
			if __v[856] then
				__PC = 202
			else
				__PC = 203
			end
		elseif __PC == 202 then
			__v[858] = (__v[664] + bit32.arshift(bit32.lshift(__v[810], 32 - 32), 32 - 32))
			__v[860] = (__v[858] - 7)
			mwrite("u8", __v[860], 46)
			__PC = 203
		elseif __PC == 203 then
			__v[862] = __v[820][7 + 1]
			if __v[862] then
				__PC = 204
			else
				__PC = 205
			end
		elseif __PC == 204 then
			__v[864] = (__v[664] + bit32.arshift(bit32.lshift(__v[810], 32 - 32), 32 - 32))
			__v[866] = (__v[864] - 8)
			mwrite("u8", __v[866], 46)
			__PC = 205
		elseif __PC == 205 then
			__v[868], __v[869] = bit32.band(__v[808] + 8, 0xFFFFFFFF), bit32.band(__v[809] + 0 + (__v[808] + 8 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[870] = (__v[868] == __v[800] and __v[869] == __v[801])
			if __v[870] then
				__PC = 206
			else
				__v[808], __v[809] = __v[868], __v[869]
				__PC = 189
			end
		elseif __PC == 206 then
			__v[872] = (__v[662] == __v[800] and __v[663] == __v[801])
			if __v[872] then
				__PC = 211
			else
				__v[874], __v[875] = __v[802], __v[803]
				__PC = 207
			end
		elseif __PC == 207 then
			__v[876], __v[877] = __v[874], __v[875]
			__PC = 208
		elseif __PC == 208 then
			__v[878], __v[879] = bit32.band(__v[876] + 4294967295, 0xFFFFFFFF), bit32.band(__v[877] + 4294967295 + (__v[876] + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[880] = (__v[664] + bit32.arshift(bit32.lshift(__v[878], 32 - 32), 32 - 32))
			__v[882] = mread("u8", __v[880])
			__v[884] = (__v[882] == __v[656])
			if __v[884] then
				__PC = 209
			else
				__PC = 210
			end
		elseif __PC == 209 then
			mwrite("u8", __v[880], 46)
			__PC = 210
		elseif __PC == 210 then
			__v[886] = (__v[878] == 0 and __v[879] == 0)
			if __v[886] then
				__PC = 211
			else
				__v[876], __v[877] = __v[878], __v[879]
				__PC = 208
			end
		elseif __PC == 211 then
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
			__PC = 212
		elseif __PC == 212 then
			return
		end
	end
end
_functab[309] = read_numeral
mwrite("u32", _mfunctab + 1232, 309)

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
