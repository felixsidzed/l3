--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 12183
local _str_1 = _mglobals + 12204
local progname = _mglobals + 12232
local listing = _mglobals + 12240
local output = _mglobals + 12248
local _str_6 = _mglobals + 12256
local dumping = _mglobals + 12276
local stripping = _mglobals + 12277
local Output = _mglobals + 12278
local _str_10 = _mglobals + 12287
local _str_11 = _mglobals + 12295
local _str_12 = _mglobals + 12305
local _str_13 = _mglobals + 12346
local _str_14 = _mglobals + 12351
local _str_15 = _mglobals + 12381
local _str_16 = _mglobals + 12389
local _str_17 = _mglobals + 12664
local _str_18 = _mglobals + 12685
local _str_19 = _mglobals + 12688
local _str_20 = _mglobals + 12693
local _str_21 = _mglobals + 12699
local _str_22 = _mglobals + 12705
local _str_23 = _mglobals + 12713

-- i32 (i32, ptr)
function main(a0: number, a1: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: boolean, v5: number, v6: boolean, v7: number, v8: number, v9: number, v10lo: number, v10hi: number, v11: ptr, v12: ptr, v13: number, v14: boolean, v15: ptr, v16: number, v17: ptr, v18: number, v19: boolean, v20: number, v21: boolean, v22: number, v23: number, v24: ptr, v25: number, v26: boolean, v27: number, v28: ptr, v29: number, v30: boolean, v31: number, v32lo: number, v32hi: number, v33: ptr, v34: ptr, v35: boolean, v36: number, v37: ptr, v38: number, v39: boolean, v40: ptr, v41: number, v42: boolean, v43: ptr, v44: number, v45: boolean, v46: ptr, v47: number, v48: boolean, v49: number, v50: number, v51: number, v52: number, v53: number, v54: boolean, v55: number, v56: number, v57: number, v58: boolean, v59: boolean, v60: boolean, v61: boolean, v62: number, v63lo: number, v63hi: number, v64: ptr, v65: number, v66: boolean, v67: number, v68: number, v69: boolean, v70: number, v71lo: number, v71hi: number, v72: ptr, v73: boolean, v74: ptr, v75: boolean, v76: ptr, v77: number, v78: boolean, v79: ptr
	local __PC = 0
	while true do
		if __PC == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 16
			llvm_lifetime_start_p0(v0)
			v1 = mread("ptr", a1)
			v2 = (v1 == 0)
			if v2 then
				__PC = 3
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v3 = mread("u8", v1)
			v4 = (v3 == 0)
			if v4 then
				__PC = 3
			else
				__PC = 2
			end
		elseif __PC == 2 then
			mwrite("ptr", progname, v1)
			__PC = 3
		elseif __PC == 3 then
			v5 = mread("u32", listing)
			v6 = (bit32.arshift(bit32.lshift(a0, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(1, 32 - 32), 32 - 32))
			if v6 then
				v7, v8, v9 = 0, 1, v5
				__PC = 4
			else
				v55, v56, v57 = v5, 1, 0
				__PC = 23
			end
		elseif __PC == 4 then
			v10lo, v10hi = bit32.arshift(bit32.lshift(v8, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v8, 32 - 32), 32 - 32), 31)
			v11 = (a1 + bit32.arshift(bit32.lshift(v10lo, 32 - 32), 32 - 32) * 8)
			v12 = mread("ptr", v11)
			v13 = mread("u8", v12)
			v14 = (v13 == 45)
			if v14 then
				__PC = 5
			else
				v55, v56, v57 = v9, v8, v7
				__PC = 23
			end
		elseif __PC == 5 then
			v15 = (v12 + 1)
			v16 = mread("u8", v15)
			if v16 == 45 then
				__PC = 21
			elseif v16 == 0 then
				v55, v56, v57 = v9, v8, v7
				__PC = 23
			elseif v16 == 108 then
				__PC = 18
			elseif v16 == 111 then
				__PC = 12
			elseif v16 == 112 then
				__PC = 10
			elseif v16 == 115 then
				__PC = 8
			elseif v16 == 118 then
				__PC = 6
			else
				__PC = 36
			end
		elseif __PC == 6 then
			v46 = (v12 + 2)
			v47 = mread("u8", v46)
			v48 = (v47 == 0)
			if v48 then
				__PC = 7
			else
				__PC = 36
			end
		elseif __PC == 7 then
			v49 = bit32.band((v7 + 1), 4294967295)
			v50, v51, v52 = v9, v8, v49
			__PC = 20
		elseif __PC == 8 then
			v43 = (v12 + 2)
			v44 = mread("u8", v43)
			v45 = (v44 == 0)
			if v45 then
				__PC = 9
			else
				__PC = 36
			end
		elseif __PC == 9 then
			mwrite("u8", stripping, (true and 1 or 0))
			v50, v51, v52 = v9, v8, v7
			__PC = 20
		elseif __PC == 10 then
			v40 = (v12 + 2)
			v41 = mread("u8", v40)
			v42 = (v41 == 0)
			if v42 then
				__PC = 11
			else
				__PC = 36
			end
		elseif __PC == 11 then
			mwrite("u8", dumping, (true and 1 or 0))
			v50, v51, v52 = v9, v8, v7
			__PC = 20
		elseif __PC == 12 then
			v28 = (v12 + 2)
			v29 = mread("u8", v28)
			v30 = (v29 == 0)
			if v30 then
				__PC = 13
			else
				__PC = 36
			end
		elseif __PC == 13 then
			v31 = bit32.band((v8 + 1), 4294967295)
			v32lo, v32hi = bit32.arshift(bit32.lshift(v31, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v31, 32 - 32), 32 - 32), 31)
			v33 = (a1 + bit32.arshift(bit32.lshift(v32lo, 32 - 32), 32 - 32) * 8)
			v34 = mread("ptr", v33)
			mwrite("ptr", output, v34)
			v35 = (v34 == 0)
			if v35 then
				__PC = 17
			else
				__PC = 14
			end
		elseif __PC == 14 then
			v36 = mread("u8", v34)
			if v36 == 0 then
				__PC = 17
			elseif v36 == 45 then
				__PC = 15
			else
				v50, v51, v52 = v9, v31, v7
				__PC = 20
			end
		elseif __PC == 15 then
			v37 = (v34 + 1)
			v38 = mread("u8", v37)
			v39 = (v38 == 0)
			if v39 then
				__PC = 16
			else
				v50, v51, v52 = v9, v31, v7
				__PC = 20
			end
		elseif __PC == 16 then
			mwrite("ptr", output, 0)
			v50, v51, v52 = v9, v31, v7
			__PC = 20
		elseif __PC == 17 then
			usage(_str_6)
			--   unreachable
		elseif __PC == 18 then
			v24 = (v12 + 2)
			v25 = mread("u8", v24)
			v26 = (v25 == 0)
			if v26 then
				__PC = 19
			else
				__PC = 36
			end
		elseif __PC == 19 then
			v27 = bit32.band((v9 + 1), 4294967295)
			mwrite("u32", listing, v27)
			v50, v51, v52 = v27, v8, v7
			__PC = 20
		elseif __PC == 20 then
			v53 = bit32.band((v51 + 1), 4294967295)
			v54 = (bit32.arshift(bit32.lshift(v53, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(a0, 32 - 32), 32 - 32))
			if v54 then
				v7, v8, v9 = v52, v53, v50
				__PC = 4
			else
				v55, v56, v57 = v50, v53, v52
				__PC = 23
			end
		elseif __PC == 21 then
			v17 = (v12 + 2)
			v18 = mread("u8", v17)
			v19 = (v18 == 0)
			if v19 then
				__PC = 22
			else
				__PC = 36
			end
		elseif __PC == 22 then
			v20 = bit32.band((v8 + 1), 4294967295)
			v21 = (v7 == 0)
			v22 = bit32.band((v7 + 1), 4294967295)
			v23 = (if v21 then 0 else v22)
			v55, v56, v57 = v9, v20, v23
			__PC = 23
		elseif __PC == 23 then
			v58 = (v56 == a0)
			if v58 then
				__PC = 24
			else
				v65 = v56
				__PC = 26
			end
		elseif __PC == 24 then
			v59 = (v55 ~= 0)
			v60 = (mread("u8", dumping) ~= 0)
			v61 = (if v59 then true else v60)
			if v61 then
				__PC = 25
			else
				v65 = a0
				__PC = 26
			end
		elseif __PC == 25 then
			mwrite("u8", dumping, (true and 1 or 0))
			v62 = bit32.band((a0 + 4294967295), 4294967295)
			v63lo, v63hi = bit32.arshift(bit32.lshift(v62, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v62, 32 - 32), 32 - 32), 31)
			v64 = (a1 + bit32.arshift(bit32.lshift(v63lo, 32 - 32), 32 - 32) * 8)
			mwrite("ptr", v64, Output)
			v65 = v62
			__PC = 26
		elseif __PC == 26 then
			v66 = (v57 == 0)
			if v66 then
				__PC = 29
			else
				__PC = 27
			end
		elseif __PC == 27 then
			v67 = printf(_str_10, _str_11, _str_12)
			v68 = bit32.band((a0 + 4294967295), 4294967295)
			v69 = (v57 == v68)
			if v69 then
				__PC = 28
			else
				__PC = 29
			end
		elseif __PC == 28 then
			exit(0)
			--   unreachable
		elseif __PC == 29 then
			v70 = bit32.band((a0 - v65), 4294967295)
			v71lo, v71hi = bit32.arshift(bit32.lshift(v65, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v65, 32 - 32), 32 - 32), 31)
			v72 = (a1 + bit32.arshift(bit32.lshift(v71lo, 32 - 32), 32 - 32) * 8)
			v73 = (bit32.arshift(bit32.lshift(v70, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(1, 32 - 32), 32 - 32))
			if v73 then
				__PC = 35
			else
				__PC = 30
			end
		elseif __PC == 30 then
			v74 = luaL_newstate()
			v75 = (v74 == 0)
			if v75 then
				__PC = 34
			else
				__PC = 31
			end
		elseif __PC == 31 then
			mwrite("u32", v0, v70)
			v76 = (v0 + 8)
			mwrite("ptr", v76, v72)
			v77 = lua_cpcall(v74, 483, v0)
			v78 = (v77 == 0)
			if v78 then
				__PC = 33
			else
				__PC = 32
			end
		elseif __PC == 32 then
			v79 = lua_tolstring(v74, 4294967295, 0)
			fatal(v79)
			--   unreachable
		elseif __PC == 33 then
			lua_close(v74)
			llvm_lifetime_end_p0(v0)
			return 0
		elseif __PC == 34 then
			fatal(_str_1)
			--   unreachable
		elseif __PC == 35 then
			usage(_str)
			--   unreachable
		elseif __PC == 36 then
			usage(v12)
			--   unreachable
		end
	end
end
_functab[480] = main
mwrite("u32", _mfunctab + 1916, 480)

-- void (ptr)
function usage(a0: ptr): unknown
	local v0: number, v1: boolean, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: ptr, v7: ptr, v8: number
	v0 = mread("u8", a0)
	v1 = (v0 == 45)
	v2 = mread("ptr", stderr)
	v3 = mread("ptr", progname)
	v4 = (if v1 then _str_14 else _str_15)
	v5 = fprintf(v2, v4, v3, a0)
	v6 = mread("ptr", stderr)
	v7 = mread("ptr", progname)
	v8 = fprintf(v6, _str_16, v7, Output)
	exit(1)
	--   unreachable
end
_functab[481] = usage
mwrite("u32", _mfunctab + 1920, 481)

-- void (ptr)
function fatal(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: number
	v0 = mread("ptr", stderr)
	v1 = mread("ptr", progname)
	v2 = fprintf(v0, _str_15, v1, a0)
	exit(1)
	--   unreachable
end
_functab[482] = fatal
mwrite("u32", _mfunctab + 1924, 482)

-- i32 (ptr)
function pmain(a0: ptr): number
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4: number, v5: boolean, v6: boolean, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: boolean, v10lo: number, v10hi: number, v11: ptr, v12: ptr, v13: number, v14: boolean, v15: ptr, v16: number, v17: boolean, v18: ptr, v19: ptr, v20: number, v21: boolean, v22: ptr, v23: boolean, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37lo: number, v37hi: number, v38lo: number, v38hi: number, v39lo: number, v39hi: number, v40: boolean, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: number, v48: number, v49: boolean, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: ptr, v57lo: number, v57hi: number, v58lo: number, v58hi: number, v59: ptr, v60: ptr, v61: ptr, v62lo: number, v62hi: number, v63lo: number, v63hi: number, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69: number, v70lo: number, v70hi: number, v71lo: number, v71hi: number, v72: ptr, v73lo: number, v73hi: number, v74: boolean, v75lo: number, v75hi: number, v76lo: number, v76hi: number, v77lo: number, v77hi: number, v78lo: number, v78hi: number, v79: ptr, v80: ptr, v81: ptr, v82: ptr, v83: ptr, v84: number, v85: number, v86: number, v87: ptr, v88: ptr, v89lo: number, v89hi: number, v90: ptr, v91: ptr, v92: ptr, v93: ptr, v94: ptr, v95: number, v96: number, v97: number, v98: ptr, v99: ptr
	local __v = {}
	local __PC = 0
	while true do
		if __PC == 0 then
			v0 = lua_touserdata(a0, 1)
			v1 = mread("u32", v0)
			v2 = (v0 + 8)
			v3 = mread("ptr", v2)
			v4 = lua_checkstack(a0, v1)
			v5 = (v4 == 0)
			if v5 then
				__PC = 34
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v6 = (bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			if v6 then
				__PC = 2
			else
				__PC = 9
			end
		elseif __PC == 2 then
			v7lo, v7hi = v1, 0
			v10lo, v10hi = 0, 0
			__PC = 3
		elseif __PC == 3 then
			v11 = (v3 + bit32.arshift(bit32.lshift(v10lo, 32 - 32), 32 - 32) * 8)
			v12 = mread("ptr", v11)
			v13 = mread("u8", v12)
			v14 = (v13 == 45)
			if v14 then
				__PC = 4
			else
				v19 = v12
				__PC = 5
			end
		elseif __PC == 4 then
			v15 = (v12 + 1)
			v16 = mread("u8", v15)
			v17 = (v16 == 0)
			v18 = (if v17 then 0 else v12)
			v19 = v18
			__PC = 5
		elseif __PC == 5 then
			v20 = luaL_loadfile(a0, v19)
			v21 = (v20 == 0)
			if v21 then
				__PC = 7
			else
				__PC = 6
			end
		elseif __PC == 6 then
			v22 = lua_tolstring(a0, 4294967295, 0)
			fatal(v22)
			--   unreachable
		elseif __PC == 7 then
			v8lo, v8hi = bit32.band(v10lo + 1, 0xFFFFFFFF), bit32.band(v10hi + 0 + (v10lo + 1 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			v9 = (v8lo == v7lo and v8hi == v7hi)
			if v9 then
				__PC = 8
			else
				v10lo, v10hi = v8lo, v8hi
				__PC = 3
			end
		elseif __PC == 8 then
			v23 = (v1 == 1)
			if v23 then
				__PC = 20
			else
				__PC = 9
			end
		elseif __PC == 9 then
			v30 = luaF_newproto(a0)
			v31 = (a0 + 16)
			v32 = mread("ptr", v31)
			mwrite("ptr", v32, v30)
			v33 = (v32 + 8)
			mwrite("u32", v33, 9)
			v34 = (a0 + 56)
			v35 = mread("ptr", v34)
			v36 = mread("ptr", v31)
			v37lo, v37hi = v35, 0
			v38lo, v38hi = v36, 0
			v39lo, v39hi = bit32.band(v37lo - v38lo, 0xFFFFFFFF), bit32.band(v37hi - v38hi - (v37lo < v38lo and 1 or 0), 0xFFFFFFFF)
			v40 = (bit32.bxor(v39hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v39hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v39lo < 17))
			if v40 then
				__PC = 10
			else
				v42 = v36
				__PC = 11
			end
		elseif __PC == 10 then
			luaD_growstack(a0, 1)
			v41 = mread("ptr", v31)
			v42 = v41
			__PC = 11
		elseif __PC == 11 then
			v43 = (v42 + 16)
			mwrite("ptr", v31, v43)
			v44 = luaS_newlstr(a0, _str_22, 7, 0)
			v45 = (v30 + 64)
			mwrite("ptr", v45, v44)
			v46 = (v30 + 115)
			mwrite("u8", v46, 1)
			v47 = bit32.band(bit32.lshift(v1, 1), 4294967295)
			v48 = bit32.bor(v47, 1)
			v49 = (bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(4294967294, 32 - 32), 32 - 32))
			if v49 then
				__PC = 13
			else
				__PC = 12
			end
		elseif __PC == 12 then
			v50 = luaM_toobig(a0)
			v51 = (v30 + 24)
			mwrite("ptr", v51, v50)
			v52 = (v30 + 80)
			mwrite("u32", v52, v48)
			v53 = luaM_toobig(a0)
			v54 = (v30 + 32)
			mwrite("ptr", v54, v53)
			v55 = (v30 + 88)
			mwrite("u32", v55, v1)
			v56 = mread("ptr", v51)
			__v[240], __v[242], __v[243] = v56, 0, 0
			__PC = 19
		elseif __PC == 13 then
			v57lo, v57hi = bit32.arshift(bit32.lshift(v48, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v48, 32 - 32), 32 - 32), 31)
			v58lo, v58hi = _i64_shl(v57lo, v57hi, 2)
			v59 = luaM_realloc_(a0, 0, 0, 0, v58lo, v58hi)
			v60 = (v30 + 24)
			mwrite("ptr", v60, v59)
			v61 = (v30 + 80)
			mwrite("u32", v61, v48)
			v62lo, v62hi = bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v1, 32 - 32), 32 - 32), 31)
			v63lo, v63hi = _i64_shl(v62lo, v62hi, 3)
			v64 = luaM_realloc_(a0, 0, 0, 0, v63lo, v63hi)
			v65 = (v30 + 32)
			mwrite("ptr", v65, v64)
			v66 = (v30 + 88)
			mwrite("u32", v66, v1)
			v67 = mread("ptr", v60)
			if v6 then
				__PC = 14
			else
				__v[240], __v[242], __v[243] = v67, 0, 0
				__PC = 19
			end
		elseif __PC == 14 then
			v68 = mread("ptr", v31)
			v69 = bit32.bxor(v1, 4294967295)
			v70lo, v70hi = bit32.arshift(bit32.lshift(v69, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v69, 32 - 32), 32 - 32), 31)
			v71lo, v71hi = v1, 0
			v72 = (v68 + bit32.arshift(bit32.lshift(v70lo, 32 - 32), 32 - 32) * 16)
			v73lo, v73hi = bit32.band(v71lo, 1), bit32.band(v71hi, 0)
			v74 = (v1 == 1)
			if v74 then
				__v[212], __v[213], __v[214], __v[215] = 0, 0, 0, 0
				__PC = 18
			else
				__PC = 15
			end
		elseif __PC == 15 then
			v75lo, v75hi = bit32.band(v71lo, 2147483646), bit32.band(v71hi, 0)
			v76lo, v76hi, v77lo, v77hi, v78lo, v78hi = 0, 0, 0, 0, 0, 0
			__PC = 16
		elseif __PC == 16 then
			v79 = (v72 + bit32.arshift(bit32.lshift(v77lo, 32 - 32), 32 - 32) * 16)
			v80 = mread("ptr", v79)
			v81 = (v80 + 32)
			v82 = mread("ptr", v81)
			v83 = (v64 + bit32.arshift(bit32.lshift(v77lo, 32 - 32), 32 - 32) * 8)
			mwrite("ptr", v83, v82)
			v84 = bit32.band(v77lo, 4294967295)
			v85 = bit32.band(bit32.lshift(v84, 14), 4294967295)
			v86 = bit32.bor(v85, 36)
			v87 = (v67 + bit32.arshift(bit32.lshift(v76lo, 32 - 32), 32 - 32) * 4)
			mwrite("u32", v87, v86)
			v88 = (v87 + 4)
			mwrite("u32", v88, 8405020)
			v89lo, v89hi = bit32.bor(v77lo, 1), bit32.bor(v77hi, 0)
			v90 = (v72 + bit32.arshift(bit32.lshift(v89lo, 32 - 32), 32 - 32) * 16)
			v91 = mread("ptr", v90)
			v92 = (v91 + 32)
			v93 = mread("ptr", v92)
			v94 = (v64 + bit32.arshift(bit32.lshift(v89lo, 32 - 32), 32 - 32) * 8)
			mwrite("ptr", v94, v93)
			v95 = bit32.band(v89lo, 4294967295)
			v96 = bit32.band(bit32.lshift(v95, 14), 4294967295)
			v97 = bit32.bor(v96, 36)
			v98 = (v67 + bit32.arshift(bit32.lshift(v76lo, 32 - 32), 32 - 32) * 4)
			v99 = (v98 + 8)
			mwrite("u32", v99, v97)
			__v[200], __v[201] = bit32.band(v76lo + 4, 0xFFFFFFFF), bit32.band(v76hi + 0 + (v76lo + 4 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[202] = (v98 + 12)
			mwrite("u32", __v[202], 8405020)
			__v[204], __v[205] = bit32.band(v77lo + 2, 0xFFFFFFFF), bit32.band(v77hi + 0 + (v77lo + 2 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[206], __v[207] = bit32.band(v78lo + 2, 0xFFFFFFFF), bit32.band(v78hi + 0 + (v78lo + 2 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[208] = (__v[206] == v75lo and __v[207] == v75hi)
			if __v[208] then
				__PC = 17
			else
				v76lo, v76hi, v77lo, v77hi, v78lo, v78hi = __v[200], __v[201], __v[204], __v[205], __v[206], __v[207]
				__PC = 16
			end
		elseif __PC == 17 then
			__v[210] = (v73lo == 0 and v73hi == 0)
			if __v[210] then
				__v[240], __v[242], __v[243] = v67, __v[200], __v[201]
				__PC = 19
			else
				__v[212], __v[213], __v[214], __v[215] = __v[200], __v[201], __v[204], __v[205]
				__PC = 18
			end
		elseif __PC == 18 then
			__v[216] = (bit32.band(v1, 1) ~= 0)
			llvm_assume(__v[216])
			__v[218] = (v72 + bit32.arshift(bit32.lshift(__v[214], 32 - 32), 32 - 32) * 16)
			__v[220] = mread("ptr", __v[218])
			__v[222] = (__v[220] + 32)
			__v[224] = mread("ptr", __v[222])
			__v[226] = (v64 + bit32.arshift(bit32.lshift(__v[214], 32 - 32), 32 - 32) * 8)
			mwrite("ptr", __v[226], __v[224])
			__v[228] = bit32.band(__v[214], 4294967295)
			__v[230] = bit32.band(bit32.lshift(__v[228], 14), 4294967295)
			__v[232] = bit32.bor(__v[230], 36)
			__v[234] = (v67 + bit32.arshift(bit32.lshift(__v[212], 32 - 32), 32 - 32) * 4)
			mwrite("u32", __v[234], __v[232])
			__v[236], __v[237] = bit32.band(__v[212] + 2, 0xFFFFFFFF), bit32.band(__v[213] + 0 + (__v[212] + 2 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			__v[238] = (__v[234] + 4)
			mwrite("u32", __v[238], 8405020)
			__v[240], __v[242], __v[243] = v67, __v[236], __v[237]
			__PC = 19
		elseif __PC == 19 then
			__v[244] = (__v[240] + bit32.arshift(bit32.lshift(__v[242], 32 - 32), 32 - 32) * 4)
			mwrite("u32", __v[244], 8388638)
			__v[246] = v30
			__PC = 21
		elseif __PC == 20 then
			v24 = (a0 + 16)
			v25 = mread("ptr", v24)
			v26 = (v25 - 16)
			v27 = mread("ptr", v26)
			v28 = (v27 + 32)
			v29 = mread("ptr", v28)
			__v[246] = v29
			__PC = 21
		elseif __PC == 21 then
			__v[248] = mread("u32", listing)
			__v[250] = (__v[248] == 0)
			if __v[250] then
				__PC = 23
			else
				__PC = 22
			end
		elseif __PC == 22 then
			__v[252] = (bit32.arshift(bit32.lshift(__v[248], 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(1, 32 - 32), 32 - 32))
			__v[254] = (__v[252] and 1 or 0)
			luaU_print(__v[246], __v[254])
			__PC = 23
		elseif __PC == 23 then
			__v[256] = (mread("u8", dumping) ~= 0)
			if __v[256] then
				__PC = 33
			else
				__PC = 24
			end
		elseif __PC == 24 then
			__v[258] = mread("ptr", output)
			__v[260] = (__v[258] == 0)
			if __v[260] then
				__PC = 26
			else
				__PC = 25
			end
		elseif __PC == 25 then
			__v[264] = fopen(__v[258], _str_18)
			__v[266] = __v[264]
			__PC = 27
		elseif __PC == 26 then
			__v[262] = mread("ptr", stdout)
			__v[266] = __v[262]
			__PC = 27
		elseif __PC == 27 then
			__v[268] = (__v[266] == 0)
			if __v[268] then
				__PC = 32
			else
				__PC = 28
			end
		elseif __PC == 28 then
			__v[270] = (mread("u8", stripping) ~= 0)
			__v[272] = (__v[270] and 1 or 0)
			__v[274] = luaU_dump(a0, __v[246], 485, __v[266], __v[272])
			__v[276] = ferror(__v[266])
			__v[278] = (__v[276] == 0)
			if __v[278] then
				__PC = 30
			else
				__PC = 29
			end
		elseif __PC == 29 then
			cannot(_str_20)
			--   unreachable
		elseif __PC == 30 then
			__v[280] = fclose(__v[266])
			__v[282] = (__v[280] == 0)
			if __v[282] then
				__PC = 33
			else
				__PC = 31
			end
		elseif __PC == 31 then
			cannot(_str_21)
			--   unreachable
		elseif __PC == 32 then
			cannot(_str_19)
			--   unreachable
		elseif __PC == 33 then
			return 0
		elseif __PC == 34 then
			fatal(_str_17)
			--   unreachable
		end
	end
end
_functab[483] = pmain
mwrite("u32", _mfunctab + 1928, 483)

-- void (ptr)
function cannot(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: ptr, v6: number
	v0 = mread("ptr", stderr)
	v1 = mread("ptr", progname)
	v2 = mread("ptr", output)
	v3 = __errno_location()
	v4 = mread("u32", v3)
	v5 = strerror(v4)
	v6 = fprintf(v0, _str_23, v1, a0, v2, v5)
	exit(1)
	--   unreachable
end
_functab[484] = cannot
mwrite("u32", _mfunctab + 1932, 484)

-- i32 (ptr, ptr, i64, ptr)
function writer(a0: ptr, a1: ptr, loa2: number, hia2: number, a3: ptr): number
	local v0lo: number, v0hi: number, v1: boolean, v2: boolean, v3: boolean, v4: number
	v0lo, v0hi = fwrite(a1, a2, 1, 0, a3)
	v1 = (v0lo ~= 1 or v0hi ~= 0)
	v2 = (a2 ~= 0 or 0 ~= 0)
	v3 = (v2 and v1)
	v4 = (v3 and 1 or 0)
	return v4
end
_functab[485] = writer
mwrite("u32", _mfunctab + 1936, 485)

mwrite("u8", _str + 0, 110)
mwrite("u8", _str + 1, 111)
mwrite("u8", _str + 2, 32)
mwrite("u8", _str + 3, 105)
mwrite("u8", _str + 4, 110)
mwrite("u8", _str + 5, 112)
mwrite("u8", _str + 6, 117)
mwrite("u8", _str + 7, 116)
mwrite("u8", _str + 8, 32)
mwrite("u8", _str + 9, 102)
mwrite("u8", _str + 10, 105)
mwrite("u8", _str + 11, 108)
mwrite("u8", _str + 12, 101)
mwrite("u8", _str + 13, 115)
mwrite("u8", _str + 14, 32)
mwrite("u8", _str + 15, 103)
mwrite("u8", _str + 16, 105)
mwrite("u8", _str + 17, 118)
mwrite("u8", _str + 18, 101)
mwrite("u8", _str + 19, 110)
mwrite("u8", _str_1 + 0, 110)
mwrite("u8", _str_1 + 1, 111)
mwrite("u8", _str_1 + 2, 116)
mwrite("u8", _str_1 + 3, 32)
mwrite("u8", _str_1 + 4, 101)
mwrite("u8", _str_1 + 5, 110)
mwrite("u8", _str_1 + 6, 111)
mwrite("u8", _str_1 + 7, 117)
mwrite("u8", _str_1 + 8, 103)
mwrite("u8", _str_1 + 9, 104)
mwrite("u8", _str_1 + 10, 32)
mwrite("u8", _str_1 + 11, 109)
mwrite("u8", _str_1 + 12, 101)
mwrite("u8", _str_1 + 13, 109)
mwrite("u8", _str_1 + 14, 111)
mwrite("u8", _str_1 + 15, 114)
mwrite("u8", _str_1 + 16, 121)
mwrite("u8", _str_1 + 17, 32)
mwrite("u8", _str_1 + 18, 102)
mwrite("u8", _str_1 + 19, 111)
mwrite("u8", _str_1 + 20, 114)
mwrite("u8", _str_1 + 21, 32)
mwrite("u8", _str_1 + 22, 115)
mwrite("u8", _str_1 + 23, 116)
mwrite("u8", _str_1 + 24, 97)
mwrite("u8", _str_1 + 25, 116)
mwrite("u8", _str_1 + 26, 101)
mwrite("ptr", progname + 0, _str_13)
mwrite("ptr", output + 0, Output)
mwrite("u8", _str_6 + 0, 39)
mwrite("u8", _str_6 + 1, 45)
mwrite("u8", _str_6 + 2, 111)
mwrite("u8", _str_6 + 3, 39)
mwrite("u8", _str_6 + 4, 32)
mwrite("u8", _str_6 + 5, 110)
mwrite("u8", _str_6 + 6, 101)
mwrite("u8", _str_6 + 7, 101)
mwrite("u8", _str_6 + 8, 100)
mwrite("u8", _str_6 + 9, 115)
mwrite("u8", _str_6 + 10, 32)
mwrite("u8", _str_6 + 11, 97)
mwrite("u8", _str_6 + 12, 114)
mwrite("u8", _str_6 + 13, 103)
mwrite("u8", _str_6 + 14, 117)
mwrite("u8", _str_6 + 15, 109)
mwrite("u8", _str_6 + 16, 101)
mwrite("u8", _str_6 + 17, 110)
mwrite("u8", _str_6 + 18, 116)
mwrite("u8", Output + 0, 108)
mwrite("u8", Output + 1, 117)
mwrite("u8", Output + 2, 97)
mwrite("u8", Output + 3, 99)
mwrite("u8", Output + 4, 46)
mwrite("u8", Output + 5, 111)
mwrite("u8", Output + 6, 117)
mwrite("u8", Output + 7, 116)
mwrite("u8", _str_10 + 0, 37)
mwrite("u8", _str_10 + 1, 115)
mwrite("u8", _str_10 + 2, 32)
mwrite("u8", _str_10 + 3, 32)
mwrite("u8", _str_10 + 4, 37)
mwrite("u8", _str_10 + 5, 115)
mwrite("u8", _str_10 + 6, 10)
mwrite("u8", _str_11 + 0, 76)
mwrite("u8", _str_11 + 1, 117)
mwrite("u8", _str_11 + 2, 97)
mwrite("u8", _str_11 + 3, 32)
mwrite("u8", _str_11 + 4, 53)
mwrite("u8", _str_11 + 5, 46)
mwrite("u8", _str_11 + 6, 49)
mwrite("u8", _str_11 + 7, 46)
mwrite("u8", _str_11 + 8, 53)
mwrite("u8", _str_12 + 0, 67)
mwrite("u8", _str_12 + 1, 111)
mwrite("u8", _str_12 + 2, 112)
mwrite("u8", _str_12 + 3, 121)
mwrite("u8", _str_12 + 4, 114)
mwrite("u8", _str_12 + 5, 105)
mwrite("u8", _str_12 + 6, 103)
mwrite("u8", _str_12 + 7, 104)
mwrite("u8", _str_12 + 8, 116)
mwrite("u8", _str_12 + 9, 32)
mwrite("u8", _str_12 + 10, 40)
mwrite("u8", _str_12 + 11, 67)
mwrite("u8", _str_12 + 12, 41)
mwrite("u8", _str_12 + 13, 32)
mwrite("u8", _str_12 + 14, 49)
mwrite("u8", _str_12 + 15, 57)
mwrite("u8", _str_12 + 16, 57)
mwrite("u8", _str_12 + 17, 52)
mwrite("u8", _str_12 + 18, 45)
mwrite("u8", _str_12 + 19, 50)
mwrite("u8", _str_12 + 20, 48)
mwrite("u8", _str_12 + 21, 49)
mwrite("u8", _str_12 + 22, 50)
mwrite("u8", _str_12 + 23, 32)
mwrite("u8", _str_12 + 24, 76)
mwrite("u8", _str_12 + 25, 117)
mwrite("u8", _str_12 + 26, 97)
mwrite("u8", _str_12 + 27, 46)
mwrite("u8", _str_12 + 28, 111)
mwrite("u8", _str_12 + 29, 114)
mwrite("u8", _str_12 + 30, 103)
mwrite("u8", _str_12 + 31, 44)
mwrite("u8", _str_12 + 32, 32)
mwrite("u8", _str_12 + 33, 80)
mwrite("u8", _str_12 + 34, 85)
mwrite("u8", _str_12 + 35, 67)
mwrite("u8", _str_12 + 36, 45)
mwrite("u8", _str_12 + 37, 82)
mwrite("u8", _str_12 + 38, 105)
mwrite("u8", _str_12 + 39, 111)
mwrite("u8", _str_13 + 0, 108)
mwrite("u8", _str_13 + 1, 117)
mwrite("u8", _str_13 + 2, 97)
mwrite("u8", _str_13 + 3, 99)
mwrite("u8", _str_14 + 0, 37)
mwrite("u8", _str_14 + 1, 115)
mwrite("u8", _str_14 + 2, 58)
mwrite("u8", _str_14 + 3, 32)
mwrite("u8", _str_14 + 4, 117)
mwrite("u8", _str_14 + 5, 110)
mwrite("u8", _str_14 + 6, 114)
mwrite("u8", _str_14 + 7, 101)
mwrite("u8", _str_14 + 8, 99)
mwrite("u8", _str_14 + 9, 111)
mwrite("u8", _str_14 + 10, 103)
mwrite("u8", _str_14 + 11, 110)
mwrite("u8", _str_14 + 12, 105)
mwrite("u8", _str_14 + 13, 122)
mwrite("u8", _str_14 + 14, 101)
mwrite("u8", _str_14 + 15, 100)
mwrite("u8", _str_14 + 16, 32)
mwrite("u8", _str_14 + 17, 111)
mwrite("u8", _str_14 + 18, 112)
mwrite("u8", _str_14 + 19, 116)
mwrite("u8", _str_14 + 20, 105)
mwrite("u8", _str_14 + 21, 111)
mwrite("u8", _str_14 + 22, 110)
mwrite("u8", _str_14 + 23, 32)
mwrite("u8", _str_14 + 24, 39)
mwrite("u8", _str_14 + 25, 37)
mwrite("u8", _str_14 + 26, 115)
mwrite("u8", _str_14 + 27, 39)
mwrite("u8", _str_14 + 28, 10)
mwrite("u8", _str_15 + 0, 37)
mwrite("u8", _str_15 + 1, 115)
mwrite("u8", _str_15 + 2, 58)
mwrite("u8", _str_15 + 3, 32)
mwrite("u8", _str_15 + 4, 37)
mwrite("u8", _str_15 + 5, 115)
mwrite("u8", _str_15 + 6, 10)
mwrite("u8", _str_16 + 0, 117)
mwrite("u8", _str_16 + 1, 115)
mwrite("u8", _str_16 + 2, 97)
mwrite("u8", _str_16 + 3, 103)
mwrite("u8", _str_16 + 4, 101)
mwrite("u8", _str_16 + 5, 58)
mwrite("u8", _str_16 + 6, 32)
mwrite("u8", _str_16 + 7, 37)
mwrite("u8", _str_16 + 8, 115)
mwrite("u8", _str_16 + 9, 32)
mwrite("u8", _str_16 + 10, 91)
mwrite("u8", _str_16 + 11, 111)
mwrite("u8", _str_16 + 12, 112)
mwrite("u8", _str_16 + 13, 116)
mwrite("u8", _str_16 + 14, 105)
mwrite("u8", _str_16 + 15, 111)
mwrite("u8", _str_16 + 16, 110)
mwrite("u8", _str_16 + 17, 115)
mwrite("u8", _str_16 + 18, 93)
mwrite("u8", _str_16 + 19, 32)
mwrite("u8", _str_16 + 20, 91)
mwrite("u8", _str_16 + 21, 102)
mwrite("u8", _str_16 + 22, 105)
mwrite("u8", _str_16 + 23, 108)
mwrite("u8", _str_16 + 24, 101)
mwrite("u8", _str_16 + 25, 110)
mwrite("u8", _str_16 + 26, 97)
mwrite("u8", _str_16 + 27, 109)
mwrite("u8", _str_16 + 28, 101)
mwrite("u8", _str_16 + 29, 115)
mwrite("u8", _str_16 + 30, 93)
mwrite("u8", _str_16 + 31, 46)
mwrite("u8", _str_16 + 32, 10)
mwrite("u8", _str_16 + 33, 65)
mwrite("u8", _str_16 + 34, 118)
mwrite("u8", _str_16 + 35, 97)
mwrite("u8", _str_16 + 36, 105)
mwrite("u8", _str_16 + 37, 108)
mwrite("u8", _str_16 + 38, 97)
mwrite("u8", _str_16 + 39, 98)
mwrite("u8", _str_16 + 40, 108)
mwrite("u8", _str_16 + 41, 101)
mwrite("u8", _str_16 + 42, 32)
mwrite("u8", _str_16 + 43, 111)
mwrite("u8", _str_16 + 44, 112)
mwrite("u8", _str_16 + 45, 116)
mwrite("u8", _str_16 + 46, 105)
mwrite("u8", _str_16 + 47, 111)
mwrite("u8", _str_16 + 48, 110)
mwrite("u8", _str_16 + 49, 115)
mwrite("u8", _str_16 + 50, 32)
mwrite("u8", _str_16 + 51, 97)
mwrite("u8", _str_16 + 52, 114)
mwrite("u8", _str_16 + 53, 101)
mwrite("u8", _str_16 + 54, 58)
mwrite("u8", _str_16 + 55, 10)
mwrite("u8", _str_16 + 56, 32)
mwrite("u8", _str_16 + 57, 32)
mwrite("u8", _str_16 + 58, 45)
mwrite("u8", _str_16 + 59, 32)
mwrite("u8", _str_16 + 60, 32)
mwrite("u8", _str_16 + 61, 32)
mwrite("u8", _str_16 + 62, 32)
mwrite("u8", _str_16 + 63, 32)
mwrite("u8", _str_16 + 64, 32)
mwrite("u8", _str_16 + 65, 32)
mwrite("u8", _str_16 + 66, 32)
mwrite("u8", _str_16 + 67, 112)
mwrite("u8", _str_16 + 68, 114)
mwrite("u8", _str_16 + 69, 111)
mwrite("u8", _str_16 + 70, 99)
mwrite("u8", _str_16 + 71, 101)
mwrite("u8", _str_16 + 72, 115)
mwrite("u8", _str_16 + 73, 115)
mwrite("u8", _str_16 + 74, 32)
mwrite("u8", _str_16 + 75, 115)
mwrite("u8", _str_16 + 76, 116)
mwrite("u8", _str_16 + 77, 100)
mwrite("u8", _str_16 + 78, 105)
mwrite("u8", _str_16 + 79, 110)
mwrite("u8", _str_16 + 80, 10)
mwrite("u8", _str_16 + 81, 32)
mwrite("u8", _str_16 + 82, 32)
mwrite("u8", _str_16 + 83, 45)
mwrite("u8", _str_16 + 84, 108)
mwrite("u8", _str_16 + 85, 32)
mwrite("u8", _str_16 + 86, 32)
mwrite("u8", _str_16 + 87, 32)
mwrite("u8", _str_16 + 88, 32)
mwrite("u8", _str_16 + 89, 32)
mwrite("u8", _str_16 + 90, 32)
mwrite("u8", _str_16 + 91, 32)
mwrite("u8", _str_16 + 92, 108)
mwrite("u8", _str_16 + 93, 105)
mwrite("u8", _str_16 + 94, 115)
mwrite("u8", _str_16 + 95, 116)
mwrite("u8", _str_16 + 96, 10)
mwrite("u8", _str_16 + 97, 32)
mwrite("u8", _str_16 + 98, 32)
mwrite("u8", _str_16 + 99, 45)
mwrite("u8", _str_16 + 100, 111)
mwrite("u8", _str_16 + 101, 32)
mwrite("u8", _str_16 + 102, 110)
mwrite("u8", _str_16 + 103, 97)
mwrite("u8", _str_16 + 104, 109)
mwrite("u8", _str_16 + 105, 101)
mwrite("u8", _str_16 + 106, 32)
mwrite("u8", _str_16 + 107, 32)
mwrite("u8", _str_16 + 108, 111)
mwrite("u8", _str_16 + 109, 117)
mwrite("u8", _str_16 + 110, 116)
mwrite("u8", _str_16 + 111, 112)
mwrite("u8", _str_16 + 112, 117)
mwrite("u8", _str_16 + 113, 116)
mwrite("u8", _str_16 + 114, 32)
mwrite("u8", _str_16 + 115, 116)
mwrite("u8", _str_16 + 116, 111)
mwrite("u8", _str_16 + 117, 32)
mwrite("u8", _str_16 + 118, 102)
mwrite("u8", _str_16 + 119, 105)
mwrite("u8", _str_16 + 120, 108)
mwrite("u8", _str_16 + 121, 101)
mwrite("u8", _str_16 + 122, 32)
mwrite("u8", _str_16 + 123, 39)
mwrite("u8", _str_16 + 124, 110)
mwrite("u8", _str_16 + 125, 97)
mwrite("u8", _str_16 + 126, 109)
mwrite("u8", _str_16 + 127, 101)
mwrite("u8", _str_16 + 128, 39)
mwrite("u8", _str_16 + 129, 32)
mwrite("u8", _str_16 + 130, 40)
mwrite("u8", _str_16 + 131, 100)
mwrite("u8", _str_16 + 132, 101)
mwrite("u8", _str_16 + 133, 102)
mwrite("u8", _str_16 + 134, 97)
mwrite("u8", _str_16 + 135, 117)
mwrite("u8", _str_16 + 136, 108)
mwrite("u8", _str_16 + 137, 116)
mwrite("u8", _str_16 + 138, 32)
mwrite("u8", _str_16 + 139, 105)
mwrite("u8", _str_16 + 140, 115)
mwrite("u8", _str_16 + 141, 32)
mwrite("u8", _str_16 + 142, 34)
mwrite("u8", _str_16 + 143, 37)
mwrite("u8", _str_16 + 144, 115)
mwrite("u8", _str_16 + 145, 34)
mwrite("u8", _str_16 + 146, 41)
mwrite("u8", _str_16 + 147, 10)
mwrite("u8", _str_16 + 148, 32)
mwrite("u8", _str_16 + 149, 32)
mwrite("u8", _str_16 + 150, 45)
mwrite("u8", _str_16 + 151, 112)
mwrite("u8", _str_16 + 152, 32)
mwrite("u8", _str_16 + 153, 32)
mwrite("u8", _str_16 + 154, 32)
mwrite("u8", _str_16 + 155, 32)
mwrite("u8", _str_16 + 156, 32)
mwrite("u8", _str_16 + 157, 32)
mwrite("u8", _str_16 + 158, 32)
mwrite("u8", _str_16 + 159, 112)
mwrite("u8", _str_16 + 160, 97)
mwrite("u8", _str_16 + 161, 114)
mwrite("u8", _str_16 + 162, 115)
mwrite("u8", _str_16 + 163, 101)
mwrite("u8", _str_16 + 164, 32)
mwrite("u8", _str_16 + 165, 111)
mwrite("u8", _str_16 + 166, 110)
mwrite("u8", _str_16 + 167, 108)
mwrite("u8", _str_16 + 168, 121)
mwrite("u8", _str_16 + 169, 10)
mwrite("u8", _str_16 + 170, 32)
mwrite("u8", _str_16 + 171, 32)
mwrite("u8", _str_16 + 172, 45)
mwrite("u8", _str_16 + 173, 115)
mwrite("u8", _str_16 + 174, 32)
mwrite("u8", _str_16 + 175, 32)
mwrite("u8", _str_16 + 176, 32)
mwrite("u8", _str_16 + 177, 32)
mwrite("u8", _str_16 + 178, 32)
mwrite("u8", _str_16 + 179, 32)
mwrite("u8", _str_16 + 180, 32)
mwrite("u8", _str_16 + 181, 115)
mwrite("u8", _str_16 + 182, 116)
mwrite("u8", _str_16 + 183, 114)
mwrite("u8", _str_16 + 184, 105)
mwrite("u8", _str_16 + 185, 112)
mwrite("u8", _str_16 + 186, 32)
mwrite("u8", _str_16 + 187, 100)
mwrite("u8", _str_16 + 188, 101)
mwrite("u8", _str_16 + 189, 98)
mwrite("u8", _str_16 + 190, 117)
mwrite("u8", _str_16 + 191, 103)
mwrite("u8", _str_16 + 192, 32)
mwrite("u8", _str_16 + 193, 105)
mwrite("u8", _str_16 + 194, 110)
mwrite("u8", _str_16 + 195, 102)
mwrite("u8", _str_16 + 196, 111)
mwrite("u8", _str_16 + 197, 114)
mwrite("u8", _str_16 + 198, 109)
mwrite("u8", _str_16 + 199, 97)
mwrite("u8", _str_16 + 200, 116)
mwrite("u8", _str_16 + 201, 105)
mwrite("u8", _str_16 + 202, 111)
mwrite("u8", _str_16 + 203, 110)
mwrite("u8", _str_16 + 204, 10)
mwrite("u8", _str_16 + 205, 32)
mwrite("u8", _str_16 + 206, 32)
mwrite("u8", _str_16 + 207, 45)
mwrite("u8", _str_16 + 208, 118)
mwrite("u8", _str_16 + 209, 32)
mwrite("u8", _str_16 + 210, 32)
mwrite("u8", _str_16 + 211, 32)
mwrite("u8", _str_16 + 212, 32)
mwrite("u8", _str_16 + 213, 32)
mwrite("u8", _str_16 + 214, 32)
mwrite("u8", _str_16 + 215, 32)
mwrite("u8", _str_16 + 216, 115)
mwrite("u8", _str_16 + 217, 104)
mwrite("u8", _str_16 + 218, 111)
mwrite("u8", _str_16 + 219, 119)
mwrite("u8", _str_16 + 220, 32)
mwrite("u8", _str_16 + 221, 118)
mwrite("u8", _str_16 + 222, 101)
mwrite("u8", _str_16 + 223, 114)
mwrite("u8", _str_16 + 224, 115)
mwrite("u8", _str_16 + 225, 105)
mwrite("u8", _str_16 + 226, 111)
mwrite("u8", _str_16 + 227, 110)
mwrite("u8", _str_16 + 228, 32)
mwrite("u8", _str_16 + 229, 105)
mwrite("u8", _str_16 + 230, 110)
mwrite("u8", _str_16 + 231, 102)
mwrite("u8", _str_16 + 232, 111)
mwrite("u8", _str_16 + 233, 114)
mwrite("u8", _str_16 + 234, 109)
mwrite("u8", _str_16 + 235, 97)
mwrite("u8", _str_16 + 236, 116)
mwrite("u8", _str_16 + 237, 105)
mwrite("u8", _str_16 + 238, 111)
mwrite("u8", _str_16 + 239, 110)
mwrite("u8", _str_16 + 240, 10)
mwrite("u8", _str_16 + 241, 32)
mwrite("u8", _str_16 + 242, 32)
mwrite("u8", _str_16 + 243, 45)
mwrite("u8", _str_16 + 244, 45)
mwrite("u8", _str_16 + 245, 32)
mwrite("u8", _str_16 + 246, 32)
mwrite("u8", _str_16 + 247, 32)
mwrite("u8", _str_16 + 248, 32)
mwrite("u8", _str_16 + 249, 32)
mwrite("u8", _str_16 + 250, 32)
mwrite("u8", _str_16 + 251, 32)
mwrite("u8", _str_16 + 252, 115)
mwrite("u8", _str_16 + 253, 116)
mwrite("u8", _str_16 + 254, 111)
mwrite("u8", _str_16 + 255, 112)
mwrite("u8", _str_16 + 256, 32)
mwrite("u8", _str_16 + 257, 104)
mwrite("u8", _str_16 + 258, 97)
mwrite("u8", _str_16 + 259, 110)
mwrite("u8", _str_16 + 260, 100)
mwrite("u8", _str_16 + 261, 108)
mwrite("u8", _str_16 + 262, 105)
mwrite("u8", _str_16 + 263, 110)
mwrite("u8", _str_16 + 264, 103)
mwrite("u8", _str_16 + 265, 32)
mwrite("u8", _str_16 + 266, 111)
mwrite("u8", _str_16 + 267, 112)
mwrite("u8", _str_16 + 268, 116)
mwrite("u8", _str_16 + 269, 105)
mwrite("u8", _str_16 + 270, 111)
mwrite("u8", _str_16 + 271, 110)
mwrite("u8", _str_16 + 272, 115)
mwrite("u8", _str_16 + 273, 10)
mwrite("u8", _str_17 + 0, 116)
mwrite("u8", _str_17 + 1, 111)
mwrite("u8", _str_17 + 2, 111)
mwrite("u8", _str_17 + 3, 32)
mwrite("u8", _str_17 + 4, 109)
mwrite("u8", _str_17 + 5, 97)
mwrite("u8", _str_17 + 6, 110)
mwrite("u8", _str_17 + 7, 121)
mwrite("u8", _str_17 + 8, 32)
mwrite("u8", _str_17 + 9, 105)
mwrite("u8", _str_17 + 10, 110)
mwrite("u8", _str_17 + 11, 112)
mwrite("u8", _str_17 + 12, 117)
mwrite("u8", _str_17 + 13, 116)
mwrite("u8", _str_17 + 14, 32)
mwrite("u8", _str_17 + 15, 102)
mwrite("u8", _str_17 + 16, 105)
mwrite("u8", _str_17 + 17, 108)
mwrite("u8", _str_17 + 18, 101)
mwrite("u8", _str_17 + 19, 115)
mwrite("u8", _str_18 + 0, 119)
mwrite("u8", _str_18 + 1, 98)
mwrite("u8", _str_19 + 0, 111)
mwrite("u8", _str_19 + 1, 112)
mwrite("u8", _str_19 + 2, 101)
mwrite("u8", _str_19 + 3, 110)
mwrite("u8", _str_20 + 0, 119)
mwrite("u8", _str_20 + 1, 114)
mwrite("u8", _str_20 + 2, 105)
mwrite("u8", _str_20 + 3, 116)
mwrite("u8", _str_20 + 4, 101)
mwrite("u8", _str_21 + 0, 99)
mwrite("u8", _str_21 + 1, 108)
mwrite("u8", _str_21 + 2, 111)
mwrite("u8", _str_21 + 3, 115)
mwrite("u8", _str_21 + 4, 101)
mwrite("u8", _str_22 + 0, 61)
mwrite("u8", _str_22 + 1, 40)
mwrite("u8", _str_22 + 2, 108)
mwrite("u8", _str_22 + 3, 117)
mwrite("u8", _str_22 + 4, 97)
mwrite("u8", _str_22 + 5, 99)
mwrite("u8", _str_22 + 6, 41)
mwrite("u8", _str_23 + 0, 37)
mwrite("u8", _str_23 + 1, 115)
mwrite("u8", _str_23 + 2, 58)
mwrite("u8", _str_23 + 3, 32)
mwrite("u8", _str_23 + 4, 99)
mwrite("u8", _str_23 + 5, 97)
mwrite("u8", _str_23 + 6, 110)
mwrite("u8", _str_23 + 7, 110)
mwrite("u8", _str_23 + 8, 111)
mwrite("u8", _str_23 + 9, 116)
mwrite("u8", _str_23 + 10, 32)
mwrite("u8", _str_23 + 11, 37)
mwrite("u8", _str_23 + 12, 115)
mwrite("u8", _str_23 + 13, 32)
mwrite("u8", _str_23 + 14, 37)
mwrite("u8", _str_23 + 15, 115)
mwrite("u8", _str_23 + 16, 58)
mwrite("u8", _str_23 + 17, 32)
mwrite("u8", _str_23 + 18, 37)
mwrite("u8", _str_23 + 19, 115)
mwrite("u8", _str_23 + 20, 10)
