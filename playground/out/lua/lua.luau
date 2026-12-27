--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 11534
local _str_1 = _mglobals + 11573
local _str_2 = _mglobals + 11578
local globalL = _mglobals + 11584
local progname = _mglobals + 11592
local _str_3 = _mglobals + 11600
local _str_4 = _mglobals + 11604
local _str_5 = _mglobals + 11613
local _str_6 = _mglobals + 11623
local _str_7 = _mglobals + 11629
local _str_8 = _mglobals + 11639
local _str_9 = _mglobals + 11652
local _str_10 = _mglobals + 11959
local _str_11 = _mglobals + 12011
local _str_12 = _mglobals + 12027
local _str_13 = _mglobals + 12035
local _str_16 = _mglobals + 12039
local _str_17 = _mglobals + 12068
local _str_18 = _mglobals + 12074
local _str_19 = _mglobals + 12101
local _str_20 = _mglobals + 12103
local _str_21 = _mglobals + 12110
local _str_22 = _mglobals + 12120
local _str_23 = _mglobals + 12128
local _str_24 = _mglobals + 12137
local _str_25 = _mglobals + 12140
local _str_26 = _mglobals + 12144
local _str_27 = _mglobals + 12152

-- i32 (i32, ptr)
function main(a0: number, a1: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: ptr, v5: number, v6: boolean, v7: number, v8: boolean, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13: boolean, v14: ptr, v15: number, v16: boolean, v17: boolean, v18: number, v19: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 24
	llvm_lifetime_start_p0(v0)
	v1 = luaL_newstate()
	v2 = (v1 == 0)
	if v2 then
		v3 = mread("ptr", a1)
		l_message(v3, _str)
		v19 = 1
	else
		mwrite("u32", v0, a0)
		v4 = (v0 + 8)
		mwrite("ptr", v4, a1)
		v5 = lua_cpcall(v1, 552, v0)
		v6 = (v5 == 0)
		if v6 then
		else
			v7 = lua_type(v1, 4294967295)
			v8 = (v7 == 0)
			if v8 then
			else
				v9 = lua_tolstring(v1, 4294967295, 0)
				v10 = (v9 == 0)
				v11 = (if v10 then _str_27 else v9)
				v12 = mread("ptr", progname)
				l_message(v12, v11)
				lua_settop(v1, 4294967294)
			end
		end
		lua_close(v1)
		v13 = (v5 ~= 0)
		v14 = (v0 + 16)
		v15 = mread("u32", v14)
		v16 = (v15 ~= 0)
		v17 = (if v13 then true else v16)
		v18 = (v17 and 1 or 0)
		v19 = v18
	end
	llvm_lifetime_end_p0(v0)
	return v19
end
_functab[550] = main
mwrite("u32", _mfunctab + 1872, 550)

-- void (ptr, ptr)
function l_message(a0: ptr, a1: ptr): unknown
	local v0: boolean, v1: ptr, v2: number, v3: ptr, v4: number, v5: ptr, v6: number
	v0 = (a0 == 0)
	if v0 then
	else
		v1 = mread("ptr", stderr)
		v2 = fprintf(v1, _str_1, a0)
	end
	v3 = mread("ptr", stderr)
	v4 = fprintf(v3, _str_2, a1)
	v5 = mread("ptr", stderr)
	v6 = fflush(v5)
	return
end
_functab[551] = l_message
mwrite("u32", _mfunctab + 1876, 551)

-- i32 (ptr)
function pmain(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: boolean, v5: number, v6: boolean, v7: number, v8: number, v9: ptr, v10: boolean, v11: number, v12: boolean, v13: ptr, v14: number, v15: boolean, v16: number, v17: boolean, v18: number, v19: boolean, v20: ptr, v21: boolean, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: number, v27: ptr, v28: boolean, v29: ptr, v30: ptr, v31: ptr, v32: boolean, v33: number, v34: number, v35: number, v36: ptr, v37: number, v38: number, v39: boolean, v40: ptr, v41: number, v42: ptr, v43: number, v44: boolean, v45: number, v46lo: number, v46hi: number, v47: ptr, v48: ptr, v49: boolean, v50: ptr, v51: number, v52: boolean, v53: ptr, v54: number, v55: boolean, v56: number, v57: ptr, v58: number, v59: boolean, v60: number, v61lo: number, v61hi: number, v62: ptr, v63: ptr, v64: boolean, v65: number, v66: number, v67: number, v68: number, v69: number, v70lo: number, v70hi: number, v71: ptr, v72: ptr, v73: boolean, v74: number, v75: boolean, v76: number, v77: number, v78: number, v79: number, v80: boolean, v81: number, v82: boolean, v83: number, v84: number, v85: number, v86: number, v87: number, v88: number, v89: number, v90: number, v91: number, v92: boolean, v93: number, v94lo: number, v94hi: number, v95: ptr, v96: ptr, v97: boolean, v98: ptr, v99: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = lua_touserdata(a0, 1)
			v1 = (v0 + 8)
			v2 = mread("ptr", v1)
			mwrite("ptr", globalL, a0)
			v3 = mread("ptr", v2)
			v4 = (v3 == 0)
			if v4 then
				_dispatchPc = 3
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v5 = mread("u8", v3)
			v6 = (v5 == 0)
			if v6 then
				_dispatchPc = 3
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			mwrite("ptr", progname, v3)
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v7 = lua_gc(a0, 0, 0)
			luaL_openlibs(a0)
			v8 = lua_gc(a0, 1, 0)
			v9 = getenv(_str_4)
			v10 = (v9 == 0)
			if v10 then
				_dispatchPc = 11
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v11 = mread("u8", v9)
			v12 = (v11 == 64)
			if v12 then
				_dispatchPc = 6
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v26 = dostring(a0, v9, _str_5)
			v27 = (v0 + 16)
			mwrite("u32", v27, v26)
			v28 = (v26 == 0)
			if v28 then
				v29 = v27
				_dispatchPc = 12
			else
				_dispatchPc = 66
			end
		elseif _dispatchPc == 6 then
			v13 = (v9 + 1)
			v14 = luaL_loadfile(a0, v13)
			v15 = (v14 == 0)
			if v15 then
				_dispatchPc = 7
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			v16 = docall(a0, 0, 1)
			v17 = (v16 == 0)
			if v17 then
				_dispatchPc = 11
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v18 = lua_type(a0, 4294967295)
			v19 = (v18 == 0)
			if v19 then
				_dispatchPc = 10
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v20 = lua_tolstring(a0, 4294967295, 0)
			v21 = (v20 == 0)
			v22 = (if v21 then _str_27 else v20)
			v23 = mread("ptr", progname)
			l_message(v23, v22)
			lua_settop(a0, 4294967294)
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			v25 = (v0 + 16)
			mwrite("u32", v25, 1)
			_dispatchPc = 66
		elseif _dispatchPc == 11 then
			v24 = (v0 + 16)
			mwrite("u32", v24, 0)
			v29 = v24
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v30 = (v2 + 8)
			v31 = mread("ptr", v30)
			v32 = (v31 == 0)
			if v32 then
				v83, v84, v85 = 0, 0, 0
				_dispatchPc = 28
			else
				v33, v34, v35, v36, v37 = 0, 0, 0, v31, 1
				_dispatchPc = 13
			end
		elseif _dispatchPc == 13 then
			v38 = mread("u8", v36)
			v39 = (v38 == 45)
			if v39 then
				_dispatchPc = 14
			else
				v74 = v37
				_dispatchPc = 23
			end
		elseif _dispatchPc == 14 then
			v40 = (v36 + 1)
			v41 = mread("u8", v40)
			if v41 == 45 then
				_dispatchPc = 21
			elseif v41 == 0 then
				v74 = v37
				_dispatchPc = 23
			elseif v41 == 105 then
				_dispatchPc = 19
			elseif v41 == 118 then
				_dispatchPc = 18
			elseif v41 == 101 then
				_dispatchPc = 15
			elseif v41 == 108 then
				v56 = v35
				_dispatchPc = 16
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 15 then
			v56 = 1
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			v57 = (v36 + 2)
			v58 = mread("u8", v57)
			v59 = (v58 == 0)
			if v59 then
				_dispatchPc = 17
			else
				v65, v66, v67, v68 = v33, v34, v56, v37
				_dispatchPc = 20
			end
		elseif _dispatchPc == 17 then
			v60 = bit32.band((v37 + 1), 4294967295)
			v61lo, v61hi = v60, bit32.arshift(v60, 31)
			v62 = (v2 + (bit32.bxor(v61lo, 2147483648) - 2147483648) * 8)
			v63 = mread("ptr", v62)
			v64 = (v63 == 0)
			if v64 then
				_dispatchPc = 27
			else
				v65, v66, v67, v68 = v33, v34, v56, v60
				_dispatchPc = 20
			end
		elseif _dispatchPc == 18 then
			v53 = (v36 + 2)
			v54 = mread("u8", v53)
			v55 = (v54 == 0)
			if v55 then
				v65, v66, v67, v68 = v33, 1, v35, v37
				_dispatchPc = 20
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 19 then
			v50 = (v36 + 2)
			v51 = mread("u8", v50)
			v52 = (v51 == 0)
			if v52 then
				v65, v66, v67, v68 = 1, 1, v35, v37
				_dispatchPc = 20
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 20 then
			v69 = bit32.band((v68 + 1), 4294967295)
			v70lo, v70hi = v69, bit32.arshift(v69, 31)
			v71 = (v2 + (bit32.bxor(v70lo, 2147483648) - 2147483648) * 8)
			v72 = mread("ptr", v71)
			v73 = (v72 == 0)
			if v73 then
				v76, v77, v78, v79 = 0, v67, v66, v65
				_dispatchPc = 24
			else
				v33, v34, v35, v36, v37 = v65, v66, v67, v72, v69
				_dispatchPc = 13
			end
		elseif _dispatchPc == 21 then
			v42 = (v36 + 2)
			v43 = mread("u8", v42)
			v44 = (v43 == 0)
			if v44 then
				_dispatchPc = 22
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 22 then
			v45 = bit32.band((v37 + 1), 4294967295)
			v46lo, v46hi = v45, bit32.arshift(v45, 31)
			v47 = (v2 + (bit32.bxor(v46lo, 2147483648) - 2147483648) * 8)
			v48 = mread("ptr", v47)
			v49 = (v48 == 0)
			if v49 then
				v76, v77, v78, v79 = 0, v35, v34, v33
				_dispatchPc = 24
			else
				v74 = v45
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			v75 = ((bit32.bxor(v74, 2147483648) - 2147483648) < (bit32.bxor(0, 2147483648) - 2147483648))
			if v75 then
				_dispatchPc = 27
			else
				v76, v77, v78, v79 = v74, v35, v34, v33
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			v80 = (v78 == 0)
			if v80 then
				v81 = 0
				_dispatchPc = 26
			else
				_dispatchPc = 25
			end
		elseif _dispatchPc == 25 then
			l_message(0, _str_10)
			v81 = 1
			_dispatchPc = 26
		elseif _dispatchPc == 26 then
			v82 = (v76 == 0)
			if v82 then
				v83, v84, v85 = v77, v81, v79
				_dispatchPc = 28
			else
				v87, v88, v89, v90, v91 = v76, v77, v81, v79, v76
				_dispatchPc = 29
			end
		elseif _dispatchPc == 27 then
			print_usage()
			mwrite("u32", v29, 1)
			_dispatchPc = 66
		elseif _dispatchPc == 28 then
			v86 = mread("u32", v0)
			v87, v88, v89, v90, v91 = 0, v83, v84, v85, v86
			_dispatchPc = 29
		elseif _dispatchPc == 29 then
			v92 = ((bit32.bxor(v91, 2147483648) - 2147483648) > (bit32.bxor(1, 2147483648) - 2147483648))
			if v92 then
				v93 = 1
				_dispatchPc = 30
			else
				_dispatchPc = 42
			end
		elseif _dispatchPc == 30 then
			v94lo, v94hi = v93, bit32.arshift(v93, 31)
			v95 = (v2 + (bit32.bxor(v94lo, 2147483648) - 2147483648) * 8)
			v96 = mread("ptr", v95)
			v97 = (v96 == 0)
			if v97 then
				__v[256] = v93
				_dispatchPc = 41
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 31 then
			v98 = (v96 + 1)
			v99 = mread("u8", v98)
			if v99 == 101 then
				_dispatchPc = 37
			elseif v99 == 108 then
				_dispatchPc = 32
			else
				__v[256] = v93
				_dispatchPc = 41
			end
		elseif _dispatchPc == 32 then
			__v[222] = (v96 + 2)
			__v[224] = mread("u8", __v[222])
			__v[226] = (__v[224] == 0)
			if __v[226] then
				_dispatchPc = 33
			else
				__v[236], __v[238] = v93, __v[222]
				_dispatchPc = 34
			end
		elseif _dispatchPc == 33 then
			__v[228] = bit32.band((v93 + 1), 4294967295)
			__v[230], __v[231] = __v[228], bit32.arshift(__v[228], 31)
			__v[232] = (v2 + (bit32.bxor(__v[230], 2147483648) - 2147483648) * 8)
			__v[234] = mread("ptr", __v[232])
			__v[236], __v[238] = __v[228], __v[234]
			_dispatchPc = 34
		elseif _dispatchPc == 34 then
			lua_getfield(a0, 4294957294, _str_12)
			lua_pushstring(a0, __v[238])
			__v[240] = docall(a0, 1, 1)
			__v[242] = (__v[240] == 0)
			if __v[242] then
				__v[256] = __v[236]
				_dispatchPc = 41
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			__v[244] = lua_type(a0, 4294967295)
			__v[246] = (__v[244] == 0)
			if __v[246] then
				_dispatchPc = 40
			else
				_dispatchPc = 36
			end
		elseif _dispatchPc == 36 then
			__v[248] = lua_tolstring(a0, 4294967295, 0)
			__v[250] = (__v[248] == 0)
			__v[252] = (if __v[250] then _str_27 else __v[248])
			__v[254] = mread("ptr", progname)
			l_message(__v[254], __v[252])
			lua_settop(a0, 4294967294)
			_dispatchPc = 40
		elseif _dispatchPc == 37 then
			__v[200] = (v96 + 2)
			__v[202] = mread("u8", __v[200])
			__v[204] = (__v[202] == 0)
			if __v[204] then
				_dispatchPc = 38
			else
				__v[214], __v[216] = v93, __v[200]
				_dispatchPc = 39
			end
		elseif _dispatchPc == 38 then
			__v[206] = bit32.band((v93 + 1), 4294967295)
			__v[208], __v[209] = __v[206], bit32.arshift(__v[206], 31)
			__v[210] = (v2 + (bit32.bxor(__v[208], 2147483648) - 2147483648) * 8)
			__v[212] = mread("ptr", __v[210])
			__v[214], __v[216] = __v[206], __v[212]
			_dispatchPc = 39
		elseif _dispatchPc == 39 then
			__v[218] = dostring(a0, __v[216], _str_11)
			__v[220] = (__v[218] == 0)
			if __v[220] then
				__v[256] = __v[214]
				_dispatchPc = 41
			else
				_dispatchPc = 40
			end
		elseif _dispatchPc == 40 then
			mwrite("u32", v29, 1)
			_dispatchPc = 66
		elseif _dispatchPc == 41 then
			__v[258] = bit32.band((__v[256] + 1), 4294967295)
			__v[260] = ((bit32.bxor(__v[258], 2147483648) - 2147483648) < (bit32.bxor(v91, 2147483648) - 2147483648))
			if __v[260] then
				v93 = __v[258]
				_dispatchPc = 30
			else
				_dispatchPc = 42
			end
		elseif _dispatchPc == 42 then
			mwrite("u32", v29, 0)
			__v[262] = (v87 == 0)
			if __v[262] then
				_dispatchPc = 62
			else
				__v[264], __v[265] = 0, 0
				_dispatchPc = 43
			end
		elseif _dispatchPc == 43 then
			__v[266] = (v2 + (bit32.bxor(__v[264], 2147483648) - 2147483648) * 8)
			__v[268] = mread("ptr", __v[266])
			__v[270] = (__v[268] == 0)
			__v[272], __v[273] = bit32.band(__v[264] + 1, 0xFFFFFFFF), bit32.band(__v[265] + 0 + (__v[264] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			if __v[270] then
				_dispatchPc = 44
			else
				__v[264], __v[265] = __v[272], __v[273]
				_dispatchPc = 43
			end
		elseif _dispatchPc == 44 then
			__v[274] = bit32.band(__v[264], 4294967295)
			__v[276] = bit32.band((v87 + 1), 4294967295)
			__v[278] = bit32.band((__v[274] - __v[276]), 4294967295)
			__v[280] = bit32.band((__v[278] + 3), 4294967295)
			luaL_checkstack(a0, __v[280], _str_16)
			__v[282] = (__v[276] < __v[274])
			if __v[282] then
				_dispatchPc = 45
			else
				_dispatchPc = 47
			end
		elseif _dispatchPc == 45 then
			__v[284], __v[285] = __v[276], 0
			__v[286], __v[287] = bit32.band(__v[264], 4294967295), bit32.band(__v[265], 0)
			__v[288], __v[289] = __v[284], __v[285]
			_dispatchPc = 46
		elseif _dispatchPc == 46 then
			__v[290] = (v2 + (bit32.bxor(__v[288], 2147483648) - 2147483648) * 8)
			__v[292] = mread("ptr", __v[290])
			lua_pushstring(a0, __v[292])
			__v[294], __v[295] = bit32.band(__v[288] + 1, 0xFFFFFFFF), bit32.band(__v[289] + 0 + (__v[288] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[296] = (__v[294] == __v[286] and __v[295] == __v[287])
			if __v[296] then
				_dispatchPc = 47
			else
				__v[288], __v[289] = __v[294], __v[295]
				_dispatchPc = 46
			end
		elseif _dispatchPc == 47 then
			lua_createtable(a0, __v[278], __v[276])
			__v[298] = (__v[264] == 0 and __v[265] == 0)
			if __v[298] then
				_dispatchPc = 50
			else
				_dispatchPc = 48
			end
		elseif _dispatchPc == 48 then
			__v[300], __v[301] = bit32.band(__v[264], 4294967295), bit32.band(__v[265], 0)
			__v[302], __v[303] = 0, 0
			_dispatchPc = 49
		elseif _dispatchPc == 49 then
			__v[304] = (v2 + (bit32.bxor(__v[302], 2147483648) - 2147483648) * 8)
			__v[306] = mread("ptr", __v[304])
			lua_pushstring(a0, __v[306])
			__v[308] = bit32.band(__v[302], 4294967295)
			__v[310] = bit32.band((__v[308] - v87), 4294967295)
			lua_rawseti(a0, 4294967294, __v[310])
			__v[312], __v[313] = bit32.band(__v[302] + 1, 0xFFFFFFFF), bit32.band(__v[303] + 0 + (__v[302] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[314] = (__v[312] == __v[300] and __v[313] == __v[301])
			if __v[314] then
				_dispatchPc = 50
			else
				__v[302], __v[303] = __v[312], __v[313]
				_dispatchPc = 49
			end
		elseif _dispatchPc == 50 then
			lua_setfield(a0, 4294957294, _str_13)
			__v[316], __v[317] = v87, 0
			__v[318] = (v2 + (bit32.bxor(__v[316], 2147483648) - 2147483648) * 8)
			__v[320] = mread("ptr", __v[318])
			__v[322] = mread("u8", __v[320])
			__v[324] = (__v[322] == 45)
			if __v[324] then
				_dispatchPc = 51
			else
				__v[354] = __v[320]
				_dispatchPc = 55
			end
		elseif _dispatchPc == 51 then
			__v[326] = (__v[320] + 1)
			__v[328] = mread("u8", __v[326])
			__v[330] = (__v[328] == 0)
			if __v[330] then
				_dispatchPc = 52
			else
				__v[354] = __v[320]
				_dispatchPc = 55
			end
		elseif _dispatchPc == 52 then
			__v[332] = (__v[318] - 8)
			__v[334] = mread("ptr", __v[332])
			__v[336] = mread("u8", __v[334])
			__v[338] = (__v[336] == 45)
			if __v[338] then
				_dispatchPc = 53
			else
				__v[354] = 0
				_dispatchPc = 55
			end
		elseif _dispatchPc == 53 then
			__v[340] = (__v[334] + 1)
			__v[342] = mread("u8", __v[340])
			__v[344] = (__v[342] == 45)
			if __v[344] then
				_dispatchPc = 54
			else
				__v[354] = 0
				_dispatchPc = 55
			end
		elseif _dispatchPc == 54 then
			__v[346] = (__v[334] + 2)
			__v[348] = mread("u8", __v[346])
			__v[350] = (__v[348] == 0)
			__v[352] = (if __v[350] then __v[320] else 0)
			__v[354] = __v[352]
			_dispatchPc = 55
		elseif _dispatchPc == 55 then
			__v[356] = luaL_loadfile(a0, __v[354])
			__v[358] = bit32.bxor(__v[278], 4294967295)
			lua_insert(a0, __v[358])
			__v[360] = (__v[356] == 0)
			if __v[360] then
				_dispatchPc = 57
			else
				_dispatchPc = 56
			end
		elseif _dispatchPc == 56 then
			lua_settop(a0, __v[358])
			__v[366] = __v[356]
			_dispatchPc = 58
		elseif _dispatchPc == 57 then
			__v[362] = docall(a0, __v[278], 0)
			__v[364] = (__v[362] == 0)
			if __v[364] then
				_dispatchPc = 61
			else
				__v[366] = __v[362]
				_dispatchPc = 58
			end
		elseif _dispatchPc == 58 then
			__v[368] = lua_type(a0, 4294967295)
			__v[370] = (__v[368] == 0)
			if __v[370] then
				_dispatchPc = 60
			else
				_dispatchPc = 59
			end
		elseif _dispatchPc == 59 then
			__v[372] = lua_tolstring(a0, 4294967295, 0)
			__v[374] = (__v[372] == 0)
			__v[376] = (if __v[374] then _str_27 else __v[372])
			__v[378] = mread("ptr", progname)
			l_message(__v[378], __v[376])
			lua_settop(a0, 4294967294)
			_dispatchPc = 60
		elseif _dispatchPc == 60 then
			mwrite("u32", v29, __v[366])
			_dispatchPc = 66
		elseif _dispatchPc == 61 then
			mwrite("u32", v29, 0)
			_dispatchPc = 62
		elseif _dispatchPc == 62 then
			__v[380] = (v90 == 0)
			if __v[380] then
				_dispatchPc = 64
			else
				_dispatchPc = 63
			end
		elseif _dispatchPc == 63 then
			dotty(a0)
			_dispatchPc = 66
		elseif _dispatchPc == 64 then
			__v[382] = (v88 ~= 0)
			__v[384] = bit32.bor(v89, v87)
			__v[386] = (__v[384] ~= 0)
			__v[388] = (if __v[386] then true else __v[382])
			if __v[388] then
				_dispatchPc = 66
			else
				_dispatchPc = 65
			end
		elseif _dispatchPc == 65 then
			l_message(0, _str_10)
			dotty(a0)
			_dispatchPc = 66
		elseif _dispatchPc == 66 then
			return 0
		end
	end
end
_functab[552] = pmain
mwrite("u32", _mfunctab + 1880, 552)

-- void ()
function print_usage(): unknown
	local v0: ptr, v1: ptr, v2: number, v3: ptr, v4: number
	v0 = mread("ptr", stderr)
	v1 = mread("ptr", progname)
	v2 = fprintf(v0, _str_9, v1)
	v3 = mread("ptr", stderr)
	v4 = fflush(v3)
	return
end
_functab[553] = print_usage
mwrite("u32", _mfunctab + 1884, 553)

-- void (ptr)
function dotty(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: ptr, v5lo: number, v5hi: number, v6: number, v7: boolean, v8: ptr, v9lo: number, v9hi: number, v10: ptr, v11: ptr, v12: ptr, v13: boolean, v14: number, v15: boolean, v16: ptr, v17lo: number, v17hi: number, v18: number, v19: boolean, v20: number, v21: number, v22: boolean, v23: number, v24: boolean, v25: ptr, v26: boolean, v27: ptr, v28: ptr, v29: number, v30: boolean, v31: number, v32: number, v33: number, v34: boolean, v35: ptr, v36: ptr, v37: ptr, v38: number, v39: boolean, v40: ptr, v41: number, v42: ptr, v43: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			v1 = mread("ptr", progname)
			mwrite("ptr", progname, 0)
			lua_settop(a0, 0)
			v2 = pushline(a0, 1)
			v3 = (v2 == 0)
			if v3 then
				_dispatchPc = 14
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v4 = lua_tolstring(a0, 1, 0)
			v5lo, v5hi = lua_objlen(a0, 1)
			v6 = luaL_loadbuffer(a0, v4, v5lo, v5hi, _str_20)
			v7 = (v6 == 3)
			if v7 then
				_dispatchPc = 2
			else
				v20 = v6
				_dispatchPc = 6
			end
		elseif _dispatchPc == 2 then
			llvm_lifetime_start_p0(v0)
			v8 = lua_tolstring(a0, 4294967295, v0)
			v9lo, v9hi = mread("u32", v0), mread("u32", (v0 + 4))
			v10 = (v8 + (bit32.bxor(v9lo, 2147483648) - 2147483648))
			v11 = (v10 - 7)
			v12 = strstr(v8, _str_26)
			v13 = (v12 == v11)
			if v13 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			llvm_lifetime_end_p0(v0)
			lua_remove(a0, 1)
			_dispatchPc = 11
		elseif _dispatchPc == 4 then
			lua_settop(a0, 4294967294)
			llvm_lifetime_end_p0(v0)
			v14 = pushline(a0, 0)
			v15 = (v14 == 0)
			if v15 then
				_dispatchPc = 14
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			lua_pushlstring(a0, _str_19, 1, 0)
			lua_insert(a0, 4294967294)
			lua_concat(a0, 3)
			v16 = lua_tolstring(a0, 1, 0)
			v17lo, v17hi = lua_objlen(a0, 1)
			v18 = luaL_loadbuffer(a0, v16, v17lo, v17hi, _str_20)
			v19 = (v18 == 3)
			if v19 then
				_dispatchPc = 2
			else
				v20 = v18
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			lua_remove(a0, 1)
			if v20 == 4294967295 then
				_dispatchPc = 14
			elseif v20 == 0 then
				_dispatchPc = 7
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 7 then
			v21 = docall(a0, 0, 0)
			v22 = (v21 == 0)
			if v22 then
				_dispatchPc = 8
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 8 then
			v29 = lua_gettop(a0)
			v30 = ((bit32.bxor(v29, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v30 then
				_dispatchPc = 9
			else
				_dispatchPc = 13
			end
		elseif _dispatchPc == 9 then
			lua_getfield(a0, 4294957294, _str_17)
			lua_insert(a0, 1)
			v31 = lua_gettop(a0)
			v32 = bit32.band((v31 + 4294967295), 4294967295)
			v33 = lua_pcall(a0, v32, 0, 0)
			v34 = (v33 == 0)
			if v34 then
				_dispatchPc = 13
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v35 = mread("ptr", progname)
			v36 = lua_tolstring(a0, 4294967295, 0)
			v37 = lua_pushfstring(a0, _str_18, v36)
			l_message(v35, v37)
			_dispatchPc = 13
		elseif _dispatchPc == 11 then
			v23 = lua_type(a0, 4294967295)
			v24 = (v23 == 0)
			if v24 then
				_dispatchPc = 13
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			v25 = lua_tolstring(a0, 4294967295, 0)
			v26 = (v25 == 0)
			v27 = (if v26 then _str_27 else v25)
			v28 = mread("ptr", progname)
			l_message(v28, v27)
			lua_settop(a0, 4294967294)
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			lua_settop(a0, 0)
			v38 = pushline(a0, 1)
			v39 = (v38 == 0)
			if v39 then
				_dispatchPc = 14
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 14 then
			lua_settop(a0, 0)
			v40 = mread("ptr", stdout)
			v41 = fputc(10, v40)
			v42 = mread("ptr", stdout)
			v43 = fflush(v42)
			mwrite("ptr", progname, v1)
			return
		end
	end
end
_functab[554] = dotty
mwrite("u32", _mfunctab + 1888, 554)

-- i32 (ptr, ptr, ptr)
function dostring(a0: ptr, a1: ptr, a2: ptr): number
	local v0lo: number, v0hi: number, v1: number, v2: boolean, v3: number, v4: boolean, v5: number, v6: boolean, v7: ptr, v8: boolean, v9: ptr, v10: ptr, v11: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0lo, v0hi = strlen(a1)
			v1 = luaL_loadbuffer(a0, a1, v0lo, v0hi, a2)
			v2 = (v1 == 0)
			if v2 then
				_dispatchPc = 1
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			v3 = docall(a0, 0, 1)
			v4 = (v3 == 0)
			if v4 then
				v11 = 0
				_dispatchPc = 4
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v5 = lua_type(a0, 4294967295)
			v6 = (v5 == 0)
			if v6 then
				v11 = 1
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v7 = lua_tolstring(a0, 4294967295, 0)
			v8 = (v7 == 0)
			v9 = (if v8 then _str_27 else v7)
			v10 = mread("ptr", progname)
			l_message(v10, v9)
			lua_settop(a0, 4294967294)
			v11 = 1
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			return v11
		end
	end
end
_functab[555] = dostring
mwrite("u32", _mfunctab + 1892, 555)

-- i32 (ptr, i32, i32)
function docall(a0: ptr, a1: number, a2: number): number
	local v0: number, v1: number, v2: ptr, v3: number, v4: number, v5: ptr, v6: boolean, v7: number
	v0 = lua_gettop(a0)
	v1 = bit32.band((v0 - a1), 4294967295)
	lua_pushcclosure(a0, 557, 0)
	lua_insert(a0, v1)
	v2 = signal(2, 559)
	v3 = bit32.band((a2 + 4294967295), 4294967295)
	v4 = lua_pcall(a0, a1, v3, v1)
	v5 = signal(2, 0)
	lua_remove(a0, v1)
	v6 = (v4 == 0)
	if v6 then
	else
		v7 = lua_gc(a0, 2, 0)
	end
	return v4
end
_functab[556] = docall
mwrite("u32", _mfunctab + 1896, 556)

-- i32 (ptr)
function traceback(a0: ptr): number
	local v0: number, v1: boolean, v2: number, v3: boolean, v4: number, v5: boolean
	v0 = lua_isstring(a0, 1)
	v1 = (v0 == 0)
	if v1 then
	else
		lua_getfield(a0, 4294957294, _str_6)
		v2 = lua_type(a0, 4294967295)
		v3 = (v2 == 5)
		if v3 then
			lua_getfield(a0, 4294967295, _str_7)
			v4 = lua_type(a0, 4294967295)
			v5 = (v4 == 6)
			if v5 then
				lua_pushvalue(a0, 1)
				lua_pushinteger(a0, 2, 0)
				lua_call(a0, 2, 1)
			else
				lua_settop(a0, 4294967293)
			end
		else
			lua_settop(a0, 4294967294)
		end
	end
	return 1
end
_functab[557] = traceback
mwrite("u32", _mfunctab + 1900, 557)

-- void (i32)
function laction(a0: number): unknown
	local v0: ptr, v1: ptr, v2: number
	v0 = signal(a0, 0)
	v1 = mread("ptr", globalL)
	v2 = lua_sethook(v1, 560, 11, 1)
	return
end
_functab[559] = laction
mwrite("u32", _mfunctab + 1904, 559)

-- void (ptr, ptr)
function lstop(a0: ptr, a1: ptr): unknown
	local v0: number, v1: number
	v0 = lua_sethook(a0, 0, 0, 0)
	v1 = luaL_error(a0, _str_8)
	return
end
_functab[560] = lstop
mwrite("u32", _mfunctab + 1908, 560)

-- i32 (ptr, i32)
function pushline(a0: ptr, a1: number): number
	local v0: ptr, v1: boolean, v2: ptr, v3: ptr, v4: boolean, v5: ptr, v6: ptr, v7: ptr, v8: number, v9: ptr, v10: number, v11: ptr, v12: ptr, v13: boolean, v14lo: number, v14hi: number, v15: boolean, v16: ptr, v17: ptr, v18: number, v19: boolean, v20: boolean, v21: number, v22: boolean, v23: boolean, v24: ptr, v25: ptr, v26: number
	_msp += (-_msp) % 16
	v0 = _msp
	_msp += 512
	llvm_lifetime_start_p0(v0)
	v1 = (a1 == 0)
	v2 = (if v1 then _str_23 else _str_22)
	lua_getfield(a0, 4294957294, v2)
	v3 = lua_tolstring(a0, 4294967295, 0)
	v4 = (v3 == 0)
	v5 = (if v1 then _str_25 else _str_24)
	v6 = (if v4 then v5 else v3)
	lua_settop(a0, 4294967294)
	v7 = mread("ptr", stdout)
	v8 = fputs(v6, v7)
	v9 = mread("ptr", stdout)
	v10 = fflush(v9)
	v11 = mread("ptr", stdin)
	v12 = fgets(v0, 512, v11)
	v13 = (v12 == 0)
	if v13 then
		v26 = 0
	else
		v14lo, v14hi = strlen(v0)
		v15 = (v14lo == 0 and v14hi == 0)
		if v15 then
		else
			v16 = (v0 + (bit32.bxor(v14lo, 2147483648) - 2147483648))
			v17 = (v16 - 1)
			v18 = mread("u8", v17)
			v19 = (v18 == 10)
			if v19 then
				mwrite("u8", v17, 0)
			end
		end
		v20 = (a1 ~= 0)
		v21 = mread("u8", v0)
		v22 = (v21 == 61)
		v23 = (if v20 then v22 else false)
		if v23 then
			v24 = (v0 + 1)
			v25 = lua_pushfstring(a0, _str_21, v24)
			v26 = 1
		else
			lua_pushstring(a0, v0)
			v26 = 1
		end
	end
	llvm_lifetime_end_p0(v0)
	return v26
end
_functab[561] = pushline
mwrite("u32", _mfunctab + 1912, 561)

mwrite("u8", _str + 0, 99)
mwrite("u8", _str + 1, 97)
mwrite("u8", _str + 2, 110)
mwrite("u8", _str + 3, 110)
mwrite("u8", _str + 4, 111)
mwrite("u8", _str + 5, 116)
mwrite("u8", _str + 6, 32)
mwrite("u8", _str + 7, 99)
mwrite("u8", _str + 8, 114)
mwrite("u8", _str + 9, 101)
mwrite("u8", _str + 10, 97)
mwrite("u8", _str + 11, 116)
mwrite("u8", _str + 12, 101)
mwrite("u8", _str + 13, 32)
mwrite("u8", _str + 14, 115)
mwrite("u8", _str + 15, 116)
mwrite("u8", _str + 16, 97)
mwrite("u8", _str + 17, 116)
mwrite("u8", _str + 18, 101)
mwrite("u8", _str + 19, 58)
mwrite("u8", _str + 20, 32)
mwrite("u8", _str + 21, 110)
mwrite("u8", _str + 22, 111)
mwrite("u8", _str + 23, 116)
mwrite("u8", _str + 24, 32)
mwrite("u8", _str + 25, 101)
mwrite("u8", _str + 26, 110)
mwrite("u8", _str + 27, 111)
mwrite("u8", _str + 28, 117)
mwrite("u8", _str + 29, 103)
mwrite("u8", _str + 30, 104)
mwrite("u8", _str + 31, 32)
mwrite("u8", _str + 32, 109)
mwrite("u8", _str + 33, 101)
mwrite("u8", _str + 34, 109)
mwrite("u8", _str + 35, 111)
mwrite("u8", _str + 36, 114)
mwrite("u8", _str + 37, 121)
mwrite("u8", _str_1 + 0, 37)
mwrite("u8", _str_1 + 1, 115)
mwrite("u8", _str_1 + 2, 58)
mwrite("u8", _str_1 + 3, 32)
mwrite("u8", _str_2 + 0, 37)
mwrite("u8", _str_2 + 1, 115)
mwrite("u8", _str_2 + 2, 10)
mwrite("ptr", progname + 0, _str_3)
mwrite("u8", _str_3 + 0, 108)
mwrite("u8", _str_3 + 1, 117)
mwrite("u8", _str_3 + 2, 97)
mwrite("u8", _str_4 + 0, 76)
mwrite("u8", _str_4 + 1, 85)
mwrite("u8", _str_4 + 2, 65)
mwrite("u8", _str_4 + 3, 95)
mwrite("u8", _str_4 + 4, 73)
mwrite("u8", _str_4 + 5, 78)
mwrite("u8", _str_4 + 6, 73)
mwrite("u8", _str_4 + 7, 84)
mwrite("u8", _str_5 + 0, 61)
mwrite("u8", _str_5 + 1, 76)
mwrite("u8", _str_5 + 2, 85)
mwrite("u8", _str_5 + 3, 65)
mwrite("u8", _str_5 + 4, 95)
mwrite("u8", _str_5 + 5, 73)
mwrite("u8", _str_5 + 6, 78)
mwrite("u8", _str_5 + 7, 73)
mwrite("u8", _str_5 + 8, 84)
mwrite("u8", _str_6 + 0, 100)
mwrite("u8", _str_6 + 1, 101)
mwrite("u8", _str_6 + 2, 98)
mwrite("u8", _str_6 + 3, 117)
mwrite("u8", _str_6 + 4, 103)
mwrite("u8", _str_7 + 0, 116)
mwrite("u8", _str_7 + 1, 114)
mwrite("u8", _str_7 + 2, 97)
mwrite("u8", _str_7 + 3, 99)
mwrite("u8", _str_7 + 4, 101)
mwrite("u8", _str_7 + 5, 98)
mwrite("u8", _str_7 + 6, 97)
mwrite("u8", _str_7 + 7, 99)
mwrite("u8", _str_7 + 8, 107)
mwrite("u8", _str_8 + 0, 105)
mwrite("u8", _str_8 + 1, 110)
mwrite("u8", _str_8 + 2, 116)
mwrite("u8", _str_8 + 3, 101)
mwrite("u8", _str_8 + 4, 114)
mwrite("u8", _str_8 + 5, 114)
mwrite("u8", _str_8 + 6, 117)
mwrite("u8", _str_8 + 7, 112)
mwrite("u8", _str_8 + 8, 116)
mwrite("u8", _str_8 + 9, 101)
mwrite("u8", _str_8 + 10, 100)
mwrite("u8", _str_8 + 11, 33)
mwrite("u8", _str_9 + 0, 117)
mwrite("u8", _str_9 + 1, 115)
mwrite("u8", _str_9 + 2, 97)
mwrite("u8", _str_9 + 3, 103)
mwrite("u8", _str_9 + 4, 101)
mwrite("u8", _str_9 + 5, 58)
mwrite("u8", _str_9 + 6, 32)
mwrite("u8", _str_9 + 7, 37)
mwrite("u8", _str_9 + 8, 115)
mwrite("u8", _str_9 + 9, 32)
mwrite("u8", _str_9 + 10, 91)
mwrite("u8", _str_9 + 11, 111)
mwrite("u8", _str_9 + 12, 112)
mwrite("u8", _str_9 + 13, 116)
mwrite("u8", _str_9 + 14, 105)
mwrite("u8", _str_9 + 15, 111)
mwrite("u8", _str_9 + 16, 110)
mwrite("u8", _str_9 + 17, 115)
mwrite("u8", _str_9 + 18, 93)
mwrite("u8", _str_9 + 19, 32)
mwrite("u8", _str_9 + 20, 91)
mwrite("u8", _str_9 + 21, 115)
mwrite("u8", _str_9 + 22, 99)
mwrite("u8", _str_9 + 23, 114)
mwrite("u8", _str_9 + 24, 105)
mwrite("u8", _str_9 + 25, 112)
mwrite("u8", _str_9 + 26, 116)
mwrite("u8", _str_9 + 27, 32)
mwrite("u8", _str_9 + 28, 91)
mwrite("u8", _str_9 + 29, 97)
mwrite("u8", _str_9 + 30, 114)
mwrite("u8", _str_9 + 31, 103)
mwrite("u8", _str_9 + 32, 115)
mwrite("u8", _str_9 + 33, 93)
mwrite("u8", _str_9 + 34, 93)
mwrite("u8", _str_9 + 35, 46)
mwrite("u8", _str_9 + 36, 10)
mwrite("u8", _str_9 + 37, 65)
mwrite("u8", _str_9 + 38, 118)
mwrite("u8", _str_9 + 39, 97)
mwrite("u8", _str_9 + 40, 105)
mwrite("u8", _str_9 + 41, 108)
mwrite("u8", _str_9 + 42, 97)
mwrite("u8", _str_9 + 43, 98)
mwrite("u8", _str_9 + 44, 108)
mwrite("u8", _str_9 + 45, 101)
mwrite("u8", _str_9 + 46, 32)
mwrite("u8", _str_9 + 47, 111)
mwrite("u8", _str_9 + 48, 112)
mwrite("u8", _str_9 + 49, 116)
mwrite("u8", _str_9 + 50, 105)
mwrite("u8", _str_9 + 51, 111)
mwrite("u8", _str_9 + 52, 110)
mwrite("u8", _str_9 + 53, 115)
mwrite("u8", _str_9 + 54, 32)
mwrite("u8", _str_9 + 55, 97)
mwrite("u8", _str_9 + 56, 114)
mwrite("u8", _str_9 + 57, 101)
mwrite("u8", _str_9 + 58, 58)
mwrite("u8", _str_9 + 59, 10)
mwrite("u8", _str_9 + 60, 32)
mwrite("u8", _str_9 + 61, 32)
mwrite("u8", _str_9 + 62, 45)
mwrite("u8", _str_9 + 63, 101)
mwrite("u8", _str_9 + 64, 32)
mwrite("u8", _str_9 + 65, 115)
mwrite("u8", _str_9 + 66, 116)
mwrite("u8", _str_9 + 67, 97)
mwrite("u8", _str_9 + 68, 116)
mwrite("u8", _str_9 + 69, 32)
mwrite("u8", _str_9 + 70, 32)
mwrite("u8", _str_9 + 71, 101)
mwrite("u8", _str_9 + 72, 120)
mwrite("u8", _str_9 + 73, 101)
mwrite("u8", _str_9 + 74, 99)
mwrite("u8", _str_9 + 75, 117)
mwrite("u8", _str_9 + 76, 116)
mwrite("u8", _str_9 + 77, 101)
mwrite("u8", _str_9 + 78, 32)
mwrite("u8", _str_9 + 79, 115)
mwrite("u8", _str_9 + 80, 116)
mwrite("u8", _str_9 + 81, 114)
mwrite("u8", _str_9 + 82, 105)
mwrite("u8", _str_9 + 83, 110)
mwrite("u8", _str_9 + 84, 103)
mwrite("u8", _str_9 + 85, 32)
mwrite("u8", _str_9 + 86, 39)
mwrite("u8", _str_9 + 87, 115)
mwrite("u8", _str_9 + 88, 116)
mwrite("u8", _str_9 + 89, 97)
mwrite("u8", _str_9 + 90, 116)
mwrite("u8", _str_9 + 91, 39)
mwrite("u8", _str_9 + 92, 10)
mwrite("u8", _str_9 + 93, 32)
mwrite("u8", _str_9 + 94, 32)
mwrite("u8", _str_9 + 95, 45)
mwrite("u8", _str_9 + 96, 108)
mwrite("u8", _str_9 + 97, 32)
mwrite("u8", _str_9 + 98, 110)
mwrite("u8", _str_9 + 99, 97)
mwrite("u8", _str_9 + 100, 109)
mwrite("u8", _str_9 + 101, 101)
mwrite("u8", _str_9 + 102, 32)
mwrite("u8", _str_9 + 103, 32)
mwrite("u8", _str_9 + 104, 114)
mwrite("u8", _str_9 + 105, 101)
mwrite("u8", _str_9 + 106, 113)
mwrite("u8", _str_9 + 107, 117)
mwrite("u8", _str_9 + 108, 105)
mwrite("u8", _str_9 + 109, 114)
mwrite("u8", _str_9 + 110, 101)
mwrite("u8", _str_9 + 111, 32)
mwrite("u8", _str_9 + 112, 108)
mwrite("u8", _str_9 + 113, 105)
mwrite("u8", _str_9 + 114, 98)
mwrite("u8", _str_9 + 115, 114)
mwrite("u8", _str_9 + 116, 97)
mwrite("u8", _str_9 + 117, 114)
mwrite("u8", _str_9 + 118, 121)
mwrite("u8", _str_9 + 119, 32)
mwrite("u8", _str_9 + 120, 39)
mwrite("u8", _str_9 + 121, 110)
mwrite("u8", _str_9 + 122, 97)
mwrite("u8", _str_9 + 123, 109)
mwrite("u8", _str_9 + 124, 101)
mwrite("u8", _str_9 + 125, 39)
mwrite("u8", _str_9 + 126, 10)
mwrite("u8", _str_9 + 127, 32)
mwrite("u8", _str_9 + 128, 32)
mwrite("u8", _str_9 + 129, 45)
mwrite("u8", _str_9 + 130, 105)
mwrite("u8", _str_9 + 131, 32)
mwrite("u8", _str_9 + 132, 32)
mwrite("u8", _str_9 + 133, 32)
mwrite("u8", _str_9 + 134, 32)
mwrite("u8", _str_9 + 135, 32)
mwrite("u8", _str_9 + 136, 32)
mwrite("u8", _str_9 + 137, 32)
mwrite("u8", _str_9 + 138, 101)
mwrite("u8", _str_9 + 139, 110)
mwrite("u8", _str_9 + 140, 116)
mwrite("u8", _str_9 + 141, 101)
mwrite("u8", _str_9 + 142, 114)
mwrite("u8", _str_9 + 143, 32)
mwrite("u8", _str_9 + 144, 105)
mwrite("u8", _str_9 + 145, 110)
mwrite("u8", _str_9 + 146, 116)
mwrite("u8", _str_9 + 147, 101)
mwrite("u8", _str_9 + 148, 114)
mwrite("u8", _str_9 + 149, 97)
mwrite("u8", _str_9 + 150, 99)
mwrite("u8", _str_9 + 151, 116)
mwrite("u8", _str_9 + 152, 105)
mwrite("u8", _str_9 + 153, 118)
mwrite("u8", _str_9 + 154, 101)
mwrite("u8", _str_9 + 155, 32)
mwrite("u8", _str_9 + 156, 109)
mwrite("u8", _str_9 + 157, 111)
mwrite("u8", _str_9 + 158, 100)
mwrite("u8", _str_9 + 159, 101)
mwrite("u8", _str_9 + 160, 32)
mwrite("u8", _str_9 + 161, 97)
mwrite("u8", _str_9 + 162, 102)
mwrite("u8", _str_9 + 163, 116)
mwrite("u8", _str_9 + 164, 101)
mwrite("u8", _str_9 + 165, 114)
mwrite("u8", _str_9 + 166, 32)
mwrite("u8", _str_9 + 167, 101)
mwrite("u8", _str_9 + 168, 120)
mwrite("u8", _str_9 + 169, 101)
mwrite("u8", _str_9 + 170, 99)
mwrite("u8", _str_9 + 171, 117)
mwrite("u8", _str_9 + 172, 116)
mwrite("u8", _str_9 + 173, 105)
mwrite("u8", _str_9 + 174, 110)
mwrite("u8", _str_9 + 175, 103)
mwrite("u8", _str_9 + 176, 32)
mwrite("u8", _str_9 + 177, 39)
mwrite("u8", _str_9 + 178, 115)
mwrite("u8", _str_9 + 179, 99)
mwrite("u8", _str_9 + 180, 114)
mwrite("u8", _str_9 + 181, 105)
mwrite("u8", _str_9 + 182, 112)
mwrite("u8", _str_9 + 183, 116)
mwrite("u8", _str_9 + 184, 39)
mwrite("u8", _str_9 + 185, 10)
mwrite("u8", _str_9 + 186, 32)
mwrite("u8", _str_9 + 187, 32)
mwrite("u8", _str_9 + 188, 45)
mwrite("u8", _str_9 + 189, 118)
mwrite("u8", _str_9 + 190, 32)
mwrite("u8", _str_9 + 191, 32)
mwrite("u8", _str_9 + 192, 32)
mwrite("u8", _str_9 + 193, 32)
mwrite("u8", _str_9 + 194, 32)
mwrite("u8", _str_9 + 195, 32)
mwrite("u8", _str_9 + 196, 32)
mwrite("u8", _str_9 + 197, 115)
mwrite("u8", _str_9 + 198, 104)
mwrite("u8", _str_9 + 199, 111)
mwrite("u8", _str_9 + 200, 119)
mwrite("u8", _str_9 + 201, 32)
mwrite("u8", _str_9 + 202, 118)
mwrite("u8", _str_9 + 203, 101)
mwrite("u8", _str_9 + 204, 114)
mwrite("u8", _str_9 + 205, 115)
mwrite("u8", _str_9 + 206, 105)
mwrite("u8", _str_9 + 207, 111)
mwrite("u8", _str_9 + 208, 110)
mwrite("u8", _str_9 + 209, 32)
mwrite("u8", _str_9 + 210, 105)
mwrite("u8", _str_9 + 211, 110)
mwrite("u8", _str_9 + 212, 102)
mwrite("u8", _str_9 + 213, 111)
mwrite("u8", _str_9 + 214, 114)
mwrite("u8", _str_9 + 215, 109)
mwrite("u8", _str_9 + 216, 97)
mwrite("u8", _str_9 + 217, 116)
mwrite("u8", _str_9 + 218, 105)
mwrite("u8", _str_9 + 219, 111)
mwrite("u8", _str_9 + 220, 110)
mwrite("u8", _str_9 + 221, 10)
mwrite("u8", _str_9 + 222, 32)
mwrite("u8", _str_9 + 223, 32)
mwrite("u8", _str_9 + 224, 45)
mwrite("u8", _str_9 + 225, 45)
mwrite("u8", _str_9 + 226, 32)
mwrite("u8", _str_9 + 227, 32)
mwrite("u8", _str_9 + 228, 32)
mwrite("u8", _str_9 + 229, 32)
mwrite("u8", _str_9 + 230, 32)
mwrite("u8", _str_9 + 231, 32)
mwrite("u8", _str_9 + 232, 32)
mwrite("u8", _str_9 + 233, 115)
mwrite("u8", _str_9 + 234, 116)
mwrite("u8", _str_9 + 235, 111)
mwrite("u8", _str_9 + 236, 112)
mwrite("u8", _str_9 + 237, 32)
mwrite("u8", _str_9 + 238, 104)
mwrite("u8", _str_9 + 239, 97)
mwrite("u8", _str_9 + 240, 110)
mwrite("u8", _str_9 + 241, 100)
mwrite("u8", _str_9 + 242, 108)
mwrite("u8", _str_9 + 243, 105)
mwrite("u8", _str_9 + 244, 110)
mwrite("u8", _str_9 + 245, 103)
mwrite("u8", _str_9 + 246, 32)
mwrite("u8", _str_9 + 247, 111)
mwrite("u8", _str_9 + 248, 112)
mwrite("u8", _str_9 + 249, 116)
mwrite("u8", _str_9 + 250, 105)
mwrite("u8", _str_9 + 251, 111)
mwrite("u8", _str_9 + 252, 110)
mwrite("u8", _str_9 + 253, 115)
mwrite("u8", _str_9 + 254, 10)
mwrite("u8", _str_9 + 255, 32)
mwrite("u8", _str_9 + 256, 32)
mwrite("u8", _str_9 + 257, 45)
mwrite("u8", _str_9 + 258, 32)
mwrite("u8", _str_9 + 259, 32)
mwrite("u8", _str_9 + 260, 32)
mwrite("u8", _str_9 + 261, 32)
mwrite("u8", _str_9 + 262, 32)
mwrite("u8", _str_9 + 263, 32)
mwrite("u8", _str_9 + 264, 32)
mwrite("u8", _str_9 + 265, 32)
mwrite("u8", _str_9 + 266, 101)
mwrite("u8", _str_9 + 267, 120)
mwrite("u8", _str_9 + 268, 101)
mwrite("u8", _str_9 + 269, 99)
mwrite("u8", _str_9 + 270, 117)
mwrite("u8", _str_9 + 271, 116)
mwrite("u8", _str_9 + 272, 101)
mwrite("u8", _str_9 + 273, 32)
mwrite("u8", _str_9 + 274, 115)
mwrite("u8", _str_9 + 275, 116)
mwrite("u8", _str_9 + 276, 100)
mwrite("u8", _str_9 + 277, 105)
mwrite("u8", _str_9 + 278, 110)
mwrite("u8", _str_9 + 279, 32)
mwrite("u8", _str_9 + 280, 97)
mwrite("u8", _str_9 + 281, 110)
mwrite("u8", _str_9 + 282, 100)
mwrite("u8", _str_9 + 283, 32)
mwrite("u8", _str_9 + 284, 115)
mwrite("u8", _str_9 + 285, 116)
mwrite("u8", _str_9 + 286, 111)
mwrite("u8", _str_9 + 287, 112)
mwrite("u8", _str_9 + 288, 32)
mwrite("u8", _str_9 + 289, 104)
mwrite("u8", _str_9 + 290, 97)
mwrite("u8", _str_9 + 291, 110)
mwrite("u8", _str_9 + 292, 100)
mwrite("u8", _str_9 + 293, 108)
mwrite("u8", _str_9 + 294, 105)
mwrite("u8", _str_9 + 295, 110)
mwrite("u8", _str_9 + 296, 103)
mwrite("u8", _str_9 + 297, 32)
mwrite("u8", _str_9 + 298, 111)
mwrite("u8", _str_9 + 299, 112)
mwrite("u8", _str_9 + 300, 116)
mwrite("u8", _str_9 + 301, 105)
mwrite("u8", _str_9 + 302, 111)
mwrite("u8", _str_9 + 303, 110)
mwrite("u8", _str_9 + 304, 115)
mwrite("u8", _str_9 + 305, 10)
mwrite("u8", _str_10 + 0, 76)
mwrite("u8", _str_10 + 1, 117)
mwrite("u8", _str_10 + 2, 97)
mwrite("u8", _str_10 + 3, 32)
mwrite("u8", _str_10 + 4, 53)
mwrite("u8", _str_10 + 5, 46)
mwrite("u8", _str_10 + 6, 49)
mwrite("u8", _str_10 + 7, 46)
mwrite("u8", _str_10 + 8, 53)
mwrite("u8", _str_10 + 9, 32)
mwrite("u8", _str_10 + 10, 32)
mwrite("u8", _str_10 + 11, 67)
mwrite("u8", _str_10 + 12, 111)
mwrite("u8", _str_10 + 13, 112)
mwrite("u8", _str_10 + 14, 121)
mwrite("u8", _str_10 + 15, 114)
mwrite("u8", _str_10 + 16, 105)
mwrite("u8", _str_10 + 17, 103)
mwrite("u8", _str_10 + 18, 104)
mwrite("u8", _str_10 + 19, 116)
mwrite("u8", _str_10 + 20, 32)
mwrite("u8", _str_10 + 21, 40)
mwrite("u8", _str_10 + 22, 67)
mwrite("u8", _str_10 + 23, 41)
mwrite("u8", _str_10 + 24, 32)
mwrite("u8", _str_10 + 25, 49)
mwrite("u8", _str_10 + 26, 57)
mwrite("u8", _str_10 + 27, 57)
mwrite("u8", _str_10 + 28, 52)
mwrite("u8", _str_10 + 29, 45)
mwrite("u8", _str_10 + 30, 50)
mwrite("u8", _str_10 + 31, 48)
mwrite("u8", _str_10 + 32, 49)
mwrite("u8", _str_10 + 33, 50)
mwrite("u8", _str_10 + 34, 32)
mwrite("u8", _str_10 + 35, 76)
mwrite("u8", _str_10 + 36, 117)
mwrite("u8", _str_10 + 37, 97)
mwrite("u8", _str_10 + 38, 46)
mwrite("u8", _str_10 + 39, 111)
mwrite("u8", _str_10 + 40, 114)
mwrite("u8", _str_10 + 41, 103)
mwrite("u8", _str_10 + 42, 44)
mwrite("u8", _str_10 + 43, 32)
mwrite("u8", _str_10 + 44, 80)
mwrite("u8", _str_10 + 45, 85)
mwrite("u8", _str_10 + 46, 67)
mwrite("u8", _str_10 + 47, 45)
mwrite("u8", _str_10 + 48, 82)
mwrite("u8", _str_10 + 49, 105)
mwrite("u8", _str_10 + 50, 111)
mwrite("u8", _str_11 + 0, 61)
mwrite("u8", _str_11 + 1, 40)
mwrite("u8", _str_11 + 2, 99)
mwrite("u8", _str_11 + 3, 111)
mwrite("u8", _str_11 + 4, 109)
mwrite("u8", _str_11 + 5, 109)
mwrite("u8", _str_11 + 6, 97)
mwrite("u8", _str_11 + 7, 110)
mwrite("u8", _str_11 + 8, 100)
mwrite("u8", _str_11 + 9, 32)
mwrite("u8", _str_11 + 10, 108)
mwrite("u8", _str_11 + 11, 105)
mwrite("u8", _str_11 + 12, 110)
mwrite("u8", _str_11 + 13, 101)
mwrite("u8", _str_11 + 14, 41)
mwrite("u8", _str_12 + 0, 114)
mwrite("u8", _str_12 + 1, 101)
mwrite("u8", _str_12 + 2, 113)
mwrite("u8", _str_12 + 3, 117)
mwrite("u8", _str_12 + 4, 105)
mwrite("u8", _str_12 + 5, 114)
mwrite("u8", _str_12 + 6, 101)
mwrite("u8", _str_13 + 0, 97)
mwrite("u8", _str_13 + 1, 114)
mwrite("u8", _str_13 + 2, 103)
mwrite("u8", _str_16 + 0, 116)
mwrite("u8", _str_16 + 1, 111)
mwrite("u8", _str_16 + 2, 111)
mwrite("u8", _str_16 + 3, 32)
mwrite("u8", _str_16 + 4, 109)
mwrite("u8", _str_16 + 5, 97)
mwrite("u8", _str_16 + 6, 110)
mwrite("u8", _str_16 + 7, 121)
mwrite("u8", _str_16 + 8, 32)
mwrite("u8", _str_16 + 9, 97)
mwrite("u8", _str_16 + 10, 114)
mwrite("u8", _str_16 + 11, 103)
mwrite("u8", _str_16 + 12, 117)
mwrite("u8", _str_16 + 13, 109)
mwrite("u8", _str_16 + 14, 101)
mwrite("u8", _str_16 + 15, 110)
mwrite("u8", _str_16 + 16, 116)
mwrite("u8", _str_16 + 17, 115)
mwrite("u8", _str_16 + 18, 32)
mwrite("u8", _str_16 + 19, 116)
mwrite("u8", _str_16 + 20, 111)
mwrite("u8", _str_16 + 21, 32)
mwrite("u8", _str_16 + 22, 115)
mwrite("u8", _str_16 + 23, 99)
mwrite("u8", _str_16 + 24, 114)
mwrite("u8", _str_16 + 25, 105)
mwrite("u8", _str_16 + 26, 112)
mwrite("u8", _str_16 + 27, 116)
mwrite("u8", _str_17 + 0, 112)
mwrite("u8", _str_17 + 1, 114)
mwrite("u8", _str_17 + 2, 105)
mwrite("u8", _str_17 + 3, 110)
mwrite("u8", _str_17 + 4, 116)
mwrite("u8", _str_18 + 0, 101)
mwrite("u8", _str_18 + 1, 114)
mwrite("u8", _str_18 + 2, 114)
mwrite("u8", _str_18 + 3, 111)
mwrite("u8", _str_18 + 4, 114)
mwrite("u8", _str_18 + 5, 32)
mwrite("u8", _str_18 + 6, 99)
mwrite("u8", _str_18 + 7, 97)
mwrite("u8", _str_18 + 8, 108)
mwrite("u8", _str_18 + 9, 108)
mwrite("u8", _str_18 + 10, 105)
mwrite("u8", _str_18 + 11, 110)
mwrite("u8", _str_18 + 12, 103)
mwrite("u8", _str_18 + 13, 32)
mwrite("u8", _str_18 + 14, 39)
mwrite("u8", _str_18 + 15, 112)
mwrite("u8", _str_18 + 16, 114)
mwrite("u8", _str_18 + 17, 105)
mwrite("u8", _str_18 + 18, 110)
mwrite("u8", _str_18 + 19, 116)
mwrite("u8", _str_18 + 20, 39)
mwrite("u8", _str_18 + 21, 32)
mwrite("u8", _str_18 + 22, 40)
mwrite("u8", _str_18 + 23, 37)
mwrite("u8", _str_18 + 24, 115)
mwrite("u8", _str_18 + 25, 41)
mwrite("u8", _str_19 + 0, 10)
mwrite("u8", _str_20 + 0, 61)
mwrite("u8", _str_20 + 1, 115)
mwrite("u8", _str_20 + 2, 116)
mwrite("u8", _str_20 + 3, 100)
mwrite("u8", _str_20 + 4, 105)
mwrite("u8", _str_20 + 5, 110)
mwrite("u8", _str_21 + 0, 114)
mwrite("u8", _str_21 + 1, 101)
mwrite("u8", _str_21 + 2, 116)
mwrite("u8", _str_21 + 3, 117)
mwrite("u8", _str_21 + 4, 114)
mwrite("u8", _str_21 + 5, 110)
mwrite("u8", _str_21 + 6, 32)
mwrite("u8", _str_21 + 7, 37)
mwrite("u8", _str_21 + 8, 115)
mwrite("u8", _str_22 + 0, 95)
mwrite("u8", _str_22 + 1, 80)
mwrite("u8", _str_22 + 2, 82)
mwrite("u8", _str_22 + 3, 79)
mwrite("u8", _str_22 + 4, 77)
mwrite("u8", _str_22 + 5, 80)
mwrite("u8", _str_22 + 6, 84)
mwrite("u8", _str_23 + 0, 95)
mwrite("u8", _str_23 + 1, 80)
mwrite("u8", _str_23 + 2, 82)
mwrite("u8", _str_23 + 3, 79)
mwrite("u8", _str_23 + 4, 77)
mwrite("u8", _str_23 + 5, 80)
mwrite("u8", _str_23 + 6, 84)
mwrite("u8", _str_23 + 7, 50)
mwrite("u8", _str_24 + 0, 62)
mwrite("u8", _str_24 + 1, 32)
mwrite("u8", _str_25 + 0, 62)
mwrite("u8", _str_25 + 1, 62)
mwrite("u8", _str_25 + 2, 32)
mwrite("u8", _str_26 + 0, 39)
mwrite("u8", _str_26 + 1, 60)
mwrite("u8", _str_26 + 2, 101)
mwrite("u8", _str_26 + 3, 111)
mwrite("u8", _str_26 + 4, 102)
mwrite("u8", _str_26 + 5, 62)
mwrite("u8", _str_26 + 6, 39)
mwrite("u8", _str_27 + 0, 40)
mwrite("u8", _str_27 + 1, 101)
mwrite("u8", _str_27 + 2, 114)
mwrite("u8", _str_27 + 3, 114)
mwrite("u8", _str_27 + 4, 111)
mwrite("u8", _str_27 + 5, 114)
mwrite("u8", _str_27 + 6, 32)
mwrite("u8", _str_27 + 7, 111)
mwrite("u8", _str_27 + 8, 98)
mwrite("u8", _str_27 + 9, 106)
mwrite("u8", _str_27 + 10, 101)
mwrite("u8", _str_27 + 11, 99)
mwrite("u8", _str_27 + 12, 116)
mwrite("u8", _str_27 + 13, 32)
mwrite("u8", _str_27 + 14, 105)
mwrite("u8", _str_27 + 15, 115)
mwrite("u8", _str_27 + 16, 32)
mwrite("u8", _str_27 + 17, 110)
mwrite("u8", _str_27 + 18, 111)
mwrite("u8", _str_27 + 19, 116)
mwrite("u8", _str_27 + 20, 32)
mwrite("u8", _str_27 + 21, 97)
mwrite("u8", _str_27 + 22, 32)
mwrite("u8", _str_27 + 23, 115)
mwrite("u8", _str_27 + 24, 116)
mwrite("u8", _str_27 + 25, 114)
mwrite("u8", _str_27 + 26, 105)
mwrite("u8", _str_27 + 27, 110)
mwrite("u8", _str_27 + 28, 103)
mwrite("u8", _str_27 + 29, 41)
