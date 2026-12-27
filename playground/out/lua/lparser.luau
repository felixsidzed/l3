--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 9129
local _str_1 = _mglobals + 9143
local priority = _mglobals + 9176
local _str_2 = _mglobals + 9206
local _str_3 = _mglobals + 9249
local _str_4 = _mglobals + 9272
local _str_5 = _mglobals + 9306
local _str_6 = _mglobals + 9346
local _str_7 = _mglobals + 9351
local _str_8 = _mglobals + 9367
local _str_9 = _mglobals + 9392
local _str_10 = _mglobals + 9396
local _str_11 = _mglobals + 9421
local _str_12 = _mglobals + 9445
local _str_13 = _mglobals + 9463
local _str_14 = _mglobals + 9472
local _str_15 = _mglobals + 9473
local _str_16 = _mglobals + 9522
local _str_17 = _mglobals + 9550
local _str_18 = _mglobals + 9591
local _str_19 = _mglobals + 9612
local _str_20 = _mglobals + 9624
local _str_21 = _mglobals + 9636
local _str_22 = _mglobals + 9647
local _str_23 = _mglobals + 9663
local _str_24 = _mglobals + 9675
local _str_25 = _mglobals + 9689
local _str_26 = _mglobals + 9706
local _str_27 = _mglobals + 9719

-- ptr (ptr, ptr, ptr, ptr)
function luaY_parser(a0: ptr, a1: ptr, a2: ptr, a3: ptr): ptr
	local v0: ptr, v1: ptr, v2: ptr, v3lo: number, v3hi: number, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: number, v9: boolean, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 96
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 600
	llvm_lifetime_start_p0(v0)
	llvm_lifetime_start_p0(v1)
	v2 = (v0 + 72)
	mwrite("ptr", v2, a2)
	v3lo, v3hi = strlen(a3)
	v4 = luaS_newlstr(a0, a3, v3lo, v3hi)
	luaX_setinput(a0, v0, a1, v4)
	open_func(v0, v1)
	v5 = mread("ptr", v1)
	v6 = (v5 + 114)
	mwrite("u8", v6, 2)
	luaX_next(v0)
	chunk(v0)
	v7 = (v0 + 16)
	v8 = mread("u32", v7)
	v9 = (v8 == 287)
	if v9 then
	else
		v10 = (v0 + 56)
		v11 = mread("ptr", v10)
		v12 = luaX_token2str(v0, 287)
		v13 = luaO_pushfstring(v11, _str, v12)
		luaX_syntaxerror(v0, v13)
	end
	close_func(v0)
	v14 = mread("ptr", v1)
	llvm_lifetime_end_p0(v1)
	llvm_lifetime_end_p0(v0)
	return v14
end
_functab[306] = luaY_parser
mwrite("u32", _mfunctab + 1544, 306)

