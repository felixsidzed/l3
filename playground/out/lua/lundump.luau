--!native
--!optimize 2

type ptr = number

local _str_1 = _mglobals + 12183
local _str_2 = _mglobals + 12197
local _str_3 = _mglobals + 12200
local _str_4 = _mglobals + 12211
local _str_5 = _mglobals + 12226
local _str_6 = _mglobals + 12254
local _str_7 = _mglobals + 12268
local _str_8 = _mglobals + 12277
local _str_9 = _mglobals + 12289

-- ptr (ptr, ptr, ptr, ptr)
function luaU_undump(a0: ptr, a1: ptr, a2: ptr, a3: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10lo: number, v10hi: number, v11: boolean, v12: ptr, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15lo: number, v15hi: number, v16: ptr, v17: ptr, v18: number, v19: number, v20lo: number, v20hi: number, v21lo: number, v21hi: number, v22lo: number, v22hi: number, v23lo: number, v23hi: number, v24: boolean, v25: number, v26: boolean, v27: ptr, v28: ptr, v29: ptr
	_msp += (-_msp) % 4
	v0 = _msp
	_msp += 12
	_msp += (-_msp) % 1
	v1 = _msp
	_msp += 12
	_msp += (-_msp) % 8
	v2 = _msp
	_msp += 32
	llvm_lifetime_start_p0(v2)
	v3 = mread("u8", a3)
	if v3 == 64 or v3 == 61 then
		v4 = (a3 + 1)
		v5 = v4
	elseif v3 == 27 then
		v5 = _str_1
	else
		v5 = a3
	end
	v6 = (v2 + 24)
	mwrite("ptr", v6, v5)
	mwrite("ptr", v2, a0)
	v7 = (v2 + 8)
	mwrite("ptr", v7, a1)
	v8 = (v2 + 16)
	mwrite("ptr", v8, a2)
	llvm_lifetime_start_p0(v0)
	llvm_lifetime_start_p0(v1)
	mwrite("u32", v0, 1635077147)
	v9 = (v0 + 4)
	do local t0, p0 = {81, 0, 1, 4, 8, 4, 8, 0}, v9 mwrite("u8", p0 + 0, t0[1]) mwrite("u8", p0 + 1, t0[2]) mwrite("u8", p0 + 2, t0[3]) mwrite("u8", p0 + 3, t0[4]) mwrite("u8", p0 + 4, t0[5]) mwrite("u8", p0 + 5, t0[6]) mwrite("u8", p0 + 6, t0[7]) mwrite("u8", p0 + 7, t0[8]) end
	v10lo, v10hi = luaZ_read(a1, v1, 12, 0)
	v11 = (v10lo == 0 and v10hi == 0)
	if v11 then
	else
		v12 = luaO_pushfstring(a0, _str_5, v5, _str_4)
		luaD_throw(a0, 3)
	end
	v13lo, v13hi = mread("u32", v0), mread("u32", (v0 + 4))
	v14lo, v14hi = mread("u32", v1), mread("u32", (v1 + 4))
	v15lo, v15hi = bit32.bxor(v13lo, v14lo), bit32.bxor(v13hi, v14hi)
	v16 = (v0 + 8)
	v17 = (v1 + 8)
	v18 = mread("u32", v16)
	v19 = mread("u32", v17)
	v20lo, v20hi = v18, 0
	v21lo, v21hi = v19, 0
	v22lo, v22hi = bit32.bxor(v20lo, v21lo), bit32.bxor(v20hi, v21hi)
	v23lo, v23hi = bit32.bor(v15lo, v22lo), bit32.bor(v15hi, v22hi)
	v24 = (v23lo ~= 0 or v23hi ~= 0)
	v25 = (v24 and 1 or 0)
	v26 = (v25 == 0)
	if v26 then
	else
		v27 = luaO_pushfstring(a0, _str_5, v5, _str_3)
		luaD_throw(a0, 3)
	end
	llvm_lifetime_end_p0(v1)
	llvm_lifetime_end_p0(v0)
	v28 = luaS_newlstr(a0, _str_2, 2, 0)
	v29 = LoadFunction(v2, v28)
	llvm_lifetime_end_p0(v2)
	return v29
end
_functab[305] = luaU_undump
mwrite("u32", _mfunctab + 1916, 305)

-- ptr (ptr, ptr)
function LoadFunction(a0: ptr, a1: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: number, v11: boolean, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28lo: number, v28hi: number, v29lo: number, v29hi: number, v30lo: number, v30hi: number, v31: boolean, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: ptr, v40: ptr, v41: boolean, v42: ptr, v43: number, v44: ptr, v45: number, v46: ptr, v47: ptr, v48: ptr, v49lo: number, v49hi: number, v50: boolean, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: number, v57: ptr, v58: ptr, v59lo: number, v59hi: number, v60: boolean, v61: ptr, v62: ptr, v63: ptr, v64: ptr, v65: ptr, v66: number, v67: ptr, v68: ptr, v69lo: number, v69hi: number, v70: boolean, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: ptr, v76: number, v77: ptr, v78: ptr, v79lo: number, v79hi: number, v80: boolean, v81: ptr, v82: ptr, v83: ptr, v84: ptr, v85: ptr, v86: number, v87: ptr, v88: number, v89: boolean, v90: ptr, v91lo: number, v91hi: number, v92lo: number, v92hi: number, v93: ptr, v94: ptr, v95lo: number, v95hi: number, v96lo: number, v96hi: number, v97lo: number, v97hi: number, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 1
			v0 = _msp
			_msp += 1
			_msp += (-_msp) % 1
			v1 = _msp
			_msp += 1
			_msp += (-_msp) % 8
			v2 = _msp
			_msp += 8
			_msp += (-_msp) % 1
			v3 = _msp
			_msp += 1
			_msp += (-_msp) % 1
			v4 = _msp
			_msp += 1
			_msp += (-_msp) % 1
			v5 = _msp
			_msp += 1
			_msp += (-_msp) % 1
			v6 = _msp
			_msp += 1
			v7 = mread("ptr", a0)
			v8 = (v7 + 96)
			v9 = mread("u16", v8)
			v10 = bit32.band((v9 + 1), 65535)
			mwrite("u16", v8, v10)
			v11 = (v10 > 200)
			if v11 then
				_dispatchPc = 1
			else
				v17 = v7
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			v12 = (a0 + 24)
			v13 = mread("ptr", v12)
			v14 = luaO_pushfstring(v7, _str_5, v13, _str_6)
			v15 = mread("ptr", a0)
			luaD_throw(v15, 3)
			v16 = mread("ptr", a0)
			v17 = v16
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v18 = luaF_newproto(v17)
			v19 = mread("ptr", a0)
			v20 = (v19 + 16)
			v21 = mread("ptr", v20)
			mwrite("ptr", v21, v18)
			v22 = (v21 + 8)
			mwrite("u32", v22, 9)
			v23 = mread("ptr", a0)
			v24 = (v23 + 56)
			v25 = mread("ptr", v24)
			v26 = (v23 + 16)
			v27 = mread("ptr", v26)
			v28lo, v28hi = v25, 0
			v29lo, v29hi = v27, 0
			v30lo, v30hi = bit32.band(v28lo - v29lo, 0xFFFFFFFF), bit32.band(v28hi - v29hi - (v28lo < v29lo and 1 or 0), 0xFFFFFFFF)
			v31 = (bit32.bxor(v30hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v30hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v30lo < 17))
			if v31 then
				_dispatchPc = 3
			else
				v35, v36 = v27, v23
				_dispatchPc = 4
			end
		elseif _dispatchPc == 3 then
			luaD_growstack(v23, 1)
			v32 = mread("ptr", a0)
			v33 = (v32 + 16)
			v34 = mread("ptr", v33)
			v35, v36 = v34, v32
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v37 = (v36 + 16)
			v38 = (v35 + 16)
			mwrite("ptr", v37, v38)
			v39 = LoadString(a0)
			v40 = (v18 + 64)
			v41 = (v39 == 0)
			v42 = (if v41 then a1 else v39)
			mwrite("ptr", v40, v42)
			v43 = LoadInt(a0)
			v44 = (v18 + 96)
			mwrite("u32", v44, v43)
			v45 = LoadInt(a0)
			v46 = (v18 + 100)
			mwrite("u32", v46, v45)
			llvm_lifetime_start_p0(v6)
			v47 = (a0 + 8)
			v48 = mread("ptr", v47)
			v49lo, v49hi = luaZ_read(v48, v6, 1, 0)
			v50 = (v49lo == 0 and v49hi == 0)
			if v50 then
				_dispatchPc = 6
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v51 = mread("ptr", a0)
			v52 = (a0 + 24)
			v53 = mread("ptr", v52)
			v54 = luaO_pushfstring(v51, _str_5, v53, _str_4)
			v55 = mread("ptr", a0)
			luaD_throw(v55, 3)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v56 = mread("u8", v6)
			llvm_lifetime_end_p0(v6)
			v57 = (v18 + 112)
			mwrite("u8", v57, v56)
			llvm_lifetime_start_p0(v5)
			v58 = mread("ptr", v47)
			v59lo, v59hi = luaZ_read(v58, v5, 1, 0)
			v60 = (v59lo == 0 and v59hi == 0)
			if v60 then
				_dispatchPc = 8
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v61 = mread("ptr", a0)
			v62 = (a0 + 24)
			v63 = mread("ptr", v62)
			v64 = luaO_pushfstring(v61, _str_5, v63, _str_4)
			v65 = mread("ptr", a0)
			luaD_throw(v65, 3)
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			v66 = mread("u8", v5)
			llvm_lifetime_end_p0(v5)
			v67 = (v18 + 113)
			mwrite("u8", v67, v66)
			llvm_lifetime_start_p0(v4)
			v68 = mread("ptr", v47)
			v69lo, v69hi = luaZ_read(v68, v4, 1, 0)
			v70 = (v69lo == 0 and v69hi == 0)
			if v70 then
				_dispatchPc = 10
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v71 = mread("ptr", a0)
			v72 = (a0 + 24)
			v73 = mread("ptr", v72)
			v74 = luaO_pushfstring(v71, _str_5, v73, _str_4)
			v75 = mread("ptr", a0)
			luaD_throw(v75, 3)
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			v76 = mread("u8", v4)
			llvm_lifetime_end_p0(v4)
			v77 = (v18 + 114)
			mwrite("u8", v77, v76)
			llvm_lifetime_start_p0(v3)
			v78 = mread("ptr", v47)
			v79lo, v79hi = luaZ_read(v78, v3, 1, 0)
			v80 = (v79lo == 0 and v79hi == 0)
			if v80 then
				_dispatchPc = 12
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v81 = mread("ptr", a0)
			v82 = (a0 + 24)
			v83 = mread("ptr", v82)
			v84 = luaO_pushfstring(v81, _str_5, v83, _str_4)
			v85 = mread("ptr", a0)
			luaD_throw(v85, 3)
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v86 = mread("u8", v3)
			llvm_lifetime_end_p0(v3)
			v87 = (v18 + 115)
			mwrite("u8", v87, v86)
			v88 = LoadInt(a0)
			v89 = ((bit32.bxor(v88, 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
			v90 = mread("ptr", a0)
			if v89 then
				_dispatchPc = 14
			else
				_dispatchPc = 13
			end
		elseif _dispatchPc == 13 then
			v94 = luaM_toobig(v90)
			v95lo, v95hi = v88, bit32.arshift(v88, 31)
			v96lo, v96hi = _i64_shl(v95lo, v95hi, 2)
			v97lo, v97hi, v98 = v96lo, v96hi, v94
			_dispatchPc = 15
		elseif _dispatchPc == 14 then
			v91lo, v91hi = v88, bit32.arshift(v88, 31)
			v92lo, v92hi = _i64_shl(v91lo, v91hi, 2)
			v93 = luaM_realloc_(v90, 0, 0, 0, v92lo, v92hi)
			v97lo, v97hi, v98 = v92lo, v92hi, v93
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v99 = (v18 + 24)
			mwrite("ptr", v99, v98)
			__v[200] = (v18 + 80)
			mwrite("u32", __v[200], v88)
			__v[202] = mread("ptr", v47)
			__v[204], __v[205] = luaZ_read(__v[202], v98, v97lo, v97hi)
			__v[206] = (__v[204] == 0 and __v[205] == 0)
			if __v[206] then
				_dispatchPc = 17
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			__v[208] = mread("ptr", a0)
			__v[210] = (a0 + 24)
			__v[212] = mread("ptr", __v[210])
			__v[214] = luaO_pushfstring(__v[208], _str_5, __v[212], _str_4)
			__v[216] = mread("ptr", a0)
			luaD_throw(__v[216], 3)
			_dispatchPc = 17
		elseif _dispatchPc == 17 then
			__v[218] = LoadInt(a0)
			__v[220] = ((bit32.bxor(__v[218], 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
			__v[222] = mread("ptr", a0)
			if __v[220] then
				_dispatchPc = 19
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			__v[244] = luaM_toobig(__v[222])
			__v[246] = (v18 + 16)
			mwrite("ptr", __v[246], __v[244])
			__v[248] = (v18 + 76)
			mwrite("u32", __v[248], __v[218])
			_dispatchPc = 40
		elseif _dispatchPc == 19 then
			__v[224], __v[225] = __v[218], bit32.arshift(__v[218], 31)
			__v[226], __v[227] = _i64_shl(__v[224], __v[225], 4)
			__v[228] = luaM_realloc_(__v[222], 0, 0, 0, __v[226], __v[227])
			__v[230] = (v18 + 16)
			mwrite("ptr", __v[230], __v[228])
			__v[232] = (v18 + 76)
			mwrite("u32", __v[232], __v[218])
			__v[234] = ((bit32.bxor(__v[218], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[234] then
				_dispatchPc = 20
			else
				_dispatchPc = 40
			end
		elseif _dispatchPc == 20 then
			__v[236], __v[237] = __v[218], 0
			__v[238], __v[239] = bit32.band(__v[236], 7), bit32.band(__v[237], 0)
			__v[240] = (__v[218] < 8)
			if __v[240] then
				__v[252], __v[253] = 0, 0
				_dispatchPc = 24
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 21 then
			__v[242], __v[243] = bit32.band(__v[236], 2147483640), bit32.band(__v[237], 0)
			__v[274], __v[275], __v[276], __v[277] = 0, 0, 0, 0
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			__v[278] = (__v[228] + (bit32.bxor(__v[274], 2147483648) - 2147483648) * 16)
			__v[280] = (__v[278] + 8)
			mwrite("u32", __v[280], 0)
			__v[282] = (__v[228] + (bit32.bxor(__v[274], 2147483648) - 2147483648) * 16)
			__v[284] = (__v[282] + 24)
			mwrite("u32", __v[284], 0)
			__v[286] = (__v[228] + (bit32.bxor(__v[274], 2147483648) - 2147483648) * 16)
			__v[288] = (__v[286] + 40)
			mwrite("u32", __v[288], 0)
			__v[290] = (__v[228] + (bit32.bxor(__v[274], 2147483648) - 2147483648) * 16)
			__v[292] = (__v[290] + 56)
			mwrite("u32", __v[292], 0)
			__v[294] = (__v[228] + (bit32.bxor(__v[274], 2147483648) - 2147483648) * 16)
			__v[296] = (__v[294] + 72)
			mwrite("u32", __v[296], 0)
			__v[298] = (__v[228] + (bit32.bxor(__v[274], 2147483648) - 2147483648) * 16)
			__v[300] = (__v[298] + 88)
			mwrite("u32", __v[300], 0)
			__v[302] = (__v[228] + (bit32.bxor(__v[274], 2147483648) - 2147483648) * 16)
			__v[304] = (__v[302] + 104)
			mwrite("u32", __v[304], 0)
			__v[306] = (__v[228] + (bit32.bxor(__v[274], 2147483648) - 2147483648) * 16)
			__v[308] = (__v[306] + 120)
			mwrite("u32", __v[308], 0)
			__v[310], __v[311] = bit32.band(__v[274] + 8, 0xFFFFFFFF), bit32.band(__v[275] + 0 + (__v[274] + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[312], __v[313] = bit32.band(__v[276] + 8, 0xFFFFFFFF), bit32.band(__v[277] + 0 + (__v[276] + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[314] = (__v[312] == __v[242] and __v[313] == __v[243])
			if __v[314] then
				_dispatchPc = 23
			else
				__v[274], __v[275], __v[276], __v[277] = __v[310], __v[311], __v[312], __v[313]
				_dispatchPc = 22
			end
		elseif _dispatchPc == 23 then
			__v[250] = (__v[238] == 0 and __v[239] == 0)
			if __v[250] then
				_dispatchPc = 26
			else
				__v[252], __v[253] = __v[310], __v[311]
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			__v[254] = (__v[238] ~= 0 or __v[239] ~= 0)
			llvm_assume(__v[254])
			__v[256], __v[257], __v[258], __v[259] = __v[252], __v[253], 0, 0
			_dispatchPc = 25
		elseif _dispatchPc == 25 then
			__v[260] = (__v[228] + (bit32.bxor(__v[256], 2147483648) - 2147483648) * 16)
			__v[262] = (__v[260] + 8)
			mwrite("u32", __v[262], 0)
			__v[264], __v[265] = bit32.band(__v[256] + 1, 0xFFFFFFFF), bit32.band(__v[257] + 0 + (__v[256] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[266], __v[267] = bit32.band(__v[258] + 1, 0xFFFFFFFF), bit32.band(__v[259] + 0 + (__v[258] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[268] = (__v[266] == __v[238] and __v[267] == __v[239])
			if __v[268] then
				_dispatchPc = 26
			else
				__v[256], __v[257], __v[258], __v[259] = __v[264], __v[265], __v[266], __v[267]
				_dispatchPc = 25
			end
		elseif _dispatchPc == 26 then
			__v[270] = (a0 + 24)
			__v[272], __v[273] = __v[218], 0
			__v[316], __v[317] = 0, 0
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			__v[318] = mread("ptr", __v[230])
			__v[320] = (__v[318] + (bit32.bxor(__v[316], 2147483648) - 2147483648) * 16)
			llvm_lifetime_start_p0(v0)
			__v[322] = mread("ptr", v47)
			__v[324], __v[325] = luaZ_read(__v[322], v0, 1, 0)
			__v[326] = (__v[324] == 0 and __v[325] == 0)
			if __v[326] then
				_dispatchPc = 29
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 28 then
			__v[328] = mread("ptr", a0)
			__v[330] = mread("ptr", __v[270])
			__v[332] = luaO_pushfstring(__v[328], _str_5, __v[330], _str_4)
			__v[334] = mread("ptr", a0)
			luaD_throw(__v[334], 3)
			_dispatchPc = 29
		elseif _dispatchPc == 29 then
			__v[336] = mread("u8", v0)
			llvm_lifetime_end_p0(v0)
			if __v[336] == 0 then
				_dispatchPc = 37
			elseif __v[336] == 1 then
				_dispatchPc = 34
			elseif __v[336] == 3 then
				_dispatchPc = 31
			elseif __v[336] == 4 then
				_dispatchPc = 30
			else
				_dispatchPc = 38
			end
		elseif _dispatchPc == 30 then
			__v[380] = LoadString(a0)
			mwrite("ptr", __v[320], __v[380])
			__v[382] = (__v[320] + 8)
			mwrite("u32", __v[382], 4)
			_dispatchPc = 39
		elseif _dispatchPc == 31 then
			llvm_lifetime_start_p0(v2)
			__v[362] = mread("ptr", v47)
			__v[364], __v[365] = luaZ_read(__v[362], v2, 8, 0)
			__v[366] = (__v[364] == 0 and __v[365] == 0)
			if __v[366] then
				_dispatchPc = 33
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 32 then
			__v[368] = mread("ptr", a0)
			__v[370] = mread("ptr", __v[270])
			__v[372] = luaO_pushfstring(__v[368], _str_5, __v[370], _str_4)
			__v[374] = mread("ptr", a0)
			luaD_throw(__v[374], 3)
			_dispatchPc = 33
		elseif _dispatchPc == 33 then
			__v[376] = mread("f64", v2)
			llvm_lifetime_end_p0(v2)
			mwrite("f64", __v[320], __v[376])
			__v[378] = (__v[320] + 8)
			mwrite("u32", __v[378], 3)
			_dispatchPc = 39
		elseif _dispatchPc == 34 then
			llvm_lifetime_start_p0(v1)
			__v[340] = mread("ptr", v47)
			__v[342], __v[343] = luaZ_read(__v[340], v1, 1, 0)
			__v[344] = (__v[342] == 0 and __v[343] == 0)
			if __v[344] then
				_dispatchPc = 36
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			__v[346] = mread("ptr", a0)
			__v[348] = mread("ptr", __v[270])
			__v[350] = luaO_pushfstring(__v[346], _str_5, __v[348], _str_4)
			__v[352] = mread("ptr", a0)
			luaD_throw(__v[352], 3)
			_dispatchPc = 36
		elseif _dispatchPc == 36 then
			__v[354] = mread("u8", v1)
			llvm_lifetime_end_p0(v1)
			__v[356] = (__v[354] ~= 0)
			__v[358] = (__v[356] and 1 or 0)
			mwrite("u32", __v[320], __v[358])
			__v[360] = (__v[320] + 8)
			mwrite("u32", __v[360], 1)
			_dispatchPc = 39
		elseif _dispatchPc == 37 then
			__v[338] = (__v[320] + 8)
			mwrite("u32", __v[338], 0)
			_dispatchPc = 39
		elseif _dispatchPc == 38 then
			__v[384] = mread("ptr", a0)
			__v[386] = mread("ptr", __v[270])
			__v[388] = luaO_pushfstring(__v[384], _str_5, __v[386], _str_9)
			__v[390] = mread("ptr", a0)
			luaD_throw(__v[390], 3)
			_dispatchPc = 39
		elseif _dispatchPc == 39 then
			__v[392], __v[393] = bit32.band(__v[316] + 1, 0xFFFFFFFF), bit32.band(__v[317] + 0 + (__v[316] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[394] = (__v[392] == __v[272] and __v[393] == __v[273])
			if __v[394] then
				_dispatchPc = 40
			else
				__v[316], __v[317] = __v[392], __v[393]
				_dispatchPc = 27
			end
		elseif _dispatchPc == 40 then
			__v[396] = LoadInt(a0)
			__v[398] = ((bit32.bxor(__v[396], 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
			__v[400] = mread("ptr", a0)
			if __v[398] then
				_dispatchPc = 42
			else
				_dispatchPc = 41
			end
		elseif _dispatchPc == 41 then
			__v[414] = luaM_toobig(__v[400])
			__v[416] = (v18 + 32)
			mwrite("ptr", __v[416], __v[414])
			__v[418] = (v18 + 88)
			mwrite("u32", __v[418], __v[396])
			_dispatchPc = 45
		elseif _dispatchPc == 42 then
			__v[402], __v[403] = __v[396], bit32.arshift(__v[396], 31)
			__v[404], __v[405] = _i64_shl(__v[402], __v[403], 3)
			__v[406] = luaM_realloc_(__v[400], 0, 0, 0, __v[404], __v[405])
			__v[408] = (v18 + 32)
			mwrite("ptr", __v[408], __v[406])
			__v[410] = (v18 + 88)
			mwrite("u32", __v[410], __v[396])
			__v[412] = ((bit32.bxor(__v[396], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[412] then
				_dispatchPc = 43
			else
				_dispatchPc = 45
			end
		elseif _dispatchPc == 43 then
			__v[420], __v[421] = __v[396], 0
			__v[422], __v[423] = _i64_shl(__v[420], __v[421], 3)
			llvm_memset_p0_i64(__v[406], 0, __v[422], __v[423], false)
			__v[424], __v[425] = __v[396], 0
			__v[426], __v[427] = 0, 0
			_dispatchPc = 44
		elseif _dispatchPc == 44 then
			__v[428] = mread("ptr", v40)
			__v[430] = LoadFunction(a0, __v[428])
			__v[432] = mread("ptr", __v[408])
			__v[434] = (__v[432] + (bit32.bxor(__v[426], 2147483648) - 2147483648) * 8)
			mwrite("ptr", __v[434], __v[430])
			__v[436], __v[437] = bit32.band(__v[426] + 1, 0xFFFFFFFF), bit32.band(__v[427] + 0 + (__v[426] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[438] = (__v[436] == __v[424] and __v[437] == __v[425])
			if __v[438] then
				_dispatchPc = 45
			else
				__v[426], __v[427] = __v[436], __v[437]
				_dispatchPc = 44
			end
		elseif _dispatchPc == 45 then
			__v[440] = LoadInt(a0)
			__v[442] = ((bit32.bxor(__v[440], 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
			__v[444] = mread("ptr", a0)
			if __v[442] then
				_dispatchPc = 47
			else
				_dispatchPc = 46
			end
		elseif _dispatchPc == 46 then
			__v[452] = luaM_toobig(__v[444])
			__v[454], __v[455] = __v[440], bit32.arshift(__v[440], 31)
			__v[456], __v[457] = _i64_shl(__v[454], __v[455], 2)
			__v[458], __v[459], __v[460] = __v[456], __v[457], __v[452]
			_dispatchPc = 48
		elseif _dispatchPc == 47 then
			__v[446], __v[447] = __v[440], bit32.arshift(__v[440], 31)
			__v[448], __v[449] = _i64_shl(__v[446], __v[447], 2)
			__v[450] = luaM_realloc_(__v[444], 0, 0, 0, __v[448], __v[449])
			__v[458], __v[459], __v[460] = __v[448], __v[449], __v[450]
			_dispatchPc = 48
		elseif _dispatchPc == 48 then
			__v[462] = (v18 + 40)
			mwrite("ptr", __v[462], __v[460])
			__v[464] = (v18 + 84)
			mwrite("u32", __v[464], __v[440])
			__v[466] = mread("ptr", v47)
			__v[468], __v[469] = luaZ_read(__v[466], __v[460], __v[458], __v[459])
			__v[470] = (__v[468] == 0 and __v[469] == 0)
			if __v[470] then
				_dispatchPc = 50
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 49 then
			__v[472] = mread("ptr", a0)
			__v[474] = (a0 + 24)
			__v[476] = mread("ptr", __v[474])
			__v[478] = luaO_pushfstring(__v[472], _str_5, __v[476], _str_4)
			__v[480] = mread("ptr", a0)
			luaD_throw(__v[480], 3)
			_dispatchPc = 50
		elseif _dispatchPc == 50 then
			__v[482] = LoadInt(a0)
			__v[484] = ((bit32.bxor(__v[482], 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
			__v[486] = mread("ptr", a0)
			if __v[484] then
				_dispatchPc = 52
			else
				_dispatchPc = 51
			end
		elseif _dispatchPc == 51 then
			__v[508] = luaM_toobig(__v[486])
			__v[510] = (v18 + 48)
			mwrite("ptr", __v[510], __v[508])
			__v[512] = (v18 + 92)
			mwrite("u32", __v[512], __v[482])
			_dispatchPc = 61
		elseif _dispatchPc == 52 then
			__v[488], __v[489] = __v[482], bit32.arshift(__v[482], 31)
			__v[490], __v[491] = _i64_shl(__v[488], __v[489], 4)
			__v[492] = luaM_realloc_(__v[486], 0, 0, 0, __v[490], __v[491])
			__v[494] = (v18 + 48)
			mwrite("ptr", __v[494], __v[492])
			__v[496] = (v18 + 92)
			mwrite("u32", __v[496], __v[482])
			__v[498] = ((bit32.bxor(__v[482], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[498] then
				_dispatchPc = 53
			else
				_dispatchPc = 61
			end
		elseif _dispatchPc == 53 then
			__v[500], __v[501] = __v[482], 0
			__v[502], __v[503] = bit32.band(__v[500], 3), bit32.band(__v[501], 0)
			__v[504] = (__v[482] < 4)
			if __v[504] then
				__v[540], __v[541] = 0, 0
				_dispatchPc = 57
			else
				_dispatchPc = 54
			end
		elseif _dispatchPc == 54 then
			__v[506], __v[507] = bit32.band(__v[500], 2147483644), bit32.band(__v[501], 0)
			__v[514], __v[515], __v[516], __v[517] = 0, 0, 0, 0
			_dispatchPc = 55
		elseif _dispatchPc == 55 then
			__v[518] = (__v[492] + (bit32.bxor(__v[514], 2147483648) - 2147483648) * 16)
			mwrite("ptr", __v[518], 0)
			__v[520] = (__v[492] + (bit32.bxor(__v[514], 2147483648) - 2147483648) * 16)
			__v[522] = (__v[520] + 16)
			mwrite("ptr", __v[522], 0)
			__v[524] = (__v[492] + (bit32.bxor(__v[514], 2147483648) - 2147483648) * 16)
			__v[526] = (__v[524] + 32)
			mwrite("ptr", __v[526], 0)
			__v[528] = (__v[492] + (bit32.bxor(__v[514], 2147483648) - 2147483648) * 16)
			__v[530] = (__v[528] + 48)
			mwrite("ptr", __v[530], 0)
			__v[532], __v[533] = bit32.band(__v[514] + 4, 0xFFFFFFFF), bit32.band(__v[515] + 0 + (__v[514] + 4 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[534], __v[535] = bit32.band(__v[516] + 4, 0xFFFFFFFF), bit32.band(__v[517] + 0 + (__v[516] + 4 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[536] = (__v[534] == __v[506] and __v[535] == __v[507])
			if __v[536] then
				_dispatchPc = 56
			else
				__v[514], __v[515], __v[516], __v[517] = __v[532], __v[533], __v[534], __v[535]
				_dispatchPc = 55
			end
		elseif _dispatchPc == 56 then
			__v[538] = (__v[502] == 0 and __v[503] == 0)
			if __v[538] then
				_dispatchPc = 59
			else
				__v[540], __v[541] = __v[532], __v[533]
				_dispatchPc = 57
			end
		elseif _dispatchPc == 57 then
			__v[542] = (__v[502] ~= 0 or __v[503] ~= 0)
			llvm_assume(__v[542])
			__v[544], __v[545], __v[546], __v[547] = __v[540], __v[541], 0, 0
			_dispatchPc = 58
		elseif _dispatchPc == 58 then
			__v[548] = (__v[492] + (bit32.bxor(__v[544], 2147483648) - 2147483648) * 16)
			mwrite("ptr", __v[548], 0)
			__v[550], __v[551] = bit32.band(__v[544] + 1, 0xFFFFFFFF), bit32.band(__v[545] + 0 + (__v[544] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[552], __v[553] = bit32.band(__v[546] + 1, 0xFFFFFFFF), bit32.band(__v[547] + 0 + (__v[546] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[554] = (__v[552] == __v[502] and __v[553] == __v[503])
			if __v[554] then
				_dispatchPc = 59
			else
				__v[544], __v[545], __v[546], __v[547] = __v[550], __v[551], __v[552], __v[553]
				_dispatchPc = 58
			end
		elseif _dispatchPc == 59 then
			__v[556], __v[557] = 0, 0
			_dispatchPc = 60
		elseif _dispatchPc == 60 then
			__v[558] = LoadString(a0)
			__v[560] = mread("ptr", __v[494])
			__v[562] = (__v[560] + (bit32.bxor(__v[556], 2147483648) - 2147483648) * 16)
			mwrite("ptr", __v[562], __v[558])
			__v[564] = LoadInt(a0)
			__v[566] = mread("ptr", __v[494])
			__v[568] = (__v[566] + (bit32.bxor(__v[556], 2147483648) - 2147483648) * 16)
			__v[570] = (__v[568] + 8)
			mwrite("u32", __v[570], __v[564])
			__v[572] = LoadInt(a0)
			__v[574] = mread("ptr", __v[494])
			__v[576] = (__v[574] + (bit32.bxor(__v[556], 2147483648) - 2147483648) * 16)
			__v[578] = (__v[576] + 12)
			mwrite("u32", __v[578], __v[572])
			__v[580], __v[581] = bit32.band(__v[556] + 1, 0xFFFFFFFF), bit32.band(__v[557] + 0 + (__v[556] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[582] = (__v[580] == __v[500] and __v[581] == __v[501])
			if __v[582] then
				_dispatchPc = 61
			else
				__v[556], __v[557] = __v[580], __v[581]
				_dispatchPc = 60
			end
		elseif _dispatchPc == 61 then
			__v[584] = LoadInt(a0)
			__v[586] = ((bit32.bxor(__v[584], 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
			__v[588] = mread("ptr", a0)
			if __v[586] then
				_dispatchPc = 63
			else
				_dispatchPc = 62
			end
		elseif _dispatchPc == 62 then
			__v[602] = luaM_toobig(__v[588])
			__v[604] = (v18 + 56)
			mwrite("ptr", __v[604], __v[602])
			__v[606] = (v18 + 72)
			mwrite("u32", __v[606], __v[584])
			_dispatchPc = 66
		elseif _dispatchPc == 63 then
			__v[590], __v[591] = __v[584], bit32.arshift(__v[584], 31)
			__v[592], __v[593] = _i64_shl(__v[590], __v[591], 3)
			__v[594] = luaM_realloc_(__v[588], 0, 0, 0, __v[592], __v[593])
			__v[596] = (v18 + 56)
			mwrite("ptr", __v[596], __v[594])
			__v[598] = (v18 + 72)
			mwrite("u32", __v[598], __v[584])
			__v[600] = ((bit32.bxor(__v[584], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[600] then
				_dispatchPc = 64
			else
				_dispatchPc = 66
			end
		elseif _dispatchPc == 64 then
			__v[608], __v[609] = __v[584], 0
			__v[610], __v[611] = _i64_shl(__v[608], __v[609], 3)
			llvm_memset_p0_i64(__v[594], 0, __v[610], __v[611], false)
			__v[612], __v[613] = 0, 0
			_dispatchPc = 65
		elseif _dispatchPc == 65 then
			__v[614] = LoadString(a0)
			__v[616] = mread("ptr", __v[596])
			__v[618] = (__v[616] + (bit32.bxor(__v[612], 2147483648) - 2147483648) * 8)
			mwrite("ptr", __v[618], __v[614])
			__v[620], __v[621] = bit32.band(__v[612] + 1, 0xFFFFFFFF), bit32.band(__v[613] + 0 + (__v[612] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[622] = (__v[620] == __v[608] and __v[621] == __v[609])
			if __v[622] then
				_dispatchPc = 66
			else
				__v[612], __v[613] = __v[620], __v[621]
				_dispatchPc = 65
			end
		elseif _dispatchPc == 66 then
			__v[624] = luaG_checkcode(v18)
			__v[626] = (__v[624] == 0)
			if __v[626] then
				_dispatchPc = 67
			else
				_dispatchPc = 68
			end
		elseif _dispatchPc == 67 then
			__v[628] = mread("ptr", a0)
			__v[630] = (a0 + 24)
			__v[632] = mread("ptr", __v[630])
			__v[634] = luaO_pushfstring(__v[628], _str_5, __v[632], _str_7)
			__v[636] = mread("ptr", a0)
			luaD_throw(__v[636], 3)
			_dispatchPc = 68
		elseif _dispatchPc == 68 then
			__v[638] = mread("ptr", a0)
			__v[640] = (__v[638] + 16)
			__v[642] = mread("ptr", __v[640])
			__v[644] = (__v[642] - 16)
			mwrite("ptr", __v[640], __v[644])
			__v[646] = (__v[638] + 96)
			__v[648] = mread("u16", __v[646])
			__v[650] = bit32.band((__v[648] + 65535), 65535)
			mwrite("u16", __v[646], __v[650])
			return v18
		end
	end
end
_functab[562] = LoadFunction
mwrite("u32", _mfunctab + 1920, 562)

-- void (ptr)
function luaU_header(a0: ptr): unknown
	local v0: ptr
	mwrite("u32", a0, 1635077147)
	v0 = (a0 + 4)
	do local t1, p1 = {81, 0, 1, 4, 8, 4, 8, 0}, v0 mwrite("u8", p1 + 0, t1[1]) mwrite("u8", p1 + 1, t1[2]) mwrite("u8", p1 + 2, t1[3]) mwrite("u8", p1 + 3, t1[4]) mwrite("u8", p1 + 4, t1[5]) mwrite("u8", p1 + 5, t1[6]) mwrite("u8", p1 + 6, t1[7]) mwrite("u8", p1 + 7, t1[8]) end
	return
end
_functab[310] = luaU_header
mwrite("u32", _mfunctab + 1924, 310)

-- ptr (ptr)
function LoadString(a0: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: boolean, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10lo: number, v10hi: number, v11: boolean, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16lo: number, v16hi: number, v17: ptr, v18lo: number, v18hi: number, v19: boolean, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26lo: number, v26hi: number, v27lo: number, v27hi: number, v28: ptr, v29: ptr
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 8
	llvm_lifetime_start_p0(v0)
	v1 = (a0 + 8)
	v2 = mread("ptr", v1)
	v3lo, v3hi = luaZ_read(v2, v0, 8, 0)
	v4 = (v3lo == 0 and v3hi == 0)
	if v4 then
	else
		v5 = mread("ptr", a0)
		v6 = (a0 + 24)
		v7 = mread("ptr", v6)
		v8 = luaO_pushfstring(v5, _str_5, v7, _str_4)
		v9 = mread("ptr", a0)
		luaD_throw(v9, 3)
	end
	v10lo, v10hi = mread("u32", v0), mread("u32", (v0 + 4))
	v11 = (v10lo == 0 and v10hi == 0)
	if v11 then
		v29 = 0
	else
		v12 = mread("ptr", a0)
		v13 = (a0 + 16)
		v14 = mread("ptr", v13)
		v15 = luaZ_openspace(v12, v14, v10lo, v10hi)
		v16lo, v16hi = mread("u32", v0), mread("u32", (v0 + 4))
		v17 = mread("ptr", v1)
		v18lo, v18hi = luaZ_read(v17, v15, v16lo, v16hi)
		v19 = (v18lo == 0 and v18hi == 0)
		if v19 then
		else
			v20 = mread("ptr", a0)
			v21 = (a0 + 24)
			v22 = mread("ptr", v21)
			v23 = luaO_pushfstring(v20, _str_5, v22, _str_4)
			v24 = mread("ptr", a0)
			luaD_throw(v24, 3)
		end
		v25 = mread("ptr", a0)
		v26lo, v26hi = mread("u32", v0), mread("u32", (v0 + 4))
		v27lo, v27hi = bit32.band(v26lo + 4294967295, 0xFFFFFFFF), bit32.band(v26hi + 4294967295 + (v26lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
		v28 = luaS_newlstr(v25, v15, v27lo, v27hi)
		v29 = v28
	end
	llvm_lifetime_end_p0(v0)
	return v29
end
_functab[564] = LoadString
mwrite("u32", _mfunctab + 1928, 564)

-- i32 (ptr)
function LoadInt(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: boolean, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: number, v11: boolean, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: number, v18: number
	_msp += (-_msp) % 4
	v0 = _msp
	_msp += 4
	llvm_lifetime_start_p0(v0)
	v1 = (a0 + 8)
	v2 = mread("ptr", v1)
	v3lo, v3hi = luaZ_read(v2, v0, 4, 0)
	v4 = (v3lo == 0 and v3hi == 0)
	if v4 then
	else
		v5 = mread("ptr", a0)
		v6 = (a0 + 24)
		v7 = mread("ptr", v6)
		v8 = luaO_pushfstring(v5, _str_5, v7, _str_4)
		v9 = mread("ptr", a0)
		luaD_throw(v9, 3)
	end
	v10 = mread("u32", v0)
	v11 = ((bit32.bxor(v10, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
	if v11 then
		v12 = mread("ptr", a0)
		v13 = (a0 + 24)
		v14 = mread("ptr", v13)
		v15 = luaO_pushfstring(v12, _str_5, v14, _str_8)
		v16 = mread("ptr", a0)
		luaD_throw(v16, 3)
		v17 = mread("u32", v0)
		v18 = v17
	else
		v18 = v10
	end
	llvm_lifetime_end_p0(v0)
	return v18
end
_functab[565] = LoadInt
mwrite("u32", _mfunctab + 1932, 565)

mwrite("u8", _str_1 + 0, 98)
mwrite("u8", _str_1 + 1, 105)
mwrite("u8", _str_1 + 2, 110)
mwrite("u8", _str_1 + 3, 97)
mwrite("u8", _str_1 + 4, 114)
mwrite("u8", _str_1 + 5, 121)
mwrite("u8", _str_1 + 6, 32)
mwrite("u8", _str_1 + 7, 115)
mwrite("u8", _str_1 + 8, 116)
mwrite("u8", _str_1 + 9, 114)
mwrite("u8", _str_1 + 10, 105)
mwrite("u8", _str_1 + 11, 110)
mwrite("u8", _str_1 + 12, 103)
mwrite("u8", _str_2 + 0, 61)
mwrite("u8", _str_2 + 1, 63)
mwrite("u8", _str_3 + 0, 98)
mwrite("u8", _str_3 + 1, 97)
mwrite("u8", _str_3 + 2, 100)
mwrite("u8", _str_3 + 3, 32)
mwrite("u8", _str_3 + 4, 104)
mwrite("u8", _str_3 + 5, 101)
mwrite("u8", _str_3 + 6, 97)
mwrite("u8", _str_3 + 7, 100)
mwrite("u8", _str_3 + 8, 101)
mwrite("u8", _str_3 + 9, 114)
mwrite("u8", _str_4 + 0, 117)
mwrite("u8", _str_4 + 1, 110)
mwrite("u8", _str_4 + 2, 101)
mwrite("u8", _str_4 + 3, 120)
mwrite("u8", _str_4 + 4, 112)
mwrite("u8", _str_4 + 5, 101)
mwrite("u8", _str_4 + 6, 99)
mwrite("u8", _str_4 + 7, 116)
mwrite("u8", _str_4 + 8, 101)
mwrite("u8", _str_4 + 9, 100)
mwrite("u8", _str_4 + 10, 32)
mwrite("u8", _str_4 + 11, 101)
mwrite("u8", _str_4 + 12, 110)
mwrite("u8", _str_4 + 13, 100)
mwrite("u8", _str_5 + 0, 37)
mwrite("u8", _str_5 + 1, 115)
mwrite("u8", _str_5 + 2, 58)
mwrite("u8", _str_5 + 3, 32)
mwrite("u8", _str_5 + 4, 37)
mwrite("u8", _str_5 + 5, 115)
mwrite("u8", _str_5 + 6, 32)
mwrite("u8", _str_5 + 7, 105)
mwrite("u8", _str_5 + 8, 110)
mwrite("u8", _str_5 + 9, 32)
mwrite("u8", _str_5 + 10, 112)
mwrite("u8", _str_5 + 11, 114)
mwrite("u8", _str_5 + 12, 101)
mwrite("u8", _str_5 + 13, 99)
mwrite("u8", _str_5 + 14, 111)
mwrite("u8", _str_5 + 15, 109)
mwrite("u8", _str_5 + 16, 112)
mwrite("u8", _str_5 + 17, 105)
mwrite("u8", _str_5 + 18, 108)
mwrite("u8", _str_5 + 19, 101)
mwrite("u8", _str_5 + 20, 100)
mwrite("u8", _str_5 + 21, 32)
mwrite("u8", _str_5 + 22, 99)
mwrite("u8", _str_5 + 23, 104)
mwrite("u8", _str_5 + 24, 117)
mwrite("u8", _str_5 + 25, 110)
mwrite("u8", _str_5 + 26, 107)
mwrite("u8", _str_6 + 0, 99)
mwrite("u8", _str_6 + 1, 111)
mwrite("u8", _str_6 + 2, 100)
mwrite("u8", _str_6 + 3, 101)
mwrite("u8", _str_6 + 4, 32)
mwrite("u8", _str_6 + 5, 116)
mwrite("u8", _str_6 + 6, 111)
mwrite("u8", _str_6 + 7, 111)
mwrite("u8", _str_6 + 8, 32)
mwrite("u8", _str_6 + 9, 100)
mwrite("u8", _str_6 + 10, 101)
mwrite("u8", _str_6 + 11, 101)
mwrite("u8", _str_6 + 12, 112)
mwrite("u8", _str_7 + 0, 98)
mwrite("u8", _str_7 + 1, 97)
mwrite("u8", _str_7 + 2, 100)
mwrite("u8", _str_7 + 3, 32)
mwrite("u8", _str_7 + 4, 99)
mwrite("u8", _str_7 + 5, 111)
mwrite("u8", _str_7 + 6, 100)
mwrite("u8", _str_7 + 7, 101)
mwrite("u8", _str_8 + 0, 98)
mwrite("u8", _str_8 + 1, 97)
mwrite("u8", _str_8 + 2, 100)
mwrite("u8", _str_8 + 3, 32)
mwrite("u8", _str_8 + 4, 105)
mwrite("u8", _str_8 + 5, 110)
mwrite("u8", _str_8 + 6, 116)
mwrite("u8", _str_8 + 7, 101)
mwrite("u8", _str_8 + 8, 103)
mwrite("u8", _str_8 + 9, 101)
mwrite("u8", _str_8 + 10, 114)
mwrite("u8", _str_9 + 0, 98)
mwrite("u8", _str_9 + 1, 97)
mwrite("u8", _str_9 + 2, 100)
mwrite("u8", _str_9 + 3, 32)
mwrite("u8", _str_9 + 4, 99)
mwrite("u8", _str_9 + 5, 111)
mwrite("u8", _str_9 + 6, 110)
mwrite("u8", _str_9 + 7, 115)
mwrite("u8", _str_9 + 8, 116)
mwrite("u8", _str_9 + 9, 97)
mwrite("u8", _str_9 + 10, 110)
mwrite("u8", _str_9 + 11, 116)