-- void (ptr, ptr)
function open_func(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25lo: number, v25hi: number, v26lo: number, v26hi: number, v27lo: number, v27hi: number, v28: boolean, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35lo: number, v35hi: number, v36lo: number, v36hi: number, v37lo: number, v37hi: number, v38: boolean, v39: ptr, v40: ptr, v41: ptr
	v0 = (a0 + 56)
	v1 = mread("ptr", v0)
	v2 = luaF_newproto(v1)
	mwrite("ptr", a1, v2)
	v3 = (a0 + 48)
	v4 = mread("ptr", v3)
	v5 = (a1 + 16)
	mwrite("ptr", v5, v4)
	v6 = (a1 + 24)
	mwrite("ptr", v6, a0)
	v7 = (a1 + 32)
	mwrite("ptr", v7, v1)
	mwrite("ptr", v3, a1)
	v8 = (a1 + 48)
	mwrite("u32", v8, 0)
	v9 = (a1 + 52)
	mwrite("u32", v9, 4294967295)
	v10 = (a1 + 56)
	mwrite("u32", v10, 4294967295)
	v11 = (a1 + 60)
	v12 = (a1 + 40)
	mwrite("ptr", v12, 0)
	v13 = (a0 + 80)
	llvm_memset_p0_i64(v11, 0, 15, 0, false)
	v14 = mread("ptr", v13)
	v15 = (v2 + 64)
	mwrite("ptr", v15, v14)
	v16 = (v2 + 115)
	mwrite("u8", v16, 2)
	v17 = luaH_new(v1, 0, 0)
	v18 = (a1 + 8)
	mwrite("ptr", v18, v17)
	v19 = (v1 + 16)
	v20 = mread("ptr", v19)
	mwrite("ptr", v20, v17)
	v21 = (v20 + 8)
	mwrite("u32", v21, 5)
	v22 = (v1 + 56)
	v23 = mread("ptr", v22)
	v24 = mread("ptr", v19)
	v25lo, v25hi = v23, 0
	v26lo, v26hi = v24, 0
	v27lo, v27hi = bit32.band(v25lo - v26lo, 0xFFFFFFFF), bit32.band(v25hi - v26hi - (v25lo < v26lo and 1 or 0), 0xFFFFFFFF)
	v28 = (bit32.bxor(v27hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v27hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v27lo < 17))
	if v28 then
		luaD_growstack(v1, 1)
		v29 = mread("ptr", v19)
		v30 = v29
	else
		v30 = v24
	end
	v31 = (v30 + 16)
	mwrite("ptr", v19, v31)
	mwrite("ptr", v31, v2)
	v32 = (v30 + 24)
	mwrite("u32", v32, 9)
	v33 = mread("ptr", v22)
	v34 = mread("ptr", v19)
	v35lo, v35hi = v33, 0
	v36lo, v36hi = v34, 0
	v37lo, v37hi = bit32.band(v35lo - v36lo, 0xFFFFFFFF), bit32.band(v35hi - v36hi - (v35lo < v36lo and 1 or 0), 0xFFFFFFFF)
	v38 = (bit32.bxor(v37hi, 0x80000000) < bit32.bxor(0, 0x80000000) or (bit32.bxor(v37hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v37lo < 17))
	if v38 then
		luaD_growstack(v1, 1)
		v39 = mread("ptr", v19)
		v40 = v39
	else
		v40 = v34
	end
	v41 = (v40 + 16)
	mwrite("ptr", v19, v41)
	return
end
_functab[483] = open_func
mwrite("u32", _mfunctab + 1548, 483)

-- void (ptr)
function chunk(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: ptr, v25: ptr, v26: number, v27: number, v28: boolean, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: ptr, v40: ptr, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: ptr, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: ptr, v64: ptr, v65: ptr, v66: ptr, v67: number, v68: number, v69: ptr, v70: number, v71: number, v72: boolean, v73: ptr, v74: number, v75: number, v76: boolean, v77: number, v78: ptr, v79: ptr, v80: ptr, v81: number, v82: number, v83: number, v84: number, v85: number, v86: number, v87: boolean, v88: ptr, v89: number, v90: number, v91: boolean, v92: number, v93: ptr, v94: ptr, v95: number, v96: ptr, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v1 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v2 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v3 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v4 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v5 = _msp
			_msp += 16
			_msp += (-_msp) % 4
			v6 = _msp
			_msp += 4
			_msp += (-_msp) % 8
			v7 = _msp
			_msp += 16
			_msp += (-_msp) % 8
			v8 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v9 = _msp
			_msp += 16
			_msp += (-_msp) % 8
			v10 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v11 = _msp
			_msp += 16
			_msp += (-_msp) % 8
			v12 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v13 = _msp
			_msp += 16
			_msp += (-_msp) % 8
			v14 = _msp
			_msp += 16
			_msp += (-_msp) % 8
			v15 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v16 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v17 = _msp
			_msp += 600
			_msp += (-_msp) % 8
			v18 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v19 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v20 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v21 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v22 = _msp
			_msp += 32
			v23 = (a0 + 56)
			v24 = mread("ptr", v23)
			v25 = (v24 + 96)
			v26 = mread("u16", v25)
			v27 = bit32.band((v26 + 1), 65535)
			mwrite("u16", v25, v27)
			v28 = (v27 > 200)
			if v28 then
				_dispatchPc = 1
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			luaX_lexerror(a0, _str_1, 0)
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v29 = (a0 + 16)
			v30 = (a0 + 4)
			v31 = (a0 + 48)
			v32 = (v21 + 8)
			v33 = (a0 + 24)
			v34 = (v18 + 16)
			v35 = (v18 + 20)
			v36 = (v18 + 8)
			v37 = (v13 + 8)
			v38 = (v13 + 14)
			v39 = (v13 + 12)
			v40 = (v13 + 13)
			v41 = (v14 + 8)
			v42 = (v14 + 14)
			v43 = (v14 + 12)
			v44 = (v14 + 13)
			v45 = (v12 + 20)
			v46 = (v11 + 8)
			v47 = (v11 + 14)
			v48 = (v11 + 12)
			v49 = (v11 + 13)
			v50 = (v8 + 20)
			v51 = (v9 + 8)
			v52 = (v9 + 14)
			v53 = (v9 + 12)
			v54 = (v9 + 13)
			v55 = (v7 + 8)
			v56 = (v7 + 14)
			v57 = (v7 + 12)
			v58 = (v7 + 13)
			v59 = (v0 + 20)
			v60 = (v1 + 20)
			v61 = (v5 + 8)
			v62 = (v5 + 14)
			v63 = (v5 + 12)
			v64 = (v5 + 13)
			v65 = (v22 + 8)
			v66 = (v22 + 16)
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v67 = mread("u32", v29)
			if v67 == 260 or v67 == 261 or v67 == 262 or v67 == 276 or v67 == 287 then
				_dispatchPc = 166
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v68 = mread("u32", v30)
			if v67 == 266 then
				_dispatchPc = 138
			elseif v67 == 277 then
				_dispatchPc = 117
			elseif v67 == 259 then
				_dispatchPc = 116
			elseif v67 == 264 then
				_dispatchPc = 85
			elseif v67 == 272 then
				_dispatchPc = 49
			elseif v67 == 265 then
				_dispatchPc = 44
			elseif v67 == 268 then
				_dispatchPc = 23
			elseif v67 == 273 then
				_dispatchPc = 12
			elseif v67 == 258 then
				_dispatchPc = 5
			else
				_dispatchPc = 159
			end
		elseif _dispatchPc == 5 then
			luaX_next(a0)
			__v[1866] = mread("ptr", v31)
			__v[1868] = (__v[1866] + 40)
			__v[1870] = mread("ptr", __v[1868])
			__v[1872] = (__v[1870] == 0)
			if __v[1872] then
				__v[1896] = 0
				_dispatchPc = 8
			else
				__v[1874], __v[1876] = __v[1870], 0
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			__v[1878] = (__v[1874] + 14)
			__v[1880] = mread("u8", __v[1878])
			__v[1882] = (__v[1880] == 0)
			if __v[1882] then
				_dispatchPc = 7
			else
				__v[1898], __v[1900] = __v[1876], __v[1874]
				_dispatchPc = 9
			end
		elseif _dispatchPc == 7 then
			__v[1884] = (__v[1874] + 13)
			__v[1886] = mread("u8", __v[1884])
			__v[1888] = __v[1886]
			__v[1890] = bit32.bor(__v[1876], __v[1888])
			__v[1892] = mread("ptr", __v[1874])
			__v[1894] = (__v[1892] == 0)
			if __v[1894] then
				__v[1896] = __v[1890]
				_dispatchPc = 8
			else
				__v[1874], __v[1876] = __v[1892], __v[1890]
				_dispatchPc = 6
			end
		elseif _dispatchPc == 8 then
			luaX_syntaxerror(a0, _str_25)
			__v[1898], __v[1900] = __v[1896], 0
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			__v[1902] = (__v[1898] == 0)
			if __v[1902] then
				_dispatchPc = 11
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			__v[1904] = (__v[1900] + 12)
			__v[1906] = mread("u8", __v[1904])
			__v[1908] = __v[1906]
			__v[1910] = luaK_codeABC(__v[1866], 35, __v[1908], 0, 0)
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			__v[1912] = (__v[1900] + 8)
			__v[1914] = luaK_jump(__v[1866])
			luaK_concat(__v[1866], __v[1912], __v[1914])
			__v[1940] = false
			_dispatchPc = 163
		elseif _dispatchPc == 12 then
			__v[1790] = mread("ptr", v31)
			llvm_lifetime_start_p0(v21)
			luaX_next(a0)
			__v[1792] = mread("u32", v29)
			if __v[1792] == 260 or __v[1792] == 261 or __v[1792] == 262 or __v[1792] == 276 or __v[1792] == 287 or __v[1792] == 59 then
				__v[1862], __v[1864] = 0, 0
				_dispatchPc = 22
			else
				_dispatchPc = 13
			end
		elseif _dispatchPc == 13 then
			__v[1794] = subexpr(a0, v21, 0)
			__v[1796] = mread("u32", v29)
			__v[1798] = (__v[1796] ~= 44)
			if __v[1798] then
				_dispatchPc = 17
			else
				__v[1800] = 1
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			luaX_next(a0)
			__v[1802] = mread("ptr", v31)
			luaK_exp2nextreg(__v[1802], v21)
			__v[1804] = subexpr(a0, v21, 0)
			__v[1806] = bit32.band((__v[1800] + 1), 4294967295)
			__v[1808] = mread("u32", v29)
			__v[1810] = (__v[1808] == 44)
			if __v[1810] then
				__v[1800] = __v[1806]
				_dispatchPc = 14
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 15 then
			__v[1812] = mread("u32", v21)
			__v[1814] = bit32.band((__v[1812] + 4294967283), 4294967295)
			__v[1816] = (__v[1814] < 2)
			if __v[1816] then
				_dispatchPc = 19
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			luaK_exp2nextreg(__v[1790], v21)
			__v[1856] = (__v[1790] + 74)
			__v[1858] = mread("u8", __v[1856])
			__v[1860] = __v[1858]
			__v[1862], __v[1864] = __v[1860], __v[1806]
			_dispatchPc = 22
		elseif _dispatchPc == 17 then
			__v[1818] = mread("u32", v21)
			__v[1820] = bit32.band((__v[1818] + 4294967283), 4294967295)
			__v[1822] = (__v[1820] < 2)
			if __v[1822] then
				_dispatchPc = 19
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			__v[1854] = luaK_exp2anyreg(__v[1790], v21)
			__v[1862], __v[1864] = __v[1854], 1
			_dispatchPc = 22
		elseif _dispatchPc == 19 then
			luaK_setreturns(__v[1790], v21, 4294967295)
			__v[1824] = mread("u32", v21)
			__v[1826] = (__v[1824] == 13)
			__v[1828] = (__v[1826] and __v[1798])
			if __v[1828] then
				_dispatchPc = 20
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 20 then
			__v[1830] = mread("ptr", __v[1790])
			__v[1832] = (__v[1830] + 24)
			__v[1834] = mread("ptr", __v[1832])
			__v[1836] = mread("u32", v32)
			__v[1838], __v[1839] = __v[1836], bit32.arshift(__v[1836], 31)
			__v[1840] = (__v[1834] + (bit32.bxor(__v[1838], 2147483648) - 2147483648) * 4)
			__v[1842] = mread("u32", __v[1840])
			__v[1844] = bit32.band(__v[1842], 4294967232)
			__v[1846] = bit32.bor(__v[1844], 29)
			mwrite("u32", __v[1840], __v[1846])
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			__v[1848] = (__v[1790] + 74)
			__v[1850] = mread("u8", __v[1848])
			__v[1852] = __v[1850]
			__v[1862], __v[1864] = __v[1852], 4294967295
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			luaK_ret(__v[1790], __v[1862], __v[1864])
			llvm_lifetime_end_p0(v21)
			__v[1940] = false
			_dispatchPc = 163
		elseif _dispatchPc == 23 then
			luaX_next(a0)
			__v[1520] = mread("u32", v29)
			__v[1522] = (__v[1520] == 265)
			if __v[1522] then
				_dispatchPc = 37
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			llvm_lifetime_start_p0(v20)
			__v[1636], __v[1638] = __v[1520], 0
			_dispatchPc = 25
		elseif _dispatchPc == 25 then
			__v[1640] = (__v[1636] == 285)
			if __v[1640] then
				_dispatchPc = 27
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 26 then
			__v[1642] = mread("ptr", v23)
			__v[1644] = luaX_token2str(a0, 285)
			__v[1646] = luaO_pushfstring(__v[1642], _str, __v[1644])
			luaX_syntaxerror(a0, __v[1646])
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			__v[1648] = mread("ptr", v33)
			luaX_next(a0)
			__v[1650] = bit32.band((__v[1638] + 1), 4294967295)
			new_localvar(a0, __v[1648], __v[1638])
			__v[1652] = mread("u32", v29)
			if __v[1652] == 44 then
				_dispatchPc = 30
			elseif __v[1652] == 61 then
				_dispatchPc = 28
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 28 then
			luaX_next(a0)
			__v[1654] = subexpr(a0, v20, 0)
			__v[1656] = mread("u32", v29)
			__v[1658] = (__v[1656] == 44)
			if __v[1658] then
				__v[1660] = 1
				_dispatchPc = 29
			else
				__v[1672] = 1
				_dispatchPc = 32
			end
		elseif _dispatchPc == 29 then
			luaX_next(a0)
			__v[1662] = mread("ptr", v31)
			luaK_exp2nextreg(__v[1662], v20)
			__v[1664] = subexpr(a0, v20, 0)
			__v[1666] = bit32.band((__v[1660] + 1), 4294967295)
			__v[1668] = mread("u32", v29)
			__v[1670] = (__v[1668] == 44)
			if __v[1670] then
				__v[1660] = __v[1666]
				_dispatchPc = 29
			else
				__v[1672] = __v[1666]
				_dispatchPc = 32
			end
		elseif _dispatchPc == 30 then
			luaX_next(a0)
			__v[1634] = mread("u32", v29)
			__v[1636], __v[1638] = __v[1634], __v[1650]
			_dispatchPc = 25
		elseif _dispatchPc == 31 then
			mwrite("u32", v20, 0)
			__v[1672] = 0
			_dispatchPc = 32
		elseif _dispatchPc == 32 then
			adjust_assign(a0, __v[1650], __v[1672], v20)
			__v[1674] = mread("ptr", v31)
			__v[1676] = (__v[1674] + 74)
			__v[1678] = mread("u8", __v[1676])
			__v[1680] = bit32.band(__v[1650], 255)
			__v[1682] = bit32.band((__v[1678] + __v[1680]), 255)
			mwrite("u8", __v[1676], __v[1682])
			__v[1684] = (__v[1674] + 48)
			__v[1686] = mread("u32", __v[1684])
			__v[1688] = mread("ptr", __v[1674])
			__v[1690] = (__v[1688] + 48)
			__v[1692] = mread("ptr", __v[1690])
			__v[1694] = (__v[1674] + 196)
			__v[1696], __v[1697] = __v[1650], 0
			__v[1698], __v[1699] = __v[1682], 0
			__v[1700], __v[1701] = bit32.band(__v[1696], 3), bit32.band(__v[1697], 0)
			__v[1702] = (__v[1700] == 0 and __v[1701] == 0)
			if __v[1702] then
				__v[1726], __v[1727] = __v[1696], __v[1697]
				_dispatchPc = 34
			else
				__v[1704], __v[1705], __v[1706], __v[1707] = __v[1696], __v[1697], 0, 0
				_dispatchPc = 33
			end
		elseif _dispatchPc == 33 then
			__v[1708], __v[1709] = bit32.band(__v[1698] - __v[1704], 0xFFFFFFFF), bit32.band(__v[1699] - __v[1705] - (__v[1698] < __v[1704] and 1 or 0), 0xFFFFFFFF)
			__v[1710] = (__v[1694] + (bit32.bxor(__v[1708], 2147483648) - 2147483648) * 2)
			__v[1712] = mread("u16", __v[1710])
			__v[1714], __v[1715] = __v[1712], 0
			__v[1716] = (__v[1692] + (bit32.bxor(__v[1714], 2147483648) - 2147483648) * 16)
			__v[1718] = (__v[1716] + 8)
			mwrite("u32", __v[1718], __v[1686])
			__v[1720], __v[1721] = bit32.band(__v[1704] + 4294967295, 0xFFFFFFFF), bit32.band(__v[1705] + 4294967295 + (__v[1704] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1722], __v[1723] = bit32.band(__v[1706] + 1, 0xFFFFFFFF), bit32.band(__v[1707] + 0 + (__v[1706] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1724] = (__v[1722] == __v[1700] and __v[1723] == __v[1701])
			if __v[1724] then
				__v[1726], __v[1727] = __v[1720], __v[1721]
				_dispatchPc = 34
			else
				__v[1704], __v[1705], __v[1706], __v[1707] = __v[1720], __v[1721], __v[1722], __v[1723]
				_dispatchPc = 33
			end
		elseif _dispatchPc == 34 then
			__v[1728] = (__v[1638] < 3)
			if __v[1728] then
				_dispatchPc = 36
			else
				__v[1730], __v[1731] = __v[1726], __v[1727]
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			__v[1732], __v[1733] = bit32.band(__v[1698] - __v[1730], 0xFFFFFFFF), bit32.band(__v[1699] - __v[1731] - (__v[1698] < __v[1730] and 1 or 0), 0xFFFFFFFF)
			__v[1734] = (__v[1694] + (bit32.bxor(__v[1732], 2147483648) - 2147483648) * 2)
			__v[1736] = mread("u16", __v[1734])
			__v[1738], __v[1739] = __v[1736], 0
			__v[1740] = (__v[1692] + (bit32.bxor(__v[1738], 2147483648) - 2147483648) * 16)
			__v[1742] = (__v[1740] + 8)
			mwrite("u32", __v[1742], __v[1686])
			__v[1744], __v[1745] = bit32.band(__v[1730] + 4294967295, 0xFFFFFFFF), bit32.band(__v[1731] + 4294967295 + (__v[1730] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1746], __v[1747] = bit32.band(__v[1698] - __v[1744], 0xFFFFFFFF), bit32.band(__v[1699] - __v[1745] - (__v[1698] < __v[1744] and 1 or 0), 0xFFFFFFFF)
			__v[1748] = (__v[1694] + (bit32.bxor(__v[1746], 2147483648) - 2147483648) * 2)
			__v[1750] = mread("u16", __v[1748])
			__v[1752], __v[1753] = __v[1750], 0
			__v[1754] = (__v[1692] + (bit32.bxor(__v[1752], 2147483648) - 2147483648) * 16)
			__v[1756] = (__v[1754] + 8)
			mwrite("u32", __v[1756], __v[1686])
			__v[1758], __v[1759] = bit32.band(__v[1730] + 4294967294, 0xFFFFFFFF), bit32.band(__v[1731] + 4294967295 + (__v[1730] + 4294967294 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1760], __v[1761] = bit32.band(__v[1698] - __v[1758], 0xFFFFFFFF), bit32.band(__v[1699] - __v[1759] - (__v[1698] < __v[1758] and 1 or 0), 0xFFFFFFFF)
			__v[1762] = (__v[1694] + (bit32.bxor(__v[1760], 2147483648) - 2147483648) * 2)
			__v[1764] = mread("u16", __v[1762])
			__v[1766], __v[1767] = __v[1764], 0
			__v[1768] = (__v[1692] + (bit32.bxor(__v[1766], 2147483648) - 2147483648) * 16)
			__v[1770] = (__v[1768] + 8)
			mwrite("u32", __v[1770], __v[1686])
			__v[1772], __v[1773] = bit32.band(__v[1730] + 4294967293, 0xFFFFFFFF), bit32.band(__v[1731] + 4294967295 + (__v[1730] + 4294967293 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1774], __v[1775] = bit32.band(__v[1698] - __v[1772], 0xFFFFFFFF), bit32.band(__v[1699] - __v[1773] - (__v[1698] < __v[1772] and 1 or 0), 0xFFFFFFFF)
			__v[1776] = (__v[1694] + (bit32.bxor(__v[1774], 2147483648) - 2147483648) * 2)
			__v[1778] = mread("u16", __v[1776])
			__v[1780], __v[1781] = __v[1778], 0
			__v[1782] = (__v[1692] + (bit32.bxor(__v[1780], 2147483648) - 2147483648) * 16)
			__v[1784] = (__v[1782] + 8)
			mwrite("u32", __v[1784], __v[1686])
			__v[1786], __v[1787] = bit32.band(__v[1730] + 4294967292, 0xFFFFFFFF), bit32.band(__v[1731] + 4294967295 + (__v[1730] + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1788] = (__v[1786] == 0 and __v[1787] == 0)
			if __v[1788] then
				_dispatchPc = 36
			else
				__v[1730], __v[1731] = __v[1786], __v[1787]
				_dispatchPc = 35
			end
		elseif _dispatchPc == 36 then
			llvm_lifetime_end_p0(v20)
			__v[1940] = true
			_dispatchPc = 163
		elseif _dispatchPc == 37 then
			luaX_next(a0)
			llvm_lifetime_start_p0(v18)
			llvm_lifetime_start_p0(v19)
			__v[1524] = mread("ptr", v31)
			__v[1526] = mread("u32", v29)
			__v[1528] = (__v[1526] == 285)
			if __v[1528] then
				_dispatchPc = 39
			else
				_dispatchPc = 38
			end
		elseif _dispatchPc == 38 then
			__v[1530] = mread("ptr", v23)
			__v[1532] = luaX_token2str(a0, 285)
			__v[1534] = luaO_pushfstring(__v[1530], _str, __v[1532])
			luaX_syntaxerror(a0, __v[1534])
			_dispatchPc = 39
		elseif _dispatchPc == 39 then
			__v[1536] = mread("ptr", v33)
			luaX_next(a0)
			new_localvar(a0, __v[1536], 0)
			__v[1538] = (__v[1524] + 60)
			__v[1540] = mread("u32", __v[1538])
			mwrite("u32", v34, 4294967295)
			mwrite("u32", v35, 4294967295)
			mwrite("u32", v18, 6)
			mwrite("u32", v36, __v[1540])
			luaK_reserveregs(__v[1524], 1)
			__v[1542] = mread("ptr", v31)
			__v[1544] = (__v[1542] + 74)
			__v[1546] = mread("u8", __v[1544])
			__v[1548] = bit32.band((__v[1546] + 1), 255)
			mwrite("u8", __v[1544], __v[1548])
			__v[1550] = (__v[1542] + 48)
			__v[1552] = mread("u32", __v[1550])
			__v[1554] = mread("ptr", __v[1542])
			__v[1556] = (__v[1554] + 48)
			__v[1558] = mread("ptr", __v[1556])
			__v[1560], __v[1561] = __v[1548], 0
			__v[1562] = (__v[1542] + 194)
			__v[1564] = (__v[1562] + (bit32.bxor(__v[1560], 2147483648) - 2147483648) * 2)
			__v[1566] = mread("u16", __v[1564])
			__v[1568], __v[1569] = __v[1566], 0
			__v[1570] = (__v[1558] + (bit32.bxor(__v[1568], 2147483648) - 2147483648) * 16)
			__v[1572] = (__v[1570] + 8)
			mwrite("u32", __v[1572], __v[1552])
			__v[1574] = mread("u32", v30)
			llvm_lifetime_start_p0(v17)
			open_func(a0, v17)
			__v[1576] = mread("ptr", v17)
			__v[1578] = (__v[1576] + 96)
			mwrite("u32", __v[1578], __v[1574])
			__v[1580] = mread("u32", v29)
			__v[1582] = (__v[1580] == 40)
			if __v[1582] then
				_dispatchPc = 41
			else
				_dispatchPc = 40
			end
		elseif _dispatchPc == 40 then
			__v[1584] = mread("ptr", v23)
			__v[1586] = luaX_token2str(a0, 40)
			__v[1588] = luaO_pushfstring(__v[1584], _str, __v[1586])
			luaX_syntaxerror(a0, __v[1588])
			_dispatchPc = 41
		elseif _dispatchPc == 41 then
			luaX_next(a0)
			parlist(a0)
			__v[1590] = mread("u32", v29)
			__v[1592] = (__v[1590] == 41)
			if __v[1592] then
				_dispatchPc = 43
			else
				_dispatchPc = 42
			end
		elseif _dispatchPc == 42 then
			__v[1594] = mread("ptr", v23)
			__v[1596] = luaX_token2str(a0, 41)
			__v[1598] = luaO_pushfstring(__v[1594], _str, __v[1596])
			luaX_syntaxerror(a0, __v[1598])
			_dispatchPc = 43
		elseif _dispatchPc == 43 then
			luaX_next(a0)
			chunk(a0)
			__v[1600] = mread("u32", v30)
			__v[1602] = mread("ptr", v17)
			__v[1604] = (__v[1602] + 100)
			mwrite("u32", __v[1604], __v[1600])
			check_match(a0, 262, 265, __v[1574])
			close_func(a0)
			pushclosure(a0, v17, v19)
			llvm_lifetime_end_p0(v17)
			luaK_storevar(__v[1524], v18, v19)
			__v[1606] = (__v[1524] + 48)
			__v[1608] = mread("u32", __v[1606])
			__v[1610] = mread("ptr", __v[1524])
			__v[1612] = (__v[1610] + 48)
			__v[1614] = mread("ptr", __v[1612])
			__v[1616] = (__v[1524] + 74)
			__v[1618] = mread("u8", __v[1616])
			__v[1620], __v[1621] = __v[1618], 0
			__v[1622] = (__v[1524] + 194)
			__v[1624] = (__v[1622] + (bit32.bxor(__v[1620], 2147483648) - 2147483648) * 2)
			__v[1626] = mread("u16", __v[1624])
			__v[1628], __v[1629] = __v[1626], 0
			__v[1630] = (__v[1614] + (bit32.bxor(__v[1628], 2147483648) - 2147483648) * 16)
			__v[1632] = (__v[1630] + 8)
			mwrite("u32", __v[1632], __v[1608])
			llvm_lifetime_end_p0(v19)
			llvm_lifetime_end_p0(v18)
			__v[1940] = true
			_dispatchPc = 163
		elseif _dispatchPc == 44 then
			llvm_lifetime_start_p0(v15)
			llvm_lifetime_start_p0(v16)
			luaX_next(a0)
			singlevar(a0, v15)
			_dispatchPc = 45
		elseif _dispatchPc == 45 then
			__v[1512] = mread("u32", v29)
			if __v[1512] == 46 then
				_dispatchPc = 47
			elseif __v[1512] == 58 then
				_dispatchPc = 46
			else
				__v[1514] = 0
				_dispatchPc = 48
			end
		elseif _dispatchPc == 46 then
			field(a0, v15)
			__v[1514] = 1
			_dispatchPc = 48
		elseif _dispatchPc == 47 then
			field(a0, v15)
			_dispatchPc = 45
		elseif _dispatchPc == 48 then
			body(a0, v16, __v[1514], v68)
			__v[1516] = mread("ptr", v31)
			luaK_storevar(__v[1516], v15, v16)
			__v[1518] = mread("ptr", v31)
			luaK_fixline(__v[1518], v68)
			llvm_lifetime_end_p0(v16)
			llvm_lifetime_end_p0(v15)
			__v[1940] = true
			_dispatchPc = 163
		elseif _dispatchPc == 49 then
			__v[984] = mread("ptr", v31)
			__v[986] = luaK_getlabel(__v[984])
			llvm_lifetime_start_p0(v13)
			llvm_lifetime_start_p0(v14)
			mwrite("u32", v37, 4294967295)
			mwrite("u8", v38, 1)
			__v[988] = (__v[984] + 74)
			__v[990] = mread("u8", __v[988])
			mwrite("u8", v39, __v[990])
			mwrite("u8", v40, 0)
			__v[992] = (__v[984] + 40)
			__v[994] = mread("ptr", __v[992])
			mwrite("ptr", v13, __v[994])
			mwrite("u32", v41, 4294967295)
			mwrite("u8", v42, 0)
			mwrite("u8", v43, __v[990])
			mwrite("u8", v44, 0)
			mwrite("ptr", v14, v13)
			mwrite("ptr", __v[992], v14)
			luaX_next(a0)
			chunk(a0)
			check_match(a0, 276, 272, v68)
			llvm_lifetime_start_p0(v12)
			__v[996] = subexpr(a0, v12, 0)
			__v[998] = mread("u32", v12)
			__v[1000] = (__v[998] == 1)
			if __v[1000] then
				_dispatchPc = 50
			else
				_dispatchPc = 51
			end
		elseif _dispatchPc == 50 then
			mwrite("u32", v12, 3)
			_dispatchPc = 51
		elseif _dispatchPc == 51 then
			__v[1002] = mread("ptr", v31)
			luaK_goiftrue(__v[1002], v12)
			__v[1004] = mread("u32", v45)
			llvm_lifetime_end_p0(v12)
			__v[1006] = mread("u8", v44)
			__v[1008] = (__v[1006] == 0)
			if __v[1008] then
				_dispatchPc = 67
			else
				_dispatchPc = 52
			end
		elseif _dispatchPc == 52 then
			__v[1160] = mread("ptr", v31)
			__v[1162] = (__v[1160] + 40)
			__v[1164] = mread("ptr", __v[1162])
			__v[1166] = (__v[1164] == 0)
			if __v[1166] then
				__v[1190] = 0
				_dispatchPc = 55
			else
				__v[1168], __v[1170] = __v[1164], 0
				_dispatchPc = 53
			end
		elseif _dispatchPc == 53 then
			__v[1172] = (__v[1168] + 14)
			__v[1174] = mread("u8", __v[1172])
			__v[1176] = (__v[1174] == 0)
			if __v[1176] then
				_dispatchPc = 54
			else
				__v[1192], __v[1194] = __v[1170], __v[1168]
				_dispatchPc = 56
			end
		elseif _dispatchPc == 54 then
			__v[1178] = (__v[1168] + 13)
			__v[1180] = mread("u8", __v[1178])
			__v[1182] = __v[1180]
			__v[1184] = bit32.bor(__v[1170], __v[1182])
			__v[1186] = mread("ptr", __v[1168])
			__v[1188] = (__v[1186] == 0)
			if __v[1188] then
				__v[1190] = __v[1184]
				_dispatchPc = 55
			else
				__v[1168], __v[1170] = __v[1186], __v[1184]
				_dispatchPc = 53
			end
		elseif _dispatchPc == 55 then
			luaX_syntaxerror(a0, _str_25)
			__v[1192], __v[1194] = __v[1190], 0
			_dispatchPc = 56
		elseif _dispatchPc == 56 then
			__v[1196] = (__v[1192] == 0)
			if __v[1196] then
				_dispatchPc = 58
			else
				_dispatchPc = 57
			end
		elseif _dispatchPc == 57 then
			__v[1198] = (__v[1194] + 12)
			__v[1200] = mread("u8", __v[1198])
			__v[1202] = __v[1200]
			__v[1204] = luaK_codeABC(__v[1160], 35, __v[1202], 0, 0)
			_dispatchPc = 58
		elseif _dispatchPc == 58 then
			__v[1206] = (__v[1194] + 8)
			__v[1208] = luaK_jump(__v[1160])
			luaK_concat(__v[1160], __v[1206], __v[1208])
			__v[1210] = mread("ptr", v31)
			luaK_patchtohere(__v[1210], __v[1004])
			__v[1212] = mread("ptr", __v[992])
			__v[1214] = mread("ptr", __v[1212])
			mwrite("ptr", __v[992], __v[1214])
			__v[1216] = (__v[984] + 24)
			__v[1218] = mread("ptr", __v[1216])
			__v[1220] = (__v[1212] + 12)
			__v[1222] = mread("u8", __v[1220])
			__v[1224] = __v[1222]
			__v[1226] = (__v[1218] + 48)
			__v[1228] = mread("ptr", __v[1226])
			__v[1230] = (__v[1228] + 74)
			__v[1232] = mread("u8", __v[1230])
			__v[1234] = (__v[1222] < __v[1232])
			if __v[1234] then
				_dispatchPc = 59
			else
				_dispatchPc = 64
			end
		elseif _dispatchPc == 59 then
			__v[1236] = (__v[1228] + 48)
			__v[1238] = mread("u32", __v[1236])
			__v[1240] = mread("ptr", __v[1228])
			__v[1242] = (__v[1240] + 48)
			__v[1244] = mread("ptr", __v[1242])
			__v[1246] = (__v[1228] + 196)
			__v[1248], __v[1249] = __v[1232], 0
			__v[1250], __v[1251] = __v[1222], 0
			__v[1252], __v[1253] = bit32.band(__v[1248] - __v[1250], 0xFFFFFFFF), bit32.band(__v[1249] - __v[1251] - (__v[1248] < __v[1250] and 1 or 0), 0xFFFFFFFF)
			__v[1254], __v[1255] = bit32.band(__v[1252], 3), bit32.band(__v[1253], 0)
			__v[1256] = (__v[1254] == 0 and __v[1255] == 0)
			if __v[1256] then
				__v[1278], __v[1279], __v[1280], __v[1281] = __v[1248], __v[1249], nil, nil
				_dispatchPc = 61
			else
				__v[1258], __v[1259], __v[1260], __v[1261] = __v[1248], __v[1249], 0, 0
				_dispatchPc = 60
			end
		elseif _dispatchPc == 60 then
			__v[1262], __v[1263] = bit32.band(__v[1258] + 4294967295, 0xFFFFFFFF), bit32.band(__v[1259] + 4294967295 + (__v[1258] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1264] = (__v[1246] + (bit32.bxor(__v[1262], 2147483648) - 2147483648) * 2)
			__v[1266] = mread("u16", __v[1264])
			__v[1268], __v[1269] = __v[1266], 0
			__v[1270] = (__v[1244] + (bit32.bxor(__v[1268], 2147483648) - 2147483648) * 16)
			__v[1272] = (__v[1270] + 12)
			mwrite("u32", __v[1272], __v[1238])
			__v[1274], __v[1275] = bit32.band(__v[1260] + 1, 0xFFFFFFFF), bit32.band(__v[1261] + 0 + (__v[1260] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1276] = (__v[1274] == __v[1254] and __v[1275] == __v[1255])
			if __v[1276] then
				__v[1278], __v[1279], __v[1280], __v[1281] = __v[1262], __v[1263], __v[1262], __v[1263]
				_dispatchPc = 61
			else
				__v[1258], __v[1259], __v[1260], __v[1261] = __v[1262], __v[1263], __v[1274], __v[1275]
				_dispatchPc = 60
			end
		elseif _dispatchPc == 61 then
			__v[1282], __v[1283] = bit32.band(__v[1250] - __v[1248], 0xFFFFFFFF), bit32.band(__v[1251] - __v[1249] - (__v[1250] < __v[1248] and 1 or 0), 0xFFFFFFFF)
			__v[1284] = (__v[1283] > 4294967295 or (__v[1283] == 4294967295 and __v[1282] > 4294967292))
			if __v[1284] then
				__v[1338], __v[1339] = __v[1280], __v[1281]
				_dispatchPc = 63
			else
				__v[1286], __v[1287] = __v[1278], __v[1279]
				_dispatchPc = 62
			end
		elseif _dispatchPc == 62 then
			__v[1288] = (__v[1246] + (bit32.bxor(__v[1286], 2147483648) - 2147483648) * 2)
			__v[1290] = (__v[1288] - 2)
			__v[1292] = mread("u16", __v[1290])
			__v[1294], __v[1295] = __v[1292], 0
			__v[1296] = (__v[1244] + (bit32.bxor(__v[1294], 2147483648) - 2147483648) * 16)
			__v[1298] = (__v[1296] + 12)
			mwrite("u32", __v[1298], __v[1238])
			__v[1300] = (__v[1246] + (bit32.bxor(__v[1286], 2147483648) - 2147483648) * 2)
			__v[1302] = (__v[1300] - 4)
			__v[1304] = mread("u16", __v[1302])
			__v[1306], __v[1307] = __v[1304], 0
			__v[1308] = (__v[1244] + (bit32.bxor(__v[1306], 2147483648) - 2147483648) * 16)
			__v[1310] = (__v[1308] + 12)
			mwrite("u32", __v[1310], __v[1238])
			__v[1312] = (__v[1246] + (bit32.bxor(__v[1286], 2147483648) - 2147483648) * 2)
			__v[1314] = (__v[1312] - 6)
			__v[1316] = mread("u16", __v[1314])
			__v[1318], __v[1319] = __v[1316], 0
			__v[1320] = (__v[1244] + (bit32.bxor(__v[1318], 2147483648) - 2147483648) * 16)
			__v[1322] = (__v[1320] + 12)
			mwrite("u32", __v[1322], __v[1238])
			__v[1324], __v[1325] = bit32.band(__v[1286] + 4294967292, 0xFFFFFFFF), bit32.band(__v[1287] + 4294967295 + (__v[1286] + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1326] = (__v[1246] + (bit32.bxor(__v[1324], 2147483648) - 2147483648) * 2)
			__v[1328] = mread("u16", __v[1326])
			__v[1330], __v[1331] = __v[1328], 0
			__v[1332] = (__v[1244] + (bit32.bxor(__v[1330], 2147483648) - 2147483648) * 16)
			__v[1334] = (__v[1332] + 12)
			mwrite("u32", __v[1334], __v[1238])
			__v[1336] = (__v[1325] > __v[1251] or (__v[1325] == __v[1251] and __v[1324] > __v[1250]))
			if __v[1336] then
				__v[1286], __v[1287] = __v[1324], __v[1325]
				_dispatchPc = 62
			else
				__v[1338], __v[1339] = __v[1324], __v[1325]
				_dispatchPc = 63
			end
		elseif _dispatchPc == 63 then
			__v[1340] = bit32.band(__v[1338], 255)
			mwrite("u8", __v[1230], __v[1340])
			_dispatchPc = 64
		elseif _dispatchPc == 64 then
			__v[1342] = (__v[1212] + 13)
			__v[1344] = mread("u8", __v[1342])
			__v[1346] = (__v[1344] == 0)
			if __v[1346] then
				_dispatchPc = 66
			else
				_dispatchPc = 65
			end
		elseif _dispatchPc == 65 then
			__v[1348] = luaK_codeABC(__v[984], 35, __v[1224], 0, 0)
			_dispatchPc = 66
		elseif _dispatchPc == 66 then
			__v[1350] = mread("u8", __v[988])
			__v[1352] = __v[1350]
			__v[1354] = (__v[984] + 60)
			mwrite("u32", __v[1354], __v[1352])
			__v[1356] = (__v[1212] + 8)
			__v[1358] = mread("u32", __v[1356])
			luaK_patchtohere(__v[984], __v[1358])
			__v[1360] = mread("ptr", v31)
			__v[1362] = luaK_jump(__v[984])
			luaK_patchlist(__v[1360], __v[1362], __v[986])
			_dispatchPc = 76
		elseif _dispatchPc == 67 then
			__v[1010] = mread("ptr", __v[992])
			__v[1012] = mread("ptr", __v[1010])
			mwrite("ptr", __v[992], __v[1012])
			__v[1014] = (__v[984] + 24)
			__v[1016] = mread("ptr", __v[1014])
			__v[1018] = (__v[1010] + 12)
			__v[1020] = mread("u8", __v[1018])
			__v[1022] = __v[1020]
			__v[1024] = (__v[1016] + 48)
			__v[1026] = mread("ptr", __v[1024])
			__v[1028] = (__v[1026] + 74)
			__v[1030] = mread("u8", __v[1028])
			__v[1032] = (__v[1020] < __v[1030])
			if __v[1032] then
				_dispatchPc = 68
			else
				_dispatchPc = 73
			end
		elseif _dispatchPc == 68 then
			__v[1034] = (__v[1026] + 48)
			__v[1036] = mread("u32", __v[1034])
			__v[1038] = mread("ptr", __v[1026])
			__v[1040] = (__v[1038] + 48)
			__v[1042] = mread("ptr", __v[1040])
			__v[1044] = (__v[1026] + 196)
			__v[1046], __v[1047] = __v[1030], 0
			__v[1048], __v[1049] = __v[1020], 0
			__v[1050], __v[1051] = bit32.band(__v[1046] - __v[1048], 0xFFFFFFFF), bit32.band(__v[1047] - __v[1049] - (__v[1046] < __v[1048] and 1 or 0), 0xFFFFFFFF)
			__v[1052], __v[1053] = bit32.band(__v[1050], 3), bit32.band(__v[1051], 0)
			__v[1054] = (__v[1052] == 0 and __v[1053] == 0)
			if __v[1054] then
				__v[1076], __v[1077], __v[1078], __v[1079] = __v[1046], __v[1047], nil, nil
				_dispatchPc = 70
			else
				__v[1056], __v[1057], __v[1058], __v[1059] = __v[1046], __v[1047], 0, 0
				_dispatchPc = 69
			end
		elseif _dispatchPc == 69 then
			__v[1060], __v[1061] = bit32.band(__v[1056] + 4294967295, 0xFFFFFFFF), bit32.band(__v[1057] + 4294967295 + (__v[1056] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1062] = (__v[1044] + (bit32.bxor(__v[1060], 2147483648) - 2147483648) * 2)
			__v[1064] = mread("u16", __v[1062])
			__v[1066], __v[1067] = __v[1064], 0
			__v[1068] = (__v[1042] + (bit32.bxor(__v[1066], 2147483648) - 2147483648) * 16)
			__v[1070] = (__v[1068] + 12)
			mwrite("u32", __v[1070], __v[1036])
			__v[1072], __v[1073] = bit32.band(__v[1058] + 1, 0xFFFFFFFF), bit32.band(__v[1059] + 0 + (__v[1058] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1074] = (__v[1072] == __v[1052] and __v[1073] == __v[1053])
			if __v[1074] then
				__v[1076], __v[1077], __v[1078], __v[1079] = __v[1060], __v[1061], __v[1060], __v[1061]
				_dispatchPc = 70
			else
				__v[1056], __v[1057], __v[1058], __v[1059] = __v[1060], __v[1061], __v[1072], __v[1073]
				_dispatchPc = 69
			end
		elseif _dispatchPc == 70 then
			__v[1080], __v[1081] = bit32.band(__v[1048] - __v[1046], 0xFFFFFFFF), bit32.band(__v[1049] - __v[1047] - (__v[1048] < __v[1046] and 1 or 0), 0xFFFFFFFF)
			__v[1082] = (__v[1081] > 4294967295 or (__v[1081] == 4294967295 and __v[1080] > 4294967292))
			if __v[1082] then
				__v[1136], __v[1137] = __v[1078], __v[1079]
				_dispatchPc = 72
			else
				__v[1084], __v[1085] = __v[1076], __v[1077]
				_dispatchPc = 71
			end
		elseif _dispatchPc == 71 then
			__v[1086] = (__v[1044] + (bit32.bxor(__v[1084], 2147483648) - 2147483648) * 2)
			__v[1088] = (__v[1086] - 2)
			__v[1090] = mread("u16", __v[1088])
			__v[1092], __v[1093] = __v[1090], 0
			__v[1094] = (__v[1042] + (bit32.bxor(__v[1092], 2147483648) - 2147483648) * 16)
			__v[1096] = (__v[1094] + 12)
			mwrite("u32", __v[1096], __v[1036])
			__v[1098] = (__v[1044] + (bit32.bxor(__v[1084], 2147483648) - 2147483648) * 2)
			__v[1100] = (__v[1098] - 4)
			__v[1102] = mread("u16", __v[1100])
			__v[1104], __v[1105] = __v[1102], 0
			__v[1106] = (__v[1042] + (bit32.bxor(__v[1104], 2147483648) - 2147483648) * 16)
			__v[1108] = (__v[1106] + 12)
			mwrite("u32", __v[1108], __v[1036])
			__v[1110] = (__v[1044] + (bit32.bxor(__v[1084], 2147483648) - 2147483648) * 2)
			__v[1112] = (__v[1110] - 6)
			__v[1114] = mread("u16", __v[1112])
			__v[1116], __v[1117] = __v[1114], 0
			__v[1118] = (__v[1042] + (bit32.bxor(__v[1116], 2147483648) - 2147483648) * 16)
			__v[1120] = (__v[1118] + 12)
			mwrite("u32", __v[1120], __v[1036])
			__v[1122], __v[1123] = bit32.band(__v[1084] + 4294967292, 0xFFFFFFFF), bit32.band(__v[1085] + 4294967295 + (__v[1084] + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1124] = (__v[1044] + (bit32.bxor(__v[1122], 2147483648) - 2147483648) * 2)
			__v[1126] = mread("u16", __v[1124])
			__v[1128], __v[1129] = __v[1126], 0
			__v[1130] = (__v[1042] + (bit32.bxor(__v[1128], 2147483648) - 2147483648) * 16)
			__v[1132] = (__v[1130] + 12)
			mwrite("u32", __v[1132], __v[1036])
			__v[1134] = (__v[1123] > __v[1049] or (__v[1123] == __v[1049] and __v[1122] > __v[1048]))
			if __v[1134] then
				__v[1084], __v[1085] = __v[1122], __v[1123]
				_dispatchPc = 71
			else
				__v[1136], __v[1137] = __v[1122], __v[1123]
				_dispatchPc = 72
			end
		elseif _dispatchPc == 72 then
			__v[1138] = bit32.band(__v[1136], 255)
			mwrite("u8", __v[1028], __v[1138])
			_dispatchPc = 73
		elseif _dispatchPc == 73 then
			__v[1140] = (__v[1010] + 13)
			__v[1142] = mread("u8", __v[1140])
			__v[1144] = (__v[1142] == 0)
			if __v[1144] then
				_dispatchPc = 75
			else
				_dispatchPc = 74
			end
		elseif _dispatchPc == 74 then
			__v[1146] = luaK_codeABC(__v[984], 35, __v[1022], 0, 0)
			_dispatchPc = 75
		elseif _dispatchPc == 75 then
			__v[1148] = mread("u8", __v[988])
			__v[1150] = __v[1148]
			__v[1152] = (__v[984] + 60)
			mwrite("u32", __v[1152], __v[1150])
			__v[1154] = (__v[1010] + 8)
			__v[1156] = mread("u32", __v[1154])
			luaK_patchtohere(__v[984], __v[1156])
			__v[1158] = mread("ptr", v31)
			luaK_patchlist(__v[1158], __v[1004], __v[986])
			_dispatchPc = 76
		elseif _dispatchPc == 76 then
			__v[1364] = mread("ptr", __v[992])
			__v[1366] = mread("ptr", __v[1364])
			mwrite("ptr", __v[992], __v[1366])
			__v[1368] = (__v[984] + 24)
			__v[1370] = mread("ptr", __v[1368])
			__v[1372] = (__v[1364] + 12)
			__v[1374] = mread("u8", __v[1372])
			__v[1376] = __v[1374]
			__v[1378] = (__v[1370] + 48)
			__v[1380] = mread("ptr", __v[1378])
			__v[1382] = (__v[1380] + 74)
			__v[1384] = mread("u8", __v[1382])
			__v[1386] = (__v[1374] < __v[1384])
			if __v[1386] then
				_dispatchPc = 77
			else
				_dispatchPc = 82
			end
		elseif _dispatchPc == 77 then
			__v[1388] = (__v[1380] + 48)
			__v[1390] = mread("u32", __v[1388])
			__v[1392] = mread("ptr", __v[1380])
			__v[1394] = (__v[1392] + 48)
			__v[1396] = mread("ptr", __v[1394])
			__v[1398] = (__v[1380] + 196)
			__v[1400], __v[1401] = __v[1384], 0
			__v[1402], __v[1403] = __v[1374], 0
			__v[1404], __v[1405] = bit32.band(__v[1400] - __v[1402], 0xFFFFFFFF), bit32.band(__v[1401] - __v[1403] - (__v[1400] < __v[1402] and 1 or 0), 0xFFFFFFFF)
			__v[1406], __v[1407] = bit32.band(__v[1404], 3), bit32.band(__v[1405], 0)
			__v[1408] = (__v[1406] == 0 and __v[1407] == 0)
			if __v[1408] then
				__v[1430], __v[1431], __v[1432], __v[1433] = __v[1400], __v[1401], nil, nil
				_dispatchPc = 79
			else
				__v[1410], __v[1411], __v[1412], __v[1413] = __v[1400], __v[1401], 0, 0
				_dispatchPc = 78
			end
		elseif _dispatchPc == 78 then
			__v[1414], __v[1415] = bit32.band(__v[1410] + 4294967295, 0xFFFFFFFF), bit32.band(__v[1411] + 4294967295 + (__v[1410] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1416] = (__v[1398] + (bit32.bxor(__v[1414], 2147483648) - 2147483648) * 2)
			__v[1418] = mread("u16", __v[1416])
			__v[1420], __v[1421] = __v[1418], 0
			__v[1422] = (__v[1396] + (bit32.bxor(__v[1420], 2147483648) - 2147483648) * 16)
			__v[1424] = (__v[1422] + 12)
			mwrite("u32", __v[1424], __v[1390])
			__v[1426], __v[1427] = bit32.band(__v[1412] + 1, 0xFFFFFFFF), bit32.band(__v[1413] + 0 + (__v[1412] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1428] = (__v[1426] == __v[1406] and __v[1427] == __v[1407])
			if __v[1428] then
				__v[1430], __v[1431], __v[1432], __v[1433] = __v[1414], __v[1415], __v[1414], __v[1415]
				_dispatchPc = 79
			else
				__v[1410], __v[1411], __v[1412], __v[1413] = __v[1414], __v[1415], __v[1426], __v[1427]
				_dispatchPc = 78
			end
		elseif _dispatchPc == 79 then
			__v[1434], __v[1435] = bit32.band(__v[1402] - __v[1400], 0xFFFFFFFF), bit32.band(__v[1403] - __v[1401] - (__v[1402] < __v[1400] and 1 or 0), 0xFFFFFFFF)
			__v[1436] = (__v[1435] > 4294967295 or (__v[1435] == 4294967295 and __v[1434] > 4294967292))
			if __v[1436] then
				__v[1490], __v[1491] = __v[1432], __v[1433]
				_dispatchPc = 81
			else
				__v[1438], __v[1439] = __v[1430], __v[1431]
				_dispatchPc = 80
			end
		elseif _dispatchPc == 80 then
			__v[1440] = (__v[1398] + (bit32.bxor(__v[1438], 2147483648) - 2147483648) * 2)
			__v[1442] = (__v[1440] - 2)
			__v[1444] = mread("u16", __v[1442])
			__v[1446], __v[1447] = __v[1444], 0
			__v[1448] = (__v[1396] + (bit32.bxor(__v[1446], 2147483648) - 2147483648) * 16)
			__v[1450] = (__v[1448] + 12)
			mwrite("u32", __v[1450], __v[1390])
			__v[1452] = (__v[1398] + (bit32.bxor(__v[1438], 2147483648) - 2147483648) * 2)
			__v[1454] = (__v[1452] - 4)
			__v[1456] = mread("u16", __v[1454])
			__v[1458], __v[1459] = __v[1456], 0
			__v[1460] = (__v[1396] + (bit32.bxor(__v[1458], 2147483648) - 2147483648) * 16)
			__v[1462] = (__v[1460] + 12)
			mwrite("u32", __v[1462], __v[1390])
			__v[1464] = (__v[1398] + (bit32.bxor(__v[1438], 2147483648) - 2147483648) * 2)
			__v[1466] = (__v[1464] - 6)
			__v[1468] = mread("u16", __v[1466])
			__v[1470], __v[1471] = __v[1468], 0
			__v[1472] = (__v[1396] + (bit32.bxor(__v[1470], 2147483648) - 2147483648) * 16)
			__v[1474] = (__v[1472] + 12)
			mwrite("u32", __v[1474], __v[1390])
			__v[1476], __v[1477] = bit32.band(__v[1438] + 4294967292, 0xFFFFFFFF), bit32.band(__v[1439] + 4294967295 + (__v[1438] + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[1478] = (__v[1398] + (bit32.bxor(__v[1476], 2147483648) - 2147483648) * 2)
			__v[1480] = mread("u16", __v[1478])
			__v[1482], __v[1483] = __v[1480], 0
			__v[1484] = (__v[1396] + (bit32.bxor(__v[1482], 2147483648) - 2147483648) * 16)
			__v[1486] = (__v[1484] + 12)
			mwrite("u32", __v[1486], __v[1390])
			__v[1488] = (__v[1477] > __v[1403] or (__v[1477] == __v[1403] and __v[1476] > __v[1402]))
			if __v[1488] then
				__v[1438], __v[1439] = __v[1476], __v[1477]
				_dispatchPc = 80
			else
				__v[1490], __v[1491] = __v[1476], __v[1477]
				_dispatchPc = 81
			end
		elseif _dispatchPc == 81 then
			__v[1492] = bit32.band(__v[1490], 255)
			mwrite("u8", __v[1382], __v[1492])
			_dispatchPc = 82
		elseif _dispatchPc == 82 then
			__v[1494] = (__v[1364] + 13)
			__v[1496] = mread("u8", __v[1494])
			__v[1498] = (__v[1496] == 0)
			if __v[1498] then
				_dispatchPc = 84
			else
				_dispatchPc = 83
			end
		elseif _dispatchPc == 83 then
			__v[1500] = luaK_codeABC(__v[984], 35, __v[1376], 0, 0)
			_dispatchPc = 84
		elseif _dispatchPc == 84 then
			__v[1502] = mread("u8", __v[988])
			__v[1504] = __v[1502]
			__v[1506] = (__v[984] + 60)
			mwrite("u32", __v[1506], __v[1504])
			__v[1508] = (__v[1364] + 8)
			__v[1510] = mread("u32", __v[1508])
			luaK_patchtohere(__v[984], __v[1510])
			llvm_lifetime_end_p0(v14)
			llvm_lifetime_end_p0(v13)
			__v[1940] = true
			_dispatchPc = 163
		elseif _dispatchPc == 85 then
			__v[686] = mread("ptr", v31)
			llvm_lifetime_start_p0(v11)
			mwrite("u32", v46, 4294967295)
			mwrite("u8", v47, 1)
			__v[688] = (__v[686] + 74)
			__v[690] = mread("u8", __v[688])
			mwrite("u8", v48, __v[690])
			mwrite("u8", v49, 0)
			__v[692] = (__v[686] + 40)
			__v[694] = mread("ptr", __v[692])
			mwrite("ptr", v11, __v[694])
			mwrite("ptr", __v[692], v11)
			luaX_next(a0)
			__v[696] = mread("u32", v29)
			__v[698] = (__v[696] == 285)
			if __v[698] then
				_dispatchPc = 87
			else
				_dispatchPc = 86
			end
		elseif _dispatchPc == 86 then
			__v[700] = mread("ptr", v23)
			__v[702] = luaX_token2str(a0, 285)
			__v[704] = luaO_pushfstring(__v[700], _str, __v[702])
			luaX_syntaxerror(a0, __v[704])
			_dispatchPc = 87
		elseif _dispatchPc == 87 then
			__v[706] = mread("ptr", v33)
			luaX_next(a0)
			__v[708] = mread("u32", v29)
			if __v[708] == 61 then
				_dispatchPc = 98
			elseif __v[708] == 44 or __v[708] == 267 then
				_dispatchPc = 88
			else
				_dispatchPc = 106
			end
		elseif _dispatchPc == 88 then
			__v[764] = mread("ptr", v31)
			llvm_lifetime_start_p0(v10)
			__v[766] = (__v[764] + 60)
			__v[768] = mread("u32", __v[766])
			__v[770] = luaX_newstring(a0, _str_22, 15, 0)
			new_localvar(a0, __v[770], 0)
			__v[772] = luaX_newstring(a0, _str_23, 11, 0)
			new_localvar(a0, __v[772], 1)
			__v[774] = luaX_newstring(a0, _str_24, 13, 0)
			new_localvar(a0, __v[774], 2)
			new_localvar(a0, __v[706], 3)
			__v[776] = mread("u32", v29)
			__v[778] = (__v[776] == 44)
			if __v[778] then
				__v[780] = 4
				_dispatchPc = 89
			else
				__v[802], __v[804] = __v[776], 1
				_dispatchPc = 93
			end
		elseif _dispatchPc == 89 then
			luaX_next(a0)
			__v[782] = mread("u32", v29)
			__v[784] = (__v[782] == 285)
			if __v[784] then
				_dispatchPc = 91
			else
				_dispatchPc = 90
			end
		elseif _dispatchPc == 90 then
			__v[786] = mread("ptr", v23)
			__v[788] = luaX_token2str(a0, 285)
			__v[790] = luaO_pushfstring(__v[786], _str, __v[788])
			luaX_syntaxerror(a0, __v[790])
			_dispatchPc = 91
		elseif _dispatchPc == 91 then
			__v[792] = mread("ptr", v33)
			luaX_next(a0)
			__v[794] = bit32.band((__v[780] + 1), 4294967295)
			new_localvar(a0, __v[792], __v[780])
			__v[796] = mread("u32", v29)
			__v[798] = (__v[796] == 44)
			if __v[798] then
				__v[780] = __v[794]
				_dispatchPc = 89
			else
				_dispatchPc = 92
			end
		elseif _dispatchPc == 92 then
			__v[800] = bit32.band((__v[780] + 4294967294), 4294967295)
			__v[802], __v[804] = __v[796], __v[800]
			_dispatchPc = 93
		elseif _dispatchPc == 93 then
			__v[806] = (__v[802] == 267)
			if __v[806] then
				_dispatchPc = 95
			else
				_dispatchPc = 94
			end
		elseif _dispatchPc == 94 then
			__v[808] = mread("ptr", v23)
			__v[810] = luaX_token2str(a0, 267)
			__v[812] = luaO_pushfstring(__v[808], _str, __v[810])
			luaX_syntaxerror(a0, __v[812])
			_dispatchPc = 95
		elseif _dispatchPc == 95 then
			luaX_next(a0)
			__v[814] = mread("u32", v30)
			__v[816] = subexpr(a0, v10, 0)
			__v[818] = mread("u32", v29)
			__v[820] = (__v[818] == 44)
			if __v[820] then
				__v[822] = 1
				_dispatchPc = 96
			else
				__v[834] = 1
				_dispatchPc = 97
			end
		elseif _dispatchPc == 96 then
			luaX_next(a0)
			__v[824] = mread("ptr", v31)
			luaK_exp2nextreg(__v[824], v10)
			__v[826] = subexpr(a0, v10, 0)
			__v[828] = bit32.band((__v[822] + 1), 4294967295)
			__v[830] = mread("u32", v29)
			__v[832] = (__v[830] == 44)
			if __v[832] then
				__v[822] = __v[828]
				_dispatchPc = 96
			else
				__v[834] = __v[828]
				_dispatchPc = 97
			end
		elseif _dispatchPc == 97 then
			adjust_assign(a0, 3, __v[834], v10)
			luaK_checkstack(__v[764], 3)
			forbody(a0, __v[768], __v[814], __v[804], 0)
			llvm_lifetime_end_p0(v10)
			_dispatchPc = 107
		elseif _dispatchPc == 98 then
			__v[710] = mread("ptr", v31)
			__v[712] = (__v[710] + 60)
			__v[714] = mread("u32", __v[712])
			__v[716] = luaX_newstring(a0, _str_19, 11, 0)
			new_localvar(a0, __v[716], 0)
			__v[718] = luaX_newstring(a0, _str_20, 11, 0)
			new_localvar(a0, __v[718], 1)
			__v[720] = luaX_newstring(a0, _str_21, 10, 0)
			new_localvar(a0, __v[720], 2)
			new_localvar(a0, __v[706], 3)
			__v[722] = mread("u32", v29)
			__v[724] = (__v[722] == 61)
			if __v[724] then
				_dispatchPc = 100
			else
				_dispatchPc = 99
			end
		elseif _dispatchPc == 99 then
			__v[726] = mread("ptr", v23)
			__v[728] = luaX_token2str(a0, 61)
			__v[730] = luaO_pushfstring(__v[726], _str, __v[728])
			luaX_syntaxerror(a0, __v[730])
			_dispatchPc = 100
		elseif _dispatchPc == 100 then
			luaX_next(a0)
			llvm_lifetime_start_p0(v2)
			__v[732] = subexpr(a0, v2, 0)
			__v[734] = mread("ptr", v31)
			luaK_exp2nextreg(__v[734], v2)
			llvm_lifetime_end_p0(v2)
			__v[736] = mread("u32", v29)
			__v[738] = (__v[736] == 44)
			if __v[738] then
				_dispatchPc = 102
			else
				_dispatchPc = 101
			end
		elseif _dispatchPc == 101 then
			__v[740] = mread("ptr", v23)
			__v[742] = luaX_token2str(a0, 44)
			__v[744] = luaO_pushfstring(__v[740], _str, __v[742])
			luaX_syntaxerror(a0, __v[744])
			_dispatchPc = 102
		elseif _dispatchPc == 102 then
			luaX_next(a0)
			llvm_lifetime_start_p0(v3)
			__v[746] = subexpr(a0, v3, 0)
			__v[748] = mread("ptr", v31)
			luaK_exp2nextreg(__v[748], v3)
			llvm_lifetime_end_p0(v3)
			__v[750] = mread("u32", v29)
			__v[752] = (__v[750] == 44)
			if __v[752] then
				_dispatchPc = 104
			else
				_dispatchPc = 103
			end
		elseif _dispatchPc == 103 then
			__v[758] = mread("u32", __v[712])
			__v[760] = luaK_numberK(__v[710], 1.0)
			__v[762] = luaK_codeABx(__v[710], 1, __v[758], __v[760])
			luaK_reserveregs(__v[710], 1)
			_dispatchPc = 105
		elseif _dispatchPc == 104 then
			luaX_next(a0)
			llvm_lifetime_start_p0(v4)
			__v[754] = subexpr(a0, v4, 0)
			__v[756] = mread("ptr", v31)
			luaK_exp2nextreg(__v[756], v4)
			llvm_lifetime_end_p0(v4)
			_dispatchPc = 105
		elseif _dispatchPc == 105 then
			forbody(a0, __v[714], v68, 1, 1)
			_dispatchPc = 107
		elseif _dispatchPc == 106 then
			luaX_syntaxerror(a0, _str_18)
			_dispatchPc = 107
		elseif _dispatchPc == 107 then
			check_match(a0, 262, 264, v68)
			__v[836] = mread("ptr", __v[692])
			__v[838] = mread("ptr", __v[836])
			mwrite("ptr", __v[692], __v[838])
			__v[840] = (__v[686] + 24)
			__v[842] = mread("ptr", __v[840])
			__v[844] = (__v[836] + 12)
			__v[846] = mread("u8", __v[844])
			__v[848] = __v[846]
			__v[850] = (__v[842] + 48)
			__v[852] = mread("ptr", __v[850])
			__v[854] = (__v[852] + 74)
			__v[856] = mread("u8", __v[854])
			__v[858] = (__v[846] < __v[856])
			if __v[858] then
				_dispatchPc = 108
			else
				_dispatchPc = 113
			end
		elseif _dispatchPc == 108 then
			__v[860] = (__v[852] + 48)
			__v[862] = mread("u32", __v[860])
			__v[864] = mread("ptr", __v[852])
			__v[866] = (__v[864] + 48)
			__v[868] = mread("ptr", __v[866])
			__v[870] = (__v[852] + 196)
			__v[872], __v[873] = __v[856], 0
			__v[874], __v[875] = __v[846], 0
			__v[876], __v[877] = bit32.band(__v[872] - __v[874], 0xFFFFFFFF), bit32.band(__v[873] - __v[875] - (__v[872] < __v[874] and 1 or 0), 0xFFFFFFFF)
			__v[878], __v[879] = bit32.band(__v[876], 3), bit32.band(__v[877], 0)
			__v[880] = (__v[878] == 0 and __v[879] == 0)
			if __v[880] then
				__v[902], __v[903], __v[904], __v[905] = __v[872], __v[873], nil, nil
				_dispatchPc = 110
			else
				__v[882], __v[883], __v[884], __v[885] = __v[872], __v[873], 0, 0
				_dispatchPc = 109
			end
		elseif _dispatchPc == 109 then
			__v[886], __v[887] = bit32.band(__v[882] + 4294967295, 0xFFFFFFFF), bit32.band(__v[883] + 4294967295 + (__v[882] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[888] = (__v[870] + (bit32.bxor(__v[886], 2147483648) - 2147483648) * 2)
			__v[890] = mread("u16", __v[888])
			__v[892], __v[893] = __v[890], 0
			__v[894] = (__v[868] + (bit32.bxor(__v[892], 2147483648) - 2147483648) * 16)
			__v[896] = (__v[894] + 12)
			mwrite("u32", __v[896], __v[862])
			__v[898], __v[899] = bit32.band(__v[884] + 1, 0xFFFFFFFF), bit32.band(__v[885] + 0 + (__v[884] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[900] = (__v[898] == __v[878] and __v[899] == __v[879])
			if __v[900] then
				__v[902], __v[903], __v[904], __v[905] = __v[886], __v[887], __v[886], __v[887]
				_dispatchPc = 110
			else
				__v[882], __v[883], __v[884], __v[885] = __v[886], __v[887], __v[898], __v[899]
				_dispatchPc = 109
			end
		elseif _dispatchPc == 110 then
			__v[906], __v[907] = bit32.band(__v[874] - __v[872], 0xFFFFFFFF), bit32.band(__v[875] - __v[873] - (__v[874] < __v[872] and 1 or 0), 0xFFFFFFFF)
			__v[908] = (__v[907] > 4294967295 or (__v[907] == 4294967295 and __v[906] > 4294967292))
			if __v[908] then
				__v[962], __v[963] = __v[904], __v[905]
				_dispatchPc = 112
			else
				__v[910], __v[911] = __v[902], __v[903]
				_dispatchPc = 111
			end
		elseif _dispatchPc == 111 then
			__v[912] = (__v[870] + (bit32.bxor(__v[910], 2147483648) - 2147483648) * 2)
			__v[914] = (__v[912] - 2)
			__v[916] = mread("u16", __v[914])
			__v[918], __v[919] = __v[916], 0
			__v[920] = (__v[868] + (bit32.bxor(__v[918], 2147483648) - 2147483648) * 16)
			__v[922] = (__v[920] + 12)
			mwrite("u32", __v[922], __v[862])
			__v[924] = (__v[870] + (bit32.bxor(__v[910], 2147483648) - 2147483648) * 2)
			__v[926] = (__v[924] - 4)
			__v[928] = mread("u16", __v[926])
			__v[930], __v[931] = __v[928], 0
			__v[932] = (__v[868] + (bit32.bxor(__v[930], 2147483648) - 2147483648) * 16)
			__v[934] = (__v[932] + 12)
			mwrite("u32", __v[934], __v[862])
			__v[936] = (__v[870] + (bit32.bxor(__v[910], 2147483648) - 2147483648) * 2)
			__v[938] = (__v[936] - 6)
			__v[940] = mread("u16", __v[938])
			__v[942], __v[943] = __v[940], 0
			__v[944] = (__v[868] + (bit32.bxor(__v[942], 2147483648) - 2147483648) * 16)
			__v[946] = (__v[944] + 12)
			mwrite("u32", __v[946], __v[862])
			__v[948], __v[949] = bit32.band(__v[910] + 4294967292, 0xFFFFFFFF), bit32.band(__v[911] + 4294967295 + (__v[910] + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[950] = (__v[870] + (bit32.bxor(__v[948], 2147483648) - 2147483648) * 2)
			__v[952] = mread("u16", __v[950])
			__v[954], __v[955] = __v[952], 0
			__v[956] = (__v[868] + (bit32.bxor(__v[954], 2147483648) - 2147483648) * 16)
			__v[958] = (__v[956] + 12)
			mwrite("u32", __v[958], __v[862])
			__v[960] = (__v[949] > __v[875] or (__v[949] == __v[875] and __v[948] > __v[874]))
			if __v[960] then
				__v[910], __v[911] = __v[948], __v[949]
				_dispatchPc = 111
			else
				__v[962], __v[963] = __v[948], __v[949]
				_dispatchPc = 112
			end
		elseif _dispatchPc == 112 then
			__v[964] = bit32.band(__v[962], 255)
			mwrite("u8", __v[854], __v[964])
			_dispatchPc = 113
		elseif _dispatchPc == 113 then
			__v[966] = (__v[836] + 13)
			__v[968] = mread("u8", __v[966])
			__v[970] = (__v[968] == 0)
			if __v[970] then
				_dispatchPc = 115
			else
				_dispatchPc = 114
			end
		elseif _dispatchPc == 114 then
			__v[972] = luaK_codeABC(__v[686], 35, __v[848], 0, 0)
			_dispatchPc = 115
		elseif _dispatchPc == 115 then
			__v[974] = mread("u8", __v[688])
			__v[976] = __v[974]
			__v[978] = (__v[686] + 60)
			mwrite("u32", __v[978], __v[976])
			__v[980] = (__v[836] + 8)
			__v[982] = mread("u32", __v[980])
			luaK_patchtohere(__v[686], __v[982])
			llvm_lifetime_end_p0(v11)
			__v[1940] = true
			_dispatchPc = 163
		elseif _dispatchPc == 116 then
			luaX_next(a0)
			block(a0)
			check_match(a0, 262, 259, v68)
			__v[1940] = true
			_dispatchPc = 163
		elseif _dispatchPc == 117 then
			__v[346] = mread("ptr", v31)
			llvm_lifetime_start_p0(v9)
			luaX_next(a0)
			__v[348] = luaK_getlabel(__v[346])
			llvm_lifetime_start_p0(v8)
			__v[350] = subexpr(a0, v8, 0)
			__v[352] = mread("u32", v8)
			__v[354] = (__v[352] == 1)
			if __v[354] then
				_dispatchPc = 118
			else
				_dispatchPc = 119
			end
		elseif _dispatchPc == 118 then
			mwrite("u32", v8, 3)
			_dispatchPc = 119
		elseif _dispatchPc == 119 then
			__v[356] = mread("ptr", v31)
			luaK_goiftrue(__v[356], v8)
			__v[358] = mread("u32", v50)
			llvm_lifetime_end_p0(v8)
			mwrite("u32", v51, 4294967295)
			mwrite("u8", v52, 1)
			__v[360] = (__v[346] + 74)
			__v[362] = mread("u8", __v[360])
			mwrite("u8", v53, __v[362])
			mwrite("u8", v54, 0)
			__v[364] = (__v[346] + 40)
			__v[366] = mread("ptr", __v[364])
			mwrite("ptr", v9, __v[366])
			mwrite("ptr", __v[364], v9)
			__v[368] = mread("u32", v29)
			__v[370] = (__v[368] == 259)
			if __v[370] then
				_dispatchPc = 121
			else
				_dispatchPc = 120
			end
		elseif _dispatchPc == 120 then
			__v[372] = mread("ptr", v23)
			__v[374] = luaX_token2str(a0, 259)
			__v[376] = luaO_pushfstring(__v[372], _str, __v[374])
			luaX_syntaxerror(a0, __v[376])
			_dispatchPc = 121
		elseif _dispatchPc == 121 then
			luaX_next(a0)
			__v[378] = mread("ptr", v31)
			llvm_lifetime_start_p0(v7)
			mwrite("u32", v55, 4294967295)
			mwrite("u8", v56, 0)
			__v[380] = (__v[378] + 74)
			__v[382] = mread("u8", __v[380])
			mwrite("u8", v57, __v[382])
			mwrite("u8", v58, 0)
			__v[384] = (__v[378] + 40)
			__v[386] = mread("ptr", __v[384])
			mwrite("ptr", v7, __v[386])
			mwrite("ptr", __v[384], v7)
			chunk(a0)
			__v[388] = mread("ptr", __v[384])
			__v[390] = mread("ptr", __v[388])
			mwrite("ptr", __v[384], __v[390])
			__v[392] = (__v[378] + 24)
			__v[394] = mread("ptr", __v[392])
			__v[396] = (__v[388] + 12)
			__v[398] = mread("u8", __v[396])
			__v[400] = __v[398]
			__v[402] = (__v[394] + 48)
			__v[404] = mread("ptr", __v[402])
			__v[406] = (__v[404] + 74)
			__v[408] = mread("u8", __v[406])
			__v[410] = (__v[398] < __v[408])
			if __v[410] then
				_dispatchPc = 122
			else
				_dispatchPc = 127
			end
		elseif _dispatchPc == 122 then
			__v[412] = (__v[404] + 48)
			__v[414] = mread("u32", __v[412])
			__v[416] = mread("ptr", __v[404])
			__v[418] = (__v[416] + 48)
			__v[420] = mread("ptr", __v[418])
			__v[422] = (__v[404] + 196)
			__v[424], __v[425] = __v[408], 0
			__v[426], __v[427] = __v[398], 0
			__v[428], __v[429] = bit32.band(__v[424] - __v[426], 0xFFFFFFFF), bit32.band(__v[425] - __v[427] - (__v[424] < __v[426] and 1 or 0), 0xFFFFFFFF)
			__v[430], __v[431] = bit32.band(__v[428], 3), bit32.band(__v[429], 0)
			__v[432] = (__v[430] == 0 and __v[431] == 0)
			if __v[432] then
				__v[454], __v[455], __v[456], __v[457] = __v[424], __v[425], nil, nil
				_dispatchPc = 124
			else
				__v[434], __v[435], __v[436], __v[437] = __v[424], __v[425], 0, 0
				_dispatchPc = 123
			end
		elseif _dispatchPc == 123 then
			__v[438], __v[439] = bit32.band(__v[434] + 4294967295, 0xFFFFFFFF), bit32.band(__v[435] + 4294967295 + (__v[434] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[440] = (__v[422] + (bit32.bxor(__v[438], 2147483648) - 2147483648) * 2)
			__v[442] = mread("u16", __v[440])
			__v[444], __v[445] = __v[442], 0
			__v[446] = (__v[420] + (bit32.bxor(__v[444], 2147483648) - 2147483648) * 16)
			__v[448] = (__v[446] + 12)
			mwrite("u32", __v[448], __v[414])
			__v[450], __v[451] = bit32.band(__v[436] + 1, 0xFFFFFFFF), bit32.band(__v[437] + 0 + (__v[436] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[452] = (__v[450] == __v[430] and __v[451] == __v[431])
			if __v[452] then
				__v[454], __v[455], __v[456], __v[457] = __v[438], __v[439], __v[438], __v[439]
				_dispatchPc = 124
			else
				__v[434], __v[435], __v[436], __v[437] = __v[438], __v[439], __v[450], __v[451]
				_dispatchPc = 123
			end
		elseif _dispatchPc == 124 then
			__v[458], __v[459] = bit32.band(__v[426] - __v[424], 0xFFFFFFFF), bit32.band(__v[427] - __v[425] - (__v[426] < __v[424] and 1 or 0), 0xFFFFFFFF)
			__v[460] = (__v[459] > 4294967295 or (__v[459] == 4294967295 and __v[458] > 4294967292))
			if __v[460] then
				__v[514], __v[515] = __v[456], __v[457]
				_dispatchPc = 126
			else
				__v[462], __v[463] = __v[454], __v[455]
				_dispatchPc = 125
			end
		elseif _dispatchPc == 125 then
			__v[464] = (__v[422] + (bit32.bxor(__v[462], 2147483648) - 2147483648) * 2)
			__v[466] = (__v[464] - 2)
			__v[468] = mread("u16", __v[466])
			__v[470], __v[471] = __v[468], 0
			__v[472] = (__v[420] + (bit32.bxor(__v[470], 2147483648) - 2147483648) * 16)
			__v[474] = (__v[472] + 12)
			mwrite("u32", __v[474], __v[414])
			__v[476] = (__v[422] + (bit32.bxor(__v[462], 2147483648) - 2147483648) * 2)
			__v[478] = (__v[476] - 4)
			__v[480] = mread("u16", __v[478])
			__v[482], __v[483] = __v[480], 0
			__v[484] = (__v[420] + (bit32.bxor(__v[482], 2147483648) - 2147483648) * 16)
			__v[486] = (__v[484] + 12)
			mwrite("u32", __v[486], __v[414])
			__v[488] = (__v[422] + (bit32.bxor(__v[462], 2147483648) - 2147483648) * 2)
			__v[490] = (__v[488] - 6)
			__v[492] = mread("u16", __v[490])
			__v[494], __v[495] = __v[492], 0
			__v[496] = (__v[420] + (bit32.bxor(__v[494], 2147483648) - 2147483648) * 16)
			__v[498] = (__v[496] + 12)
			mwrite("u32", __v[498], __v[414])
			__v[500], __v[501] = bit32.band(__v[462] + 4294967292, 0xFFFFFFFF), bit32.band(__v[463] + 4294967295 + (__v[462] + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[502] = (__v[422] + (bit32.bxor(__v[500], 2147483648) - 2147483648) * 2)
			__v[504] = mread("u16", __v[502])
			__v[506], __v[507] = __v[504], 0
			__v[508] = (__v[420] + (bit32.bxor(__v[506], 2147483648) - 2147483648) * 16)
			__v[510] = (__v[508] + 12)
			mwrite("u32", __v[510], __v[414])
			__v[512] = (__v[501] > __v[427] or (__v[501] == __v[427] and __v[500] > __v[426]))
			if __v[512] then
				__v[462], __v[463] = __v[500], __v[501]
				_dispatchPc = 125
			else
				__v[514], __v[515] = __v[500], __v[501]
				_dispatchPc = 126
			end
		elseif _dispatchPc == 126 then
			__v[516] = bit32.band(__v[514], 255)
			mwrite("u8", __v[406], __v[516])
			_dispatchPc = 127
		elseif _dispatchPc == 127 then
			__v[518] = (__v[388] + 13)
			__v[520] = mread("u8", __v[518])
			__v[522] = (__v[520] == 0)
			if __v[522] then
				_dispatchPc = 129
			else
				_dispatchPc = 128
			end
		elseif _dispatchPc == 128 then
			__v[524] = luaK_codeABC(__v[378], 35, __v[400], 0, 0)
			_dispatchPc = 129
		elseif _dispatchPc == 129 then
			__v[526] = mread("u8", __v[380])
			__v[528] = __v[526]
			__v[530] = (__v[378] + 60)
			mwrite("u32", __v[530], __v[528])
			__v[532] = (__v[388] + 8)
			__v[534] = mread("u32", __v[532])
			luaK_patchtohere(__v[378], __v[534])
			llvm_lifetime_end_p0(v7)
			__v[536] = luaK_jump(__v[346])
			luaK_patchlist(__v[346], __v[536], __v[348])
			check_match(a0, 262, 277, v68)
			__v[538] = mread("ptr", __v[364])
			__v[540] = mread("ptr", __v[538])
			mwrite("ptr", __v[364], __v[540])
			__v[542] = (__v[346] + 24)
			__v[544] = mread("ptr", __v[542])
			__v[546] = (__v[538] + 12)
			__v[548] = mread("u8", __v[546])
			__v[550] = __v[548]
			__v[552] = (__v[544] + 48)
			__v[554] = mread("ptr", __v[552])
			__v[556] = (__v[554] + 74)
			__v[558] = mread("u8", __v[556])
			__v[560] = (__v[548] < __v[558])
			if __v[560] then
				_dispatchPc = 130
			else
				_dispatchPc = 135
			end
		elseif _dispatchPc == 130 then
			__v[562] = (__v[554] + 48)
			__v[564] = mread("u32", __v[562])
			__v[566] = mread("ptr", __v[554])
			__v[568] = (__v[566] + 48)
			__v[570] = mread("ptr", __v[568])
			__v[572] = (__v[554] + 196)
			__v[574], __v[575] = __v[558], 0
			__v[576], __v[577] = __v[548], 0
			__v[578], __v[579] = bit32.band(__v[574] - __v[576], 0xFFFFFFFF), bit32.band(__v[575] - __v[577] - (__v[574] < __v[576] and 1 or 0), 0xFFFFFFFF)
			__v[580], __v[581] = bit32.band(__v[578], 3), bit32.band(__v[579], 0)
			__v[582] = (__v[580] == 0 and __v[581] == 0)
			if __v[582] then
				__v[604], __v[605], __v[606], __v[607] = __v[574], __v[575], nil, nil
				_dispatchPc = 132
			else
				__v[584], __v[585], __v[586], __v[587] = __v[574], __v[575], 0, 0
				_dispatchPc = 131
			end
		elseif _dispatchPc == 131 then
			__v[588], __v[589] = bit32.band(__v[584] + 4294967295, 0xFFFFFFFF), bit32.band(__v[585] + 4294967295 + (__v[584] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[590] = (__v[572] + (bit32.bxor(__v[588], 2147483648) - 2147483648) * 2)
			__v[592] = mread("u16", __v[590])
			__v[594], __v[595] = __v[592], 0
			__v[596] = (__v[570] + (bit32.bxor(__v[594], 2147483648) - 2147483648) * 16)
			__v[598] = (__v[596] + 12)
			mwrite("u32", __v[598], __v[564])
			__v[600], __v[601] = bit32.band(__v[586] + 1, 0xFFFFFFFF), bit32.band(__v[587] + 0 + (__v[586] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[602] = (__v[600] == __v[580] and __v[601] == __v[581])
			if __v[602] then
				__v[604], __v[605], __v[606], __v[607] = __v[588], __v[589], __v[588], __v[589]
				_dispatchPc = 132
			else
				__v[584], __v[585], __v[586], __v[587] = __v[588], __v[589], __v[600], __v[601]
				_dispatchPc = 131
			end
		elseif _dispatchPc == 132 then
			__v[608], __v[609] = bit32.band(__v[576] - __v[574], 0xFFFFFFFF), bit32.band(__v[577] - __v[575] - (__v[576] < __v[574] and 1 or 0), 0xFFFFFFFF)
			__v[610] = (__v[609] > 4294967295 or (__v[609] == 4294967295 and __v[608] > 4294967292))
			if __v[610] then
				__v[664], __v[665] = __v[606], __v[607]
				_dispatchPc = 134
			else
				__v[612], __v[613] = __v[604], __v[605]
				_dispatchPc = 133
			end
		elseif _dispatchPc == 133 then
			__v[614] = (__v[572] + (bit32.bxor(__v[612], 2147483648) - 2147483648) * 2)
			__v[616] = (__v[614] - 2)
			__v[618] = mread("u16", __v[616])
			__v[620], __v[621] = __v[618], 0
			__v[622] = (__v[570] + (bit32.bxor(__v[620], 2147483648) - 2147483648) * 16)
			__v[624] = (__v[622] + 12)
			mwrite("u32", __v[624], __v[564])
			__v[626] = (__v[572] + (bit32.bxor(__v[612], 2147483648) - 2147483648) * 2)
			__v[628] = (__v[626] - 4)
			__v[630] = mread("u16", __v[628])
			__v[632], __v[633] = __v[630], 0
			__v[634] = (__v[570] + (bit32.bxor(__v[632], 2147483648) - 2147483648) * 16)
			__v[636] = (__v[634] + 12)
			mwrite("u32", __v[636], __v[564])
			__v[638] = (__v[572] + (bit32.bxor(__v[612], 2147483648) - 2147483648) * 2)
			__v[640] = (__v[638] - 6)
			__v[642] = mread("u16", __v[640])
			__v[644], __v[645] = __v[642], 0
			__v[646] = (__v[570] + (bit32.bxor(__v[644], 2147483648) - 2147483648) * 16)
			__v[648] = (__v[646] + 12)
			mwrite("u32", __v[648], __v[564])
			__v[650], __v[651] = bit32.band(__v[612] + 4294967292, 0xFFFFFFFF), bit32.band(__v[613] + 4294967295 + (__v[612] + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[652] = (__v[572] + (bit32.bxor(__v[650], 2147483648) - 2147483648) * 2)
			__v[654] = mread("u16", __v[652])
			__v[656], __v[657] = __v[654], 0
			__v[658] = (__v[570] + (bit32.bxor(__v[656], 2147483648) - 2147483648) * 16)
			__v[660] = (__v[658] + 12)
			mwrite("u32", __v[660], __v[564])
			__v[662] = (__v[651] > __v[577] or (__v[651] == __v[577] and __v[650] > __v[576]))
			if __v[662] then
				__v[612], __v[613] = __v[650], __v[651]
				_dispatchPc = 133
			else
				__v[664], __v[665] = __v[650], __v[651]
				_dispatchPc = 134
			end
		elseif _dispatchPc == 134 then
			__v[666] = bit32.band(__v[664], 255)
			mwrite("u8", __v[556], __v[666])
			_dispatchPc = 135
		elseif _dispatchPc == 135 then
			__v[668] = (__v[538] + 13)
			__v[670] = mread("u8", __v[668])
			__v[672] = (__v[670] == 0)
			if __v[672] then
				_dispatchPc = 137
			else
				_dispatchPc = 136
			end
		elseif _dispatchPc == 136 then
			__v[674] = luaK_codeABC(__v[346], 35, __v[550], 0, 0)
			_dispatchPc = 137
		elseif _dispatchPc == 137 then
			__v[676] = mread("u8", __v[360])
			__v[678] = __v[676]
			__v[680] = (__v[346] + 60)
			mwrite("u32", __v[680], __v[678])
			__v[682] = (__v[538] + 8)
			__v[684] = mread("u32", __v[682])
			luaK_patchtohere(__v[346], __v[684])
			luaK_patchtohere(__v[346], __v[358])
			llvm_lifetime_end_p0(v9)
			__v[1940] = true
			_dispatchPc = 163
		elseif _dispatchPc == 138 then
			v69 = mread("ptr", v31)
			llvm_lifetime_start_p0(v6)
			mwrite("u32", v6, 4294967295)
			luaX_next(a0)
			llvm_lifetime_start_p0(v0)
			v70 = subexpr(a0, v0, 0)
			v71 = mread("u32", v0)
			v72 = (v71 == 1)
			if v72 then
				_dispatchPc = 139
			else
				_dispatchPc = 140
			end
		elseif _dispatchPc == 139 then
			mwrite("u32", v0, 3)
			_dispatchPc = 140
		elseif _dispatchPc == 140 then
			v73 = mread("ptr", v31)
			luaK_goiftrue(v73, v0)
			v74 = mread("u32", v59)
			llvm_lifetime_end_p0(v0)
			v75 = mread("u32", v29)
			v76 = (v75 == 274)
			if v76 then
				v81 = v74
				_dispatchPc = 141
			else
				v77 = v74
				_dispatchPc = 156
			end
		elseif _dispatchPc == 141 then
			v82 = v81
			_dispatchPc = 142
		elseif _dispatchPc == 142 then
			luaX_next(a0)
			block(a0)
			v83 = mread("u32", v29)
			if v83 == 261 then
				_dispatchPc = 152
			elseif v83 == 260 then
				_dispatchPc = 143
			else
				_dispatchPc = 157
			end
		elseif _dispatchPc == 143 then
			v92 = luaK_jump(v69)
			luaK_concat(v69, v6, v92)
			luaK_patchtohere(v69, v82)
			luaX_next(a0)
			v93 = mread("ptr", v31)
			llvm_lifetime_start_p0(v5)
			mwrite("u32", v61, 4294967295)
			mwrite("u8", v62, 0)
			v94 = (v93 + 74)
			v95 = mread("u8", v94)
			mwrite("u8", v63, v95)
			mwrite("u8", v64, 0)
			v96 = (v93 + 40)
			v97 = mread("ptr", v96)
			mwrite("ptr", v5, v97)
			mwrite("ptr", v96, v5)
			chunk(a0)
			v98 = mread("ptr", v96)
			v99 = mread("ptr", v98)
			mwrite("ptr", v96, v99)
			__v[200] = (v93 + 24)
			__v[202] = mread("ptr", __v[200])
			__v[204] = (v98 + 12)
			__v[206] = mread("u8", __v[204])
			__v[208] = __v[206]
			__v[210] = (__v[202] + 48)
			__v[212] = mread("ptr", __v[210])
			__v[214] = (__v[212] + 74)
			__v[216] = mread("u8", __v[214])
			__v[218] = (__v[206] < __v[216])
			if __v[218] then
				_dispatchPc = 144
			else
				_dispatchPc = 149
			end
		elseif _dispatchPc == 144 then
			__v[220] = (__v[212] + 48)
			__v[222] = mread("u32", __v[220])
			__v[224] = mread("ptr", __v[212])
			__v[226] = (__v[224] + 48)
			__v[228] = mread("ptr", __v[226])
			__v[230] = (__v[212] + 196)
			__v[232], __v[233] = __v[216], 0
			__v[234], __v[235] = __v[206], 0
			__v[236], __v[237] = bit32.band(__v[232] - __v[234], 0xFFFFFFFF), bit32.band(__v[233] - __v[235] - (__v[232] < __v[234] and 1 or 0), 0xFFFFFFFF)
			__v[238], __v[239] = bit32.band(__v[236], 3), bit32.band(__v[237], 0)
			__v[240] = (__v[238] == 0 and __v[239] == 0)
			if __v[240] then
				__v[262], __v[263], __v[264], __v[265] = __v[232], __v[233], nil, nil
				_dispatchPc = 146
			else
				__v[242], __v[243], __v[244], __v[245] = __v[232], __v[233], 0, 0
				_dispatchPc = 145
			end
		elseif _dispatchPc == 145 then
			__v[246], __v[247] = bit32.band(__v[242] + 4294967295, 0xFFFFFFFF), bit32.band(__v[243] + 4294967295 + (__v[242] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[248] = (__v[230] + (bit32.bxor(__v[246], 2147483648) - 2147483648) * 2)
			__v[250] = mread("u16", __v[248])
			__v[252], __v[253] = __v[250], 0
			__v[254] = (__v[228] + (bit32.bxor(__v[252], 2147483648) - 2147483648) * 16)
			__v[256] = (__v[254] + 12)
			mwrite("u32", __v[256], __v[222])
			__v[258], __v[259] = bit32.band(__v[244] + 1, 0xFFFFFFFF), bit32.band(__v[245] + 0 + (__v[244] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[260] = (__v[258] == __v[238] and __v[259] == __v[239])
			if __v[260] then
				__v[262], __v[263], __v[264], __v[265] = __v[246], __v[247], __v[246], __v[247]
				_dispatchPc = 146
			else
				__v[242], __v[243], __v[244], __v[245] = __v[246], __v[247], __v[258], __v[259]
				_dispatchPc = 145
			end
		elseif _dispatchPc == 146 then
			__v[266], __v[267] = bit32.band(__v[234] - __v[232], 0xFFFFFFFF), bit32.band(__v[235] - __v[233] - (__v[234] < __v[232] and 1 or 0), 0xFFFFFFFF)
			__v[268] = (__v[267] > 4294967295 or (__v[267] == 4294967295 and __v[266] > 4294967292))
			if __v[268] then
				__v[322], __v[323] = __v[264], __v[265]
				_dispatchPc = 148
			else
				__v[270], __v[271] = __v[262], __v[263]
				_dispatchPc = 147
			end
		elseif _dispatchPc == 147 then
			__v[272] = (__v[230] + (bit32.bxor(__v[270], 2147483648) - 2147483648) * 2)
			__v[274] = (__v[272] - 2)
			__v[276] = mread("u16", __v[274])
			__v[278], __v[279] = __v[276], 0
			__v[280] = (__v[228] + (bit32.bxor(__v[278], 2147483648) - 2147483648) * 16)
			__v[282] = (__v[280] + 12)
			mwrite("u32", __v[282], __v[222])
			__v[284] = (__v[230] + (bit32.bxor(__v[270], 2147483648) - 2147483648) * 2)
			__v[286] = (__v[284] - 4)
			__v[288] = mread("u16", __v[286])
			__v[290], __v[291] = __v[288], 0
			__v[292] = (__v[228] + (bit32.bxor(__v[290], 2147483648) - 2147483648) * 16)
			__v[294] = (__v[292] + 12)
			mwrite("u32", __v[294], __v[222])
			__v[296] = (__v[230] + (bit32.bxor(__v[270], 2147483648) - 2147483648) * 2)
			__v[298] = (__v[296] - 6)
			__v[300] = mread("u16", __v[298])
			__v[302], __v[303] = __v[300], 0
			__v[304] = (__v[228] + (bit32.bxor(__v[302], 2147483648) - 2147483648) * 16)
			__v[306] = (__v[304] + 12)
			mwrite("u32", __v[306], __v[222])
			__v[308], __v[309] = bit32.band(__v[270] + 4294967292, 0xFFFFFFFF), bit32.band(__v[271] + 4294967295 + (__v[270] + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			__v[310] = (__v[230] + (bit32.bxor(__v[308], 2147483648) - 2147483648) * 2)
			__v[312] = mread("u16", __v[310])
			__v[314], __v[315] = __v[312], 0
			__v[316] = (__v[228] + (bit32.bxor(__v[314], 2147483648) - 2147483648) * 16)
			__v[318] = (__v[316] + 12)
			mwrite("u32", __v[318], __v[222])
			__v[320] = (__v[309] > __v[235] or (__v[309] == __v[235] and __v[308] > __v[234]))
			if __v[320] then
				__v[270], __v[271] = __v[308], __v[309]
				_dispatchPc = 147
			else
				__v[322], __v[323] = __v[308], __v[309]
				_dispatchPc = 148
			end
		elseif _dispatchPc == 148 then
			__v[324] = bit32.band(__v[322], 255)
			mwrite("u8", __v[214], __v[324])
			_dispatchPc = 149
		elseif _dispatchPc == 149 then
			__v[326] = (v98 + 13)
			__v[328] = mread("u8", __v[326])
			__v[330] = (__v[328] == 0)
			if __v[330] then
				_dispatchPc = 151
			else
				_dispatchPc = 150
			end
		elseif _dispatchPc == 150 then
			__v[332] = luaK_codeABC(v93, 35, __v[208], 0, 0)
			_dispatchPc = 151
		elseif _dispatchPc == 151 then
			__v[334] = mread("u8", v94)
			__v[336] = __v[334]
			__v[338] = (v93 + 60)
			mwrite("u32", __v[338], __v[336])
			__v[340] = (v98 + 8)
			__v[342] = mread("u32", __v[340])
			luaK_patchtohere(v93, __v[342])
			llvm_lifetime_end_p0(v5)
			_dispatchPc = 158
		elseif _dispatchPc == 152 then
			v84 = luaK_jump(v69)
			luaK_concat(v69, v6, v84)
			luaK_patchtohere(v69, v82)
			luaX_next(a0)
			llvm_lifetime_start_p0(v1)
			v85 = subexpr(a0, v1, 0)
			v86 = mread("u32", v1)
			v87 = (v86 == 1)
			if v87 then
				_dispatchPc = 153
			else
				_dispatchPc = 154
			end
		elseif _dispatchPc == 153 then
			mwrite("u32", v1, 3)
			_dispatchPc = 154
		elseif _dispatchPc == 154 then
			v88 = mread("ptr", v31)
			luaK_goiftrue(v88, v1)
			v89 = mread("u32", v60)
			llvm_lifetime_end_p0(v1)
			v90 = mread("u32", v29)
			v91 = (v90 == 274)
			if v91 then
				v82 = v89
				_dispatchPc = 142
			else
				_dispatchPc = 155
			end
		elseif _dispatchPc == 155 then
			v77 = v89
			_dispatchPc = 156
		elseif _dispatchPc == 156 then
			v78 = mread("ptr", v23)
			v79 = luaX_token2str(a0, 274)
			v80 = luaO_pushfstring(v78, _str, v79)
			luaX_syntaxerror(a0, v80)
			v81 = v77
			_dispatchPc = 141
		elseif _dispatchPc == 157 then
			luaK_concat(v69, v6, v82)
			_dispatchPc = 158
		elseif _dispatchPc == 158 then
			__v[344] = mread("u32", v6)
			luaK_patchtohere(v69, __v[344])
			check_match(a0, 262, 266, v68)
			llvm_lifetime_end_p0(v6)
			__v[1940] = true
			_dispatchPc = 163
		elseif _dispatchPc == 159 then
			__v[1916] = mread("ptr", v31)
			llvm_lifetime_start_p0(v22)
			primaryexp(a0, v65)
			__v[1918] = mread("u32", v65)
			__v[1920] = (__v[1918] == 13)
			if __v[1920] then
				_dispatchPc = 161
			else
				_dispatchPc = 160
			end
		elseif _dispatchPc == 160 then
			mwrite("ptr", v22, 0)
			assignment(a0, v22, 1)
			_dispatchPc = 162
		elseif _dispatchPc == 161 then
			__v[1922] = mread("ptr", __v[1916])
			__v[1924] = (__v[1922] + 24)
			__v[1926] = mread("ptr", __v[1924])
			__v[1928] = mread("u32", v66)
			__v[1930], __v[1931] = __v[1928], bit32.arshift(__v[1928], 31)
			__v[1932] = (__v[1926] + (bit32.bxor(__v[1930], 2147483648) - 2147483648) * 4)
			__v[1934] = mread("u32", __v[1932])
			__v[1936] = bit32.band(__v[1934], 4286595071)
			__v[1938] = bit32.bor(__v[1936], 16384)
			mwrite("u32", __v[1932], __v[1938])
			_dispatchPc = 162
		elseif _dispatchPc == 162 then
			llvm_lifetime_end_p0(v22)
			__v[1940] = true
			_dispatchPc = 163
		elseif _dispatchPc == 163 then
			__v[1942] = mread("u32", v29)
			__v[1944] = (__v[1942] == 59)
			if __v[1944] then
				_dispatchPc = 164
			else
				_dispatchPc = 165
			end
		elseif _dispatchPc == 164 then
			luaX_next(a0)
			_dispatchPc = 165
		elseif _dispatchPc == 165 then
			__v[1946] = mread("ptr", v31)
			__v[1948] = (__v[1946] + 74)
			__v[1950] = mread("u8", __v[1948])
			__v[1952] = __v[1950]
			__v[1954] = (__v[1946] + 60)
			mwrite("u32", __v[1954], __v[1952])
			if __v[1940] then
				_dispatchPc = 3
			else
				_dispatchPc = 166
			end
		elseif _dispatchPc == 166 then
			__v[1956] = mread("ptr", v23)
			__v[1958] = (__v[1956] + 96)
			__v[1960] = mread("u16", __v[1958])
			__v[1962] = bit32.band((__v[1960] + 65535), 65535)
			mwrite("u16", __v[1958], __v[1962])
			return
		end
	end
end
_functab[484] = chunk
mwrite("u32", _mfunctab + 1552, 484)

-- void (ptr)
function close_func(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: boolean, v8: ptr, v9: number, v10: ptr, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15: boolean, v16lo: number, v16hi: number, v17lo: number, v17hi: number, v18lo: number, v18hi: number, v19: ptr, v20: number, v21lo: number, v21hi: number, v22: ptr, v23: ptr, v24lo: number, v24hi: number, v25: boolean, v26lo: number, v26hi: number, v27: boolean, v28lo: number, v28hi: number, v29: ptr, v30: ptr, v31: number, v32lo: number, v32hi: number, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: number, v38lo: number, v38hi: number, v39: ptr, v40: ptr, v41: ptr, v42: ptr, v43: number, v44lo: number, v44hi: number, v45: ptr, v46: ptr, v47lo: number, v47hi: number, v48: ptr, v49: number, v50lo: number, v50hi: number, v51: ptr, v52: ptr, v53: boolean, v54: ptr, v55: number, v56: boolean, v57: ptr, v58: ptr, v59: ptr, v60: number, v61lo: number, v61hi: number, v62lo: number, v62hi: number, v63lo: number, v63hi: number, v64lo: number, v64hi: number, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69: number, v70: ptr, v71: boolean, v72: ptr, v73: ptr, v74: ptr, v75: number, v76lo: number, v76hi: number, v77lo: number, v77hi: number, v78lo: number, v78hi: number, v79lo: number, v79hi: number, v80: ptr, v81: ptr, v82: ptr, v83: ptr, v84: number, v85: ptr, v86: ptr, v87: number, v88: boolean, v89: ptr, v90: ptr, v91: ptr, v92: number, v93lo: number, v93hi: number, v94lo: number, v94hi: number, v95lo: number, v95hi: number, v96lo: number, v96hi: number, v97: ptr, v98: ptr, v99: ptr
	local __v = {}
	v0 = (a0 + 56)
	v1 = mread("ptr", v0)
	v2 = (a0 + 48)
	v3 = mread("ptr", v2)
	v4 = mread("ptr", v3)
	v5 = (v3 + 74)
	v6 = mread("u8", v5)
	v7 = (v6 == 0)
	if v7 then
	else
		v8 = (v3 + 48)
		v9 = mread("u32", v8)
		v10 = (v4 + 48)
		v11 = mread("ptr", v10)
		v12 = (v3 + 196)
		v13lo, v13hi = v6, 0
		v14lo, v14hi = bit32.band(v13lo, 3), bit32.band(v13hi, 0)
		v15 = (v14lo == 0 and v14hi == 0)
		if v15 then
			v26lo, v26hi = v13lo, v13hi
		else
			v16lo, v16hi, v17lo, v17hi = v13lo, v13hi, 0, 0
			while true do
				v18lo, v18hi = bit32.band(v16lo + 4294967295, 0xFFFFFFFF), bit32.band(v16hi + 4294967295 + (v16lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v19 = (v12 + (bit32.bxor(v18lo, 2147483648) - 2147483648) * 2)
				v20 = mread("u16", v19)
				v21lo, v21hi = v20, 0
				v22 = (v11 + (bit32.bxor(v21lo, 2147483648) - 2147483648) * 16)
				v23 = (v22 + 12)
				mwrite("u32", v23, v9)
				v24lo, v24hi = bit32.band(v17lo + 1, 0xFFFFFFFF), bit32.band(v17hi + 0 + (v17lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v25 = (v24lo == v14lo and v24hi == v14hi)
				if v25 then
					v26lo, v26hi = v18lo, v18hi
					break
				end
				v16lo, v16hi, v17lo, v17hi = v18lo, v18hi, v24lo, v24hi
			end
		end
		v27 = (v6 < 4)
		if v27 then
		else
			v28lo, v28hi = v26lo, v26hi
			while true do
				v29 = (v12 + (bit32.bxor(v28lo, 2147483648) - 2147483648) * 2)
				v30 = (v29 - 2)
				v31 = mread("u16", v30)
				v32lo, v32hi = v31, 0
				v33 = (v11 + (bit32.bxor(v32lo, 2147483648) - 2147483648) * 16)
				v34 = (v33 + 12)
				mwrite("u32", v34, v9)
				v35 = (v12 + (bit32.bxor(v28lo, 2147483648) - 2147483648) * 2)
				v36 = (v35 - 4)
				v37 = mread("u16", v36)
				v38lo, v38hi = v37, 0
				v39 = (v11 + (bit32.bxor(v38lo, 2147483648) - 2147483648) * 16)
				v40 = (v39 + 12)
				mwrite("u32", v40, v9)
				v41 = (v12 + (bit32.bxor(v28lo, 2147483648) - 2147483648) * 2)
				v42 = (v41 - 6)
				v43 = mread("u16", v42)
				v44lo, v44hi = v43, 0
				v45 = (v11 + (bit32.bxor(v44lo, 2147483648) - 2147483648) * 16)
				v46 = (v45 + 12)
				mwrite("u32", v46, v9)
				v47lo, v47hi = bit32.band(v28lo + 4294967292, 0xFFFFFFFF), bit32.band(v28hi + 4294967295 + (v28lo + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v48 = (v12 + (bit32.bxor(v47lo, 2147483648) - 2147483648) * 2)
				v49 = mread("u16", v48)
				v50lo, v50hi = v49, 0
				v51 = (v11 + (bit32.bxor(v50lo, 2147483648) - 2147483648) * 16)
				v52 = (v51 + 12)
				mwrite("u32", v52, v9)
				v53 = (v47lo == 0 and v47hi == 0)
				if v53 then
					break
				end
				v28lo, v28hi = v47lo, v47hi
			end
		end
		mwrite("u8", v5, 0)
	end
	luaK_ret(v3, 0, 0)
	v54 = (v3 + 48)
	v55 = mread("u32", v54)
	v56 = ((bit32.bxor(v55, 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
	if v56 then
		v57 = (v4 + 24)
		v58 = mread("ptr", v57)
		v59 = (v4 + 80)
		v60 = mread("u32", v59)
		v61lo, v61hi = v60, bit32.arshift(v60, 31)
		v62lo, v62hi = _i64_shl(v61lo, v61hi, 2)
		v63lo, v63hi = v55, bit32.arshift(v55, 31)
		v64lo, v64hi = _i64_shl(v63lo, v63hi, 2)
		v65 = luaM_realloc_(v1, v58, v62lo, v62hi, v64lo, v64hi)
		v67 = v65
	else
		v66 = luaM_toobig(v1)
		v67 = v66
	end
	v68 = (v4 + 24)
	mwrite("ptr", v68, v67)
	v69 = mread("u32", v54)
	v70 = (v4 + 80)
	mwrite("u32", v70, v69)
	v71 = ((bit32.bxor(v69, 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
	if v71 then
		v72 = (v4 + 40)
		v73 = mread("ptr", v72)
		v74 = (v4 + 84)
		v75 = mread("u32", v74)
		v76lo, v76hi = v75, bit32.arshift(v75, 31)
		v77lo, v77hi = _i64_shl(v76lo, v76hi, 2)
		v78lo, v78hi = v69, bit32.arshift(v69, 31)
		v79lo, v79hi = _i64_shl(v78lo, v78hi, 2)
		v80 = luaM_realloc_(v1, v73, v77lo, v77hi, v79lo, v79hi)
		v82 = v80
	else
		v81 = luaM_toobig(v1)
		v82 = v81
	end
	v83 = (v4 + 40)
	mwrite("ptr", v83, v82)
	v84 = mread("u32", v54)
	v85 = (v4 + 84)
	mwrite("u32", v85, v84)
	v86 = (v3 + 64)
	v87 = mread("u32", v86)
	v88 = ((bit32.bxor(v87, 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
	if v88 then
		v89 = (v4 + 16)
		v90 = mread("ptr", v89)
		v91 = (v4 + 76)
		v92 = mread("u32", v91)
		v93lo, v93hi = v92, bit32.arshift(v92, 31)
		v94lo, v94hi = _i64_shl(v93lo, v93hi, 4)
		v95lo, v95hi = v87, bit32.arshift(v87, 31)
		v96lo, v96hi = _i64_shl(v95lo, v95hi, 4)
		v97 = luaM_realloc_(v1, v90, v94lo, v94hi, v96lo, v96hi)
		v99 = v97
	else
		v98 = luaM_toobig(v1)
		v99 = v98
	end
	__v[200] = (v4 + 16)
	mwrite("ptr", __v[200], v99)
	__v[202] = mread("u32", v86)
	__v[204] = (v4 + 76)
	mwrite("u32", __v[204], __v[202])
	__v[206] = (v3 + 68)
	__v[208] = mread("u32", __v[206])
	__v[210] = ((bit32.bxor(__v[208], 2147483648) - 2147483648) > (bit32.bxor(4294967294, 2147483648) - 2147483648))
	if __v[210] then
		__v[212] = (v4 + 32)
		__v[214] = mread("ptr", __v[212])
		__v[216] = (v4 + 88)
		__v[218] = mread("u32", __v[216])
		__v[220], __v[221] = __v[218], bit32.arshift(__v[218], 31)
		__v[222], __v[223] = _i64_shl(__v[220], __v[221], 3)
		__v[224], __v[225] = __v[208], bit32.arshift(__v[208], 31)
		__v[226], __v[227] = _i64_shl(__v[224], __v[225], 3)
		__v[228] = luaM_realloc_(v1, __v[214], __v[222], __v[223], __v[226], __v[227])
		__v[232] = __v[228]
	else
		__v[230] = luaM_toobig(v1)
		__v[232] = __v[230]
	end
	__v[234] = (v4 + 32)
	mwrite("ptr", __v[234], __v[232])
	__v[236] = mread("u32", __v[206])
	__v[238] = (v4 + 88)
	mwrite("u32", __v[238], __v[236])
	__v[240] = (v3 + 72)
	__v[242] = mread("u16", __v[240])
	__v[244], __v[245] = bit32.arshift(bit32.lshift(__v[242], 16), 16), bit32.arshift(bit32.arshift(bit32.lshift(__v[242], 16), 16), 31)
	__v[246], __v[247] = bit32.band(__v[244] + 1, 0xFFFFFFFF), bit32.band(__v[245] + 0 + (__v[244] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
	__v[248] = (__v[247] < 268435456 or (__v[247] == 268435456 and __v[246] < 0))
	if __v[248] then
		__v[250] = (v4 + 48)
		__v[252] = mread("ptr", __v[250])
		__v[254] = (v4 + 92)
		__v[256] = mread("u32", __v[254])
		__v[258], __v[259] = __v[256], bit32.arshift(__v[256], 31)
		__v[260], __v[261] = _i64_shl(__v[258], __v[259], 4)
		__v[262], __v[263] = _i64_shl(__v[244], __v[245], 4)
		__v[264] = luaM_realloc_(v1, __v[252], __v[260], __v[261], __v[262], __v[263])
		__v[268] = __v[264]
	else
		__v[266] = luaM_toobig(v1)
		__v[268] = __v[266]
	end
	__v[270] = (v4 + 48)
	mwrite("ptr", __v[270], __v[268])
	__v[272] = mread("u16", __v[240])
	__v[274] = bit32.band(bit32.arshift(bit32.lshift(__v[272], 16), 16), 4294967295)
	__v[276] = (v4 + 92)
	mwrite("u32", __v[276], __v[274])
	__v[278] = (v4 + 112)
	__v[280] = mread("u8", __v[278])
	__v[282] = (v4 + 56)
	__v[284] = mread("ptr", __v[282])
	__v[286] = (v4 + 72)
	__v[288] = mread("u32", __v[286])
	__v[290], __v[291] = __v[288], bit32.arshift(__v[288], 31)
	__v[292], __v[293] = _i64_shl(__v[290], __v[291], 3)
	__v[294], __v[295] = __v[280], 0
	__v[296], __v[297] = _i64_shl(__v[294], __v[295], 3)
	__v[298] = luaM_realloc_(v1, __v[284], __v[292], __v[293], __v[296], __v[297])
	mwrite("ptr", __v[282], __v[298])
	__v[300] = mread("u8", __v[278])
	__v[302] = __v[300]
	mwrite("u32", __v[286], __v[302])
	__v[304] = (v3 + 16)
	__v[306] = mread("ptr", __v[304])
	mwrite("ptr", v2, __v[306])
	__v[308] = (a0 + 16)
	__v[310] = mread("u32", __v[308])
	__v[312] = bit32.band((__v[310] + 4294967011), 4294967295)
	__v[314] = (__v[312] < 2)
	if __v[314] then
		__v[316] = (a0 + 24)
		__v[318] = mread("ptr", __v[316])
		__v[320] = (__v[318] + 24)
		__v[322] = (__v[318] + 16)
		__v[324], __v[325] = mread("u32", __v[322]), mread("u32", (__v[322] + 4))
		__v[326] = luaX_newstring(a0, __v[320], __v[324], __v[325])
	end
	__v[328] = (v1 + 16)
	__v[330] = mread("ptr", __v[328])
	__v[332] = (__v[330] - 32)
	mwrite("ptr", __v[328], __v[332])
	return
end
_functab[485] = close_func
mwrite("u32", _mfunctab + 1556, 485)

-- void (ptr)
function block(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: number, v17: number, v18: ptr, v19: ptr, v20: ptr, v21: number, v22: boolean, v23: ptr, v24: number, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29lo: number, v29hi: number, v30lo: number, v30hi: number, v31lo: number, v31hi: number, v32lo: number, v32hi: number, v33: boolean, v34lo: number, v34hi: number, v35lo: number, v35hi: number, v36lo: number, v36hi: number, v37: ptr, v38: number, v39lo: number, v39hi: number, v40: ptr, v41: ptr, v42lo: number, v42hi: number, v43: boolean, v44lo: number, v44hi: number, v45lo: number, v45hi: number, v46lo: number, v46hi: number, v47: boolean, v48lo: number, v48hi: number, v49: ptr, v50: ptr, v51: number, v52lo: number, v52hi: number, v53: ptr, v54: ptr, v55: ptr, v56: ptr, v57: number, v58lo: number, v58hi: number, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: number, v64lo: number, v64hi: number, v65: ptr, v66: ptr, v67lo: number, v67hi: number, v68: ptr, v69: number, v70lo: number, v70hi: number, v71: ptr, v72: ptr, v73: boolean, v74lo: number, v74hi: number, v75: number, v76: ptr, v77: number, v78: boolean, v79: number, v80: number, v81: number, v82: ptr, v83: ptr, v84: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	v1 = (a0 + 48)
	v2 = mread("ptr", v1)
	llvm_lifetime_start_p0(v0)
	v3 = (v0 + 8)
	mwrite("u32", v3, 4294967295)
	v4 = (v0 + 14)
	mwrite("u8", v4, 0)
	v5 = (v2 + 74)
	v6 = mread("u8", v5)
	v7 = (v0 + 12)
	mwrite("u8", v7, v6)
	v8 = (v0 + 13)
	mwrite("u8", v8, 0)
	v9 = (v2 + 40)
	v10 = mread("ptr", v9)
	mwrite("ptr", v0, v10)
	mwrite("ptr", v9, v0)
	chunk(a0)
	v11 = mread("ptr", v9)
	v12 = mread("ptr", v11)
	mwrite("ptr", v9, v12)
	v13 = (v2 + 24)
	v14 = mread("ptr", v13)
	v15 = (v11 + 12)
	v16 = mread("u8", v15)
	v17 = v16
	v18 = (v14 + 48)
	v19 = mread("ptr", v18)
	v20 = (v19 + 74)
	v21 = mread("u8", v20)
	v22 = (v16 < v21)
	if v22 then
		v23 = (v19 + 48)
		v24 = mread("u32", v23)
		v25 = mread("ptr", v19)
		v26 = (v25 + 48)
		v27 = mread("ptr", v26)
		v28 = (v19 + 196)
		v29lo, v29hi = v21, 0
		v30lo, v30hi = v16, 0
		v31lo, v31hi = bit32.band(v29lo - v30lo, 0xFFFFFFFF), bit32.band(v29hi - v30hi - (v29lo < v30lo and 1 or 0), 0xFFFFFFFF)
		v32lo, v32hi = bit32.band(v31lo, 3), bit32.band(v31hi, 0)
		v33 = (v32lo == 0 and v32hi == 0)
		if v33 then
			v44lo, v44hi, v45lo, v45hi = v29lo, v29hi, nil, nil
		else
			v34lo, v34hi, v35lo, v35hi = v29lo, v29hi, 0, 0
			while true do
				v36lo, v36hi = bit32.band(v34lo + 4294967295, 0xFFFFFFFF), bit32.band(v34hi + 4294967295 + (v34lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v37 = (v28 + (bit32.bxor(v36lo, 2147483648) - 2147483648) * 2)
				v38 = mread("u16", v37)
				v39lo, v39hi = v38, 0
				v40 = (v27 + (bit32.bxor(v39lo, 2147483648) - 2147483648) * 16)
				v41 = (v40 + 12)
				mwrite("u32", v41, v24)
				v42lo, v42hi = bit32.band(v35lo + 1, 0xFFFFFFFF), bit32.band(v35hi + 0 + (v35lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v43 = (v42lo == v32lo and v42hi == v32hi)
				if v43 then
					v44lo, v44hi, v45lo, v45hi = v36lo, v36hi, v36lo, v36hi
					break
				end
				v34lo, v34hi, v35lo, v35hi = v36lo, v36hi, v42lo, v42hi
			end
		end
		v46lo, v46hi = bit32.band(v30lo - v29lo, 0xFFFFFFFF), bit32.band(v30hi - v29hi - (v30lo < v29lo and 1 or 0), 0xFFFFFFFF)
		v47 = (v46hi > 4294967295 or (v46hi == 4294967295 and v46lo > 4294967292))
		if v47 then
			v74lo, v74hi = v45lo, v45hi
		else
			v48lo, v48hi = v44lo, v44hi
			while true do
				v49 = (v28 + (bit32.bxor(v48lo, 2147483648) - 2147483648) * 2)
				v50 = (v49 - 2)
				v51 = mread("u16", v50)
				v52lo, v52hi = v51, 0
				v53 = (v27 + (bit32.bxor(v52lo, 2147483648) - 2147483648) * 16)
				v54 = (v53 + 12)
				mwrite("u32", v54, v24)
				v55 = (v28 + (bit32.bxor(v48lo, 2147483648) - 2147483648) * 2)
				v56 = (v55 - 4)
				v57 = mread("u16", v56)
				v58lo, v58hi = v57, 0
				v59 = (v27 + (bit32.bxor(v58lo, 2147483648) - 2147483648) * 16)
				v60 = (v59 + 12)
				mwrite("u32", v60, v24)
				v61 = (v28 + (bit32.bxor(v48lo, 2147483648) - 2147483648) * 2)
				v62 = (v61 - 6)
				v63 = mread("u16", v62)
				v64lo, v64hi = v63, 0
				v65 = (v27 + (bit32.bxor(v64lo, 2147483648) - 2147483648) * 16)
				v66 = (v65 + 12)
				mwrite("u32", v66, v24)
				v67lo, v67hi = bit32.band(v48lo + 4294967292, 0xFFFFFFFF), bit32.band(v48hi + 4294967295 + (v48lo + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v68 = (v28 + (bit32.bxor(v67lo, 2147483648) - 2147483648) * 2)
				v69 = mread("u16", v68)
				v70lo, v70hi = v69, 0
				v71 = (v27 + (bit32.bxor(v70lo, 2147483648) - 2147483648) * 16)
				v72 = (v71 + 12)
				mwrite("u32", v72, v24)
				v73 = (v67hi > v30hi or (v67hi == v30hi and v67lo > v30lo))
				if not (v73) then
					v74lo, v74hi = v67lo, v67hi
					break
				end
				v48lo, v48hi = v67lo, v67hi
			end
		end
		v75 = bit32.band(v74lo, 255)
		mwrite("u8", v20, v75)
	end
	v76 = (v11 + 13)
	v77 = mread("u8", v76)
	v78 = (v77 == 0)
	if v78 then
	else
		v79 = luaK_codeABC(v2, 35, v17, 0, 0)
	end
	v80 = mread("u8", v5)
	v81 = v80
	v82 = (v2 + 60)
	mwrite("u32", v82, v81)
	v83 = (v11 + 8)
	v84 = mread("u32", v83)
	luaK_patchtohere(v2, v84)
	llvm_lifetime_end_p0(v0)
	return
end
_functab[486] = block
mwrite("u32", _mfunctab + 1560, 486)

-- void (ptr, i32, i32, i32)
function check_match(a0: ptr, a1: number, a2: number, a3: number): unknown
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: number, v5: boolean, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr
	v0 = (a0 + 16)
	v1 = mread("u32", v0)
	v2 = (v1 == a1)
	if v2 then
		luaX_next(a0)
	else
		v3 = (a0 + 4)
		v4 = mread("u32", v3)
		v5 = (a3 == v4)
		v6 = (a0 + 56)
		v7 = mread("ptr", v6)
		v8 = luaX_token2str(a0, a1)
		if v5 then
			v9 = luaO_pushfstring(v7, _str, v8)
			luaX_syntaxerror(a0, v9)
		else
			v10 = luaX_token2str(a0, a2)
			v11 = luaO_pushfstring(v7, _str_17, v8, v10, a3)
			luaX_syntaxerror(a0, v11)
		end
	end
	return
end
_functab[487] = check_match
mwrite("u32", _mfunctab + 1564, 487)

-- i32 (ptr, ptr, i32)
function subexpr(a0: ptr, a1: ptr, a2: number): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: number, v6: boolean, v7: ptr, v8: number, v9: number, v10: number, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: number, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: number, v23: ptr, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: number, v40: boolean, v41: ptr, v42: ptr, v43: number, v44: number, v45: ptr, v46: ptr, v47: number, v48: number, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: number, v54: number, v55: number, v56: ptr, v57: number, v58: number, v59lo: number, v59hi: number, v60: ptr, v61: number, v62: boolean, v63: ptr, v64: ptr, v65: number, v66: number, v67: number, v68: ptr, v69: boolean, v70: number, v71: ptr, v72: ptr, v73: number, v74: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 24
			v1 = (a0 + 56)
			v2 = mread("ptr", v1)
			v3 = (v2 + 96)
			v4 = mread("u16", v3)
			v5 = bit32.band((v4 + 1), 65535)
			mwrite("u16", v3, v5)
			v6 = (v5 > 200)
			if v6 then
				_dispatchPc = 1
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 1 then
			luaX_lexerror(a0, _str_1, 0)
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v7 = (a0 + 16)
			v8 = mread("u32", v7)
			if v8 == 270 then
				v9 = 1
				_dispatchPc = 16
			elseif v8 == 45 then
				_dispatchPc = 15
			elseif v8 == 35 then
				_dispatchPc = 14
			elseif v8 == 284 then
				_dispatchPc = 12
			elseif v8 == 286 then
				_dispatchPc = 11
			elseif v8 == 269 then
				_dispatchPc = 10
			elseif v8 == 275 then
				_dispatchPc = 9
			elseif v8 == 263 then
				_dispatchPc = 8
			elseif v8 == 279 then
				_dispatchPc = 5
			elseif v8 == 123 then
				_dispatchPc = 4
			elseif v8 == 265 then
				_dispatchPc = 3
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 3 then
			luaX_next(a0)
			v52 = (a0 + 4)
			v53 = mread("u32", v52)
			body(a0, a1, 0, v53)
			_dispatchPc = 18
		elseif _dispatchPc == 4 then
			constructor(a0, a1)
			_dispatchPc = 18
		elseif _dispatchPc == 5 then
			v35 = (a0 + 48)
			v36 = mread("ptr", v35)
			v37 = mread("ptr", v36)
			v38 = (v37 + 114)
			v39 = mread("u8", v38)
			v40 = (v39 == 0)
			if v40 then
				_dispatchPc = 6
			else
				v44, v45 = v39, v37
				_dispatchPc = 7
			end
		elseif _dispatchPc == 6 then
			luaX_syntaxerror(a0, _str_2)
			v41 = mread("ptr", v36)
			v42 = (v41 + 114)
			v43 = mread("u8", v42)
			v44, v45 = v43, v41
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v46 = (v45 + 114)
			v47 = bit32.band(v44, 251)
			mwrite("u8", v46, v47)
			v48 = luaK_codeABC(v36, 37, 0, 1, 0)
			v49 = (a1 + 16)
			mwrite("u32", v49, 4294967295)
			v50 = (a1 + 20)
			mwrite("u32", v50, 4294967295)
			mwrite("u32", a1, 14)
			v51 = (a1 + 8)
			mwrite("u32", v51, v48)
			_dispatchPc = 13
		elseif _dispatchPc == 8 then
			v32 = (a1 + 16)
			mwrite("u32", v32, 4294967295)
			v33 = (a1 + 20)
			mwrite("u32", v33, 4294967295)
			mwrite("u32", a1, 3)
			v34 = (a1 + 8)
			mwrite("u32", v34, 0)
			_dispatchPc = 13
		elseif _dispatchPc == 9 then
			v29 = (a1 + 16)
			mwrite("u32", v29, 4294967295)
			v30 = (a1 + 20)
			mwrite("u32", v30, 4294967295)
			mwrite("u32", a1, 2)
			v31 = (a1 + 8)
			mwrite("u32", v31, 0)
			_dispatchPc = 13
		elseif _dispatchPc == 10 then
			v26 = (a1 + 16)
			mwrite("u32", v26, 4294967295)
			v27 = (a1 + 20)
			mwrite("u32", v27, 4294967295)
			mwrite("u32", a1, 1)
			v28 = (a1 + 8)
			mwrite("u32", v28, 0)
			_dispatchPc = 13
		elseif _dispatchPc == 11 then
			v18 = (a0 + 24)
			v19 = mread("ptr", v18)
			v20 = (a0 + 48)
			v21 = mread("ptr", v20)
			v22 = luaK_stringK(v21, v19)
			v23 = (a1 + 16)
			mwrite("u32", v23, 4294967295)
			v24 = (a1 + 20)
			mwrite("u32", v24, 4294967295)
			mwrite("u32", a1, 4)
			v25 = (a1 + 8)
			mwrite("u32", v25, v22)
			_dispatchPc = 13
		elseif _dispatchPc == 12 then
			v13 = (a1 + 16)
			mwrite("u32", v13, 4294967295)
			v14 = (a1 + 20)
			mwrite("u32", v14, 4294967295)
			mwrite("u32", a1, 5)
			v15 = (a1 + 8)
			mwrite("u32", v15, 0)
			v16 = (a0 + 24)
			v17 = mread("f64", v16)
			mwrite("f64", v15, v17)
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			luaX_next(a0)
			_dispatchPc = 18
		elseif _dispatchPc == 14 then
			v9 = 2
			_dispatchPc = 16
		elseif _dispatchPc == 15 then
			v9 = 0
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			luaX_next(a0)
			v10 = subexpr(a0, a1, 8)
			v11 = (a0 + 48)
			v12 = mread("ptr", v11)
			luaK_prefix(v12, v9, a1)
			_dispatchPc = 18
		elseif _dispatchPc == 17 then
			primaryexp(a0, a1)
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			v54 = mread("u32", v7)
			if v54 == 43 then
				v55 = 0
				_dispatchPc = 33
			elseif v54 == 45 then
				_dispatchPc = 32
			elseif v54 == 42 then
				_dispatchPc = 31
			elseif v54 == 47 then
				_dispatchPc = 30
			elseif v54 == 37 then
				_dispatchPc = 29
			elseif v54 == 94 then
				_dispatchPc = 28
			elseif v54 == 278 then
				_dispatchPc = 27
			elseif v54 == 283 then
				_dispatchPc = 26
			elseif v54 == 280 then
				_dispatchPc = 25
			elseif v54 == 60 then
				_dispatchPc = 24
			elseif v54 == 282 then
				_dispatchPc = 23
			elseif v54 == 62 then
				_dispatchPc = 22
			elseif v54 == 281 then
				_dispatchPc = 21
			elseif v54 == 257 then
				_dispatchPc = 20
			elseif v54 == 271 then
				_dispatchPc = 19
			else
				v70 = 15
				_dispatchPc = 36
			end
		elseif _dispatchPc == 19 then
			v55 = 14
			_dispatchPc = 33
		elseif _dispatchPc == 20 then
			v55 = 13
			_dispatchPc = 33
		elseif _dispatchPc == 21 then
			v55 = 12
			_dispatchPc = 33
		elseif _dispatchPc == 22 then
			v55 = 11
			_dispatchPc = 33
		elseif _dispatchPc == 23 then
			v55 = 10
			_dispatchPc = 33
		elseif _dispatchPc == 24 then
			v55 = 9
			_dispatchPc = 33
		elseif _dispatchPc == 25 then
			v55 = 8
			_dispatchPc = 33
		elseif _dispatchPc == 26 then
			v55 = 7
			_dispatchPc = 33
		elseif _dispatchPc == 27 then
			v55 = 6
			_dispatchPc = 33
		elseif _dispatchPc == 28 then
			v55 = 5
			_dispatchPc = 33
		elseif _dispatchPc == 29 then
			v55 = 4
			_dispatchPc = 33
		elseif _dispatchPc == 30 then
			v55 = 3
			_dispatchPc = 33
		elseif _dispatchPc == 31 then
			v55 = 2
			_dispatchPc = 33
		elseif _dispatchPc == 32 then
			v55 = 1
			_dispatchPc = 33
		elseif _dispatchPc == 33 then
			v56 = (a0 + 48)
			v57 = bit32.band(a2, 255)
			v58 = v55
			_dispatchPc = 34
		elseif _dispatchPc == 34 then
			v59lo, v59hi = v58, 0
			v60 = (priority + (bit32.bxor(v59lo, 2147483648) - 2147483648) * 2)
			v61 = mread("u8", v60)
			v62 = (v61 > v57)
			if v62 then
				_dispatchPc = 35
			else
				v70 = v58
				_dispatchPc = 36
			end
		elseif _dispatchPc == 35 then
			llvm_lifetime_start_p0(v0)
			luaX_next(a0)
			v63 = mread("ptr", v56)
			luaK_infix(v63, v58, a1)
			v64 = (v60 + 1)
			v65 = mread("u8", v64)
			v66 = v65
			v67 = subexpr(a0, v0, v66)
			v68 = mread("ptr", v56)
			luaK_posfix(v68, v58, a1, v0)
			llvm_lifetime_end_p0(v0)
			v69 = (v67 == 15)
			if v69 then
				v70 = 15
				_dispatchPc = 36
			else
				v58 = v67
				_dispatchPc = 34
			end
		elseif _dispatchPc == 36 then
			v71 = mread("ptr", v1)
			v72 = (v71 + 96)
			v73 = mread("u16", v72)
			v74 = bit32.band((v73 + 65535), 65535)
			mwrite("u16", v72, v74)
			return v70
		end
	end
end
_functab[488] = subexpr
mwrite("u32", _mfunctab + 1568, 488)

-- void (ptr, ptr)
function constructor(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: number, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: number, v19: boolean, v20: ptr, v21: ptr, v22: ptr, v23: ptr, v24: number, v25: boolean, v26: ptr, v27: number, v28: number, v29: boolean, v30: number, v31: boolean, v32: ptr, v33: ptr, v34: number, v35: number, v36: number, v37: number, v38: number, v39: boolean, v40: number, v41: number, v42: boolean, v43: ptr, v44: ptr, v45: ptr, v46: number, v47: boolean, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: number, v56: number, v57: number, v58: number, v59: number, v60: number, v61: number, v62: boolean, v63: ptr, v64: ptr, v65: ptr, v66: number, v67: boolean, v68: ptr, v69: ptr, v70: ptr, v71: ptr, v72: ptr, v73: ptr, v74: ptr, v75: number, v76: number, v77: number, v78: number, v79: number, v80: number, v81: number, v82: boolean, v83: number, v84: boolean, v85: number, v86: ptr, v87: ptr, v88: number, v89: number, v90: number, v91: number, v92: number, v93: number, v94: ptr, v95: ptr, v96: number, v97: number, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 48
			v1 = (a0 + 48)
			v2 = mread("ptr", v1)
			v3 = (a0 + 4)
			v4 = mread("u32", v3)
			v5 = luaK_codeABC(v2, 10, 0, 0, 0)
			llvm_lifetime_start_p0(v0)
			v6 = (v0 + 40)
			mwrite("u32", v6, 0)
			v7 = (v0 + 32)
			mwrite("u32", v7, 0)
			v8 = (v0 + 36)
			mwrite("u32", v8, 0)
			v9 = (v0 + 24)
			mwrite("ptr", v9, a1)
			v10 = (a1 + 16)
			mwrite("u32", v10, 4294967295)
			v11 = (a1 + 20)
			mwrite("u32", v11, 4294967295)
			mwrite("u32", a1, 11)
			v12 = (a1 + 8)
			mwrite("u32", v12, v5)
			v13 = (v0 + 16)
			mwrite("u32", v13, 4294967295)
			v14 = (v0 + 20)
			mwrite("u32", v14, 4294967295)
			mwrite("u32", v0, 0)
			v15 = (v0 + 8)
			mwrite("u32", v15, 0)
			v16 = mread("ptr", v1)
			luaK_exp2nextreg(v16, a1)
			v17 = (a0 + 16)
			v18 = mread("u32", v17)
			v19 = (v18 == 123)
			if v19 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v20 = (a0 + 56)
			v21 = mread("ptr", v20)
			v22 = luaX_token2str(a0, 123)
			v23 = luaO_pushfstring(v21, _str, v22)
			luaX_syntaxerror(a0, v23)
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			luaX_next(a0)
			v24 = mread("u32", v17)
			v25 = (v24 == 125)
			if v25 then
				_dispatchPc = 26
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v26 = (a0 + 32)
			v27 = v24
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v28 = mread("u32", v0)
			v29 = (v28 == 0)
			if v29 then
				v37 = v27
				_dispatchPc = 8
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			luaK_exp2nextreg(v2, v0)
			mwrite("u32", v0, 0)
			v30 = mread("u32", v6)
			v31 = (v30 == 50)
			if v31 then
				_dispatchPc = 6
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 6 then
			v32 = mread("ptr", v9)
			v33 = (v32 + 8)
			v34 = mread("u32", v33)
			v35 = mread("u32", v8)
			luaK_setlist(v2, v34, v35, 50)
			mwrite("u32", v6, 0)
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v36 = mread("u32", v17)
			v37 = v36
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			if v37 == 285 then
				_dispatchPc = 10
			elseif v37 == 91 then
				_dispatchPc = 9
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 9 then
			recfield(a0, v0)
			_dispatchPc = 24
		elseif _dispatchPc == 10 then
			luaX_lookahead(a0)
			v38 = mread("u32", v26)
			v39 = (v38 == 61)
			if v39 then
				_dispatchPc = 17
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v40 = subexpr(a0, v0, 0)
			v41 = mread("u32", v8)
			v42 = ((bit32.bxor(v41, 2147483648) - 2147483648) > (bit32.bxor(2147483645, 2147483648) - 2147483648))
			if v42 then
				_dispatchPc = 12
			else
				v56 = v41
				_dispatchPc = 16
			end
		elseif _dispatchPc == 12 then
			v43 = mread("ptr", v1)
			v44 = mread("ptr", v43)
			v45 = (v44 + 96)
			v46 = mread("u32", v45)
			v47 = (v46 == 0)
			v48 = (v43 + 32)
			v49 = mread("ptr", v48)
			if v47 then
				_dispatchPc = 14
			else
				_dispatchPc = 13
			end
		elseif _dispatchPc == 13 then
			v51 = luaO_pushfstring(v49, _str_5, v46, 2147483645, _str_3)
			v52 = v51
			_dispatchPc = 15
		elseif _dispatchPc == 14 then
			v50 = luaO_pushfstring(v49, _str_4, 2147483645, _str_3)
			v52 = v50
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v53 = (v43 + 24)
			v54 = mread("ptr", v53)
			luaX_lexerror(v54, v52, 0)
			v55 = mread("u32", v8)
			v56 = v55
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			v57 = bit32.band((v56 + 1), 4294967295)
			mwrite("u32", v8, v57)
			v58 = mread("u32", v6)
			v59 = bit32.band((v58 + 1), 4294967295)
			mwrite("u32", v6, v59)
			_dispatchPc = 24
		elseif _dispatchPc == 17 then
			recfield(a0, v0)
			_dispatchPc = 24
		elseif _dispatchPc == 18 then
			v60 = subexpr(a0, v0, 0)
			v61 = mread("u32", v8)
			v62 = ((bit32.bxor(v61, 2147483648) - 2147483648) > (bit32.bxor(2147483645, 2147483648) - 2147483648))
			if v62 then
				_dispatchPc = 19
			else
				v76 = v61
				_dispatchPc = 23
			end
		elseif _dispatchPc == 19 then
			v63 = mread("ptr", v1)
			v64 = mread("ptr", v63)
			v65 = (v64 + 96)
			v66 = mread("u32", v65)
			v67 = (v66 == 0)
			v68 = (v63 + 32)
			v69 = mread("ptr", v68)
			if v67 then
				_dispatchPc = 21
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 20 then
			v71 = luaO_pushfstring(v69, _str_5, v66, 2147483645, _str_3)
			v72 = v71
			_dispatchPc = 22
		elseif _dispatchPc == 21 then
			v70 = luaO_pushfstring(v69, _str_4, 2147483645, _str_3)
			v72 = v70
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			v73 = (v63 + 24)
			v74 = mread("ptr", v73)
			luaX_lexerror(v74, v72, 0)
			v75 = mread("u32", v8)
			v76 = v75
			_dispatchPc = 23
		elseif _dispatchPc == 23 then
			v77 = bit32.band((v76 + 1), 4294967295)
			mwrite("u32", v8, v77)
			v78 = mread("u32", v6)
			v79 = bit32.band((v78 + 1), 4294967295)
			mwrite("u32", v6, v79)
			_dispatchPc = 24
		elseif _dispatchPc == 24 then
			v80 = mread("u32", v17)
			if v80 == 44 or v80 == 59 then
				_dispatchPc = 25
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 25 then
			luaX_next(a0)
			v81 = mread("u32", v17)
			v82 = (v81 == 125)
			if v82 then
				_dispatchPc = 26
			else
				v27 = v81
				_dispatchPc = 4
			end
		elseif _dispatchPc == 26 then
			check_match(a0, 125, 123, v4)
			v83 = mread("u32", v6)
			v84 = (v83 == 0)
			if v84 then
				_dispatchPc = 31
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 27 then
			v85 = mread("u32", v0)
			if v85 == 13 or v85 == 14 then
				_dispatchPc = 28
			elseif v85 == 0 then
				v93 = v83
				_dispatchPc = 30
			else
				_dispatchPc = 29
			end
		elseif _dispatchPc == 28 then
			luaK_setreturns(v2, v0, 4294967295)
			v86 = mread("ptr", v9)
			v87 = (v86 + 8)
			v88 = mread("u32", v87)
			v89 = mread("u32", v8)
			luaK_setlist(v2, v88, v89, 4294967295)
			v90 = mread("u32", v8)
			v91 = bit32.band((v90 + 4294967295), 4294967295)
			mwrite("u32", v8, v91)
			_dispatchPc = 31
		elseif _dispatchPc == 29 then
			luaK_exp2nextreg(v2, v0)
			v92 = mread("u32", v6)
			v93 = v92
			_dispatchPc = 30
		elseif _dispatchPc == 30 then
			v94 = mread("ptr", v9)
			v95 = (v94 + 8)
			v96 = mread("u32", v95)
			v97 = mread("u32", v8)
			luaK_setlist(v2, v96, v97, v93)
			_dispatchPc = 31
		elseif _dispatchPc == 31 then
			v98 = mread("ptr", v2)
			v99 = (v98 + 24)
			__v[200] = mread("ptr", v99)
			__v[202], __v[203] = v5, bit32.arshift(v5, 31)
			__v[204] = (__v[200] + (bit32.bxor(__v[202], 2147483648) - 2147483648) * 4)
			__v[206] = mread("u32", __v[204])
			__v[208] = bit32.band(__v[206], 8388607)
			__v[210] = mread("u32", v8)
			__v[212] = luaO_int2fb(__v[210])
			__v[214] = bit32.band(bit32.lshift(__v[212], 23), 4294967295)
			__v[216] = bit32.bor(__v[214], __v[208])
			__v[218] = mread("ptr", v2)
			__v[220] = (__v[218] + 24)
			__v[222] = mread("ptr", __v[220])
			__v[224] = (__v[222] + (bit32.bxor(__v[202], 2147483648) - 2147483648) * 4)
			mwrite("u32", __v[224], __v[216])
			__v[226] = bit32.band(__v[216], 4286595071)
			__v[228] = mread("u32", v7)
			__v[230] = luaO_int2fb(__v[228])
			__v[232] = bit32.band(bit32.lshift(__v[230], 14), 4294967295)
			__v[234] = bit32.band(__v[232], 8372224)
			__v[236] = bit32.bor(__v[234], __v[226])
			__v[238] = mread("ptr", v2)
			__v[240] = (__v[238] + 24)
			__v[242] = mread("ptr", __v[240])
			__v[244] = (__v[242] + (bit32.bxor(__v[202], 2147483648) - 2147483648) * 4)
			mwrite("u32", __v[244], __v[236])
			llvm_lifetime_end_p0(v0)
			return
		end
	end
end
_functab[489] = constructor
mwrite("u32", _mfunctab + 1572, 489)

-- void (ptr, ptr, i32, i32)
function body(a0: ptr, a1: ptr, a2: number, a3: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: boolean, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: boolean, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: number, v16: number, v17: ptr, v18: number, v19: ptr, v20: ptr, v21: ptr, v22lo: number, v22hi: number, v23: ptr, v24: ptr, v25: number, v26lo: number, v26hi: number, v27: ptr, v28: ptr, v29: number, v30: boolean, v31: ptr, v32: ptr, v33: ptr, v34: ptr, v35: ptr, v36: number, v37: ptr, v38: ptr
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 600
	llvm_lifetime_start_p0(v0)
	open_func(a0, v0)
	v1 = mread("ptr", v0)
	v2 = (v1 + 96)
	mwrite("u32", v2, a3)
	v3 = (a0 + 16)
	v4 = mread("u32", v3)
	v5 = (v4 == 40)
	if v5 then
	else
		v6 = (a0 + 56)
		v7 = mread("ptr", v6)
		v8 = luaX_token2str(a0, 40)
		v9 = luaO_pushfstring(v7, _str, v8)
		luaX_syntaxerror(a0, v9)
	end
	luaX_next(a0)
	v10 = (a2 == 0)
	if v10 then
	else
		v11 = luaX_newstring(a0, _str_6, 4, 0)
		new_localvar(a0, v11, 0)
		v12 = (a0 + 48)
		v13 = mread("ptr", v12)
		v14 = (v13 + 74)
		v15 = mread("u8", v14)
		v16 = bit32.band((v15 + 1), 255)
		mwrite("u8", v14, v16)
		v17 = (v13 + 48)
		v18 = mread("u32", v17)
		v19 = mread("ptr", v13)
		v20 = (v19 + 48)
		v21 = mread("ptr", v20)
		v22lo, v22hi = v16, 0
		v23 = (v13 + 194)
		v24 = (v23 + (bit32.bxor(v22lo, 2147483648) - 2147483648) * 2)
		v25 = mread("u16", v24)
		v26lo, v26hi = v25, 0
		v27 = (v21 + (bit32.bxor(v26lo, 2147483648) - 2147483648) * 16)
		v28 = (v27 + 8)
		mwrite("u32", v28, v18)
	end
	parlist(a0)
	v29 = mread("u32", v3)
	v30 = (v29 == 41)
	if v30 then
	else
		v31 = (a0 + 56)
		v32 = mread("ptr", v31)
		v33 = luaX_token2str(a0, 41)
		v34 = luaO_pushfstring(v32, _str, v33)
		luaX_syntaxerror(a0, v34)
	end
	luaX_next(a0)
	chunk(a0)
	v35 = (a0 + 4)
	v36 = mread("u32", v35)
	v37 = mread("ptr", v0)
	v38 = (v37 + 100)
	mwrite("u32", v38, v36)
	check_match(a0, 262, 265, a3)
	close_func(a0)
	pushclosure(a0, v0, a1)
	llvm_lifetime_end_p0(v0)
	return
end
_functab[490] = body
mwrite("u32", _mfunctab + 1576, 490)

-- void (ptr, ptr)
function primaryexp(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: ptr, v7: number, v8: number, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: number, v16: number, v17: number, v18: ptr, v19: number, v20: boolean, v21: ptr, v22: ptr, v23: ptr, v24: number, v25: boolean, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 24
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 24
	v2 = (a0 + 48)
	v3 = mread("ptr", v2)
	v4 = (a0 + 16)
	v5 = mread("u32", v4)
	if v5 == 40 then
		v6 = (a0 + 4)
		v7 = mread("u32", v6)
		luaX_next(a0)
		v8 = subexpr(a0, a1, 0)
		check_match(a0, 41, 40, v7)
		v9 = mread("ptr", v2)
		luaK_dischargevars(v9, a1)
	elseif v5 == 285 then
		singlevar(a0, a1)
	else
		luaX_syntaxerror(a0, _str_12)
	end
	v10 = (a0 + 56)
	v11 = (a0 + 24)
	v12 = (v1 + 16)
	v13 = (v1 + 20)
	v14 = (v1 + 8)
	while true do
		v15 = mread("u32", v4)
		if v15 == 46 then
			field(a0, a1)
		elseif v15 == 91 then
			llvm_lifetime_start_p0(v0)
			v16 = luaK_exp2anyreg(v3, a1)
			luaX_next(a0)
			v17 = subexpr(a0, v0, 0)
			v18 = mread("ptr", v2)
			luaK_exp2val(v18, v0)
			v19 = mread("u32", v4)
			v20 = (v19 == 93)
			if v20 then
			else
				v21 = mread("ptr", v10)
				v22 = luaX_token2str(a0, 93)
				v23 = luaO_pushfstring(v21, _str, v22)
				luaX_syntaxerror(a0, v23)
			end
			luaX_next(a0)
			luaK_indexed(v3, a1, v0)
			llvm_lifetime_end_p0(v0)
		elseif v15 == 58 then
			llvm_lifetime_start_p0(v1)
			luaX_next(a0)
			v24 = mread("u32", v4)
			v25 = (v24 == 285)
			if v25 then
			else
				v26 = mread("ptr", v10)
				v27 = luaX_token2str(a0, 285)
				v28 = luaO_pushfstring(v26, _str, v27)
				luaX_syntaxerror(a0, v28)
			end
			v29 = mread("ptr", v11)
			luaX_next(a0)
			v30 = mread("ptr", v2)
			v31 = luaK_stringK(v30, v29)
			mwrite("u32", v12, 4294967295)
			mwrite("u32", v13, 4294967295)
			mwrite("u32", v1, 4)
			mwrite("u32", v14, v31)
			luaK_self(v3, a1, v1)
			funcargs(a0, a1)
			llvm_lifetime_end_p0(v1)
		elseif v15 == 40 or v15 == 286 or v15 == 123 then
			luaK_exp2nextreg(v3, a1)
			funcargs(a0, a1)
		else
			break
		end
	end
	return
end
_functab[491] = primaryexp
mwrite("u32", _mfunctab + 1580, 491)

-- void (ptr, ptr)
function recfield(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: ptr, v7: number, v8: boolean, v9: ptr, v10: number, v11: boolean, v12: ptr, v13: ptr, v14: number, v15: boolean, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: ptr, v23: number, v24: boolean, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: number, v33: ptr, v34: ptr, v35: ptr, v36: number, v37: ptr, v38: number, v39: boolean, v40: ptr, v41: ptr, v42: ptr, v43: ptr, v44: ptr, v45: number, v46: number, v47: number, v48: boolean, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: number, v54: number, v55: ptr, v56: ptr, v57: ptr, v58: number, v59: number, v60: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 24
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 24
	v2 = (a0 + 48)
	v3 = mread("ptr", v2)
	v4 = (v3 + 60)
	v5 = mread("u32", v4)
	llvm_lifetime_start_p0(v0)
	llvm_lifetime_start_p0(v1)
	v6 = (a0 + 16)
	v7 = mread("u32", v6)
	v8 = (v7 == 285)
	if v8 then
		v9 = (a1 + 32)
		v10 = mread("u32", v9)
		v11 = ((bit32.bxor(v10, 2147483648) - 2147483648) > (bit32.bxor(2147483645, 2147483648) - 2147483648))
		if v11 then
			v12 = mread("ptr", v3)
			v13 = (v12 + 96)
			v14 = mread("u32", v13)
			v15 = (v14 == 0)
			v16 = (v3 + 32)
			v17 = mread("ptr", v16)
			if v15 then
				v18 = luaO_pushfstring(v17, _str_4, 2147483645, _str_3)
				v20 = v18
			else
				v19 = luaO_pushfstring(v17, _str_5, v14, 2147483645, _str_3)
				v20 = v19
			end
			v21 = (v3 + 24)
			v22 = mread("ptr", v21)
			luaX_lexerror(v22, v20, 0)
			v23 = mread("u32", v6)
			v24 = (v23 == 285)
			if v24 then
			else
				v25 = (a0 + 56)
				v26 = mread("ptr", v25)
				v27 = luaX_token2str(a0, 285)
				v28 = luaO_pushfstring(v26, _str, v27)
				luaX_syntaxerror(a0, v28)
			end
		end
		v29 = (a0 + 24)
		v30 = mread("ptr", v29)
		luaX_next(a0)
		v31 = mread("ptr", v2)
		v32 = luaK_stringK(v31, v30)
		v33 = (v0 + 16)
		mwrite("u32", v33, 4294967295)
		v34 = (v0 + 20)
		mwrite("u32", v34, 4294967295)
		mwrite("u32", v0, 4)
		v35 = (v0 + 8)
		mwrite("u32", v35, v32)
	else
		luaX_next(a0)
		v36 = subexpr(a0, v0, 0)
		v37 = mread("ptr", v2)
		luaK_exp2val(v37, v0)
		v38 = mread("u32", v6)
		v39 = (v38 == 93)
		if v39 then
		else
			v40 = (a0 + 56)
			v41 = mread("ptr", v40)
			v42 = luaX_token2str(a0, 93)
			v43 = luaO_pushfstring(v41, _str, v42)
			luaX_syntaxerror(a0, v43)
		end
		luaX_next(a0)
	end
	v44 = (a1 + 32)
	v45 = mread("u32", v44)
	v46 = bit32.band((v45 + 1), 4294967295)
	mwrite("u32", v44, v46)
	v47 = mread("u32", v6)
	v48 = (v47 == 61)
	if v48 then
	else
		v49 = (a0 + 56)
		v50 = mread("ptr", v49)
		v51 = luaX_token2str(a0, 61)
		v52 = luaO_pushfstring(v50, _str, v51)
		luaX_syntaxerror(a0, v52)
	end
	luaX_next(a0)
	v53 = luaK_exp2RK(v3, v0)
	v54 = subexpr(a0, v1, 0)
	v55 = (a1 + 24)
	v56 = mread("ptr", v55)
	v57 = (v56 + 8)
	v58 = mread("u32", v57)
	v59 = luaK_exp2RK(v3, v1)
	v60 = luaK_codeABC(v3, 9, v58, v53, v59)
	mwrite("u32", v4, v5)
	llvm_lifetime_end_p0(v1)
	llvm_lifetime_end_p0(v0)
	return
end
_functab[492] = recfield
mwrite("u32", _mfunctab + 1584, 492)

-- void (ptr, ptr, i32)
function new_localvar(a0: ptr, a1: ptr, a2: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: number, v5: number, v6: boolean, v7: ptr, v8: ptr, v9: number, v10: boolean, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: number, v23: ptr, v24: number, v25: number, v26: boolean, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34: number, v35: boolean, v36lo: number, v36hi: number, v37lo: number, v37hi: number, v38lo: number, v38hi: number, v39lo: number, v39hi: number, v40: boolean, v41lo: number, v41hi: number, v42lo: number, v42hi: number, v43lo: number, v43hi: number, v44: ptr, v45lo: number, v45hi: number, v46: boolean, v47lo: number, v47hi: number, v48lo: number, v48hi: number, v49: boolean, v50lo: number, v50hi: number, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56lo: number, v56hi: number, v57: ptr, v58: ptr, v59: boolean, v60: ptr, v61: number, v62lo: number, v62hi: number, v63: ptr, v64: ptr, v65: number, v66: number, v67: boolean, v68: ptr, v69: number, v70: number, v71: boolean, v72: ptr, v73: ptr, v74: number, v75: number, v76: number, v77: ptr, v78: number, v79: number, v80: number, v81lo: number, v81hi: number, v82: ptr
	v0 = (a0 + 48)
	v1 = mread("ptr", v0)
	v2 = (v1 + 74)
	v3 = mread("u8", v2)
	v4 = v3
	v5 = bit32.band((a2 + v4), 4294967295)
	v6 = ((bit32.bxor(v5, 2147483648) - 2147483648) > (bit32.bxor(199, 2147483648) - 2147483648))
	if v6 then
		v7 = mread("ptr", v1)
		v8 = (v7 + 96)
		v9 = mread("u32", v8)
		v10 = (v9 == 0)
		v11 = (v1 + 32)
		v12 = mread("ptr", v11)
		if v10 then
			v13 = luaO_pushfstring(v12, _str_4, 200, _str_7)
			v15 = v13
		else
			v14 = luaO_pushfstring(v12, _str_5, v9, 200, _str_7)
			v15 = v14
		end
		v16 = (v1 + 24)
		v17 = mread("ptr", v16)
		luaX_lexerror(v17, v15, 0)
		v18 = mread("ptr", v0)
		v19 = v18
	else
		v19 = v1
	end
	v20 = mread("ptr", v19)
	v21 = (v20 + 92)
	v22 = mread("u32", v21)
	v23 = (v19 + 72)
	v24 = mread("u16", v23)
	v25 = bit32.band(bit32.arshift(bit32.lshift(v24, 16), 16), 4294967295)
	v26 = ((bit32.bxor(v22, 2147483648) - 2147483648) > (bit32.bxor(v25, 2147483648) - 2147483648))
	if v26 then
		v27 = (v20 + 48)
		v28 = mread("ptr", v27)
		v60 = v28
	else
		v29 = (a0 + 56)
		v30 = mread("ptr", v29)
		v31 = (v20 + 48)
		v32 = mread("ptr", v31)
		v33 = luaM_growaux_(v30, v32, v21, 16, 0, 32767, _str_8)
		mwrite("ptr", v31, v33)
		v34 = mread("u32", v21)
		v35 = ((bit32.bxor(v22, 2147483648) - 2147483648) < (bit32.bxor(v34, 2147483648) - 2147483648))
		if v35 then
			v36lo, v36hi = v22, bit32.arshift(v22, 31)
			v37lo, v37hi = v34, bit32.arshift(v34, 31)
			v38lo, v38hi = bit32.band(v37lo - v36lo, 0xFFFFFFFF), bit32.band(v37hi - v36hi - (v37lo < v36lo and 1 or 0), 0xFFFFFFFF)
			v39lo, v39hi = bit32.band(v38lo, 3), bit32.band(v38hi, 0)
			v40 = (v39lo == 0 and v39hi == 0)
			if v40 then
				v47lo, v47hi = v36lo, v36hi
			else
				v41lo, v41hi, v42lo, v42hi = v36lo, v36hi, 0, 0
				while true do
					v43lo, v43hi = bit32.band(v41lo + 1, 0xFFFFFFFF), bit32.band(v41hi + 0 + (v41lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
					v44 = (v33 + (bit32.bxor(v41lo, 2147483648) - 2147483648) * 16)
					mwrite("ptr", v44, 0)
					v45lo, v45hi = bit32.band(v42lo + 1, 0xFFFFFFFF), bit32.band(v42hi + 0 + (v42lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
					v46 = (v45lo == v39lo and v45hi == v39hi)
					if v46 then
						v47lo, v47hi = v43lo, v43hi
						break
					end
					v41lo, v41hi, v42lo, v42hi = v43lo, v43hi, v45lo, v45hi
				end
			end
			v48lo, v48hi = bit32.band(v36lo - v37lo, 0xFFFFFFFF), bit32.band(v36hi - v37hi - (v36lo < v37lo and 1 or 0), 0xFFFFFFFF)
			v49 = (v48hi > 4294967295 or (v48hi == 4294967295 and v48lo > 4294967292))
			if v49 then
				v60 = v33
			else
				v50lo, v50hi = v47lo, v47hi
				while true do
					v51 = (v33 + (bit32.bxor(v50lo, 2147483648) - 2147483648) * 16)
					mwrite("ptr", v51, 0)
					v52 = (v33 + (bit32.bxor(v50lo, 2147483648) - 2147483648) * 16)
					v53 = (v52 + 16)
					mwrite("ptr", v53, 0)
					v54 = (v33 + (bit32.bxor(v50lo, 2147483648) - 2147483648) * 16)
					v55 = (v54 + 32)
					mwrite("ptr", v55, 0)
					v56lo, v56hi = bit32.band(v50lo + 4, 0xFFFFFFFF), bit32.band(v50hi + 0 + (v50lo + 4 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
					v57 = (v33 + (bit32.bxor(v50lo, 2147483648) - 2147483648) * 16)
					v58 = (v57 + 48)
					mwrite("ptr", v58, 0)
					v59 = (v56lo == v37lo and v56hi == v37hi)
					if v59 then
						v60 = v33
						break
					end
					v50lo, v50hi = v56lo, v56hi
				end
			end
		else
			v60 = v33
		end
	end
	v61 = mread("u16", v23)
	v62lo, v62hi = bit32.arshift(bit32.lshift(v61, 16), 16), bit32.arshift(bit32.arshift(bit32.lshift(v61, 16), 16), 31)
	v63 = (v60 + (bit32.bxor(v62lo, 2147483648) - 2147483648) * 16)
	mwrite("ptr", v63, a1)
	v64 = (a1 + 9)
	v65 = mread("u8", v64)
	v66 = bit32.band(v65, 3)
	v67 = (v66 == 0)
	if v67 then
		v75 = v61
	else
		v68 = (v20 + 9)
		v69 = mread("u8", v68)
		v70 = bit32.band(v69, 4)
		v71 = (v70 == 0)
		if v71 then
			v75 = v61
		else
			v72 = (a0 + 56)
			v73 = mread("ptr", v72)
			luaC_barrierf(v73, v20, a1)
			v74 = mread("u16", v23)
			v75 = v74
		end
	end
	v76 = bit32.band((v75 + 1), 65535)
	mwrite("u16", v23, v76)
	v77 = (v1 + 196)
	v78 = mread("u8", v2)
	v79 = v78
	v80 = bit32.band((a2 + v79), 4294967295)
	v81lo, v81hi = v80, bit32.arshift(v80, 31)
	v82 = (v77 + (bit32.bxor(v81lo, 2147483648) - 2147483648) * 2)
	mwrite("u16", v82, v75)
	return
end
_functab[493] = new_localvar
mwrite("u32", _mfunctab + 1588, 493)

-- void (ptr)
function parlist(a0: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: boolean, v7: ptr, v8: number, v9: number, v10: number, v11: ptr, v12: number, v13: ptr, v14: number, v15: number, v16: number, v17: boolean, v18: number, v19: boolean, v20: number, v21: number, v22: ptr, v23: ptr, v24: number, v25: number, v26: number, v27: boolean, v28: ptr, v29: number, v30: ptr, v31: ptr, v32: ptr, v33: ptr, v34lo: number, v34hi: number, v35lo: number, v35hi: number, v36lo: number, v36hi: number, v37: number, v38: boolean, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41lo: number, v41hi: number, v42: ptr, v43: number, v44lo: number, v44hi: number, v45: ptr, v46: ptr, v47lo: number, v47hi: number, v48lo: number, v48hi: number, v49: boolean, v50lo: number, v50hi: number, v51: boolean, v52lo: number, v52hi: number, v53lo: number, v53hi: number, v54: ptr, v55: number, v56lo: number, v56hi: number, v57: ptr, v58: ptr, v59lo: number, v59hi: number, v60lo: number, v60hi: number, v61: ptr, v62: number, v63lo: number, v63hi: number, v64: ptr, v65: ptr, v66lo: number, v66hi: number, v67lo: number, v67hi: number, v68: ptr, v69: number, v70lo: number, v70hi: number, v71: ptr, v72: ptr, v73lo: number, v73hi: number, v74lo: number, v74hi: number, v75: ptr, v76: number, v77lo: number, v77hi: number, v78: ptr, v79: ptr, v80lo: number, v80hi: number, v81: boolean, v82: number, v83: ptr, v84: number, v85: number, v86: number, v87: ptr, v88: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 48)
			v1 = mread("ptr", v0)
			v2 = mread("ptr", v1)
			v3 = (v2 + 114)
			mwrite("u8", v3, 0)
			v4 = (a0 + 16)
			v5 = mread("u32", v4)
			v6 = (v5 == 41)
			if v6 then
				v82 = 0
				_dispatchPc = 14
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v7 = (a0 + 24)
			v9, v10 = v5, 0
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			if v9 == 285 then
				_dispatchPc = 4
			elseif v9 == 279 then
				_dispatchPc = 3
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 3 then
			luaX_next(a0)
			v13 = luaX_newstring(a0, _str_9, 3, 0)
			v14 = bit32.band((v10 + 1), 4294967295)
			new_localvar(a0, v13, v10)
			mwrite("u8", v3, 7)
			v20, v21 = 7, v14
			_dispatchPc = 8
		elseif _dispatchPc == 4 then
			v11 = mread("ptr", v7)
			luaX_next(a0)
			v12 = bit32.band((v10 + 1), 4294967295)
			new_localvar(a0, v11, v10)
			v15 = v12
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			luaX_syntaxerror(a0, _str_10)
			v15 = v10
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v16 = mread("u8", v3)
			v17 = (v16 == 0)
			if v17 then
				_dispatchPc = 7
			else
				v20, v21 = v16, v15
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			v18 = mread("u32", v4)
			v19 = (v18 == 44)
			if v19 then
				_dispatchPc = 13
			else
				v20, v21 = 0, v15
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v22 = mread("ptr", v0)
			v23 = (v22 + 74)
			v24 = mread("u8", v23)
			v25 = bit32.band(v21, 255)
			v26 = bit32.band((v24 + v25), 255)
			mwrite("u8", v23, v26)
			v27 = (v21 == 0)
			if v27 then
				v82 = v20
				_dispatchPc = 14
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v28 = (v22 + 48)
			v29 = mread("u32", v28)
			v30 = mread("ptr", v22)
			v31 = (v30 + 48)
			v32 = mread("ptr", v31)
			v33 = (v22 + 196)
			v34lo, v34hi = v21, bit32.arshift(v21, 31)
			v35lo, v35hi = v26, 0
			v36lo, v36hi = bit32.band(v34lo, 3), bit32.band(v34hi, 0)
			v37 = bit32.band(v21, 3)
			v38 = (v37 == 0)
			if v38 then
				v50lo, v50hi = v34lo, v34hi
				_dispatchPc = 11
			else
				v39lo, v39hi, v40lo, v40hi = v34lo, v34hi, 0, 0
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v41lo, v41hi = bit32.band(v35lo - v39lo, 0xFFFFFFFF), bit32.band(v35hi - v39hi - (v35lo < v39lo and 1 or 0), 0xFFFFFFFF)
			v42 = (v33 + (bit32.bxor(v41lo, 2147483648) - 2147483648) * 2)
			v43 = mread("u16", v42)
			v44lo, v44hi = v43, 0
			v45 = (v32 + (bit32.bxor(v44lo, 2147483648) - 2147483648) * 16)
			v46 = (v45 + 8)
			mwrite("u32", v46, v29)
			v47lo, v47hi = bit32.band(v39lo + 4294967295, 0xFFFFFFFF), bit32.band(v39hi + 4294967295 + (v39lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v48lo, v48hi = bit32.band(v40lo + 1, 0xFFFFFFFF), bit32.band(v40hi + 0 + (v40lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v49 = (v48lo == v36lo and v48hi == v36hi)
			if v49 then
				v50lo, v50hi = v47lo, v47hi
				_dispatchPc = 11
			else
				v39lo, v39hi, v40lo, v40hi = v47lo, v47hi, v48lo, v48hi
				_dispatchPc = 10
			end
		elseif _dispatchPc == 11 then
			v51 = (v21 < 4)
			if v51 then
				v82 = v20
				_dispatchPc = 14
			else
				v52lo, v52hi = v50lo, v50hi
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			v53lo, v53hi = bit32.band(v35lo - v52lo, 0xFFFFFFFF), bit32.band(v35hi - v52hi - (v35lo < v52lo and 1 or 0), 0xFFFFFFFF)
			v54 = (v33 + (bit32.bxor(v53lo, 2147483648) - 2147483648) * 2)
			v55 = mread("u16", v54)
			v56lo, v56hi = v55, 0
			v57 = (v32 + (bit32.bxor(v56lo, 2147483648) - 2147483648) * 16)
			v58 = (v57 + 8)
			mwrite("u32", v58, v29)
			v59lo, v59hi = bit32.band(v52lo + 4294967295, 0xFFFFFFFF), bit32.band(v52hi + 4294967295 + (v52lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v60lo, v60hi = bit32.band(v35lo - v59lo, 0xFFFFFFFF), bit32.band(v35hi - v59hi - (v35lo < v59lo and 1 or 0), 0xFFFFFFFF)
			v61 = (v33 + (bit32.bxor(v60lo, 2147483648) - 2147483648) * 2)
			v62 = mread("u16", v61)
			v63lo, v63hi = v62, 0
			v64 = (v32 + (bit32.bxor(v63lo, 2147483648) - 2147483648) * 16)
			v65 = (v64 + 8)
			mwrite("u32", v65, v29)
			v66lo, v66hi = bit32.band(v52lo + 4294967294, 0xFFFFFFFF), bit32.band(v52hi + 4294967295 + (v52lo + 4294967294 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v67lo, v67hi = bit32.band(v35lo - v66lo, 0xFFFFFFFF), bit32.band(v35hi - v66hi - (v35lo < v66lo and 1 or 0), 0xFFFFFFFF)
			v68 = (v33 + (bit32.bxor(v67lo, 2147483648) - 2147483648) * 2)
			v69 = mread("u16", v68)
			v70lo, v70hi = v69, 0
			v71 = (v32 + (bit32.bxor(v70lo, 2147483648) - 2147483648) * 16)
			v72 = (v71 + 8)
			mwrite("u32", v72, v29)
			v73lo, v73hi = bit32.band(v52lo + 4294967293, 0xFFFFFFFF), bit32.band(v52hi + 4294967295 + (v52lo + 4294967293 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v74lo, v74hi = bit32.band(v35lo - v73lo, 0xFFFFFFFF), bit32.band(v35hi - v73hi - (v35lo < v73lo and 1 or 0), 0xFFFFFFFF)
			v75 = (v33 + (bit32.bxor(v74lo, 2147483648) - 2147483648) * 2)
			v76 = mread("u16", v75)
			v77lo, v77hi = v76, 0
			v78 = (v32 + (bit32.bxor(v77lo, 2147483648) - 2147483648) * 16)
			v79 = (v78 + 8)
			mwrite("u32", v79, v29)
			v80lo, v80hi = bit32.band(v52lo + 4294967292, 0xFFFFFFFF), bit32.band(v52hi + 4294967295 + (v52lo + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v81 = (v80lo == 0 and v80hi == 0)
			if v81 then
				v82 = v20
				_dispatchPc = 14
			else
				v52lo, v52hi = v80lo, v80hi
				_dispatchPc = 12
			end
		elseif _dispatchPc == 13 then
			luaX_next(a0)
			v8 = mread("u32", v4)
			v9, v10 = v8, v15
			_dispatchPc = 2
		elseif _dispatchPc == 14 then
			v83 = (v1 + 74)
			v84 = mread("u8", v83)
			v85 = bit32.band(v82, 1)
			v86 = bit32.band((v84 - v85), 255)
			v87 = (v2 + 113)
			mwrite("u8", v87, v86)
			v88 = v84
			luaK_reserveregs(v1, v88)
			return
		end
	end
end
_functab[494] = parlist
mwrite("u32", _mfunctab + 1592, 494)

-- void (ptr, ptr, ptr)
function pushclosure(a0: ptr, a1: ptr, a2: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: ptr, v6: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: number, v14: boolean, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19lo: number, v19hi: number, v20lo: number, v20hi: number, v21: ptr, v22: number, v23: number, v24lo: number, v24hi: number, v25lo: number, v25hi: number, v26lo: number, v26hi: number, v27: ptr, v28: ptr, v29: number, v30: number, v31lo: number, v31hi: number, v32: ptr, v33: ptr, v34: number, v35: number, v36: boolean, v37: ptr, v38: number, v39: number, v40: boolean, v41: ptr, v42: ptr, v43: number, v44: number, v45: number, v46: number, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: number, v53: boolean, v54: ptr, v55lo: number, v55hi: number, v56: ptr, v57: number, v58: boolean, v59: number, v60: ptr, v61: number, v62: number, v63: number, v64lo: number, v64hi: number, v65: ptr, v66: ptr, v67: number, v68lo: number, v68hi: number, v69: boolean
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 48)
			v1 = mread("ptr", v0)
			v2 = mread("ptr", v1)
			v3 = (v2 + 88)
			v4 = mread("u32", v3)
			v5 = (v1 + 68)
			v6 = mread("u32", v5)
			v7 = ((bit32.bxor(v6, 2147483648) - 2147483648) < (bit32.bxor(v4, 2147483648) - 2147483648))
			if v7 then
				_dispatchPc = 3
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v8 = (a0 + 56)
			v9 = mread("ptr", v8)
			v10 = (v2 + 32)
			v11 = mread("ptr", v10)
			v12 = luaM_growaux_(v9, v11, v3, 8, 0, 262143, _str_11)
			mwrite("ptr", v10, v12)
			v13 = mread("u32", v3)
			v14 = ((bit32.bxor(v4, 2147483648) - 2147483648) < (bit32.bxor(v13, 2147483648) - 2147483648))
			if v14 then
				_dispatchPc = 2
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v17 = (v2 + 32)
			v18 = mread("ptr", v17)
			v19lo, v19hi = v4, bit32.arshift(v4, 31)
			v20lo, v20hi = _i64_shl(v19lo, v19hi, 3)
			v21 = (v18 + (bit32.bxor(v20lo, 2147483648) - 2147483648))
			v22 = bit32.bxor(v4, 4294967295)
			v23 = bit32.band((v13 + v22), 4294967295)
			v24lo, v24hi = v23, 0
			v25lo, v25hi = _i64_shl(v24lo, v24hi, 3)
			v26lo, v26hi = bit32.band(v25lo + 8, 0xFFFFFFFF), bit32.band(v25hi + 0 + (v25lo + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			llvm_memset_p0_i64(v21, 0, v26lo, v26hi, false)
			v27 = v18
			_dispatchPc = 4
		elseif _dispatchPc == 3 then
			v15 = (v2 + 32)
			v16 = mread("ptr", v15)
			v27 = v16
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v28 = mread("ptr", a1)
			v29 = mread("u32", v5)
			v30 = bit32.band((v29 + 1), 4294967295)
			mwrite("u32", v5, v30)
			v31lo, v31hi = v29, bit32.arshift(v29, 31)
			v32 = (v27 + (bit32.bxor(v31lo, 2147483648) - 2147483648) * 8)
			mwrite("ptr", v32, v28)
			v33 = (v28 + 9)
			v34 = mread("u8", v33)
			v35 = bit32.band(v34, 3)
			v36 = (v35 == 0)
			if v36 then
				v45 = v29
				_dispatchPc = 7
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			v37 = (v2 + 9)
			v38 = mread("u8", v37)
			v39 = bit32.band(v38, 4)
			v40 = (v39 == 0)
			if v40 then
				v45 = v29
				_dispatchPc = 7
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v41 = (a0 + 56)
			v42 = mread("ptr", v41)
			luaC_barrierf(v42, v2, v28)
			v43 = mread("u32", v5)
			v44 = bit32.band((v43 + 4294967295), 4294967295)
			v45 = v44
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v46 = luaK_codeABx(v1, 36, 0, v45)
			v47 = (a2 + 16)
			mwrite("u32", v47, 4294967295)
			v48 = (a2 + 20)
			mwrite("u32", v48, 4294967295)
			mwrite("u32", a2, 11)
			v49 = (a2 + 8)
			mwrite("u32", v49, v46)
			v50 = mread("ptr", a1)
			v51 = (v50 + 112)
			v52 = mread("u8", v51)
			v53 = (v52 == 0)
			if v53 then
				_dispatchPc = 10
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v54 = (a1 + 75)
			v55lo, v55hi = 0, 0
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v56 = (v54 + (bit32.bxor(v55lo, 2147483648) - 2147483648) * 2)
			v57 = mread("u8", v56)
			v58 = (v57 == 6)
			v59 = (if v58 then 0 else 4)
			v60 = (v56 + 1)
			v61 = mread("u8", v60)
			v62 = v61
			v63 = luaK_codeABC(v1, v59, 0, v62, 0)
			v64lo, v64hi = bit32.band(v55lo + 1, 0xFFFFFFFF), bit32.band(v55hi + 0 + (v55lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v65 = mread("ptr", a1)
			v66 = (v65 + 112)
			v67 = mread("u8", v66)
			v68lo, v68hi = v67, 0
			v69 = (v64hi < v68hi or (v64hi == v68hi and v64lo < v68lo))
			if v69 then
				v55lo, v55hi = v64lo, v64hi
				_dispatchPc = 9
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			return
		end
	end
end
_functab[495] = pushclosure
mwrite("u32", _mfunctab + 1596, 495)

-- void (ptr, ptr)
function field(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: ptr, v5: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: number, v15: ptr, v16: ptr, v17: ptr
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 24
	v1 = (a0 + 48)
	v2 = mread("ptr", v1)
	llvm_lifetime_start_p0(v0)
	v3 = luaK_exp2anyreg(v2, a1)
	luaX_next(a0)
	v4 = (a0 + 16)
	v5 = mread("u32", v4)
	v6 = (v5 == 285)
	if v6 then
	else
		v7 = (a0 + 56)
		v8 = mread("ptr", v7)
		v9 = luaX_token2str(a0, 285)
		v10 = luaO_pushfstring(v8, _str, v9)
		luaX_syntaxerror(a0, v10)
	end
	v11 = (a0 + 24)
	v12 = mread("ptr", v11)
	luaX_next(a0)
	v13 = mread("ptr", v1)
	v14 = luaK_stringK(v13, v12)
	v15 = (v0 + 16)
	mwrite("u32", v15, 4294967295)
	v16 = (v0 + 20)
	mwrite("u32", v16, 4294967295)
	mwrite("u32", v0, 4)
	v17 = (v0 + 8)
	mwrite("u32", v17, v14)
	luaK_indexed(v2, a1, v0)
	llvm_lifetime_end_p0(v0)
	return
end
_functab[496] = field
mwrite("u32", _mfunctab + 1600, 496)

-- void (ptr, ptr)
function funcargs(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: ptr, v6: number, v7: ptr, v8: number, v9: boolean, v10: number, v11: boolean, v12: number, v13: number, v14: boolean, v15: ptr, v16: number, v17: number, v18: boolean, v19: number, v20: ptr, v21: number, v22: number, v23: boolean, v24: ptr, v25: ptr, v26: number, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: number, v32: boolean, v33: ptr, v34: number, v35: ptr, v36: number, v37: ptr, v38: number, v39: number, v40: number, v41: ptr, v42: number, v43: number, v44: ptr, v45: ptr, v46: number, v47: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 24
			v1 = (a0 + 48)
			v2 = mread("ptr", v1)
			llvm_lifetime_start_p0(v0)
			v3 = (a0 + 4)
			v4 = mread("u32", v3)
			v5 = (a0 + 16)
			v6 = mread("u32", v5)
			if v6 == 40 then
				_dispatchPc = 3
			elseif v6 == 123 then
				_dispatchPc = 2
			elseif v6 == 286 then
				_dispatchPc = 1
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 1 then
			v24 = (a0 + 24)
			v25 = mread("ptr", v24)
			v26 = luaK_stringK(v2, v25)
			v27 = (v0 + 16)
			mwrite("u32", v27, 4294967295)
			v28 = (v0 + 20)
			mwrite("u32", v28, 4294967295)
			mwrite("u32", v0, 4)
			v29 = (v0 + 8)
			mwrite("u32", v29, v26)
			luaX_next(a0)
			v30 = (a1 + 8)
			v31 = mread("u32", v30)
			v33, v34 = v30, v31
			_dispatchPc = 13
		elseif _dispatchPc == 2 then
			constructor(a0, v0)
			_dispatchPc = 11
		elseif _dispatchPc == 3 then
			v7 = (a0 + 8)
			v8 = mread("u32", v7)
			v9 = (v4 == v8)
			if v9 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			luaX_syntaxerror(a0, _str_15)
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			luaX_next(a0)
			v10 = mread("u32", v5)
			v11 = (v10 == 41)
			if v11 then
				_dispatchPc = 9
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v12 = subexpr(a0, v0, 0)
			v13 = mread("u32", v5)
			v14 = (v13 == 44)
			if v14 then
				_dispatchPc = 7
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			luaX_next(a0)
			v15 = mread("ptr", v1)
			luaK_exp2nextreg(v15, v0)
			v16 = subexpr(a0, v0, 0)
			v17 = mread("u32", v5)
			v18 = (v17 == 44)
			if v18 then
				_dispatchPc = 7
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			luaK_setreturns(v2, v0, 4294967295)
			_dispatchPc = 10
		elseif _dispatchPc == 9 then
			mwrite("u32", v0, 0)
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			check_match(a0, 41, 40, v4)
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v19 = mread("u32", v0)
			v20 = (a1 + 8)
			v21 = mread("u32", v20)
			v22 = bit32.band((v19 + 4294967283), 4294967295)
			v23 = (v22 < 2)
			if v23 then
				v40, v41, v42 = v21, v20, 0
				_dispatchPc = 15
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			v32 = (v19 == 0)
			if v32 then
				v35, v36 = v20, v21
				_dispatchPc = 14
			else
				v33, v34 = v20, v21
				_dispatchPc = 13
			end
		elseif _dispatchPc == 13 then
			luaK_exp2nextreg(v2, v0)
			v35, v36 = v33, v34
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			v37 = (v2 + 60)
			v38 = mread("u32", v37)
			v39 = bit32.band((v38 - v36), 4294967295)
			v40, v41, v42 = v36, v35, v39
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v43 = luaK_codeABC(v2, 28, v40, v42, 2)
			v44 = (a1 + 16)
			mwrite("u32", v44, 4294967295)
			v45 = (a1 + 20)
			mwrite("u32", v45, 4294967295)
			mwrite("u32", a1, 13)
			mwrite("u32", v41, v43)
			luaK_fixline(v2, v4)
			v46 = bit32.band((v40 + 1), 4294967295)
			v47 = (v2 + 60)
			mwrite("u32", v47, v46)
			_dispatchPc = 17
		elseif _dispatchPc == 16 then
			luaX_syntaxerror(a0, _str_16)
			_dispatchPc = 17
		elseif _dispatchPc == 17 then
			llvm_lifetime_end_p0(v0)
			return
		end
	end
end
_functab[497] = funcargs
mwrite("u32", _mfunctab + 1604, 497)

-- void (ptr, ptr)
function singlevar(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: ptr, v8: ptr, v9: ptr, v10: ptr, v11: number, v12: boolean, v13: number, v14: ptr
	v0 = (a0 + 16)
	v1 = mread("u32", v0)
	v2 = (v1 == 285)
	if v2 then
	else
		v3 = (a0 + 56)
		v4 = mread("ptr", v3)
		v5 = luaX_token2str(a0, 285)
		v6 = luaO_pushfstring(v4, _str, v5)
		luaX_syntaxerror(a0, v6)
	end
	v7 = (a0 + 24)
	v8 = mread("ptr", v7)
	luaX_next(a0)
	v9 = (a0 + 48)
	v10 = mread("ptr", v9)
	v11 = singlevaraux(v10, v8, a1, 1)
	v12 = (v11 == 8)
	if v12 then
		v13 = luaK_stringK(v10, v8)
		v14 = (a1 + 8)
		mwrite("u32", v14, v13)
	end
	return
end
_functab[498] = singlevar
mwrite("u32", _mfunctab + 1608, 498)

-- i32 (ptr, ptr, ptr, i32)
function singlevaraux(a0: ptr, a1: ptr, a2: ptr, a3: number): number
	local v0: boolean, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: ptr, v7: boolean, v8lo: number, v8hi: number, v9: ptr, v10: ptr, v11: ptr, v12: boolean, v13lo: number, v13hi: number, v14lo: number, v14hi: number, v15: ptr, v16: number, v17lo: number, v17hi: number, v18: ptr, v19: ptr, v20: boolean, v21: number, v22: ptr, v23: ptr, v24: ptr, v25: boolean, v26: ptr, v27: ptr, v28: ptr, v29: boolean, v30: ptr, v31: number, v32lo: number, v32hi: number, v33: boolean, v34: ptr, v35: ptr, v36: ptr, v37: number, v38: boolean, v39: ptr, v40: ptr, v41: number, v42: ptr, v43: number, v44: boolean, v45: ptr, v46: number, v47: ptr, v48lo: number, v48hi: number, v49lo: number, v49hi: number, v50: ptr, v51: number, v52: number, v53: boolean, v54: ptr, v55: number, v56: number, v57: number, v58: boolean, v59lo: number, v59hi: number, v60: boolean, v61: boolean, v62: ptr, v63: number, v64: boolean, v65: ptr, v66: ptr, v67: ptr, v68: ptr, v69: ptr, v70: ptr, v71: ptr, v72: number, v73: number, v74: number, v75: number, v76: number, v77: boolean, v78: ptr, v79: ptr, v80: ptr, v81: ptr, v82: ptr, v83: ptr, v84: ptr, v85: number, v86: ptr, v87: number, v88: boolean, v89lo: number, v89hi: number, v90lo: number, v90hi: number, v91: ptr, v92: number, v93: number, v94lo: number, v94hi: number, v95lo: number, v95hi: number, v96lo: number, v96hi: number, v97: number, v98lo: number, v98hi: number, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 == 0)
			if v0 then
				_dispatchPc = 32
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v4 = (a0 + 74)
			v5 = mread("u8", v4)
			v6 = (a0 + 196)
			v7 = (v5 == 0)
			if v7 then
				_dispatchPc = 10
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v8lo, v8hi = v5, 0
			v9 = mread("ptr", a0)
			v10 = (v9 + 48)
			v11 = mread("ptr", v10)
			v13lo, v13hi = v8lo, v8hi
			_dispatchPc = 3
		elseif _dispatchPc == 3 then
			v14lo, v14hi = bit32.band(v13lo + 4294967295, 0xFFFFFFFF), bit32.band(v13hi + 4294967295 + (v13lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v15 = (v6 + (bit32.bxor(v14lo, 2147483648) - 2147483648) * 2)
			v16 = mread("u16", v15)
			v17lo, v17hi = v16, 0
			v18 = (v11 + (bit32.bxor(v17lo, 2147483648) - 2147483648) * 16)
			v19 = mread("ptr", v18)
			v20 = (a1 == v19)
			if v20 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v12 = (bit32.bxor(v13hi, 0x80000000) > bit32.bxor(0, 0x80000000) or (bit32.bxor(v13hi, 0x80000000) == bit32.bxor(0, 0x80000000) and v13lo > 1))
			if v12 then
				v13lo, v13hi = v14lo, v14hi
				_dispatchPc = 3
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 5 then
			v21 = bit32.band(v14lo, 4294967295)
			v22 = (a2 + 16)
			mwrite("u32", v22, 4294967295)
			v23 = (a2 + 20)
			mwrite("u32", v23, 4294967295)
			mwrite("u32", a2, 6)
			v24 = (a2 + 8)
			mwrite("u32", v24, v21)
			v25 = (a3 == 0)
			if v25 then
				_dispatchPc = 6
			else
				__v[254] = 6
				_dispatchPc = 33
			end
		elseif _dispatchPc == 6 then
			v26 = (a0 + 40)
			v27 = v26
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v28 = mread("ptr", v27)
			v29 = (v28 == 0)
			if v29 then
				__v[254] = 6
				_dispatchPc = 33
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v30 = (v28 + 12)
			v31 = mread("u8", v30)
			v32lo, v32hi = v31, 0
			v33 = (v14hi < v32hi or (v14hi == v32hi and v14lo < v32lo))
			if v33 then
				v27 = v28
				_dispatchPc = 7
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v34 = (v28 + 13)
			mwrite("u8", v34, 1)
			__v[254] = 6
			_dispatchPc = 33
		elseif _dispatchPc == 10 then
			v35 = (a0 + 16)
			v36 = mread("ptr", v35)
			v37 = singlevaraux(v36, a1, a2, 0)
			v38 = (v37 == 8)
			if v38 then
				__v[254] = 8
				_dispatchPc = 33
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v39 = mread("ptr", a0)
			v40 = (v39 + 72)
			v41 = mread("u32", v40)
			v42 = (v39 + 112)
			v43 = mread("u8", v42)
			v44 = (v43 == 0)
			if v44 then
				v74, v75 = 0, v41
				_dispatchPc = 22
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			v45 = (a0 + 75)
			v46 = mread("u32", a2)
			v47 = (a2 + 8)
			v48lo, v48hi = v43, 0
			v49lo, v49hi = 0, 0
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			v50 = (v45 + (bit32.bxor(v49lo, 2147483648) - 2147483648) * 2)
			v51 = mread("u8", v50)
			v52 = v51
			v53 = (v46 == v52)
			if v53 then
				_dispatchPc = 14
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 14 then
			v54 = (v50 + 1)
			v55 = mread("u8", v54)
			v56 = v55
			v57 = mread("u32", v47)
			v58 = (v57 == v56)
			if v58 then
				_dispatchPc = 21
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 15 then
			v59lo, v59hi = bit32.band(v49lo + 1, 0xFFFFFFFF), bit32.band(v49hi + 0 + (v49lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			v60 = (v59lo == v48lo and v59hi == v48hi)
			if v60 then
				_dispatchPc = 16
			else
				v49lo, v49hi = v59lo, v59hi
				_dispatchPc = 13
			end
		elseif _dispatchPc == 16 then
			v61 = (v43 > 59)
			if v61 then
				_dispatchPc = 17
			else
				v74, v75 = v43, v41
				_dispatchPc = 22
			end
		elseif _dispatchPc == 17 then
			v62 = (v39 + 96)
			v63 = mread("u32", v62)
			v64 = (v63 == 0)
			v65 = (a0 + 32)
			v66 = mread("ptr", v65)
			if v64 then
				_dispatchPc = 19
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			v68 = luaO_pushfstring(v66, _str_5, v63, 60, _str_13)
			v69 = v68
			_dispatchPc = 20
		elseif _dispatchPc == 19 then
			v67 = luaO_pushfstring(v66, _str_4, 60, _str_13)
			v69 = v67
			_dispatchPc = 20
		elseif _dispatchPc == 20 then
			v70 = (a0 + 24)
			v71 = mread("ptr", v70)
			luaX_lexerror(v71, v69, 0)
			v72 = mread("u8", v42)
			v73 = mread("u32", v40)
			v74, v75 = v72, v73
			_dispatchPc = 22
		elseif _dispatchPc == 21 then
			__v[248] = bit32.band(v49lo, 4294967295)
			__v[250] = __v[248]
			_dispatchPc = 31
		elseif _dispatchPc == 22 then
			v76 = v74
			v77 = ((bit32.bxor(v75, 2147483648) - 2147483648) > (bit32.bxor(v76, 2147483648) - 2147483648))
			if v77 then
				_dispatchPc = 24
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			v80 = (a0 + 32)
			v81 = mread("ptr", v80)
			v82 = (v39 + 56)
			v83 = mread("ptr", v82)
			v84 = luaM_growaux_(v81, v83, v40, 8, 0, 2147483645, _str_14)
			mwrite("ptr", v82, v84)
			v85 = mread("u32", v40)
			v86, v87 = v84, v85
			_dispatchPc = 25
		elseif _dispatchPc == 24 then
			v78 = (v39 + 56)
			v79 = mread("ptr", v78)
			v86, v87 = v79, v75
			_dispatchPc = 25
		elseif _dispatchPc == 25 then
			v88 = ((bit32.bxor(v41, 2147483648) - 2147483648) < (bit32.bxor(v87, 2147483648) - 2147483648))
			if v88 then
				_dispatchPc = 26
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 26 then
			v89lo, v89hi = v41, bit32.arshift(v41, 31)
			v90lo, v90hi = _i64_shl(v89lo, v89hi, 3)
			v91 = (v86 + (bit32.bxor(v90lo, 2147483648) - 2147483648))
			v92 = bit32.bxor(v41, 4294967295)
			v93 = bit32.band((v87 + v92), 4294967295)
			v94lo, v94hi = v93, 0
			v95lo, v95hi = _i64_shl(v94lo, v94hi, 3)
			v96lo, v96hi = bit32.band(v95lo + 8, 0xFFFFFFFF), bit32.band(v95hi + 0 + (v95lo + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
			llvm_memset_p0_i64(v91, 0, v96lo, v96hi, false)
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			v97 = mread("u8", v42)
			v98lo, v98hi = v97, 0
			v99 = (v86 + (bit32.bxor(v98lo, 2147483648) - 2147483648) * 8)
			mwrite("ptr", v99, a1)
			__v[200] = (a1 + 9)
			__v[202] = mread("u8", __v[200])
			__v[204] = bit32.band(__v[202], 3)
			__v[206] = (__v[204] == 0)
			if __v[206] then
				__v[224], __v[225], __v[226] = v98lo, v98hi, v97
				_dispatchPc = 30
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 28 then
			__v[208] = (v39 + 9)
			__v[210] = mread("u8", __v[208])
			__v[212] = bit32.band(__v[210], 4)
			__v[214] = (__v[212] == 0)
			if __v[214] then
				__v[224], __v[225], __v[226] = v98lo, v98hi, v97
				_dispatchPc = 30
			else
				_dispatchPc = 29
			end
		elseif _dispatchPc == 29 then
			__v[216] = (a0 + 32)
			__v[218] = mread("ptr", __v[216])
			luaC_barrierf(__v[218], v39, a1)
			__v[220] = mread("u8", v42)
			__v[222], __v[223] = __v[220], 0
			__v[224], __v[225], __v[226] = __v[222], __v[223], __v[220]
			_dispatchPc = 30
		elseif _dispatchPc == 30 then
			__v[228] = mread("u32", a2)
			__v[230] = bit32.band(__v[228], 255)
			__v[232] = (a0 + 75)
			__v[234] = (__v[232] + (bit32.bxor(__v[224], 2147483648) - 2147483648) * 2)
			mwrite("u8", __v[234], __v[230])
			__v[236] = (a2 + 8)
			__v[238] = mread("u32", __v[236])
			__v[240] = bit32.band(__v[238], 255)
			__v[242] = (__v[234] + 1)
			mwrite("u8", __v[242], __v[240])
			__v[244] = bit32.band((__v[226] + 1), 255)
			mwrite("u8", v42, __v[244])
			__v[246] = __v[226]
			__v[250] = __v[246]
			_dispatchPc = 31
		elseif _dispatchPc == 31 then
			__v[252] = (a2 + 8)
			mwrite("u32", __v[252], __v[250])
			mwrite("u32", a2, 7)
			__v[254] = 7
			_dispatchPc = 33
		elseif _dispatchPc == 32 then
			v1 = (a2 + 16)
			mwrite("u32", v1, 4294967295)
			v2 = (a2 + 20)
			mwrite("u32", v2, 4294967295)
			mwrite("u32", a2, 8)
			v3 = (a2 + 8)
			mwrite("u32", v3, 255)
			__v[254] = 8
			_dispatchPc = 33
		elseif _dispatchPc == 33 then
			return __v[254]
		end
	end
end
_functab[499] = singlevaraux
mwrite("u32", _mfunctab + 1612, 499)

-- void (ptr, i32, i32, i32, i32)
function forbody(a0: ptr, a1: number, a2: number, a3: number, a4: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: number, v7: ptr, v8: number, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: number, v17lo: number, v17hi: number, v18: ptr, v19: ptr, v20: ptr, v21: ptr, v22: number, v23lo: number, v23hi: number, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: number, v29lo: number, v29hi: number, v30: ptr, v31: ptr, v32: ptr, v33: number, v34: boolean, v35: ptr, v36: ptr, v37: ptr, v38: ptr, v39: boolean, v40: number, v41: number, v42: number, v43: ptr, v44: ptr, v45: number, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: number, v53: number, v54: number, v55: boolean, v56: ptr, v57: number, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62lo: number, v62hi: number, v63lo: number, v63hi: number, v64lo: number, v64hi: number, v65: number, v66: boolean, v67lo: number, v67hi: number, v68lo: number, v68hi: number, v69lo: number, v69hi: number, v70: ptr, v71: number, v72lo: number, v72hi: number, v73: ptr, v74: ptr, v75lo: number, v75hi: number, v76lo: number, v76hi: number, v77: boolean, v78lo: number, v78hi: number, v79: boolean, v80lo: number, v80hi: number, v81lo: number, v81hi: number, v82: ptr, v83: number, v84lo: number, v84hi: number, v85: ptr, v86: ptr, v87lo: number, v87hi: number, v88lo: number, v88hi: number, v89: ptr, v90: number, v91lo: number, v91hi: number, v92: ptr, v93: ptr, v94lo: number, v94hi: number, v95lo: number, v95hi: number, v96: ptr, v97: number, v98lo: number, v98hi: number, v99: ptr
	local __v = {}
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	_msp += (-_msp) % 8
	v1 = _msp
	_msp += 16
	llvm_lifetime_start_p0(v1)
	v2 = (a0 + 48)
	v3 = mread("ptr", v2)
	v4 = (v3 + 74)
	v5 = mread("u8", v4)
	v6 = bit32.band((v5 + 3), 255)
	mwrite("u8", v4, v6)
	v7 = (v3 + 48)
	v8 = mread("u32", v7)
	v9 = mread("ptr", v3)
	v10 = (v9 + 48)
	v11 = mread("ptr", v10)
	v12 = (v3 + 196)
	v13lo, v13hi = v6, 0
	v14 = (v12 + (bit32.bxor(v13lo, 2147483648) - 2147483648) * 2)
	v15 = (v14 - 6)
	v16 = mread("u16", v15)
	v17lo, v17hi = v16, 0
	v18 = (v11 + (bit32.bxor(v17lo, 2147483648) - 2147483648) * 16)
	v19 = (v18 + 8)
	mwrite("u32", v19, v8)
	v20 = (v12 + (bit32.bxor(v13lo, 2147483648) - 2147483648) * 2)
	v21 = (v20 - 4)
	v22 = mread("u16", v21)
	v23lo, v23hi = v22, 0
	v24 = (v11 + (bit32.bxor(v23lo, 2147483648) - 2147483648) * 16)
	v25 = (v24 + 8)
	mwrite("u32", v25, v8)
	v26 = (v12 + (bit32.bxor(v13lo, 2147483648) - 2147483648) * 2)
	v27 = (v26 - 2)
	v28 = mread("u16", v27)
	v29lo, v29hi = v28, 0
	v30 = (v11 + (bit32.bxor(v29lo, 2147483648) - 2147483648) * 16)
	v31 = (v30 + 8)
	mwrite("u32", v31, v8)
	v32 = (a0 + 16)
	v33 = mread("u32", v32)
	v34 = (v33 == 259)
	if v34 then
	else
		v35 = (a0 + 56)
		v36 = mread("ptr", v35)
		v37 = luaX_token2str(a0, 259)
		v38 = luaO_pushfstring(v36, _str, v37)
		luaX_syntaxerror(a0, v38)
	end
	luaX_next(a0)
	v39 = (a4 == 0)
	if v39 then
		v41 = luaK_jump(v3)
		v42 = v41
	else
		v40 = luaK_codeABx(v3, 32, a1, 131070)
		v42 = v40
	end
	v43 = (v1 + 8)
	mwrite("u32", v43, 4294967295)
	v44 = (v1 + 14)
	mwrite("u8", v44, 0)
	v45 = mread("u8", v4)
	v46 = (v1 + 12)
	mwrite("u8", v46, v45)
	v47 = (v1 + 13)
	mwrite("u8", v47, 0)
	v48 = (v3 + 40)
	v49 = mread("ptr", v48)
	mwrite("ptr", v1, v49)
	mwrite("ptr", v48, v1)
	v50 = mread("ptr", v2)
	v51 = (v50 + 74)
	v52 = mread("u8", v51)
	v53 = bit32.band(a3, 255)
	v54 = bit32.band((v52 + v53), 255)
	mwrite("u8", v51, v54)
	v55 = (a3 == 0)
	if v55 then
	else
		v56 = (v50 + 48)
		v57 = mread("u32", v56)
		v58 = mread("ptr", v50)
		v59 = (v58 + 48)
		v60 = mread("ptr", v59)
		v61 = (v50 + 196)
		v62lo, v62hi = a3, bit32.arshift(a3, 31)
		v63lo, v63hi = v54, 0
		v64lo, v64hi = bit32.band(v62lo, 3), bit32.band(v62hi, 0)
		v65 = bit32.band(a3, 3)
		v66 = (v65 == 0)
		if v66 then
			v78lo, v78hi = v62lo, v62hi
		else
			v67lo, v67hi, v68lo, v68hi = v62lo, v62hi, 0, 0
			while true do
				v69lo, v69hi = bit32.band(v63lo - v67lo, 0xFFFFFFFF), bit32.band(v63hi - v67hi - (v63lo < v67lo and 1 or 0), 0xFFFFFFFF)
				v70 = (v61 + (bit32.bxor(v69lo, 2147483648) - 2147483648) * 2)
				v71 = mread("u16", v70)
				v72lo, v72hi = v71, 0
				v73 = (v60 + (bit32.bxor(v72lo, 2147483648) - 2147483648) * 16)
				v74 = (v73 + 8)
				mwrite("u32", v74, v57)
				v75lo, v75hi = bit32.band(v67lo + 4294967295, 0xFFFFFFFF), bit32.band(v67hi + 4294967295 + (v67lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v76lo, v76hi = bit32.band(v68lo + 1, 0xFFFFFFFF), bit32.band(v68hi + 0 + (v68lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v77 = (v76lo == v64lo and v76hi == v64hi)
				if v77 then
					v78lo, v78hi = v75lo, v75hi
					break
				end
				v67lo, v67hi, v68lo, v68hi = v75lo, v75hi, v76lo, v76hi
			end
		end
		v79 = (a3 < 4)
		if v79 then
		else
			v80lo, v80hi = v78lo, v78hi
			while true do
				v81lo, v81hi = bit32.band(v63lo - v80lo, 0xFFFFFFFF), bit32.band(v63hi - v80hi - (v63lo < v80lo and 1 or 0), 0xFFFFFFFF)
				v82 = (v61 + (bit32.bxor(v81lo, 2147483648) - 2147483648) * 2)
				v83 = mread("u16", v82)
				v84lo, v84hi = v83, 0
				v85 = (v60 + (bit32.bxor(v84lo, 2147483648) - 2147483648) * 16)
				v86 = (v85 + 8)
				mwrite("u32", v86, v57)
				v87lo, v87hi = bit32.band(v80lo + 4294967295, 0xFFFFFFFF), bit32.band(v80hi + 4294967295 + (v80lo + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v88lo, v88hi = bit32.band(v63lo - v87lo, 0xFFFFFFFF), bit32.band(v63hi - v87hi - (v63lo < v87lo and 1 or 0), 0xFFFFFFFF)
				v89 = (v61 + (bit32.bxor(v88lo, 2147483648) - 2147483648) * 2)
				v90 = mread("u16", v89)
				v91lo, v91hi = v90, 0
				v92 = (v60 + (bit32.bxor(v91lo, 2147483648) - 2147483648) * 16)
				v93 = (v92 + 8)
				mwrite("u32", v93, v57)
				v94lo, v94hi = bit32.band(v80lo + 4294967294, 0xFFFFFFFF), bit32.band(v80hi + 4294967295 + (v80lo + 4294967294 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				v95lo, v95hi = bit32.band(v63lo - v94lo, 0xFFFFFFFF), bit32.band(v63hi - v94hi - (v63lo < v94lo and 1 or 0), 0xFFFFFFFF)
				v96 = (v61 + (bit32.bxor(v95lo, 2147483648) - 2147483648) * 2)
				v97 = mread("u16", v96)
				v98lo, v98hi = v97, 0
				v99 = (v60 + (bit32.bxor(v98lo, 2147483648) - 2147483648) * 16)
				__v[200] = (v99 + 8)
				mwrite("u32", __v[200], v57)
				__v[202], __v[203] = bit32.band(v80lo + 4294967293, 0xFFFFFFFF), bit32.band(v80hi + 4294967295 + (v80lo + 4294967293 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				__v[204], __v[205] = bit32.band(v63lo - __v[202], 0xFFFFFFFF), bit32.band(v63hi - __v[203] - (v63lo < __v[202] and 1 or 0), 0xFFFFFFFF)
				__v[206] = (v61 + (bit32.bxor(__v[204], 2147483648) - 2147483648) * 2)
				__v[208] = mread("u16", __v[206])
				__v[210], __v[211] = __v[208], 0
				__v[212] = (v60 + (bit32.bxor(__v[210], 2147483648) - 2147483648) * 16)
				__v[214] = (__v[212] + 8)
				mwrite("u32", __v[214], v57)
				__v[216], __v[217] = bit32.band(v80lo + 4294967292, 0xFFFFFFFF), bit32.band(v80hi + 4294967295 + (v80lo + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				__v[218] = (__v[216] == 0 and __v[217] == 0)
				if __v[218] then
					break
				end
				v80lo, v80hi = __v[216], __v[217]
			end
		end
	end
	luaK_reserveregs(v3, a3)
	__v[220] = mread("ptr", v2)
	llvm_lifetime_start_p0(v0)
	__v[222] = (v0 + 8)
	mwrite("u32", __v[222], 4294967295)
	__v[224] = (v0 + 14)
	mwrite("u8", __v[224], 0)
	__v[226] = (__v[220] + 74)
	__v[228] = mread("u8", __v[226])
	__v[230] = (v0 + 12)
	mwrite("u8", __v[230], __v[228])
	__v[232] = (v0 + 13)
	mwrite("u8", __v[232], 0)
	__v[234] = (__v[220] + 40)
	__v[236] = mread("ptr", __v[234])
	mwrite("ptr", v0, __v[236])
	mwrite("ptr", __v[234], v0)
	chunk(a0)
	__v[238] = mread("ptr", __v[234])
	__v[240] = mread("ptr", __v[238])
	mwrite("ptr", __v[234], __v[240])
	__v[242] = (__v[220] + 24)
	__v[244] = mread("ptr", __v[242])
	__v[246] = (__v[238] + 12)
	__v[248] = mread("u8", __v[246])
	__v[250] = __v[248]
	__v[252] = (__v[244] + 48)
	__v[254] = mread("ptr", __v[252])
	__v[256] = (__v[254] + 74)
	__v[258] = mread("u8", __v[256])
	__v[260] = (__v[248] < __v[258])
	if __v[260] then
		__v[262] = (__v[254] + 48)
		__v[264] = mread("u32", __v[262])
		__v[266] = mread("ptr", __v[254])
		__v[268] = (__v[266] + 48)
		__v[270] = mread("ptr", __v[268])
		__v[272] = (__v[254] + 196)
		__v[274], __v[275] = __v[258], 0
		__v[276], __v[277] = __v[248], 0
		__v[278], __v[279] = bit32.band(__v[274] - __v[276], 0xFFFFFFFF), bit32.band(__v[275] - __v[277] - (__v[274] < __v[276] and 1 or 0), 0xFFFFFFFF)
		__v[280], __v[281] = bit32.band(__v[278], 3), bit32.band(__v[279], 0)
		__v[282] = (__v[280] == 0 and __v[281] == 0)
		if __v[282] then
			__v[304], __v[305], __v[306], __v[307] = __v[274], __v[275], nil, nil
		else
			__v[284], __v[285], __v[286], __v[287] = __v[274], __v[275], 0, 0
			while true do
				__v[288], __v[289] = bit32.band(__v[284] + 4294967295, 0xFFFFFFFF), bit32.band(__v[285] + 4294967295 + (__v[284] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				__v[290] = (__v[272] + (bit32.bxor(__v[288], 2147483648) - 2147483648) * 2)
				__v[292] = mread("u16", __v[290])
				__v[294], __v[295] = __v[292], 0
				__v[296] = (__v[270] + (bit32.bxor(__v[294], 2147483648) - 2147483648) * 16)
				__v[298] = (__v[296] + 12)
				mwrite("u32", __v[298], __v[264])
				__v[300], __v[301] = bit32.band(__v[286] + 1, 0xFFFFFFFF), bit32.band(__v[287] + 0 + (__v[286] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				__v[302] = (__v[300] == __v[280] and __v[301] == __v[281])
				if __v[302] then
					__v[304], __v[305], __v[306], __v[307] = __v[288], __v[289], __v[288], __v[289]
					break
				end
				__v[284], __v[285], __v[286], __v[287] = __v[288], __v[289], __v[300], __v[301]
			end
		end
		__v[308], __v[309] = bit32.band(__v[276] - __v[274], 0xFFFFFFFF), bit32.band(__v[277] - __v[275] - (__v[276] < __v[274] and 1 or 0), 0xFFFFFFFF)
		__v[310] = (__v[309] > 4294967295 or (__v[309] == 4294967295 and __v[308] > 4294967292))
		if __v[310] then
			__v[364], __v[365] = __v[306], __v[307]
		else
			__v[312], __v[313] = __v[304], __v[305]
			while true do
				__v[314] = (__v[272] + (bit32.bxor(__v[312], 2147483648) - 2147483648) * 2)
				__v[316] = (__v[314] - 2)
				__v[318] = mread("u16", __v[316])
				__v[320], __v[321] = __v[318], 0
				__v[322] = (__v[270] + (bit32.bxor(__v[320], 2147483648) - 2147483648) * 16)
				__v[324] = (__v[322] + 12)
				mwrite("u32", __v[324], __v[264])
				__v[326] = (__v[272] + (bit32.bxor(__v[312], 2147483648) - 2147483648) * 2)
				__v[328] = (__v[326] - 4)
				__v[330] = mread("u16", __v[328])
				__v[332], __v[333] = __v[330], 0
				__v[334] = (__v[270] + (bit32.bxor(__v[332], 2147483648) - 2147483648) * 16)
				__v[336] = (__v[334] + 12)
				mwrite("u32", __v[336], __v[264])
				__v[338] = (__v[272] + (bit32.bxor(__v[312], 2147483648) - 2147483648) * 2)
				__v[340] = (__v[338] - 6)
				__v[342] = mread("u16", __v[340])
				__v[344], __v[345] = __v[342], 0
				__v[346] = (__v[270] + (bit32.bxor(__v[344], 2147483648) - 2147483648) * 16)
				__v[348] = (__v[346] + 12)
				mwrite("u32", __v[348], __v[264])
				__v[350], __v[351] = bit32.band(__v[312] + 4294967292, 0xFFFFFFFF), bit32.band(__v[313] + 4294967295 + (__v[312] + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				__v[352] = (__v[272] + (bit32.bxor(__v[350], 2147483648) - 2147483648) * 2)
				__v[354] = mread("u16", __v[352])
				__v[356], __v[357] = __v[354], 0
				__v[358] = (__v[270] + (bit32.bxor(__v[356], 2147483648) - 2147483648) * 16)
				__v[360] = (__v[358] + 12)
				mwrite("u32", __v[360], __v[264])
				__v[362] = (__v[351] > __v[277] or (__v[351] == __v[277] and __v[350] > __v[276]))
				if not (__v[362]) then
					__v[364], __v[365] = __v[350], __v[351]
					break
				end
				__v[312], __v[313] = __v[350], __v[351]
			end
		end
		__v[366] = bit32.band(__v[364], 255)
		mwrite("u8", __v[256], __v[366])
	end
	__v[368] = (__v[238] + 13)
	__v[370] = mread("u8", __v[368])
	__v[372] = (__v[370] == 0)
	if __v[372] then
	else
		__v[374] = luaK_codeABC(__v[220], 35, __v[250], 0, 0)
	end
	__v[376] = mread("u8", __v[226])
	__v[378] = __v[376]
	__v[380] = (__v[220] + 60)
	mwrite("u32", __v[380], __v[378])
	__v[382] = (__v[238] + 8)
	__v[384] = mread("u32", __v[382])
	luaK_patchtohere(__v[220], __v[384])
	llvm_lifetime_end_p0(v0)
	__v[386] = mread("ptr", v48)
	__v[388] = mread("ptr", __v[386])
	mwrite("ptr", v48, __v[388])
	__v[390] = (v3 + 24)
	__v[392] = mread("ptr", __v[390])
	__v[394] = (__v[386] + 12)
	__v[396] = mread("u8", __v[394])
	__v[398] = __v[396]
	__v[400] = (__v[392] + 48)
	__v[402] = mread("ptr", __v[400])
	__v[404] = (__v[402] + 74)
	__v[406] = mread("u8", __v[404])
	__v[408] = (__v[396] < __v[406])
	if __v[408] then
		__v[410] = (__v[402] + 48)
		__v[412] = mread("u32", __v[410])
		__v[414] = mread("ptr", __v[402])
		__v[416] = (__v[414] + 48)
		__v[418] = mread("ptr", __v[416])
		__v[420] = (__v[402] + 196)
		__v[422], __v[423] = __v[406], 0
		__v[424], __v[425] = __v[396], 0
		__v[426], __v[427] = bit32.band(__v[422] - __v[424], 0xFFFFFFFF), bit32.band(__v[423] - __v[425] - (__v[422] < __v[424] and 1 or 0), 0xFFFFFFFF)
		__v[428], __v[429] = bit32.band(__v[426], 3), bit32.band(__v[427], 0)
		__v[430] = (__v[428] == 0 and __v[429] == 0)
		if __v[430] then
			__v[452], __v[453], __v[454], __v[455] = __v[422], __v[423], nil, nil
		else
			__v[432], __v[433], __v[434], __v[435] = __v[422], __v[423], 0, 0
			while true do
				__v[436], __v[437] = bit32.band(__v[432] + 4294967295, 0xFFFFFFFF), bit32.band(__v[433] + 4294967295 + (__v[432] + 4294967295 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				__v[438] = (__v[420] + (bit32.bxor(__v[436], 2147483648) - 2147483648) * 2)
				__v[440] = mread("u16", __v[438])
				__v[442], __v[443] = __v[440], 0
				__v[444] = (__v[418] + (bit32.bxor(__v[442], 2147483648) - 2147483648) * 16)
				__v[446] = (__v[444] + 12)
				mwrite("u32", __v[446], __v[412])
				__v[448], __v[449] = bit32.band(__v[434] + 1, 0xFFFFFFFF), bit32.band(__v[435] + 0 + (__v[434] + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				__v[450] = (__v[448] == __v[428] and __v[449] == __v[429])
				if __v[450] then
					__v[452], __v[453], __v[454], __v[455] = __v[436], __v[437], __v[436], __v[437]
					break
				end
				__v[432], __v[433], __v[434], __v[435] = __v[436], __v[437], __v[448], __v[449]
			end
		end
		__v[456], __v[457] = bit32.band(__v[424] - __v[422], 0xFFFFFFFF), bit32.band(__v[425] - __v[423] - (__v[424] < __v[422] and 1 or 0), 0xFFFFFFFF)
		__v[458] = (__v[457] > 4294967295 or (__v[457] == 4294967295 and __v[456] > 4294967292))
		if __v[458] then
			__v[512], __v[513] = __v[454], __v[455]
		else
			__v[460], __v[461] = __v[452], __v[453]
			while true do
				__v[462] = (__v[420] + (bit32.bxor(__v[460], 2147483648) - 2147483648) * 2)
				__v[464] = (__v[462] - 2)
				__v[466] = mread("u16", __v[464])
				__v[468], __v[469] = __v[466], 0
				__v[470] = (__v[418] + (bit32.bxor(__v[468], 2147483648) - 2147483648) * 16)
				__v[472] = (__v[470] + 12)
				mwrite("u32", __v[472], __v[412])
				__v[474] = (__v[420] + (bit32.bxor(__v[460], 2147483648) - 2147483648) * 2)
				__v[476] = (__v[474] - 4)
				__v[478] = mread("u16", __v[476])
				__v[480], __v[481] = __v[478], 0
				__v[482] = (__v[418] + (bit32.bxor(__v[480], 2147483648) - 2147483648) * 16)
				__v[484] = (__v[482] + 12)
				mwrite("u32", __v[484], __v[412])
				__v[486] = (__v[420] + (bit32.bxor(__v[460], 2147483648) - 2147483648) * 2)
				__v[488] = (__v[486] - 6)
				__v[490] = mread("u16", __v[488])
				__v[492], __v[493] = __v[490], 0
				__v[494] = (__v[418] + (bit32.bxor(__v[492], 2147483648) - 2147483648) * 16)
				__v[496] = (__v[494] + 12)
				mwrite("u32", __v[496], __v[412])
				__v[498], __v[499] = bit32.band(__v[460] + 4294967292, 0xFFFFFFFF), bit32.band(__v[461] + 4294967295 + (__v[460] + 4294967292 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
				__v[500] = (__v[420] + (bit32.bxor(__v[498], 2147483648) - 2147483648) * 2)
				__v[502] = mread("u16", __v[500])
				__v[504], __v[505] = __v[502], 0
				__v[506] = (__v[418] + (bit32.bxor(__v[504], 2147483648) - 2147483648) * 16)
				__v[508] = (__v[506] + 12)
				mwrite("u32", __v[508], __v[412])
				__v[510] = (__v[499] > __v[425] or (__v[499] == __v[425] and __v[498] > __v[424]))
				if not (__v[510]) then
					__v[512], __v[513] = __v[498], __v[499]
					break
				end
				__v[460], __v[461] = __v[498], __v[499]
			end
		end
		__v[514] = bit32.band(__v[512], 255)
		mwrite("u8", __v[404], __v[514])
	end
	__v[516] = (__v[386] + 13)
	__v[518] = mread("u8", __v[516])
	__v[520] = (__v[518] == 0)
	if __v[520] then
	else
		__v[522] = luaK_codeABC(v3, 35, __v[398], 0, 0)
	end
	__v[524] = mread("u8", v4)
	__v[526] = __v[524]
	__v[528] = (v3 + 60)
	mwrite("u32", __v[528], __v[526])
	__v[530] = (__v[386] + 8)
	__v[532] = mread("u32", __v[530])
	luaK_patchtohere(v3, __v[532])
	luaK_patchtohere(v3, v42)
	if v39 then
		__v[536] = luaK_codeABC(v3, 33, a1, 0, a3)
		luaK_fixline(v3, a2)
		__v[538] = luaK_jump(v3)
		__v[540] = __v[538]
	else
		__v[534] = luaK_codeABx(v3, 31, a1, 131070)
		luaK_fixline(v3, a2)
		__v[540] = __v[534]
	end
	__v[542] = bit32.band((v42 + 1), 4294967295)
	luaK_patchlist(v3, __v[540], __v[542])
	llvm_lifetime_end_p0(v1)
	return
end
_functab[500] = forbody
mwrite("u32", _mfunctab + 1616, 500)

-- void (ptr, i32, i32, ptr)
function adjust_assign(a0: ptr, a1: number, a2: number, a3: ptr): unknown
	local v0: ptr, v1: ptr, v2: number, v3: number, v4: number, v5: number, v6: boolean, v7: boolean, v8: ptr, v9: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 48)
			v1 = mread("ptr", v0)
			v2 = bit32.band((a1 - a2), 4294967295)
			v3 = mread("u32", a3)
			if v3 == 13 or v3 == 14 then
				_dispatchPc = 1
			elseif v3 == 0 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 1 then
			v4 = llvm_smax_i32(v2, 4294967295)
			v5 = bit32.band((v4 + 1), 4294967295)
			luaK_setreturns(v1, a3, v5)
			v6 = ((bit32.bxor(v2, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v6 then
				_dispatchPc = 2
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 2 then
			luaK_reserveregs(v1, v4)
			_dispatchPc = 6
		elseif _dispatchPc == 3 then
			luaK_exp2nextreg(v1, a3)
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v7 = ((bit32.bxor(v2, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v7 then
				_dispatchPc = 5
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 5 then
			v8 = (v1 + 60)
			v9 = mread("u32", v8)
			luaK_reserveregs(v1, v2)
			luaK_nil(v1, v9, v2)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			return
		end
	end
end
_functab[501] = adjust_assign
mwrite("u32", _mfunctab + 1620, 501)

-- void (ptr, ptr, i32)
function assignment(a0: ptr, a1: ptr, a2: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: number, v5: boolean, v6: ptr, v7: number, v8: ptr, v9: number, v10: boolean, v11: ptr, v12: ptr, v13: ptr, v14: number, v15: ptr, v16: number, v17: ptr, v18: ptr, v19: number, v20: boolean, v21: ptr, v22: number, v23: number, v24: boolean, v25: number, v26: number, v27: number, v28: ptr, v29: number, v30: boolean, v31: number, v32: ptr, v33: boolean, v34: ptr, v35: boolean, v36: number, v37: ptr, v38: boolean, v39: number, v40: number, v41: number, v42: number, v43: ptr, v44: ptr, v45: ptr, v46: number, v47: number, v48: number, v49: boolean, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54: number, v55: boolean, v56: ptr, v57: ptr, v58: ptr, v59: ptr, v60: ptr, v61: ptr, v62: ptr, v63: number, v64: ptr, v65: ptr, v66: ptr, v67: ptr, v68: number, v69: number, v70: boolean, v71: ptr, v72: number, v73: ptr, v74: number, v75: number, v76: number, v77: boolean, v78: number, v79: boolean, v80: boolean, v81: number, v82: ptr, v83: ptr, v84: ptr, v85: number, v86: number, v87: ptr, v88: ptr, v89: ptr, v90: ptr, v91: ptr, v92: ptr, v93: number, v94: number, v95: ptr, v96: ptr, v97: ptr, v98: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 24
			_msp += (-_msp) % 8
			v1 = _msp
			_msp += 32
			llvm_lifetime_start_p0(v0)
			v2 = (a1 + 8)
			v3 = mread("u32", v2)
			v4 = bit32.band((v3 + 4294967290), 4294967295)
			v5 = (v4 < 4)
			if v5 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			luaX_syntaxerror(a0, _str_26)
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v6 = (a0 + 16)
			v7 = mread("u32", v6)
			if v7 == 44 then
				_dispatchPc = 3
			elseif v7 == 61 then
				_dispatchPc = 22
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 3 then
			luaX_next(a0)
			llvm_lifetime_start_p0(v1)
			mwrite("ptr", v1, a1)
			v8 = (v1 + 8)
			primaryexp(a0, v8)
			v9 = mread("u32", v8)
			v10 = (v9 == 6)
			if v10 then
				_dispatchPc = 4
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 4 then
			v11 = (a0 + 48)
			v12 = mread("ptr", v11)
			v13 = (v12 + 60)
			v14 = mread("u32", v13)
			v15 = (v1 + 16)
			v16, v17 = 0, a1
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v18 = (v17 + 8)
			v19 = mread("u32", v18)
			v20 = (v19 == 9)
			if v20 then
				_dispatchPc = 6
			else
				v31 = v16
				_dispatchPc = 9
			end
		elseif _dispatchPc == 6 then
			v21 = (v17 + 16)
			v22 = mread("u32", v21)
			v23 = mread("u32", v15)
			v24 = (v22 == v23)
			if v24 then
				_dispatchPc = 7
			else
				v26, v27 = v23, v16
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			mwrite("u32", v21, v14)
			v25 = mread("u32", v15)
			v26, v27 = v25, 1
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			v28 = (v17 + 20)
			v29 = mread("u32", v28)
			v30 = (v29 == v26)
			if v30 then
				_dispatchPc = 12
			else
				v31 = v27
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v32 = mread("ptr", v17)
			v33 = (v32 == 0)
			if v33 then
				_dispatchPc = 10
			else
				v36, v37 = v31, v32
				_dispatchPc = 13
			end
		elseif _dispatchPc == 10 then
			v38 = (v31 == 0)
			if v38 then
				_dispatchPc = 15
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v39 = mread("u32", v15)
			v40 = v39
			_dispatchPc = 14
		elseif _dispatchPc == 12 then
			mwrite("u32", v28, v14)
			v34 = mread("ptr", v17)
			v35 = (v34 == 0)
			if v35 then
				v40 = v26
				_dispatchPc = 14
			else
				v36, v37 = 1, v34
				_dispatchPc = 13
			end
		elseif _dispatchPc == 13 then
			v16, v17 = v36, v37
			_dispatchPc = 5
		elseif _dispatchPc == 14 then
			v41 = mread("u32", v13)
			v42 = luaK_codeABC(v12, 0, v41, v40, 0)
			luaK_reserveregs(v12, 1)
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v43 = (a0 + 56)
			v44 = mread("ptr", v43)
			v45 = (v44 + 96)
			v46 = mread("u16", v45)
			v47 = v46
			v48 = bit32.band((200 - v47), 4294967295)
			v49 = ((bit32.bxor(a2, 2147483648) - 2147483648) > (bit32.bxor(v48, 2147483648) - 2147483648))
			if v49 then
				_dispatchPc = 16
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 16 then
			v50 = (a0 + 48)
			v51 = mread("ptr", v50)
			v52 = mread("ptr", v51)
			v53 = (v52 + 96)
			v54 = mread("u32", v53)
			v55 = (v54 == 0)
			v56 = (v51 + 32)
			v57 = mread("ptr", v56)
			if v55 then
				_dispatchPc = 18
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			v59 = luaO_pushfstring(v57, _str_5, v54, v48, _str_27)
			v60 = v59
			_dispatchPc = 19
		elseif _dispatchPc == 18 then
			v58 = luaO_pushfstring(v57, _str_4, v48, _str_27)
			v60 = v58
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			v61 = (v51 + 24)
			v62 = mread("ptr", v61)
			luaX_lexerror(v62, v60, 0)
			_dispatchPc = 20
		elseif _dispatchPc == 20 then
			v63 = bit32.band((a2 + 1), 4294967295)
			assignment(a0, v1, v63)
			llvm_lifetime_end_p0(v1)
			_dispatchPc = 28
		elseif _dispatchPc == 21 then
			v64 = (a0 + 56)
			v65 = mread("ptr", v64)
			v66 = luaX_token2str(a0, 61)
			v67 = luaO_pushfstring(v65, _str, v66)
			luaX_syntaxerror(a0, v67)
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			luaX_next(a0)
			v68 = subexpr(a0, v0, 0)
			v69 = mread("u32", v6)
			v70 = (v69 == 44)
			if v70 then
				_dispatchPc = 23
			else
				v78 = 1
				_dispatchPc = 25
			end
		elseif _dispatchPc == 23 then
			v71 = (a0 + 48)
			v72 = 1
			_dispatchPc = 24
		elseif _dispatchPc == 24 then
			luaX_next(a0)
			v73 = mread("ptr", v71)
			luaK_exp2nextreg(v73, v0)
			v74 = subexpr(a0, v0, 0)
			v75 = bit32.band((v72 + 1), 4294967295)
			v76 = mread("u32", v6)
			v77 = (v76 == 44)
			if v77 then
				v72 = v75
				_dispatchPc = 24
			else
				v78 = v75
				_dispatchPc = 25
			end
		elseif _dispatchPc == 25 then
			v79 = (v78 == a2)
			if v79 then
				_dispatchPc = 29
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 26 then
			adjust_assign(a0, a2, v78, v0)
			v80 = ((bit32.bxor(v78, 2147483648) - 2147483648) > (bit32.bxor(a2, 2147483648) - 2147483648))
			if v80 then
				_dispatchPc = 27
			else
				_dispatchPc = 28
			end
		elseif _dispatchPc == 27 then
			v81 = bit32.band((a2 - v78), 4294967295)
			v82 = (a0 + 48)
			v83 = mread("ptr", v82)
			v84 = (v83 + 60)
			v85 = mread("u32", v84)
			v86 = bit32.band((v81 + v85), 4294967295)
			mwrite("u32", v84, v86)
			_dispatchPc = 28
		elseif _dispatchPc == 28 then
			v90 = (a0 + 48)
			v91 = mread("ptr", v90)
			v92 = (v91 + 60)
			v93 = mread("u32", v92)
			v94 = bit32.band((v93 + 4294967295), 4294967295)
			v95 = (v0 + 16)
			mwrite("u32", v95, 4294967295)
			v96 = (v0 + 20)
			mwrite("u32", v96, 4294967295)
			mwrite("u32", v0, 12)
			v97 = (v0 + 8)
			mwrite("u32", v97, v94)
			v98 = v91
			_dispatchPc = 30
		elseif _dispatchPc == 29 then
			v87 = (a0 + 48)
			v88 = mread("ptr", v87)
			luaK_setoneret(v88, v0)
			v89 = mread("ptr", v87)
			v98 = v89
			_dispatchPc = 30
		elseif _dispatchPc == 30 then
			luaK_storevar(v98, v2, v0)
			llvm_lifetime_end_p0(v0)
			return
		end
	end
end
_functab[502] = assignment
mwrite("u32", _mfunctab + 1624, 502)

mwrite("u8", _str + 0, 39)
mwrite("u8", _str + 1, 37)
mwrite("u8", _str + 2, 115)
mwrite("u8", _str + 3, 39)
mwrite("u8", _str + 4, 32)
mwrite("u8", _str + 5, 101)
mwrite("u8", _str + 6, 120)
mwrite("u8", _str + 7, 112)
mwrite("u8", _str + 8, 101)
mwrite("u8", _str + 9, 99)
mwrite("u8", _str + 10, 116)
mwrite("u8", _str + 11, 101)
mwrite("u8", _str + 12, 100)
mwrite("u8", _str_1 + 0, 99)
mwrite("u8", _str_1 + 1, 104)
mwrite("u8", _str_1 + 2, 117)
mwrite("u8", _str_1 + 3, 110)
mwrite("u8", _str_1 + 4, 107)
mwrite("u8", _str_1 + 5, 32)
mwrite("u8", _str_1 + 6, 104)
mwrite("u8", _str_1 + 7, 97)
mwrite("u8", _str_1 + 8, 115)
mwrite("u8", _str_1 + 9, 32)
mwrite("u8", _str_1 + 10, 116)
mwrite("u8", _str_1 + 11, 111)
mwrite("u8", _str_1 + 12, 111)
mwrite("u8", _str_1 + 13, 32)
mwrite("u8", _str_1 + 14, 109)
mwrite("u8", _str_1 + 15, 97)
mwrite("u8", _str_1 + 16, 110)
mwrite("u8", _str_1 + 17, 121)
mwrite("u8", _str_1 + 18, 32)
mwrite("u8", _str_1 + 19, 115)
mwrite("u8", _str_1 + 20, 121)
mwrite("u8", _str_1 + 21, 110)
mwrite("u8", _str_1 + 22, 116)
mwrite("u8", _str_1 + 23, 97)
mwrite("u8", _str_1 + 24, 120)
mwrite("u8", _str_1 + 25, 32)
mwrite("u8", _str_1 + 26, 108)
mwrite("u8", _str_1 + 27, 101)
mwrite("u8", _str_1 + 28, 118)
mwrite("u8", _str_1 + 29, 101)
mwrite("u8", _str_1 + 30, 108)
mwrite("u8", _str_1 + 31, 115)
mwrite("u8", priority + 0, 6)
mwrite("u8", priority + 1, 6)
mwrite("u8", priority + 2, 6)
mwrite("u8", priority + 3, 6)
mwrite("u8", priority + 4, 7)
mwrite("u8", priority + 5, 7)
mwrite("u8", priority + 6, 7)
mwrite("u8", priority + 7, 7)
mwrite("u8", priority + 8, 7)
mwrite("u8", priority + 9, 7)
mwrite("u8", priority + 10, 10)
mwrite("u8", priority + 11, 9)
mwrite("u8", priority + 12, 5)
mwrite("u8", priority + 13, 4)
mwrite("u8", priority + 14, 3)
mwrite("u8", priority + 15, 3)
mwrite("u8", priority + 16, 3)
mwrite("u8", priority + 17, 3)
mwrite("u8", priority + 18, 3)
mwrite("u8", priority + 19, 3)
mwrite("u8", priority + 20, 3)
mwrite("u8", priority + 21, 3)
mwrite("u8", priority + 22, 3)
mwrite("u8", priority + 23, 3)
mwrite("u8", priority + 24, 3)
mwrite("u8", priority + 25, 3)
mwrite("u8", priority + 26, 2)
mwrite("u8", priority + 27, 2)
mwrite("u8", priority + 28, 1)
mwrite("u8", priority + 29, 1)
mwrite("u8", _str_2 + 0, 99)
mwrite("u8", _str_2 + 1, 97)
mwrite("u8", _str_2 + 2, 110)
mwrite("u8", _str_2 + 3, 110)
mwrite("u8", _str_2 + 4, 111)
mwrite("u8", _str_2 + 5, 116)
mwrite("u8", _str_2 + 6, 32)
mwrite("u8", _str_2 + 7, 117)
mwrite("u8", _str_2 + 8, 115)
mwrite("u8", _str_2 + 9, 101)
mwrite("u8", _str_2 + 10, 32)
mwrite("u8", _str_2 + 11, 39)
mwrite("u8", _str_2 + 12, 46)
mwrite("u8", _str_2 + 13, 46)
mwrite("u8", _str_2 + 14, 46)
mwrite("u8", _str_2 + 15, 39)
mwrite("u8", _str_2 + 16, 32)
mwrite("u8", _str_2 + 17, 111)
mwrite("u8", _str_2 + 18, 117)
mwrite("u8", _str_2 + 19, 116)
mwrite("u8", _str_2 + 20, 115)
mwrite("u8", _str_2 + 21, 105)
mwrite("u8", _str_2 + 22, 100)
mwrite("u8", _str_2 + 23, 101)
mwrite("u8", _str_2 + 24, 32)
mwrite("u8", _str_2 + 25, 97)
mwrite("u8", _str_2 + 26, 32)
mwrite("u8", _str_2 + 27, 118)
mwrite("u8", _str_2 + 28, 97)
mwrite("u8", _str_2 + 29, 114)
mwrite("u8", _str_2 + 30, 97)
mwrite("u8", _str_2 + 31, 114)
mwrite("u8", _str_2 + 32, 103)
mwrite("u8", _str_2 + 33, 32)
mwrite("u8", _str_2 + 34, 102)
mwrite("u8", _str_2 + 35, 117)
mwrite("u8", _str_2 + 36, 110)
mwrite("u8", _str_2 + 37, 99)
mwrite("u8", _str_2 + 38, 116)
mwrite("u8", _str_2 + 39, 105)
mwrite("u8", _str_2 + 40, 111)
mwrite("u8", _str_2 + 41, 110)
mwrite("u8", _str_3 + 0, 105)
mwrite("u8", _str_3 + 1, 116)
mwrite("u8", _str_3 + 2, 101)
mwrite("u8", _str_3 + 3, 109)
mwrite("u8", _str_3 + 4, 115)
mwrite("u8", _str_3 + 5, 32)
mwrite("u8", _str_3 + 6, 105)
mwrite("u8", _str_3 + 7, 110)
mwrite("u8", _str_3 + 8, 32)
mwrite("u8", _str_3 + 9, 97)
mwrite("u8", _str_3 + 10, 32)
mwrite("u8", _str_3 + 11, 99)
mwrite("u8", _str_3 + 12, 111)
mwrite("u8", _str_3 + 13, 110)
mwrite("u8", _str_3 + 14, 115)
mwrite("u8", _str_3 + 15, 116)
mwrite("u8", _str_3 + 16, 114)
mwrite("u8", _str_3 + 17, 117)
mwrite("u8", _str_3 + 18, 99)
mwrite("u8", _str_3 + 19, 116)
mwrite("u8", _str_3 + 20, 111)
mwrite("u8", _str_3 + 21, 114)
mwrite("u8", _str_4 + 0, 109)
mwrite("u8", _str_4 + 1, 97)
mwrite("u8", _str_4 + 2, 105)
mwrite("u8", _str_4 + 3, 110)
mwrite("u8", _str_4 + 4, 32)
mwrite("u8", _str_4 + 5, 102)
mwrite("u8", _str_4 + 6, 117)
mwrite("u8", _str_4 + 7, 110)
mwrite("u8", _str_4 + 8, 99)
mwrite("u8", _str_4 + 9, 116)
mwrite("u8", _str_4 + 10, 105)
mwrite("u8", _str_4 + 11, 111)
mwrite("u8", _str_4 + 12, 110)
mwrite("u8", _str_4 + 13, 32)
mwrite("u8", _str_4 + 14, 104)
mwrite("u8", _str_4 + 15, 97)
mwrite("u8", _str_4 + 16, 115)
mwrite("u8", _str_4 + 17, 32)
mwrite("u8", _str_4 + 18, 109)
mwrite("u8", _str_4 + 19, 111)
mwrite("u8", _str_4 + 20, 114)
mwrite("u8", _str_4 + 21, 101)
mwrite("u8", _str_4 + 22, 32)
mwrite("u8", _str_4 + 23, 116)
mwrite("u8", _str_4 + 24, 104)
mwrite("u8", _str_4 + 25, 97)
mwrite("u8", _str_4 + 26, 110)
mwrite("u8", _str_4 + 27, 32)
mwrite("u8", _str_4 + 28, 37)
mwrite("u8", _str_4 + 29, 100)
mwrite("u8", _str_4 + 30, 32)
mwrite("u8", _str_4 + 31, 37)
mwrite("u8", _str_4 + 32, 115)
mwrite("u8", _str_5 + 0, 102)
mwrite("u8", _str_5 + 1, 117)
mwrite("u8", _str_5 + 2, 110)
mwrite("u8", _str_5 + 3, 99)
mwrite("u8", _str_5 + 4, 116)
mwrite("u8", _str_5 + 5, 105)
mwrite("u8", _str_5 + 6, 111)
mwrite("u8", _str_5 + 7, 110)
mwrite("u8", _str_5 + 8, 32)
mwrite("u8", _str_5 + 9, 97)
mwrite("u8", _str_5 + 10, 116)
mwrite("u8", _str_5 + 11, 32)
mwrite("u8", _str_5 + 12, 108)
mwrite("u8", _str_5 + 13, 105)
mwrite("u8", _str_5 + 14, 110)
mwrite("u8", _str_5 + 15, 101)
mwrite("u8", _str_5 + 16, 32)
mwrite("u8", _str_5 + 17, 37)
mwrite("u8", _str_5 + 18, 100)
mwrite("u8", _str_5 + 19, 32)
mwrite("u8", _str_5 + 20, 104)
mwrite("u8", _str_5 + 21, 97)
mwrite("u8", _str_5 + 22, 115)
mwrite("u8", _str_5 + 23, 32)
mwrite("u8", _str_5 + 24, 109)
mwrite("u8", _str_5 + 25, 111)
mwrite("u8", _str_5 + 26, 114)
mwrite("u8", _str_5 + 27, 101)
mwrite("u8", _str_5 + 28, 32)
mwrite("u8", _str_5 + 29, 116)
mwrite("u8", _str_5 + 30, 104)
mwrite("u8", _str_5 + 31, 97)
mwrite("u8", _str_5 + 32, 110)
mwrite("u8", _str_5 + 33, 32)
mwrite("u8", _str_5 + 34, 37)
mwrite("u8", _str_5 + 35, 100)
mwrite("u8", _str_5 + 36, 32)
mwrite("u8", _str_5 + 37, 37)
mwrite("u8", _str_5 + 38, 115)
mwrite("u8", _str_6 + 0, 115)
mwrite("u8", _str_6 + 1, 101)
mwrite("u8", _str_6 + 2, 108)
mwrite("u8", _str_6 + 3, 102)
mwrite("u8", _str_7 + 0, 108)
mwrite("u8", _str_7 + 1, 111)
mwrite("u8", _str_7 + 2, 99)
mwrite("u8", _str_7 + 3, 97)
mwrite("u8", _str_7 + 4, 108)
mwrite("u8", _str_7 + 5, 32)
mwrite("u8", _str_7 + 6, 118)
mwrite("u8", _str_7 + 7, 97)
mwrite("u8", _str_7 + 8, 114)
mwrite("u8", _str_7 + 9, 105)
mwrite("u8", _str_7 + 10, 97)
mwrite("u8", _str_7 + 11, 98)
mwrite("u8", _str_7 + 12, 108)
mwrite("u8", _str_7 + 13, 101)
mwrite("u8", _str_7 + 14, 115)
mwrite("u8", _str_8 + 0, 116)
mwrite("u8", _str_8 + 1, 111)
mwrite("u8", _str_8 + 2, 111)
mwrite("u8", _str_8 + 3, 32)
mwrite("u8", _str_8 + 4, 109)
mwrite("u8", _str_8 + 5, 97)
mwrite("u8", _str_8 + 6, 110)
mwrite("u8", _str_8 + 7, 121)
mwrite("u8", _str_8 + 8, 32)
mwrite("u8", _str_8 + 9, 108)
mwrite("u8", _str_8 + 10, 111)
mwrite("u8", _str_8 + 11, 99)
mwrite("u8", _str_8 + 12, 97)
mwrite("u8", _str_8 + 13, 108)
mwrite("u8", _str_8 + 14, 32)
mwrite("u8", _str_8 + 15, 118)
mwrite("u8", _str_8 + 16, 97)
mwrite("u8", _str_8 + 17, 114)
mwrite("u8", _str_8 + 18, 105)
mwrite("u8", _str_8 + 19, 97)
mwrite("u8", _str_8 + 20, 98)
mwrite("u8", _str_8 + 21, 108)
mwrite("u8", _str_8 + 22, 101)
mwrite("u8", _str_8 + 23, 115)
mwrite("u8", _str_9 + 0, 97)
mwrite("u8", _str_9 + 1, 114)
mwrite("u8", _str_9 + 2, 103)
mwrite("u8", _str_10 + 0, 60)
mwrite("u8", _str_10 + 1, 110)
mwrite("u8", _str_10 + 2, 97)
mwrite("u8", _str_10 + 3, 109)
mwrite("u8", _str_10 + 4, 101)
mwrite("u8", _str_10 + 5, 62)
mwrite("u8", _str_10 + 6, 32)
mwrite("u8", _str_10 + 7, 111)
mwrite("u8", _str_10 + 8, 114)
mwrite("u8", _str_10 + 9, 32)
mwrite("u8", _str_10 + 10, 39)
mwrite("u8", _str_10 + 11, 46)
mwrite("u8", _str_10 + 12, 46)
mwrite("u8", _str_10 + 13, 46)
mwrite("u8", _str_10 + 14, 39)
mwrite("u8", _str_10 + 15, 32)
mwrite("u8", _str_10 + 16, 101)
mwrite("u8", _str_10 + 17, 120)
mwrite("u8", _str_10 + 18, 112)
mwrite("u8", _str_10 + 19, 101)
mwrite("u8", _str_10 + 20, 99)
mwrite("u8", _str_10 + 21, 116)
mwrite("u8", _str_10 + 22, 101)
mwrite("u8", _str_10 + 23, 100)
mwrite("u8", _str_11 + 0, 99)
mwrite("u8", _str_11 + 1, 111)
mwrite("u8", _str_11 + 2, 110)
mwrite("u8", _str_11 + 3, 115)
mwrite("u8", _str_11 + 4, 116)
mwrite("u8", _str_11 + 5, 97)
mwrite("u8", _str_11 + 6, 110)
mwrite("u8", _str_11 + 7, 116)
mwrite("u8", _str_11 + 8, 32)
mwrite("u8", _str_11 + 9, 116)
mwrite("u8", _str_11 + 10, 97)
mwrite("u8", _str_11 + 11, 98)
mwrite("u8", _str_11 + 12, 108)
mwrite("u8", _str_11 + 13, 101)
mwrite("u8", _str_11 + 14, 32)
mwrite("u8", _str_11 + 15, 111)
mwrite("u8", _str_11 + 16, 118)
mwrite("u8", _str_11 + 17, 101)
mwrite("u8", _str_11 + 18, 114)
mwrite("u8", _str_11 + 19, 102)
mwrite("u8", _str_11 + 20, 108)
mwrite("u8", _str_11 + 21, 111)
mwrite("u8", _str_11 + 22, 119)
mwrite("u8", _str_12 + 0, 117)
mwrite("u8", _str_12 + 1, 110)
mwrite("u8", _str_12 + 2, 101)
mwrite("u8", _str_12 + 3, 120)
mwrite("u8", _str_12 + 4, 112)
mwrite("u8", _str_12 + 5, 101)
mwrite("u8", _str_12 + 6, 99)
mwrite("u8", _str_12 + 7, 116)
mwrite("u8", _str_12 + 8, 101)
mwrite("u8", _str_12 + 9, 100)
mwrite("u8", _str_12 + 10, 32)
mwrite("u8", _str_12 + 11, 115)
mwrite("u8", _str_12 + 12, 121)
mwrite("u8", _str_12 + 13, 109)
mwrite("u8", _str_12 + 14, 98)
mwrite("u8", _str_12 + 15, 111)
mwrite("u8", _str_12 + 16, 108)
mwrite("u8", _str_13 + 0, 117)
mwrite("u8", _str_13 + 1, 112)
mwrite("u8", _str_13 + 2, 118)
mwrite("u8", _str_13 + 3, 97)
mwrite("u8", _str_13 + 4, 108)
mwrite("u8", _str_13 + 5, 117)
mwrite("u8", _str_13 + 6, 101)
mwrite("u8", _str_13 + 7, 115)
mwrite("u8", _str_15 + 0, 97)
mwrite("u8", _str_15 + 1, 109)
mwrite("u8", _str_15 + 2, 98)
mwrite("u8", _str_15 + 3, 105)
mwrite("u8", _str_15 + 4, 103)
mwrite("u8", _str_15 + 5, 117)
mwrite("u8", _str_15 + 6, 111)
mwrite("u8", _str_15 + 7, 117)
mwrite("u8", _str_15 + 8, 115)
mwrite("u8", _str_15 + 9, 32)
mwrite("u8", _str_15 + 10, 115)
mwrite("u8", _str_15 + 11, 121)
mwrite("u8", _str_15 + 12, 110)
mwrite("u8", _str_15 + 13, 116)
mwrite("u8", _str_15 + 14, 97)
mwrite("u8", _str_15 + 15, 120)
mwrite("u8", _str_15 + 16, 32)
mwrite("u8", _str_15 + 17, 40)
mwrite("u8", _str_15 + 18, 102)
mwrite("u8", _str_15 + 19, 117)
mwrite("u8", _str_15 + 20, 110)
mwrite("u8", _str_15 + 21, 99)
mwrite("u8", _str_15 + 22, 116)
mwrite("u8", _str_15 + 23, 105)
mwrite("u8", _str_15 + 24, 111)
mwrite("u8", _str_15 + 25, 110)
mwrite("u8", _str_15 + 26, 32)
mwrite("u8", _str_15 + 27, 99)
mwrite("u8", _str_15 + 28, 97)
mwrite("u8", _str_15 + 29, 108)
mwrite("u8", _str_15 + 30, 108)
mwrite("u8", _str_15 + 31, 32)
mwrite("u8", _str_15 + 32, 120)
mwrite("u8", _str_15 + 33, 32)
mwrite("u8", _str_15 + 34, 110)
mwrite("u8", _str_15 + 35, 101)
mwrite("u8", _str_15 + 36, 119)
mwrite("u8", _str_15 + 37, 32)
mwrite("u8", _str_15 + 38, 115)
mwrite("u8", _str_15 + 39, 116)
mwrite("u8", _str_15 + 40, 97)
mwrite("u8", _str_15 + 41, 116)
mwrite("u8", _str_15 + 42, 101)
mwrite("u8", _str_15 + 43, 109)
mwrite("u8", _str_15 + 44, 101)
mwrite("u8", _str_15 + 45, 110)
mwrite("u8", _str_15 + 46, 116)
mwrite("u8", _str_15 + 47, 41)
mwrite("u8", _str_16 + 0, 102)
mwrite("u8", _str_16 + 1, 117)
mwrite("u8", _str_16 + 2, 110)
mwrite("u8", _str_16 + 3, 99)
mwrite("u8", _str_16 + 4, 116)
mwrite("u8", _str_16 + 5, 105)
mwrite("u8", _str_16 + 6, 111)
mwrite("u8", _str_16 + 7, 110)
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
mwrite("u8", _str_16 + 19, 101)
mwrite("u8", _str_16 + 20, 120)
mwrite("u8", _str_16 + 21, 112)
mwrite("u8", _str_16 + 22, 101)
mwrite("u8", _str_16 + 23, 99)
mwrite("u8", _str_16 + 24, 116)
mwrite("u8", _str_16 + 25, 101)
mwrite("u8", _str_16 + 26, 100)
mwrite("u8", _str_17 + 0, 39)
mwrite("u8", _str_17 + 1, 37)
mwrite("u8", _str_17 + 2, 115)
mwrite("u8", _str_17 + 3, 39)
mwrite("u8", _str_17 + 4, 32)
mwrite("u8", _str_17 + 5, 101)
mwrite("u8", _str_17 + 6, 120)
mwrite("u8", _str_17 + 7, 112)
mwrite("u8", _str_17 + 8, 101)
mwrite("u8", _str_17 + 9, 99)
mwrite("u8", _str_17 + 10, 116)
mwrite("u8", _str_17 + 11, 101)
mwrite("u8", _str_17 + 12, 100)
mwrite("u8", _str_17 + 13, 32)
mwrite("u8", _str_17 + 14, 40)
mwrite("u8", _str_17 + 15, 116)
mwrite("u8", _str_17 + 16, 111)
mwrite("u8", _str_17 + 17, 32)
mwrite("u8", _str_17 + 18, 99)
mwrite("u8", _str_17 + 19, 108)
mwrite("u8", _str_17 + 20, 111)
mwrite("u8", _str_17 + 21, 115)
mwrite("u8", _str_17 + 22, 101)
mwrite("u8", _str_17 + 23, 32)
mwrite("u8", _str_17 + 24, 39)
mwrite("u8", _str_17 + 25, 37)
mwrite("u8", _str_17 + 26, 115)
mwrite("u8", _str_17 + 27, 39)
mwrite("u8", _str_17 + 28, 32)
mwrite("u8", _str_17 + 29, 97)
mwrite("u8", _str_17 + 30, 116)
mwrite("u8", _str_17 + 31, 32)
mwrite("u8", _str_17 + 32, 108)
mwrite("u8", _str_17 + 33, 105)
mwrite("u8", _str_17 + 34, 110)
mwrite("u8", _str_17 + 35, 101)
mwrite("u8", _str_17 + 36, 32)
mwrite("u8", _str_17 + 37, 37)
mwrite("u8", _str_17 + 38, 100)
mwrite("u8", _str_17 + 39, 41)
mwrite("u8", _str_18 + 0, 39)
mwrite("u8", _str_18 + 1, 61)
mwrite("u8", _str_18 + 2, 39)
mwrite("u8", _str_18 + 3, 32)
mwrite("u8", _str_18 + 4, 111)
mwrite("u8", _str_18 + 5, 114)
mwrite("u8", _str_18 + 6, 32)
mwrite("u8", _str_18 + 7, 39)
mwrite("u8", _str_18 + 8, 105)
mwrite("u8", _str_18 + 9, 110)
mwrite("u8", _str_18 + 10, 39)
mwrite("u8", _str_18 + 11, 32)
mwrite("u8", _str_18 + 12, 101)
mwrite("u8", _str_18 + 13, 120)
mwrite("u8", _str_18 + 14, 112)
mwrite("u8", _str_18 + 15, 101)
mwrite("u8", _str_18 + 16, 99)
mwrite("u8", _str_18 + 17, 116)
mwrite("u8", _str_18 + 18, 101)
mwrite("u8", _str_18 + 19, 100)
mwrite("u8", _str_19 + 0, 40)
mwrite("u8", _str_19 + 1, 102)
mwrite("u8", _str_19 + 2, 111)
mwrite("u8", _str_19 + 3, 114)
mwrite("u8", _str_19 + 4, 32)
mwrite("u8", _str_19 + 5, 105)
mwrite("u8", _str_19 + 6, 110)
mwrite("u8", _str_19 + 7, 100)
mwrite("u8", _str_19 + 8, 101)
mwrite("u8", _str_19 + 9, 120)
mwrite("u8", _str_19 + 10, 41)
mwrite("u8", _str_20 + 0, 40)
mwrite("u8", _str_20 + 1, 102)
mwrite("u8", _str_20 + 2, 111)
mwrite("u8", _str_20 + 3, 114)
mwrite("u8", _str_20 + 4, 32)
mwrite("u8", _str_20 + 5, 108)
mwrite("u8", _str_20 + 6, 105)
mwrite("u8", _str_20 + 7, 109)
mwrite("u8", _str_20 + 8, 105)
mwrite("u8", _str_20 + 9, 116)
mwrite("u8", _str_20 + 10, 41)
mwrite("u8", _str_21 + 0, 40)
mwrite("u8", _str_21 + 1, 102)
mwrite("u8", _str_21 + 2, 111)
mwrite("u8", _str_21 + 3, 114)
mwrite("u8", _str_21 + 4, 32)
mwrite("u8", _str_21 + 5, 115)
mwrite("u8", _str_21 + 6, 116)
mwrite("u8", _str_21 + 7, 101)
mwrite("u8", _str_21 + 8, 112)
mwrite("u8", _str_21 + 9, 41)
mwrite("u8", _str_22 + 0, 40)
mwrite("u8", _str_22 + 1, 102)
mwrite("u8", _str_22 + 2, 111)
mwrite("u8", _str_22 + 3, 114)
mwrite("u8", _str_22 + 4, 32)
mwrite("u8", _str_22 + 5, 103)
mwrite("u8", _str_22 + 6, 101)
mwrite("u8", _str_22 + 7, 110)
mwrite("u8", _str_22 + 8, 101)
mwrite("u8", _str_22 + 9, 114)
mwrite("u8", _str_22 + 10, 97)
mwrite("u8", _str_22 + 11, 116)
mwrite("u8", _str_22 + 12, 111)
mwrite("u8", _str_22 + 13, 114)
mwrite("u8", _str_22 + 14, 41)
mwrite("u8", _str_23 + 0, 40)
mwrite("u8", _str_23 + 1, 102)
mwrite("u8", _str_23 + 2, 111)
mwrite("u8", _str_23 + 3, 114)
mwrite("u8", _str_23 + 4, 32)
mwrite("u8", _str_23 + 5, 115)
mwrite("u8", _str_23 + 6, 116)
mwrite("u8", _str_23 + 7, 97)
mwrite("u8", _str_23 + 8, 116)
mwrite("u8", _str_23 + 9, 101)
mwrite("u8", _str_23 + 10, 41)
mwrite("u8", _str_24 + 0, 40)
mwrite("u8", _str_24 + 1, 102)
mwrite("u8", _str_24 + 2, 111)
mwrite("u8", _str_24 + 3, 114)
mwrite("u8", _str_24 + 4, 32)
mwrite("u8", _str_24 + 5, 99)
mwrite("u8", _str_24 + 6, 111)
mwrite("u8", _str_24 + 7, 110)
mwrite("u8", _str_24 + 8, 116)
mwrite("u8", _str_24 + 9, 114)
mwrite("u8", _str_24 + 10, 111)
mwrite("u8", _str_24 + 11, 108)
mwrite("u8", _str_24 + 12, 41)
mwrite("u8", _str_25 + 0, 110)
mwrite("u8", _str_25 + 1, 111)
mwrite("u8", _str_25 + 2, 32)
mwrite("u8", _str_25 + 3, 108)
mwrite("u8", _str_25 + 4, 111)
mwrite("u8", _str_25 + 5, 111)
mwrite("u8", _str_25 + 6, 112)
mwrite("u8", _str_25 + 7, 32)
mwrite("u8", _str_25 + 8, 116)
mwrite("u8", _str_25 + 9, 111)
mwrite("u8", _str_25 + 10, 32)
mwrite("u8", _str_25 + 11, 98)
mwrite("u8", _str_25 + 12, 114)
mwrite("u8", _str_25 + 13, 101)
mwrite("u8", _str_25 + 14, 97)
mwrite("u8", _str_25 + 15, 107)
mwrite("u8", _str_26 + 0, 115)
mwrite("u8", _str_26 + 1, 121)
mwrite("u8", _str_26 + 2, 110)
mwrite("u8", _str_26 + 3, 116)
mwrite("u8", _str_26 + 4, 97)
mwrite("u8", _str_26 + 5, 120)
mwrite("u8", _str_26 + 6, 32)
mwrite("u8", _str_26 + 7, 101)
mwrite("u8", _str_26 + 8, 114)
mwrite("u8", _str_26 + 9, 114)
mwrite("u8", _str_26 + 10, 111)
mwrite("u8", _str_26 + 11, 114)
mwrite("u8", _str_27 + 0, 118)
mwrite("u8", _str_27 + 1, 97)
mwrite("u8", _str_27 + 2, 114)
mwrite("u8", _str_27 + 3, 105)
mwrite("u8", _str_27 + 4, 97)
mwrite("u8", _str_27 + 5, 98)
mwrite("u8", _str_27 + 6, 108)
mwrite("u8", _str_27 + 7, 101)
mwrite("u8", _str_27 + 8, 115)
mwrite("u8", _str_27 + 9, 32)
mwrite("u8", _str_27 + 10, 105)
mwrite("u8", _str_27 + 11, 110)
mwrite("u8", _str_27 + 12, 32)
mwrite("u8", _str_27 + 13, 97)
mwrite("u8", _str_27 + 14, 115)
mwrite("u8", _str_27 + 15, 115)
mwrite("u8", _str_27 + 16, 105)
mwrite("u8", _str_27 + 17, 103)
mwrite("u8", _str_27 + 18, 110)
mwrite("u8", _str_27 + 19, 109)
mwrite("u8", _str_27 + 20, 101)
mwrite("u8", _str_27 + 21, 110)
mwrite("u8", _str_27 + 22, 116)
