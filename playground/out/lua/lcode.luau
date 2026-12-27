--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 2113
local _str_1 = _mglobals + 2148
local _str_2 = _mglobals + 2175
local _str_3 = _mglobals + 2199

-- void (ptr, i32, i32)
function luaK_nil(a0: ptr, a1: number, a2: number): unknown
	local v0: ptr, v1: number, v2: ptr, v3: number, v4: boolean, v5: boolean, v6: ptr, v7: number, v8: number, v9: boolean, v10: ptr, v11: ptr, v12: ptr, v13lo: number, v13hi: number, v14: ptr, v15: ptr, v16: number, v17: number, v18: boolean, v19: number, v20: number, v21: number, v22: boolean, v23: number, v24: boolean, v25: boolean, v26: number, v27: number, v28: boolean, v29: number, v30: number, v31: number, v32: number, v33: number, v34: number, v35: number, v36: number, v37: number, v38: ptr, v39: ptr, v40: ptr, v41: number, v42: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a0 + 48)
			v1 = mread("u32", v0)
			v2 = (a0 + 52)
			v3 = mread("u32", v2)
			v4 = ((bit32.bxor(v1, 2147483648) - 2147483648) > (bit32.bxor(v3, 2147483648) - 2147483648))
			if v4 then
				_dispatchPc = 1
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 1 then
			v5 = (v1 == 0)
			if v5 then
				_dispatchPc = 6
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v10 = mread("ptr", a0)
			v11 = (v10 + 24)
			v12 = mread("ptr", v11)
			v13lo, v13hi = v1, bit32.arshift(v1, 31)
			v14 = (v12 + (bit32.bxor(v13lo, 2147483648) - 2147483648) * 4)
			v15 = (v14 - 4)
			v16 = mread("u32", v15)
			v17 = bit32.band(v16, 63)
			v18 = (v17 == 3)
			if v18 then
				_dispatchPc = 3
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 3 then
			v19 = bit32.rshift(v16, 6)
			v20 = bit32.band(v19, 255)
			v21 = bit32.rshift(v16, 23)
			v22 = ((bit32.bxor(v20, 2147483648) - 2147483648) > (bit32.bxor(a1, 2147483648) - 2147483648))
			v23 = bit32.band((v21 + 1), 4294967295)
			v24 = ((bit32.bxor(a1, 2147483648) - 2147483648) > (bit32.bxor(v23, 2147483648) - 2147483648))
			v25 = (if v22 then true else v24)
			if v25 then
				_dispatchPc = 7
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v26 = bit32.band((a2 + a1), 4294967295)
			v27 = bit32.band((v26 + 4294967295), 4294967295)
			v28 = ((bit32.bxor(v27, 2147483648) - 2147483648) > (bit32.bxor(v21, 2147483648) - 2147483648))
			if v28 then
				_dispatchPc = 5
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 5 then
			v29 = bit32.band(v16, 8388547)
			v30 = bit32.band(bit32.lshift(v27, 23), 4294967295)
			v31 = bit32.bor(v29, v30)
			mwrite("u32", v15, v31)
			_dispatchPc = 8
		elseif _dispatchPc == 6 then
			v6 = (a0 + 74)
			v7 = mread("u8", v6)
			v8 = v7
			v9 = ((bit32.bxor(a1, 2147483648) - 2147483648) < (bit32.bxor(v8, 2147483648) - 2147483648))
			if v9 then
				_dispatchPc = 7
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			v32 = bit32.band((a2 + a1), 4294967295)
			v33 = bit32.band(bit32.lshift(a1, 6), 4294967295)
			v34 = bit32.band(bit32.lshift(v32, 23), 4294967295)
			v35 = bit32.band((v34 + 4286578688), 4294967295)
			v36 = bit32.bor(v33, v35)
			v37 = bit32.bor(v36, 3)
			v38 = (a0 + 24)
			v39 = mread("ptr", v38)
			v40 = (v39 + 8)
			v41 = mread("u32", v40)
			v42 = luaK_code(a0, v37, v41)
			_dispatchPc = 8
		elseif _dispatchPc == 8 then
			return
		end
	end
end
_functab[207] = luaK_nil
mwrite("u32", _mfunctab + 592, 207)

-- i32 (ptr, i32, i32, i32, i32)
function luaK_codeABC(a0: ptr, a1: number, a2: number, a3: number, a4: number): number
	local v0: number, v1: number, v2: number, v3: number, v4: number, v5: number, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: number
	v0 = bit32.band(bit32.lshift(a2, 6), 4294967295)
	v1 = bit32.bor(v0, a1)
	v2 = bit32.band(bit32.lshift(a3, 23), 4294967295)
	v3 = bit32.bor(v1, v2)
	v4 = bit32.band(bit32.lshift(a4, 14), 4294967295)
	v5 = bit32.bor(v3, v4)
	v6 = (a0 + 24)
	v7 = mread("ptr", v6)
	v8 = (v7 + 8)
	v9 = mread("u32", v8)
	v10 = luaK_code(a0, v5, v9)
	return v10
end
_functab[208] = luaK_codeABC
mwrite("u32", _mfunctab + 596, 208)

-- i32 (ptr)
function luaK_jump(a0: ptr): number
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: number, v7: boolean, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12: number, v13lo: number, v13hi: number, v14: ptr, v15: number, v16: number, v17: number, v18: boolean, v19: number, v20: number, v21: boolean, v22: boolean, v23: ptr, v24: number, v25: number, v26: number, v27: boolean, v28: ptr, v29: number, v30: number, v31: number, v32: number, v33: number, v34: number, v35: number
	v0 = (a0 + 56)
	v1 = mread("u32", v0)
	mwrite("u32", v0, 4294967295)
	v2 = (a0 + 24)
	v3 = mread("ptr", v2)
	v4 = (v3 + 8)
	v5 = mread("u32", v4)
	v6 = luaK_code(a0, 2147450902, v5)
	v7 = (v1 == 4294967295)
	if v7 then
		v35 = v6
	else
		v8 = (v6 == 4294967295)
		if v8 then
			v35 = v1
		else
			v9 = mread("ptr", a0)
			v10 = (v9 + 24)
			v11 = mread("ptr", v10)
			v12 = v6
			while true do
				v13lo, v13hi = v12, bit32.arshift(v12, 31)
				v14 = (v11 + (bit32.bxor(v13lo, 2147483648) - 2147483648) * 4)
				v15 = mread("u32", v14)
				v16 = bit32.rshift(v15, 14)
				v17 = bit32.band((v16 + 4294836225), 4294967295)
				v18 = (v17 == 4294967295)
				v19 = bit32.band((v12 + 1), 4294967295)
				v20 = bit32.band((v19 + v17), 4294967295)
				v21 = (v20 == 4294967295)
				v22 = (if v18 then true else v21)
				if v22 then
					break
				end
				v12 = v20
			end
			v23 = (v11 + (bit32.bxor(v13lo, 2147483648) - 2147483648) * 4)
			v24 = bit32.bxor(v12, 4294967295)
			v25 = bit32.band((v1 + v24), 4294967295)
			v26 = bit32.band((v25 + 4294836224), 4294967295)
			v27 = (v26 < 4294705153)
			if v27 then
				v28 = mread("ptr", v2)
				luaX_syntaxerror(v28, _str_1)
				v29 = mread("u32", v23)
				v30 = v29
			else
				v30 = v15
			end
			v31 = bit32.band(v30, 16383)
			v32 = bit32.band(bit32.lshift(v25, 14), 4294967295)
			v33 = bit32.band((v32 + 2147467264), 4294967295)
			v34 = bit32.bor(v31, v33)
			mwrite("u32", v23, v34)
			v35 = v6
		end
	end
	return v35
end
_functab[209] = luaK_jump
mwrite("u32", _mfunctab + 600, 209)

-- i32 (ptr, i32, i32, i32)
function luaK_codeABx(a0: ptr, a1: number, a2: number, a3: number): number
	local v0: number, v1: number, v2: number, v3: number, v4: ptr, v5: ptr, v6: ptr, v7: number, v8: number
	v0 = bit32.band(bit32.lshift(a2, 6), 4294967295)
	v1 = bit32.bor(v0, a1)
	v2 = bit32.band(bit32.lshift(a3, 14), 4294967295)
	v3 = bit32.bor(v1, v2)
	v4 = (a0 + 24)
	v5 = mread("ptr", v4)
	v6 = (v5 + 8)
	v7 = mread("u32", v6)
	v8 = luaK_code(a0, v3, v7)
	return v8
end
_functab[210] = luaK_codeABx
mwrite("u32", _mfunctab + 604, 210)

-- void (ptr, ptr, i32)
function luaK_concat(a0: ptr, a1: ptr, a2: number): unknown
	local v0: boolean, v1: number, v2: boolean, v3: ptr, v4: ptr, v5: ptr, v6: number, v7lo: number, v7hi: number, v8: ptr, v9: number, v10: number, v11: number, v12: boolean, v13: number, v14: number, v15: boolean, v16: boolean, v17: ptr, v18: number, v19: number, v20: number, v21: boolean, v22: ptr, v23: ptr, v24: number, v25: number, v26: number, v27: number, v28: number, v29: number
	v0 = (a2 == 4294967295)
	if v0 then
	else
		v1 = mread("u32", a1)
		v2 = (v1 == 4294967295)
		if v2 then
			mwrite("u32", a1, a2)
		else
			v3 = mread("ptr", a0)
			v4 = (v3 + 24)
			v5 = mread("ptr", v4)
			v6 = v1
			while true do
				v7lo, v7hi = v6, bit32.arshift(v6, 31)
				v8 = (v5 + (bit32.bxor(v7lo, 2147483648) - 2147483648) * 4)
				v9 = mread("u32", v8)
				v10 = bit32.rshift(v9, 14)
				v11 = bit32.band((v10 + 4294836225), 4294967295)
				v12 = (v11 == 4294967295)
				v13 = bit32.band((v6 + 1), 4294967295)
				v14 = bit32.band((v13 + v11), 4294967295)
				v15 = (v14 == 4294967295)
				v16 = (if v12 then true else v15)
				if v16 then
					break
				end
				v6 = v14
			end
			v17 = (v5 + (bit32.bxor(v7lo, 2147483648) - 2147483648) * 4)
			v18 = bit32.bxor(v6, 4294967295)
			v19 = bit32.band((a2 + v18), 4294967295)
			v20 = bit32.band((v19 + 4294836224), 4294967295)
			v21 = (v20 < 4294705153)
			if v21 then
				v22 = (a0 + 24)
				v23 = mread("ptr", v22)
				luaX_syntaxerror(v23, _str_1)
				v24 = mread("u32", v17)
				v25 = v24
			else
				v25 = v9
			end
			v26 = bit32.band(v25, 16383)
			v27 = bit32.band(bit32.lshift(v19, 14), 4294967295)
			v28 = bit32.band((v27 + 2147467264), 4294967295)
			v29 = bit32.bor(v26, v28)
			mwrite("u32", v17, v29)
		end
	end
	return
end
_functab[211] = luaK_concat
mwrite("u32", _mfunctab + 608, 211)

-- void (ptr, i32, i32)
function luaK_ret(a0: ptr, a1: number, a2: number): unknown
	local v0: number, v1: number, v2: number, v3: number, v4: number, v5: ptr, v6: ptr, v7: ptr, v8: number, v9: number
	v0 = bit32.band(bit32.lshift(a1, 6), 4294967295)
	v1 = bit32.band(bit32.lshift(a2, 23), 4294967295)
	v2 = bit32.band((v1 + 8388608), 4294967295)
	v3 = bit32.bor(v0, v2)
	v4 = bit32.bor(v3, 30)
	v5 = (a0 + 24)
	v6 = mread("ptr", v5)
	v7 = (v6 + 8)
	v8 = mread("u32", v7)
	v9 = luaK_code(a0, v4, v8)
	return
end
_functab[212] = luaK_ret
mwrite("u32", _mfunctab + 612, 212)

-- i32 (ptr)
function luaK_getlabel(a0: ptr): number
	local v0: ptr, v1: number, v2: ptr
	v0 = (a0 + 48)
	v1 = mread("u32", v0)
	v2 = (a0 + 52)
	mwrite("u32", v2, v1)
	return v1
end
_functab[213] = luaK_getlabel
mwrite("u32", _mfunctab + 616, 213)

-- void (ptr, i32, i32)
function luaK_patchlist(a0: ptr, a1: number, a2: number): unknown
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: ptr, v5: boolean, v6: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: number, v12lo: number, v12hi: number, v13: ptr, v14: number, v15: number, v16: number, v17: boolean, v18: number, v19: number, v20: boolean, v21: boolean, v22: ptr, v23: number, v24: number, v25: number, v26: boolean, v27: ptr, v28: ptr, v29: number, v30: number, v31: number, v32: number, v33: number, v34: number
	v0 = (a0 + 48)
	v1 = mread("u32", v0)
	v2 = (a2 == v1)
	if v2 then
		v3 = (a0 + 52)
		mwrite("u32", v3, a2)
		v4 = (a0 + 56)
		v5 = (a1 == 4294967295)
		if v5 then
		else
			v6 = mread("u32", v4)
			v7 = (v6 == 4294967295)
			if v7 then
				mwrite("u32", v4, a1)
			else
				v8 = mread("ptr", a0)
				v9 = (v8 + 24)
				v10 = mread("ptr", v9)
				v11 = v6
				while true do
					v12lo, v12hi = v11, bit32.arshift(v11, 31)
					v13 = (v10 + (bit32.bxor(v12lo, 2147483648) - 2147483648) * 4)
					v14 = mread("u32", v13)
					v15 = bit32.rshift(v14, 14)
					v16 = bit32.band((v15 + 4294836225), 4294967295)
					v17 = (v16 == 4294967295)
					v18 = bit32.band((v11 + 1), 4294967295)
					v19 = bit32.band((v18 + v16), 4294967295)
					v20 = (v19 == 4294967295)
					v21 = (if v17 then true else v20)
					if v21 then
						break
					end
					v11 = v19
				end
				v22 = (v10 + (bit32.bxor(v12lo, 2147483648) - 2147483648) * 4)
				v23 = bit32.bxor(v11, 4294967295)
				v24 = bit32.band((a1 + v23), 4294967295)
				v25 = bit32.band((v24 + 4294836224), 4294967295)
				v26 = (v25 < 4294705153)
				if v26 then
					v27 = (a0 + 24)
					v28 = mread("ptr", v27)
					luaX_syntaxerror(v28, _str_1)
					v29 = mread("u32", v22)
					v30 = v29
				else
					v30 = v14
				end
				v31 = bit32.band(v30, 16383)
				v32 = bit32.band(bit32.lshift(v24, 14), 4294967295)
				v33 = bit32.band((v32 + 2147467264), 4294967295)
				v34 = bit32.bor(v31, v33)
				mwrite("u32", v22, v34)
			end
		end
	else
		patchlistaux(a0, a1, a2, 255, a2)
	end
	return
end
_functab[214] = luaK_patchlist
mwrite("u32", _mfunctab + 620, 214)

-- void (ptr, i32)
function luaK_patchtohere(a0: ptr, a1: number): unknown
	local v0: ptr, v1: number, v2: ptr, v3: ptr, v4: boolean, v5: number, v6: boolean, v7: ptr, v8: ptr, v9: ptr, v10: number, v11lo: number, v11hi: number, v12: ptr, v13: number, v14: number, v15: number, v16: boolean, v17: number, v18: number, v19: boolean, v20: boolean, v21: ptr, v22: number, v23: number, v24: number, v25: boolean, v26: ptr, v27: ptr, v28: number, v29: number, v30: number, v31: number, v32: number, v33: number
	v0 = (a0 + 48)
	v1 = mread("u32", v0)
	v2 = (a0 + 52)
	mwrite("u32", v2, v1)
	v3 = (a0 + 56)
	v4 = (a1 == 4294967295)
	if v4 then
	else
		v5 = mread("u32", v3)
		v6 = (v5 == 4294967295)
		if v6 then
			mwrite("u32", v3, a1)
		else
			v7 = mread("ptr", a0)
			v8 = (v7 + 24)
			v9 = mread("ptr", v8)
			v10 = v5
			while true do
				v11lo, v11hi = v10, bit32.arshift(v10, 31)
				v12 = (v9 + (bit32.bxor(v11lo, 2147483648) - 2147483648) * 4)
				v13 = mread("u32", v12)
				v14 = bit32.rshift(v13, 14)
				v15 = bit32.band((v14 + 4294836225), 4294967295)
				v16 = (v15 == 4294967295)
				v17 = bit32.band((v10 + 1), 4294967295)
				v18 = bit32.band((v17 + v15), 4294967295)
				v19 = (v18 == 4294967295)
				v20 = (if v16 then true else v19)
				if v20 then
					break
				end
				v10 = v18
			end
			v21 = (v9 + (bit32.bxor(v11lo, 2147483648) - 2147483648) * 4)
			v22 = bit32.bxor(v10, 4294967295)
			v23 = bit32.band((a1 + v22), 4294967295)
			v24 = bit32.band((v23 + 4294836224), 4294967295)
			v25 = (v24 < 4294705153)
			if v25 then
				v26 = (a0 + 24)
				v27 = mread("ptr", v26)
				luaX_syntaxerror(v27, _str_1)
				v28 = mread("u32", v21)
				v29 = v28
			else
				v29 = v13
			end
			v30 = bit32.band(v29, 16383)
			v31 = bit32.band(bit32.lshift(v23, 14), 4294967295)
			v32 = bit32.band((v31 + 2147467264), 4294967295)
			v33 = bit32.bor(v30, v32)
			mwrite("u32", v21, v33)
		end
	end
	return
end
_functab[215] = luaK_patchtohere
mwrite("u32", _mfunctab + 624, 215)

-- void (ptr, i32, i32, i32, i32)
function patchlistaux(a0: ptr, a1: number, a2: number, a3: number, a4: number): unknown
	local v0: boolean, v1: ptr, v2: boolean, v3: number, v4: number, v5: number, v6: ptr, v7: ptr, v8: ptr, v9lo: number, v9hi: number, v10: ptr, v11: number, v12: number, v13: number, v14: boolean, v15: number, v16: number, v17: boolean, v18: ptr, v19: number, v20: number, v21lo: number, v21hi: number, v22: ptr, v23: number, v24: boolean, v25: number, v26: ptr, v27: number, v28: boolean, v29: number, v30: boolean, v31: boolean, v32: number, v33: number, v34: number, v35: number, v36: number, v37: number, v38: number, v39: number, v40: number, v41: number, v42: boolean, v43: number, v44: number, v45: number, v46: boolean, v47: number, v48: ptr, v49: number, v50: number, v51: number, v52: number, v53: number, v54: number, v55: number, v56: number, v57: boolean, v58: boolean
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a1 == 4294967295)
			if v0 then
				_dispatchPc = 14
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v1 = (a0 + 24)
			v2 = (a3 == 255)
			v3 = bit32.band(bit32.lshift(a3, 6), 4294967295)
			v4 = bit32.band(v3, 16320)
			v5 = a1
			_dispatchPc = 2
		elseif _dispatchPc == 2 then
			v6 = mread("ptr", a0)
			v7 = (v6 + 24)
			v8 = mread("ptr", v7)
			v9lo, v9hi = v5, bit32.arshift(v5, 31)
			v10 = (v8 + (bit32.bxor(v9lo, 2147483648) - 2147483648) * 4)
			v11 = mread("u32", v10)
			v12 = bit32.rshift(v11, 14)
			v13 = bit32.band((v12 + 4294836225), 4294967295)
			v14 = (v13 == 4294967295)
			v15 = bit32.band((v5 + 1), 4294967295)
			v16 = bit32.band((v15 + v13), 4294967295)
			v17 = ((bit32.bxor(v5, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v17 then
				_dispatchPc = 3
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 3 then
			v18 = (v10 - 4)
			v19 = mread("u32", v18)
			v20 = bit32.band(v19, 63)
			v21lo, v21hi = v20, 0
			v22 = (luaP_opmodes + (bit32.bxor(v21lo, 2147483648) - 2147483648))
			v23 = mread("u8", v22)
			v24 = ((bit32.bxor(bit32.band(v23, 255), 128) - 128) > (bit32.bxor(bit32.band(255, 255), 128) - 128))
			if v24 then
				_dispatchPc = 4
			else
				v25, v26 = v19, v18
				_dispatchPc = 5
			end
		elseif _dispatchPc == 4 then
			v25, v26 = v11, v10
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v27 = bit32.band(v25, 63)
			v28 = (v27 == 27)
			if v28 then
				_dispatchPc = 7
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 6 then
			v43 = bit32.bxor(v5, 4294967295)
			v44 = bit32.band((a4 + v43), 4294967295)
			v45 = bit32.band((v44 + 4294836224), 4294967295)
			v46 = (v45 < 4294705153)
			if v46 then
				v47 = v44
				_dispatchPc = 11
			else
				v51, v52 = v11, v44
				_dispatchPc = 13
			end
		elseif _dispatchPc == 7 then
			v29 = bit32.rshift(v25, 23)
			v30 = (a3 == v29)
			v31 = (v2 or v30)
			if v31 then
				_dispatchPc = 9
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v32 = bit32.band(v25, 4294950939)
			v33 = bit32.bor(v32, v4)
			v38 = v33
			_dispatchPc = 10
		elseif _dispatchPc == 9 then
			v34 = bit32.rshift(v25, 17)
			v35 = bit32.band(v34, 32704)
			v36 = bit32.band(v25, 8372250)
			v37 = bit32.bor(v35, v36)
			v38 = v37
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			mwrite("u32", v26, v38)
			v39 = bit32.bxor(v5, 4294967295)
			v40 = bit32.band((a2 + v39), 4294967295)
			v41 = bit32.band((v40 + 4294836224), 4294967295)
			v42 = (v41 < 4294705153)
			if v42 then
				v47 = v40
				_dispatchPc = 11
			else
				v49 = v40
				_dispatchPc = 12
			end
		elseif _dispatchPc == 11 then
			v48 = mread("ptr", v1)
			luaX_syntaxerror(v48, _str_1)
			v49 = v47
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v50 = mread("u32", v10)
			v51, v52 = v50, v49
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			v53 = bit32.band(v51, 16383)
			v54 = bit32.band(bit32.lshift(v52, 14), 4294967295)
			v55 = bit32.band((v54 + 2147467264), 4294967295)
			v56 = bit32.bor(v53, v55)
			mwrite("u32", v10, v56)
			v57 = (v16 == 4294967295)
			v58 = (if v14 then true else v57)
			if v58 then
				_dispatchPc = 14
			else
				v5 = v16
				_dispatchPc = 2
			end
		elseif _dispatchPc == 14 then
			return
		end
	end
end
_functab[216] = patchlistaux
mwrite("u32", _mfunctab + 628, 216)

-- void (ptr, i32)
function luaK_checkstack(a0: ptr, a1: number): unknown
	local v0: ptr, v1: number, v2: number, v3: ptr, v4: ptr, v5: number, v6: number, v7: boolean, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: number, v14: ptr
	v0 = (a0 + 60)
	v1 = mread("u32", v0)
	v2 = bit32.band((v1 + a1), 4294967295)
	v3 = mread("ptr", a0)
	v4 = (v3 + 115)
	v5 = mread("u8", v4)
	v6 = v5
	v7 = ((bit32.bxor(v2, 2147483648) - 2147483648) > (bit32.bxor(v6, 2147483648) - 2147483648))
	if v7 then
		v8 = (v2 > 249)
		if v8 then
			v9 = (a0 + 24)
			v10 = mread("ptr", v9)
			luaX_syntaxerror(v10, _str)
			v11 = mread("ptr", a0)
			v12 = v11
		else
			v12 = v3
		end
		v13 = bit32.band(v2, 255)
		v14 = (v12 + 115)
		mwrite("u8", v14, v13)
	end
	return
end
_functab[217] = luaK_checkstack
mwrite("u32", _mfunctab + 632, 217)

-- void (ptr, i32)
function luaK_reserveregs(a0: ptr, a1: number): unknown
	local v0: ptr, v1: number, v2: number, v3: ptr, v4: ptr, v5: number, v6: number, v7: boolean, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12: number, v13: number, v14: number, v15: ptr, v16: number, v17: ptr, v18: number
	v0 = (a0 + 60)
	v1 = mread("u32", v0)
	v2 = bit32.band((v1 + a1), 4294967295)
	v3 = mread("ptr", a0)
	v4 = (v3 + 115)
	v5 = mread("u8", v4)
	v6 = v5
	v7 = ((bit32.bxor(v2, 2147483648) - 2147483648) > (bit32.bxor(v6, 2147483648) - 2147483648))
	if v7 then
		v8 = (v2 > 249)
		if v8 then
			v9 = (a0 + 24)
			v10 = mread("ptr", v9)
			luaX_syntaxerror(v10, _str)
			v11 = mread("ptr", a0)
			v12 = mread("u32", v0)
			v13 = bit32.band((v12 + a1), 4294967295)
			v14, v15 = v13, v11
		else
			v14, v15 = v2, v3
		end
		v16 = bit32.band(v2, 255)
		v17 = (v15 + 115)
		mwrite("u8", v17, v16)
		v18 = v14
	else
		v18 = v2
	end
	mwrite("u32", v0, v18)
	return
end
_functab[219] = luaK_reserveregs
mwrite("u32", _mfunctab + 636, 219)

-- i32 (ptr, ptr)
function luaK_stringK(a0: ptr, a1: ptr): number
	local v0: ptr, v1: ptr, v2: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	llvm_lifetime_start_p0(v0)
	mwrite("ptr", v0, a1)
	v1 = (v0 + 8)
	mwrite("u32", v1, 4)
	v2 = addk(a0, v0, v0)
	llvm_lifetime_end_p0(v0)
	return v2
end
_functab[220] = luaK_stringK
mwrite("u32", _mfunctab + 640, 220)

-- i32 (ptr, ptr, ptr)
function addk(a0: ptr, a1: ptr, a2: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: ptr, v6: ptr, v7: number, v8: ptr, v9: number, v10: boolean, v11: number, v12: number, v13: ptr, v14: number, v15: number, v16: number, v17: number, v18: boolean, v19: ptr, v20: ptr, v21: ptr, v22: number, v23: number, v24: boolean, v25: ptr, v26: ptr, v27lo: number, v27hi: number, v28lo: number, v28hi: number, v29lo: number, v29hi: number, v30lo: number, v30hi: number, v31: boolean, v32lo: number, v32hi: number, v33lo: number, v33hi: number, v34lo: number, v34hi: number, v35: ptr, v36: ptr, v37lo: number, v37hi: number, v38: boolean, v39lo: number, v39hi: number, v40lo: number, v40hi: number, v41: boolean, v42lo: number, v42hi: number, v43: ptr, v44: ptr, v45: ptr, v46: ptr, v47: ptr, v48: ptr, v49: ptr, v50: ptr, v51: ptr, v52: ptr, v53: ptr, v54: ptr, v55: ptr, v56: ptr, v57lo: number, v57hi: number, v58: ptr, v59: ptr, v60: boolean, v61: number, v62lo: number, v62hi: number, v63: ptr, v64lo: number, v64hi: number, v65: ptr, v66: number, v67: ptr, v68: boolean, v69: ptr, v70: ptr, v71: number, v72: number, v73: boolean, v74: ptr, v75: number, v76: number, v77: boolean, v78: number, v79: number, v80: number
	v0 = (a0 + 32)
	v1 = mread("ptr", v0)
	v2 = (a0 + 8)
	v3 = mread("ptr", v2)
	v4 = luaH_set(v1, v3, a1)
	v5 = mread("ptr", a0)
	v6 = (v5 + 76)
	v7 = mread("u32", v6)
	v8 = (v4 + 8)
	v9 = mread("u32", v8)
	v10 = (v9 == 3)
	if v10 then
		v11 = mread("f64", v4)
		v12 = bit32.band(bit32.band(v11), 4294967295)
		v80 = v12
	else
		v13 = (a0 + 64)
		v14 = mread("u32", v13)
		v15 = (bit32.bxor(v14, 2147483648) - 2147483648)
		mwrite("f64", v4, v15)
		mwrite("u32", v8, 3)
		v16 = mread("u32", v13)
		v17 = mread("u32", v6)
		v18 = ((bit32.bxor(v16, 2147483648) - 2147483648) < (bit32.bxor(v17, 2147483648) - 2147483648))
		if v18 then
			v23 = v17
		else
			v19 = (v5 + 16)
			v20 = mread("ptr", v19)
			v21 = luaM_growaux_(v1, v20, v6, 16, 0, 262143, _str_2)
			mwrite("ptr", v19, v21)
			v22 = mread("u32", v6)
			v23 = v22
		end
		v24 = ((bit32.bxor(v7, 2147483648) - 2147483648) < (bit32.bxor(v23, 2147483648) - 2147483648))
		v25 = (v5 + 16)
		v26 = mread("ptr", v25)
		if v24 then
			v27lo, v27hi = v7, bit32.arshift(v7, 31)
			v28lo, v28hi = v23, bit32.arshift(v23, 31)
			v29lo, v29hi = bit32.band(v28lo - v27lo, 0xFFFFFFFF), bit32.band(v28hi - v27hi - (v28lo < v27lo and 1 or 0), 0xFFFFFFFF)
			v30lo, v30hi = bit32.band(v29lo, 7), bit32.band(v29hi, 0)
			v31 = (v30lo == 0 and v30hi == 0)
			if v31 then
				v39lo, v39hi = v27lo, v27hi
			else
				v32lo, v32hi, v33lo, v33hi = v27lo, v27hi, 0, 0
				while true do
					v34lo, v34hi = bit32.band(v32lo + 1, 0xFFFFFFFF), bit32.band(v32hi + 0 + (v32lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
					v35 = (v26 + (bit32.bxor(v32lo, 2147483648) - 2147483648) * 16)
					v36 = (v35 + 8)
					mwrite("u32", v36, 0)
					v37lo, v37hi = bit32.band(v33lo + 1, 0xFFFFFFFF), bit32.band(v33hi + 0 + (v33lo + 1 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
					v38 = (v37lo == v30lo and v37hi == v30hi)
					if v38 then
						v39lo, v39hi = v34lo, v34hi
						break
					end
					v32lo, v32hi, v33lo, v33hi = v34lo, v34hi, v37lo, v37hi
				end
			end
			v40lo, v40hi = bit32.band(v27lo - v28lo, 0xFFFFFFFF), bit32.band(v27hi - v28hi - (v27lo < v28lo and 1 or 0), 0xFFFFFFFF)
			v41 = (v40hi > 4294967295 or (v40hi == 4294967295 and v40lo > 4294967288))
			if v41 then
			else
				v42lo, v42hi = v39lo, v39hi
				while true do
					v43 = (v26 + (bit32.bxor(v42lo, 2147483648) - 2147483648) * 16)
					v44 = (v43 + 8)
					mwrite("u32", v44, 0)
					v45 = (v26 + (bit32.bxor(v42lo, 2147483648) - 2147483648) * 16)
					v46 = (v45 + 24)
					mwrite("u32", v46, 0)
					v47 = (v26 + (bit32.bxor(v42lo, 2147483648) - 2147483648) * 16)
					v48 = (v47 + 40)
					mwrite("u32", v48, 0)
					v49 = (v26 + (bit32.bxor(v42lo, 2147483648) - 2147483648) * 16)
					v50 = (v49 + 56)
					mwrite("u32", v50, 0)
					v51 = (v26 + (bit32.bxor(v42lo, 2147483648) - 2147483648) * 16)
					v52 = (v51 + 72)
					mwrite("u32", v52, 0)
					v53 = (v26 + (bit32.bxor(v42lo, 2147483648) - 2147483648) * 16)
					v54 = (v53 + 88)
					mwrite("u32", v54, 0)
					v55 = (v26 + (bit32.bxor(v42lo, 2147483648) - 2147483648) * 16)
					v56 = (v55 + 104)
					mwrite("u32", v56, 0)
					v57lo, v57hi = bit32.band(v42lo + 8, 0xFFFFFFFF), bit32.band(v42hi + 0 + (v42lo + 8 >= 0x100000000 and 1 or 0), 0xFFFFFFFF)
					v58 = (v26 + (bit32.bxor(v42lo, 2147483648) - 2147483648) * 16)
					v59 = (v58 + 120)
					mwrite("u32", v59, 0)
					v60 = (v57lo == v28lo and v57hi == v28hi)
					if v60 then
						break
					end
					v42lo, v42hi = v57lo, v57hi
				end
			end
		end
		v61 = mread("u32", v13)
		v62lo, v62hi = v61, bit32.arshift(v61, 31)
		v63 = (v26 + (bit32.bxor(v62lo, 2147483648) - 2147483648) * 16)
		v64lo, v64hi = mread("u32", a2), mread("u32", (a2 + 4))
		mwrite("u32", v63, v64lo)
		mwrite("u32", (v63 + 4), v64hi)
		v65 = (a2 + 8)
		v66 = mread("u32", v65)
		v67 = (v63 + 8)
		mwrite("u32", v67, v66)
		v68 = ((bit32.bxor(v66, 2147483648) - 2147483648) > (bit32.bxor(3, 2147483648) - 2147483648))
		if v68 then
			v69 = mread("ptr", a2)
			v70 = (v69 + 9)
			v71 = mread("u8", v70)
			v72 = bit32.band(v71, 3)
			v73 = (v72 == 0)
			if v73 then
			else
				v74 = (v5 + 9)
				v75 = mread("u8", v74)
				v76 = bit32.band(v75, 4)
				v77 = (v76 == 0)
				if v77 then
				else
					luaC_barrierf(v1, v5, v69)
				end
			end
		end
		v78 = mread("u32", v13)
		v79 = bit32.band((v78 + 1), 4294967295)
		mwrite("u32", v13, v79)
		v80 = v78
	end
	return v80
end
_functab[221] = addk
mwrite("u32", _mfunctab + 644, 221)

-- i32 (ptr, double)
function luaK_numberK(a0: ptr, a1: number): number
	local v0: ptr, v1: ptr, v2: number
	_msp += (-_msp) % 8
	v0 = _msp
	_msp += 16
	llvm_lifetime_start_p0(v0)
	mwrite("f64", v0, a1)
	v1 = (v0 + 8)
	mwrite("u32", v1, 3)
	v2 = addk(a0, v0, v0)
	llvm_lifetime_end_p0(v0)
	return v2
end
_functab[222] = luaK_numberK
mwrite("u32", _mfunctab + 648, 222)

-- void (ptr, ptr, i32)
function luaK_setreturns(a0: ptr, a1: ptr, a2: number): unknown
	local v0: number, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6lo: number, v6hi: number, v7: ptr, v8: number, v9: number, v10: number, v11: number, v12: number, v13: number, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: number, v19lo: number, v19hi: number, v20: ptr, v21: number, v22: number, v23: number, v24: number, v25: number, v26: number, v27lo: number, v27hi: number, v28: ptr, v29: number, v30: number, v31: ptr, v32: number, v33: number, v34: number, v35: number, v36: number, v37: number, v38: ptr, v39: number, v40: number, v41: boolean, v42: boolean, v43: ptr, v44: ptr, v45: ptr, v46: number, v47: number, v48: number, v49: ptr, v50: number, v51: ptr, v52: number
	v0 = mread("u32", a1)
	if v0 == 13 then
		v1 = mread("ptr", a0)
		v2 = (v1 + 24)
		v3 = mread("ptr", v2)
		v4 = (a1 + 8)
		v5 = mread("u32", v4)
		v6lo, v6hi = v5, bit32.arshift(v5, 31)
		v7 = (v3 + (bit32.bxor(v6lo, 2147483648) - 2147483648) * 4)
		v8 = mread("u32", v7)
		v9 = bit32.band(v8, 4286595071)
		v10 = bit32.band(bit32.lshift(a2, 14), 4294967295)
		v11 = bit32.band((v10 + 16384), 4294967295)
		v12 = bit32.band(v11, 8372224)
		v13 = bit32.bor(v9, v12)
		mwrite("u32", v7, v13)
	elseif v0 == 14 then
		v14 = mread("ptr", a0)
		v15 = (v14 + 24)
		v16 = mread("ptr", v15)
		v17 = (a1 + 8)
		v18 = mread("u32", v17)
		v19lo, v19hi = v18, bit32.arshift(v18, 31)
		v20 = (v16 + (bit32.bxor(v19lo, 2147483648) - 2147483648) * 4)
		v21 = mread("u32", v20)
		v22 = bit32.band(v21, 8388607)
		v23 = bit32.band(bit32.lshift(a2, 23), 4294967295)
		v24 = bit32.band((v23 + 8388608), 4294967295)
		v25 = bit32.bor(v22, v24)
		mwrite("u32", v20, v25)
		v26 = mread("u32", v17)
		v27lo, v27hi = v26, bit32.arshift(v26, 31)
		v28 = (v16 + (bit32.bxor(v27lo, 2147483648) - 2147483648) * 4)
		v29 = mread("u32", v28)
		v30 = bit32.band(v29, 4294950975)
		v31 = (a0 + 60)
		v32 = mread("u32", v31)
		v33 = bit32.band(bit32.lshift(v32, 6), 4294967295)
		v34 = bit32.band(v33, 16320)
		v35 = bit32.bor(v34, v30)
		mwrite("u32", v28, v35)
		v36 = mread("u32", v31)
		v37 = bit32.band((v36 + 1), 4294967295)
		v38 = (v14 + 115)
		v39 = mread("u8", v38)
		v40 = v39
		v41 = ((bit32.bxor(v36, 2147483648) - 2147483648) < (bit32.bxor(v40, 2147483648) - 2147483648))
		if v41 then
			v52 = v37
		else
			v42 = (v36 > 248)
			if v42 then
				v43 = (a0 + 24)
				v44 = mread("ptr", v43)
				luaX_syntaxerror(v44, _str)
				v45 = mread("ptr", a0)
				v46 = mread("u32", v31)
				v47 = bit32.band((v46 + 1), 4294967295)
				v48, v49 = v47, v45
			else
				v48, v49 = v37, v14
			end
			v50 = bit32.band(v37, 255)
			v51 = (v49 + 115)
			mwrite("u8", v51, v50)
			v52 = v48
		end
		mwrite("u32", v31, v52)
	end
	return
end
_functab[223] = luaK_setreturns
mwrite("u32", _mfunctab + 652, 223)

-- void (ptr, ptr)
function luaK_setoneret(a0: ptr, a1: ptr): unknown
	local v0: number, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6lo: number, v6hi: number, v7: ptr, v8: number, v9: number, v10: number, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: number, v16lo: number, v16hi: number, v17: ptr, v18: number, v19: number, v20: number
	v0 = mread("u32", a1)
	if v0 == 13 then
		mwrite("u32", a1, 12)
		v1 = mread("ptr", a0)
		v2 = (v1 + 24)
		v3 = mread("ptr", v2)
		v4 = (a1 + 8)
		v5 = mread("u32", v4)
		v6lo, v6hi = v5, bit32.arshift(v5, 31)
		v7 = (v3 + (bit32.bxor(v6lo, 2147483648) - 2147483648) * 4)
		v8 = mread("u32", v7)
		v9 = bit32.rshift(v8, 6)
		v10 = bit32.band(v9, 255)
		mwrite("u32", v4, v10)
	elseif v0 == 14 then
		v11 = mread("ptr", a0)
		v12 = (v11 + 24)
		v13 = mread("ptr", v12)
		v14 = (a1 + 8)
		v15 = mread("u32", v14)
		v16lo, v16hi = v15, bit32.arshift(v15, 31)
		v17 = (v13 + (bit32.bxor(v16lo, 2147483648) - 2147483648) * 4)
		v18 = mread("u32", v17)
		v19 = bit32.band(v18, 8388607)
		v20 = bit32.bor(v19, 16777216)
		mwrite("u32", v17, v20)
		mwrite("u32", a1, 11)
	end
	return
end
_functab[224] = luaK_setoneret
mwrite("u32", _mfunctab + 656, 224)

-- void (ptr, ptr)
function luaK_dischargevars(a0: ptr, a1: ptr): unknown
	local v0: number, v1: ptr, v2: number, v3: number, v4: number, v5: ptr, v6: ptr, v7: ptr, v8: number, v9: number, v10: ptr, v11: number, v12: number, v13: number, v14: ptr, v15: ptr, v16: ptr, v17: number, v18: number, v19: ptr, v20: ptr, v21: number, v22: number, v23: boolean, v24: ptr, v25: number, v26: number, v27: boolean, v28: ptr, v29: number, v30: number, v31: number, v32: number, v33: boolean, v34: ptr, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40: number, v41: number, v42: number, v43: number, v44: number, v45: number, v46: number, v47: number, v48: ptr, v49: ptr, v50: ptr, v51: number, v52: number, v53: ptr, v54: ptr, v55: ptr, v56: ptr, v57: number, v58lo: number, v58hi: number, v59: ptr, v60: number, v61: number, v62: number, v63: ptr, v64: ptr, v65: ptr, v66: ptr, v67: number, v68lo: number, v68hi: number, v69: ptr, v70: number, v71: number, v72: number
	v0 = mread("u32", a1)
	if v0 == 6 then
		mwrite("u32", a1, 12)
	elseif v0 == 7 then
		v1 = (a1 + 8)
		v2 = mread("u32", v1)
		v3 = bit32.band(bit32.lshift(v2, 23), 4294967295)
		v4 = bit32.bor(v3, 4)
		v5 = (a0 + 24)
		v6 = mread("ptr", v5)
		v7 = (v6 + 8)
		v8 = mread("u32", v7)
		v9 = luaK_code(a0, v4, v8)
		mwrite("u32", v1, v9)
		mwrite("u32", a1, 11)
	elseif v0 == 8 then
		v10 = (a1 + 8)
		v11 = mread("u32", v10)
		v12 = bit32.band(bit32.lshift(v11, 14), 4294967295)
		v13 = bit32.bor(v12, 5)
		v14 = (a0 + 24)
		v15 = mread("ptr", v14)
		v16 = (v15 + 8)
		v17 = mread("u32", v16)
		v18 = luaK_code(a0, v13, v17)
		mwrite("u32", v10, v18)
		mwrite("u32", a1, 11)
	elseif v0 == 9 then
		v19 = (a1 + 8)
		v20 = (a1 + 12)
		v21 = mread("u32", v20)
		v22 = bit32.band(v21, 256)
		v23 = (v22 == 0)
		if v23 then
			v24 = (a0 + 74)
			v25 = mread("u8", v24)
			v26 = v25
			v27 = ((bit32.bxor(v21, 2147483648) - 2147483648) < (bit32.bxor(v26, 2147483648) - 2147483648))
			if v27 then
			else
				v28 = (a0 + 60)
				v29 = mread("u32", v28)
				v30 = bit32.band((v29 + 4294967295), 4294967295)
				mwrite("u32", v28, v30)
			end
		end
		v31 = mread("u32", v19)
		v32 = bit32.band(v31, 256)
		v33 = (v32 == 0)
		if v33 then
			v34 = (a0 + 74)
			v35 = mread("u8", v34)
			v36 = v35
			v37 = ((bit32.bxor(v31, 2147483648) - 2147483648) < (bit32.bxor(v36, 2147483648) - 2147483648))
			if v37 then
				v42 = v31
			else
				v38 = (a0 + 60)
				v39 = mread("u32", v38)
				v40 = bit32.band((v39 + 4294967295), 4294967295)
				mwrite("u32", v38, v40)
				v41 = mread("u32", v19)
				v42 = v41
			end
		else
			v42 = v31
		end
		v43 = mread("u32", v20)
		v44 = bit32.band(bit32.lshift(v42, 23), 4294967295)
		v45 = bit32.band(bit32.lshift(v43, 14), 4294967295)
		v46 = bit32.bor(v44, v45)
		v47 = bit32.bor(v46, 6)
		v48 = (a0 + 24)
		v49 = mread("ptr", v48)
		v50 = (v49 + 8)
		v51 = mread("u32", v50)
		v52 = luaK_code(a0, v47, v51)
		mwrite("u32", v19, v52)
		mwrite("u32", a1, 11)
	elseif v0 == 13 then
		mwrite("u32", a1, 12)
		v53 = mread("ptr", a0)
		v54 = (v53 + 24)
		v55 = mread("ptr", v54)
		v56 = (a1 + 8)
		v57 = mread("u32", v56)
		v58lo, v58hi = v57, bit32.arshift(v57, 31)
		v59 = (v55 + (bit32.bxor(v58lo, 2147483648) - 2147483648) * 4)
		v60 = mread("u32", v59)
		v61 = bit32.rshift(v60, 6)
		v62 = bit32.band(v61, 255)
		mwrite("u32", v56, v62)
	elseif v0 == 14 then
		v63 = mread("ptr", a0)
		v64 = (v63 + 24)
		v65 = mread("ptr", v64)
		v66 = (a1 + 8)
		v67 = mread("u32", v66)
		v68lo, v68hi = v67, bit32.arshift(v67, 31)
		v69 = (v65 + (bit32.bxor(v68lo, 2147483648) - 2147483648) * 4)
		v70 = mread("u32", v69)
		v71 = bit32.band(v70, 8388607)
		v72 = bit32.bor(v71, 16777216)
		mwrite("u32", v69, v72)
		mwrite("u32", a1, 11)
	end
	return
end
_functab[225] = luaK_dischargevars
mwrite("u32", _mfunctab + 660, 225)

-- void (ptr, ptr)
function luaK_exp2nextreg(a0: ptr, a1: ptr): unknown
	local v0: number, v1: boolean, v2: ptr, v3: number, v4: number, v5: boolean, v6: ptr, v7: number, v8: number, v9: boolean, v10: ptr, v11: number, v12: number, v13: ptr, v14: number, v15: number, v16: ptr, v17: ptr, v18: number, v19: number, v20: boolean, v21: boolean, v22: ptr, v23: ptr, v24: ptr, v25: number, v26: number, v27: number, v28: ptr, v29: number, v30: ptr, v31: number, v32: number
	luaK_dischargevars(a0, a1)
	v0 = mread("u32", a1)
	v1 = (v0 == 12)
	if v1 then
		v2 = (a1 + 8)
		v3 = mread("u32", v2)
		v4 = bit32.band(v3, 256)
		v5 = (v4 == 0)
		if v5 then
			v6 = (a0 + 74)
			v7 = mread("u8", v6)
			v8 = v7
			v9 = ((bit32.bxor(v3, 2147483648) - 2147483648) < (bit32.bxor(v8, 2147483648) - 2147483648))
			if v9 then
			else
				v10 = (a0 + 60)
				v11 = mread("u32", v10)
				v12 = bit32.band((v11 + 4294967295), 4294967295)
				mwrite("u32", v10, v12)
			end
		end
	end
	v13 = (a0 + 60)
	v14 = mread("u32", v13)
	v15 = bit32.band((v14 + 1), 4294967295)
	v16 = mread("ptr", a0)
	v17 = (v16 + 115)
	v18 = mread("u8", v17)
	v19 = v18
	v20 = ((bit32.bxor(v14, 2147483648) - 2147483648) < (bit32.bxor(v19, 2147483648) - 2147483648))
	if v20 then
		v31 = v15
	else
		v21 = (v14 > 248)
		if v21 then
			v22 = (a0 + 24)
			v23 = mread("ptr", v22)
			luaX_syntaxerror(v23, _str)
			v24 = mread("ptr", a0)
			v25 = mread("u32", v13)
			v26 = bit32.band((v25 + 1), 4294967295)
			v27, v28 = v26, v24
		else
			v27, v28 = v15, v16
		end
		v29 = bit32.band(v15, 255)
		v30 = (v28 + 115)
		mwrite("u8", v30, v29)
		v31 = v27
	end
	mwrite("u32", v13, v31)
	v32 = bit32.band((v31 + 4294967295), 4294967295)
	exp2reg(a0, a1, v32)
	return
end
_functab[226] = luaK_exp2nextreg
mwrite("u32", _mfunctab + 664, 226)

-- void (ptr, ptr, i32)
function exp2reg(a0: ptr, a1: ptr, a2: number): unknown
	local v0: number, v1: boolean, v2: ptr, v3: ptr, v4: number, v5: boolean, v6: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11: number, v12lo: number, v12hi: number, v13: ptr, v14: number, v15: number, v16: number, v17: boolean, v18: number, v19: number, v20: boolean, v21: boolean, v22: ptr, v23: number, v24: number, v25: number, v26: boolean, v27: ptr, v28: ptr, v29: number, v30: number, v31: number, v32: number, v33: number, v34: number, v35: ptr, v36: number, v37: ptr, v38: number, v39: boolean, v40: boolean, v41: ptr, v42: ptr, v43: ptr, v44: number, v45lo: number, v45hi: number, v46: ptr, v47: boolean, v48: ptr, v49: number, v50: number, v51lo: number, v51hi: number, v52: ptr, v53: number, v54: boolean, v55: number, v56: number, v57: number, v58: boolean, v59: number, v60: number, v61: number, v62: boolean, v63: number, v64: number, v65: boolean, v66: boolean, v67: boolean, v68: ptr, v69: ptr, v70: ptr, v71: number, v72lo: number, v72hi: number, v73: ptr, v74: boolean, v75: ptr, v76: number, v77: number, v78lo: number, v78hi: number, v79: ptr, v80: number, v81: boolean, v82: number, v83: number, v84: number, v85: boolean, v86: number, v87: number, v88: number, v89: boolean, v90: number, v91: number, v92: boolean, v93: boolean, v94: number, v95: boolean, v96: ptr, v97: number, v98: ptr, v99: ptr
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			discharge2reg(a0, a1, a2)
			v0 = mread("u32", a1)
			v1 = (v0 == 10)
			if v1 then
				_dispatchPc = 1
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 1 then
			v2 = (a1 + 16)
			v3 = (a1 + 8)
			v4 = mread("u32", v3)
			v5 = (v4 == 4294967295)
			if v5 then
				_dispatchPc = 9
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v6 = mread("u32", v2)
			v7 = (v6 == 4294967295)
			if v7 then
				_dispatchPc = 8
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v8 = mread("ptr", a0)
			v9 = (v8 + 24)
			v10 = mread("ptr", v9)
			v11 = v6
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v12lo, v12hi = v11, bit32.arshift(v11, 31)
			v13 = (v10 + (bit32.bxor(v12lo, 2147483648) - 2147483648) * 4)
			v14 = mread("u32", v13)
			v15 = bit32.rshift(v14, 14)
			v16 = bit32.band((v15 + 4294836225), 4294967295)
			v17 = (v16 == 4294967295)
			v18 = bit32.band((v11 + 1), 4294967295)
			v19 = bit32.band((v18 + v16), 4294967295)
			v20 = (v19 == 4294967295)
			v21 = (if v17 then true else v20)
			if v21 then
				_dispatchPc = 5
			else
				v11 = v19
				_dispatchPc = 4
			end
		elseif _dispatchPc == 5 then
			v22 = (v10 + (bit32.bxor(v12lo, 2147483648) - 2147483648) * 4)
			v23 = bit32.bxor(v11, 4294967295)
			v24 = bit32.band((v4 + v23), 4294967295)
			v25 = bit32.band((v24 + 4294836224), 4294967295)
			v26 = (v25 < 4294705153)
			if v26 then
				_dispatchPc = 6
			else
				v30 = v14
				_dispatchPc = 7
			end
		elseif _dispatchPc == 6 then
			v27 = (a0 + 24)
			v28 = mread("ptr", v27)
			luaX_syntaxerror(v28, _str_1)
			v29 = mread("u32", v22)
			v30 = v29
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v31 = bit32.band(v30, 16383)
			v32 = bit32.band(bit32.lshift(v24, 14), 4294967295)
			v33 = bit32.band((v32 + 2147467264), 4294967295)
			v34 = bit32.bor(v31, v33)
			mwrite("u32", v22, v34)
			_dispatchPc = 9
		elseif _dispatchPc == 8 then
			mwrite("u32", v2, v4)
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v35 = (a1 + 16)
			v36 = mread("u32", v35)
			v37 = (a1 + 20)
			v38 = mread("u32", v37)
			v39 = (v36 == v38)
			if v39 then
				_dispatchPc = 41
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v40 = (v36 == 4294967295)
			if v40 then
				_dispatchPc = 17
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v41 = mread("ptr", a0)
			v42 = (v41 + 24)
			v43 = mread("ptr", v42)
			v44 = v36
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v45lo, v45hi = v44, bit32.arshift(v44, 31)
			v46 = (v43 + (bit32.bxor(v45lo, 2147483648) - 2147483648) * 4)
			v47 = ((bit32.bxor(v44, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v47 then
				_dispatchPc = 13
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 13 then
			v48 = (v46 - 4)
			v49 = mread("u32", v48)
			v50 = bit32.band(v49, 63)
			v51lo, v51hi = v50, 0
			v52 = (luaP_opmodes + (bit32.bxor(v51lo, 2147483648) - 2147483648))
			v53 = mread("u8", v52)
			v54 = ((bit32.bxor(bit32.band(v53, 255), 128) - 128) > (bit32.bxor(bit32.band(255, 255), 128) - 128))
			if v54 then
				_dispatchPc = 14
			else
				v56 = v49
				_dispatchPc = 15
			end
		elseif _dispatchPc == 14 then
			v55 = mread("u32", v46)
			v56 = v55
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v57 = bit32.band(v56, 63)
			v58 = (v57 == 27)
			if v58 then
				_dispatchPc = 16
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 16 then
			v59 = mread("u32", v46)
			v60 = bit32.rshift(v59, 14)
			v61 = bit32.band((v60 + 4294836225), 4294967295)
			v62 = (v61 == 4294967295)
			v63 = bit32.band((v44 + 1), 4294967295)
			v64 = bit32.band((v63 + v61), 4294967295)
			v65 = (v64 == 4294967295)
			v66 = (if v62 then true else v65)
			if v66 then
				_dispatchPc = 17
			else
				v44 = v64
				_dispatchPc = 12
			end
		elseif _dispatchPc == 17 then
			v67 = (v38 == 4294967295)
			if v67 then
				__v[358], __v[360] = 4294967295, 4294967295
				_dispatchPc = 40
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			v68 = mread("ptr", a0)
			v69 = (v68 + 24)
			v70 = mread("ptr", v69)
			v71 = v38
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			v72lo, v72hi = v71, bit32.arshift(v71, 31)
			v73 = (v70 + (bit32.bxor(v72lo, 2147483648) - 2147483648) * 4)
			v74 = ((bit32.bxor(v71, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v74 then
				_dispatchPc = 20
			else
				_dispatchPc = 21
			end
		elseif _dispatchPc == 20 then
			v75 = (v73 - 4)
			v76 = mread("u32", v75)
			v77 = bit32.band(v76, 63)
			v78lo, v78hi = v77, 0
			v79 = (luaP_opmodes + (bit32.bxor(v78lo, 2147483648) - 2147483648))
			v80 = mread("u8", v79)
			v81 = ((bit32.bxor(bit32.band(v80, 255), 128) - 128) > (bit32.bxor(bit32.band(255, 255), 128) - 128))
			if v81 then
				_dispatchPc = 21
			else
				v83 = v76
				_dispatchPc = 22
			end
		elseif _dispatchPc == 21 then
			v82 = mread("u32", v73)
			v83 = v82
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			v84 = bit32.band(v83, 63)
			v85 = (v84 == 27)
			if v85 then
				_dispatchPc = 39
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			v94 = mread("u32", a1)
			v95 = (v94 == 10)
			if v95 then
				__v[262] = 4294967295
				_dispatchPc = 31
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 24 then
			v96 = (a0 + 56)
			v97 = mread("u32", v96)
			mwrite("u32", v96, 4294967295)
			v98 = (a0 + 24)
			v99 = mread("ptr", v98)
			__v[200] = (v99 + 8)
			__v[202] = mread("u32", __v[200])
			__v[204] = luaK_code(a0, 2147450902, __v[202])
			__v[206] = (v97 == 4294967295)
			if __v[206] then
				__v[262] = __v[204]
				_dispatchPc = 31
			else
				_dispatchPc = 25
			end
		elseif _dispatchPc == 25 then
			__v[208] = (__v[204] == 4294967295)
			if __v[208] then
				__v[262] = v97
				_dispatchPc = 31
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 26 then
			__v[210] = mread("ptr", a0)
			__v[212] = (__v[210] + 24)
			__v[214] = mread("ptr", __v[212])
			__v[216] = __v[204]
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			__v[218], __v[219] = __v[216], bit32.arshift(__v[216], 31)
			__v[220] = (__v[214] + (bit32.bxor(__v[218], 2147483648) - 2147483648) * 4)
			__v[222] = mread("u32", __v[220])
			__v[224] = bit32.rshift(__v[222], 14)
			__v[226] = bit32.band((__v[224] + 4294836225), 4294967295)
			__v[228] = (__v[226] == 4294967295)
			__v[230] = bit32.band((__v[216] + 1), 4294967295)
			__v[232] = bit32.band((__v[230] + __v[226]), 4294967295)
			__v[234] = (__v[232] == 4294967295)
			__v[236] = (if __v[228] then true else __v[234])
			if __v[236] then
				_dispatchPc = 28
			else
				__v[216] = __v[232]
				_dispatchPc = 27
			end
		elseif _dispatchPc == 28 then
			__v[238] = (__v[214] + (bit32.bxor(__v[218], 2147483648) - 2147483648) * 4)
			__v[240] = bit32.bxor(__v[216], 4294967295)
			__v[242] = bit32.band((v97 + __v[240]), 4294967295)
			__v[244] = bit32.band((__v[242] + 4294836224), 4294967295)
			__v[246] = (__v[244] < 4294705153)
			if __v[246] then
				_dispatchPc = 29
			else
				__v[252] = __v[222]
				_dispatchPc = 30
			end
		elseif _dispatchPc == 29 then
			__v[248] = mread("ptr", v98)
			luaX_syntaxerror(__v[248], _str_1)
			__v[250] = mread("u32", __v[238])
			__v[252] = __v[250]
			_dispatchPc = 30
		elseif _dispatchPc == 30 then
			__v[254] = bit32.band(__v[252], 16383)
			__v[256] = bit32.band(bit32.lshift(__v[242], 14), 4294967295)
			__v[258] = bit32.band((__v[256] + 2147467264), 4294967295)
			__v[260] = bit32.bor(__v[254], __v[258])
			mwrite("u32", __v[238], __v[260])
			__v[262] = __v[204]
			_dispatchPc = 31
		elseif _dispatchPc == 31 then
			__v[264] = (a0 + 48)
			__v[266] = mread("u32", __v[264])
			__v[268] = (a0 + 52)
			mwrite("u32", __v[268], __v[266])
			__v[270] = bit32.band(bit32.lshift(a2, 6), 4294967295)
			__v[272] = bit32.bor(__v[270], 16386)
			__v[274] = (a0 + 24)
			__v[276] = mread("ptr", __v[274])
			__v[278] = (__v[276] + 8)
			__v[280] = mread("u32", __v[278])
			__v[282] = luaK_code(a0, __v[272], __v[280])
			__v[284] = mread("u32", __v[264])
			mwrite("u32", __v[268], __v[284])
			__v[286] = bit32.bor(__v[270], 8388610)
			__v[288] = mread("ptr", __v[274])
			__v[290] = (__v[288] + 8)
			__v[292] = mread("u32", __v[290])
			__v[294] = luaK_code(a0, __v[286], __v[292])
			__v[296] = mread("u32", __v[264])
			mwrite("u32", __v[268], __v[296])
			__v[298] = (a0 + 56)
			__v[300] = (__v[262] == 4294967295)
			if __v[300] then
				__v[358], __v[360] = __v[294], __v[282]
				_dispatchPc = 40
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 32 then
			__v[302] = mread("u32", __v[298])
			__v[304] = (__v[302] == 4294967295)
			if __v[304] then
				_dispatchPc = 38
			else
				_dispatchPc = 33
			end
		elseif _dispatchPc == 33 then
			__v[306] = mread("ptr", a0)
			__v[308] = (__v[306] + 24)
			__v[310] = mread("ptr", __v[308])
			__v[312] = __v[302]
			_dispatchPc = 34
		elseif _dispatchPc == 34 then
			__v[314], __v[315] = __v[312], bit32.arshift(__v[312], 31)
			__v[316] = (__v[310] + (bit32.bxor(__v[314], 2147483648) - 2147483648) * 4)
			__v[318] = mread("u32", __v[316])
			__v[320] = bit32.rshift(__v[318], 14)
			__v[322] = bit32.band((__v[320] + 4294836225), 4294967295)
			__v[324] = (__v[322] == 4294967295)
			__v[326] = bit32.band((__v[312] + 1), 4294967295)
			__v[328] = bit32.band((__v[326] + __v[322]), 4294967295)
			__v[330] = (__v[328] == 4294967295)
			__v[332] = (if __v[324] then true else __v[330])
			if __v[332] then
				_dispatchPc = 35
			else
				__v[312] = __v[328]
				_dispatchPc = 34
			end
		elseif _dispatchPc == 35 then
			__v[334] = (__v[310] + (bit32.bxor(__v[314], 2147483648) - 2147483648) * 4)
			__v[336] = bit32.bxor(__v[312], 4294967295)
			__v[338] = bit32.band((__v[262] + __v[336]), 4294967295)
			__v[340] = bit32.band((__v[338] + 4294836224), 4294967295)
			__v[342] = (__v[340] < 4294705153)
			if __v[342] then
				_dispatchPc = 36
			else
				__v[348] = __v[318]
				_dispatchPc = 37
			end
		elseif _dispatchPc == 36 then
			__v[344] = mread("ptr", __v[274])
			luaX_syntaxerror(__v[344], _str_1)
			__v[346] = mread("u32", __v[334])
			__v[348] = __v[346]
			_dispatchPc = 37
		elseif _dispatchPc == 37 then
			__v[350] = bit32.band(__v[348], 16383)
			__v[352] = bit32.band(bit32.lshift(__v[338], 14), 4294967295)
			__v[354] = bit32.band((__v[352] + 2147467264), 4294967295)
			__v[356] = bit32.bor(__v[350], __v[354])
			mwrite("u32", __v[334], __v[356])
			__v[358], __v[360] = __v[294], __v[282]
			_dispatchPc = 40
		elseif _dispatchPc == 38 then
			mwrite("u32", __v[298], __v[262])
			__v[358], __v[360] = __v[294], __v[282]
			_dispatchPc = 40
		elseif _dispatchPc == 39 then
			v86 = mread("u32", v73)
			v87 = bit32.rshift(v86, 14)
			v88 = bit32.band((v87 + 4294836225), 4294967295)
			v89 = (v88 == 4294967295)
			v90 = bit32.band((v71 + 1), 4294967295)
			v91 = bit32.band((v90 + v88), 4294967295)
			v92 = (v91 == 4294967295)
			v93 = (if v89 then true else v92)
			if v93 then
				__v[358], __v[360] = 4294967295, 4294967295
				_dispatchPc = 40
			else
				v71 = v91
				_dispatchPc = 19
			end
		elseif _dispatchPc == 40 then
			__v[362] = (a0 + 48)
			__v[364] = mread("u32", __v[362])
			__v[366] = (a0 + 52)
			mwrite("u32", __v[366], __v[364])
			__v[368] = mread("u32", v37)
			patchlistaux(a0, __v[368], __v[364], a2, __v[360])
			__v[370] = mread("u32", v35)
			patchlistaux(a0, __v[370], __v[364], a2, __v[358])
			_dispatchPc = 41
		elseif _dispatchPc == 41 then
			mwrite("u32", v35, 4294967295)
			mwrite("u32", v37, 4294967295)
			__v[372] = (a1 + 8)
			mwrite("u32", __v[372], a2)
			mwrite("u32", a1, 12)
			return
		end
	end
end
_functab[227] = exp2reg
mwrite("u32", _mfunctab + 668, 227)

-- i32 (ptr, ptr)
function luaK_exp2anyreg(a0: ptr, a1: ptr): number
	local v0: number, v1: boolean, v2: ptr, v3: number, v4: ptr, v5: number, v6: boolean, v7: ptr, v8: number, v9: ptr, v10: number, v11: number, v12: boolean, v13: ptr, v14: ptr, v15: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			luaK_dischargevars(a0, a1)
			v0 = mread("u32", a1)
			v1 = (v0 == 12)
			if v1 then
				_dispatchPc = 1
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 1 then
			v2 = (a1 + 16)
			v3 = mread("u32", v2)
			v4 = (a1 + 20)
			v5 = mread("u32", v4)
			v6 = (v3 == v5)
			v7 = (a1 + 8)
			if v6 then
				v14 = v7
				_dispatchPc = 5
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v8 = mread("u32", v7)
			v9 = (a0 + 74)
			v10 = mread("u8", v9)
			v11 = v10
			v12 = ((bit32.bxor(v8, 2147483648) - 2147483648) < (bit32.bxor(v11, 2147483648) - 2147483648))
			if v12 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			exp2reg(a0, a1, v8)
			v14 = v7
			_dispatchPc = 5
		elseif _dispatchPc == 4 then
			luaK_exp2nextreg(a0, a1)
			v13 = (a1 + 8)
			v14 = v13
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v15 = mread("u32", v14)
			return v15
		end
	end
end
_functab[228] = luaK_exp2anyreg
mwrite("u32", _mfunctab + 672, 228)

-- void (ptr, ptr)
function luaK_exp2val(a0: ptr, a1: ptr): unknown
	local v0: ptr, v1: number, v2: ptr, v3: number, v4: boolean, v5: number, v6: boolean, v7: number, v8: number, v9: boolean, v10: ptr, v11: number, v12: ptr, v13: number, v14: number, v15: boolean
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = (a1 + 16)
			v1 = mread("u32", v0)
			v2 = (a1 + 20)
			v3 = mread("u32", v2)
			v4 = (v1 == v3)
			luaK_dischargevars(a0, a1)
			if v4 then
				_dispatchPc = 6
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v5 = mread("u32", a1)
			v6 = (v5 == 12)
			if v6 then
				_dispatchPc = 2
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 2 then
			v7 = mread("u32", v0)
			v8 = mread("u32", v2)
			v9 = (v7 == v8)
			if v9 then
				_dispatchPc = 6
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v10 = (a1 + 8)
			v11 = mread("u32", v10)
			v12 = (a0 + 74)
			v13 = mread("u8", v12)
			v14 = v13
			v15 = ((bit32.bxor(v11, 2147483648) - 2147483648) < (bit32.bxor(v14, 2147483648) - 2147483648))
			if v15 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			exp2reg(a0, a1, v11)
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			luaK_exp2nextreg(a0, a1)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			return
		end
	end
end
_functab[229] = luaK_exp2val
mwrite("u32", _mfunctab + 676, 229)

-- i32 (ptr, ptr)
function luaK_exp2RK(a0: ptr, a1: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6: ptr, v7: number, v8: boolean, v9: number, v10: boolean, v11: number, v12: number, v13: boolean, v14: ptr, v15: number, v16: ptr, v17: number, v18: number, v19: boolean, v20: number, v21: ptr, v22: number, v23: boolean, v24: ptr, v25: ptr, v26: ptr, v27: ptr, v28: number, v29: ptr, v30: number, v31: ptr, v32: number, v33: boolean, v34: number, v35: ptr, v36: number, v37: number, v38: ptr, v39: number, v40: ptr, v41: number, v42: boolean, v43: number, v44: number, v45: boolean, v46: number, v47: number, v48: boolean, v49: ptr, v50: number, v51: ptr, v52: number, v53: number, v54: boolean, v55: ptr, v56: ptr, v57: number, v58: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 16
			_msp += (-_msp) % 8
			v1 = _msp
			_msp += 16
			_msp += (-_msp) % 8
			v2 = _msp
			_msp += 16
			_msp += (-_msp) % 8
			v3 = _msp
			_msp += 16
			v4 = (a1 + 16)
			v5 = mread("u32", v4)
			v6 = (a1 + 20)
			v7 = mread("u32", v6)
			v8 = (v5 == v7)
			luaK_dischargevars(a0, a1)
			if v8 then
				_dispatchPc = 6
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v9 = mread("u32", a1)
			v10 = (v9 == 12)
			if v10 then
				_dispatchPc = 2
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 2 then
			v11 = mread("u32", v4)
			v12 = mread("u32", v6)
			v13 = (v11 == v12)
			if v13 then
				_dispatchPc = 6
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v14 = (a1 + 8)
			v15 = mread("u32", v14)
			v16 = (a0 + 74)
			v17 = mread("u8", v16)
			v18 = v17
			v19 = ((bit32.bxor(v15, 2147483648) - 2147483648) < (bit32.bxor(v18, 2147483648) - 2147483648))
			if v19 then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			exp2reg(a0, a1, v15)
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			luaK_exp2nextreg(a0, a1)
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v20 = mread("u32", a1)
			if v20 == 5 or v20 == 2 or v20 == 3 or v20 == 1 then
				_dispatchPc = 9
			elseif v20 == 4 then
				_dispatchPc = 7
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 7 then
			v40 = (a1 + 8)
			v41 = mread("u32", v40)
			v42 = ((bit32.bxor(v41, 2147483648) - 2147483648) < (bit32.bxor(256, 2147483648) - 2147483648))
			if v42 then
				_dispatchPc = 8
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 8 then
			v43 = bit32.bor(v41, 256)
			v58 = v43
			_dispatchPc = 21
		elseif _dispatchPc == 9 then
			v21 = (a0 + 64)
			v22 = mread("u32", v21)
			v23 = ((bit32.bxor(v22, 2147483648) - 2147483648) < (bit32.bxor(256, 2147483648) - 2147483648))
			if v23 then
				_dispatchPc = 10
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 10 then
			if v20 == 1 then
				_dispatchPc = 12
			elseif v20 == 5 then
				_dispatchPc = 11
			else
				_dispatchPc = 13
			end
		elseif _dispatchPc == 11 then
			v29 = (a1 + 8)
			v30 = mread("f64", v29)
			llvm_lifetime_start_p0(v1)
			mwrite("f64", v1, v30)
			v31 = (v1 + 8)
			mwrite("u32", v31, 3)
			v32 = addk(a0, v1, v1)
			llvm_lifetime_end_p0(v1)
			v37 = v32
			_dispatchPc = 14
		elseif _dispatchPc == 12 then
			llvm_lifetime_start_p0(v2)
			llvm_lifetime_start_p0(v3)
			v24 = (v3 + 8)
			mwrite("u32", v24, 0)
			v25 = (a0 + 8)
			v26 = mread("ptr", v25)
			mwrite("ptr", v2, v26)
			v27 = (v2 + 8)
			mwrite("u32", v27, 5)
			v28 = addk(a0, v2, v3)
			llvm_lifetime_end_p0(v3)
			llvm_lifetime_end_p0(v2)
			v37 = v28
			_dispatchPc = 14
		elseif _dispatchPc == 13 then
			v33 = (v20 == 2)
			v34 = (v33 and 1 or 0)
			llvm_lifetime_start_p0(v0)
			mwrite("u32", v0, v34)
			v35 = (v0 + 8)
			mwrite("u32", v35, 1)
			v36 = addk(a0, v0, v0)
			llvm_lifetime_end_p0(v0)
			v37 = v36
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			v38 = (a1 + 8)
			mwrite("u32", v38, v37)
			mwrite("u32", a1, 4)
			v39 = bit32.bor(v37, 256)
			v58 = v39
			_dispatchPc = 21
		elseif _dispatchPc == 15 then
			luaK_dischargevars(a0, a1)
			v44 = mread("u32", a1)
			v45 = (v44 == 12)
			if v45 then
				_dispatchPc = 16
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 16 then
			v46 = mread("u32", v4)
			v47 = mread("u32", v6)
			v48 = (v46 == v47)
			v49 = (a1 + 8)
			if v48 then
				v56 = v49
				_dispatchPc = 20
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			v50 = mread("u32", v49)
			v51 = (a0 + 74)
			v52 = mread("u8", v51)
			v53 = v52
			v54 = ((bit32.bxor(v50, 2147483648) - 2147483648) < (bit32.bxor(v53, 2147483648) - 2147483648))
			if v54 then
				_dispatchPc = 19
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			exp2reg(a0, a1, v50)
			v56 = v49
			_dispatchPc = 20
		elseif _dispatchPc == 19 then
			luaK_exp2nextreg(a0, a1)
			v55 = (a1 + 8)
			v56 = v55
			_dispatchPc = 20
		elseif _dispatchPc == 20 then
			v57 = mread("u32", v56)
			v58 = v57
			_dispatchPc = 21
		elseif _dispatchPc == 21 then
			return v58
		end
	end
end
_functab[230] = luaK_exp2RK
mwrite("u32", _mfunctab + 680, 230)

-- void (ptr, ptr, ptr)
function luaK_storevar(a0: ptr, a1: ptr, a2: ptr): unknown
	local v0: number, v1: number, v2: boolean, v3: ptr, v4: number, v5: number, v6: boolean, v7: ptr, v8: number, v9: number, v10: boolean, v11: ptr, v12: number, v13: number, v14: ptr, v15: number, v16: number, v17: boolean, v18: ptr, v19: number, v20: ptr, v21: number, v22: boolean, v23: ptr, v24: number, v25: ptr, v26: number, v27: number, v28: boolean, v29: ptr, v30: ptr, v31: number, v32: ptr, v33: number, v34: number, v35: number, v36: number, v37: number, v38: number, v39: boolean, v40: ptr, v41: number, v42: ptr, v43: number, v44: boolean, v45: ptr, v46: number, v47: ptr, v48: number, v49: number, v50: boolean, v51: ptr, v52: ptr, v53: number, v54: ptr, v55: number, v56: number, v57: number, v58: number, v59: number, v60: number, v61: ptr, v62: number, v63: ptr, v64: number, v65: number, v66: number, v67: number, v68: number, v69: number, v70: number, v71: number, v72: ptr, v73: ptr, v74: ptr, v75: number, v76: number, v77: number, v78: boolean, v79: ptr, v80: number, v81: number, v82: boolean, v83: ptr, v84: number, v85: number, v86: boolean, v87: ptr, v88: number, v89: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = mread("u32", a1)
			if v0 == 6 then
				_dispatchPc = 15
			elseif v0 == 7 then
				_dispatchPc = 8
			elseif v0 == 8 then
				_dispatchPc = 2
			elseif v0 == 9 then
				_dispatchPc = 1
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 1 then
			v60 = luaK_exp2RK(a0, a2)
			v61 = (a1 + 8)
			v62 = mread("u32", v61)
			v63 = (a1 + 12)
			v64 = mread("u32", v63)
			v65 = bit32.band(bit32.lshift(v62, 6), 4294967295)
			v66 = bit32.band(bit32.lshift(v64, 23), 4294967295)
			v67 = bit32.band(bit32.lshift(v60, 14), 4294967295)
			v68 = bit32.bor(v67, v65)
			v69 = bit32.bor(v68, v66)
			v70 = bit32.bor(v69, 9)
			v71 = v70
			_dispatchPc = 14
		elseif _dispatchPc == 2 then
			luaK_dischargevars(a0, a2)
			v38 = mread("u32", a2)
			v39 = (v38 == 12)
			if v39 then
				_dispatchPc = 3
			else
				_dispatchPc = 6
			end
		elseif _dispatchPc == 3 then
			v40 = (a2 + 16)
			v41 = mread("u32", v40)
			v42 = (a2 + 20)
			v43 = mread("u32", v42)
			v44 = (v41 == v43)
			v45 = (a2 + 8)
			if v44 then
				v52 = v45
				_dispatchPc = 7
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v46 = mread("u32", v45)
			v47 = (a0 + 74)
			v48 = mread("u8", v47)
			v49 = v48
			v50 = ((bit32.bxor(v46, 2147483648) - 2147483648) < (bit32.bxor(v49, 2147483648) - 2147483648))
			if v50 then
				_dispatchPc = 6
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 5 then
			exp2reg(a0, a2, v46)
			v52 = v45
			_dispatchPc = 7
		elseif _dispatchPc == 6 then
			luaK_exp2nextreg(a0, a2)
			v51 = (a2 + 8)
			v52 = v51
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			v53 = mread("u32", v52)
			v54 = (a1 + 8)
			v55 = mread("u32", v54)
			v56 = bit32.band(bit32.lshift(v53, 6), 4294967295)
			v57 = bit32.band(bit32.lshift(v55, 14), 4294967295)
			v58 = bit32.bor(v56, v57)
			v59 = bit32.bor(v58, 7)
			v71 = v59
			_dispatchPc = 14
		elseif _dispatchPc == 8 then
			luaK_dischargevars(a0, a2)
			v16 = mread("u32", a2)
			v17 = (v16 == 12)
			if v17 then
				_dispatchPc = 9
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 9 then
			v18 = (a2 + 16)
			v19 = mread("u32", v18)
			v20 = (a2 + 20)
			v21 = mread("u32", v20)
			v22 = (v19 == v21)
			v23 = (a2 + 8)
			if v22 then
				v30 = v23
				_dispatchPc = 13
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v24 = mread("u32", v23)
			v25 = (a0 + 74)
			v26 = mread("u8", v25)
			v27 = v26
			v28 = ((bit32.bxor(v24, 2147483648) - 2147483648) < (bit32.bxor(v27, 2147483648) - 2147483648))
			if v28 then
				_dispatchPc = 12
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			exp2reg(a0, a2, v24)
			v30 = v23
			_dispatchPc = 13
		elseif _dispatchPc == 12 then
			luaK_exp2nextreg(a0, a2)
			v29 = (a2 + 8)
			v30 = v29
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			v31 = mread("u32", v30)
			v32 = (a1 + 8)
			v33 = mread("u32", v32)
			v34 = bit32.band(bit32.lshift(v31, 6), 4294967295)
			v35 = bit32.band(bit32.lshift(v33, 23), 4294967295)
			v36 = bit32.bor(v34, v35)
			v37 = bit32.bor(v36, 8)
			v71 = v37
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			v72 = (a0 + 24)
			v73 = mread("ptr", v72)
			v74 = (v73 + 8)
			v75 = mread("u32", v74)
			v76 = luaK_code(a0, v71, v75)
			_dispatchPc = 20
		elseif _dispatchPc == 15 then
			v1 = mread("u32", a2)
			v2 = (v1 == 12)
			if v2 then
				_dispatchPc = 16
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 16 then
			v3 = (a2 + 8)
			v4 = mread("u32", v3)
			v5 = bit32.band(v4, 256)
			v6 = (v5 == 0)
			if v6 then
				_dispatchPc = 17
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 17 then
			v7 = (a0 + 74)
			v8 = mread("u8", v7)
			v9 = v8
			v10 = ((bit32.bxor(v4, 2147483648) - 2147483648) < (bit32.bxor(v9, 2147483648) - 2147483648))
			if v10 then
				_dispatchPc = 19
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			v11 = (a0 + 60)
			v12 = mread("u32", v11)
			v13 = bit32.band((v12 + 4294967295), 4294967295)
			mwrite("u32", v11, v13)
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			v14 = (a1 + 8)
			v15 = mread("u32", v14)
			exp2reg(a0, a2, v15)
			_dispatchPc = 24
		elseif _dispatchPc == 20 then
			v77 = mread("u32", a2)
			v78 = (v77 == 12)
			if v78 then
				_dispatchPc = 21
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 21 then
			v79 = (a2 + 8)
			v80 = mread("u32", v79)
			v81 = bit32.band(v80, 256)
			v82 = (v81 == 0)
			if v82 then
				_dispatchPc = 22
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 22 then
			v83 = (a0 + 74)
			v84 = mread("u8", v83)
			v85 = v84
			v86 = ((bit32.bxor(v80, 2147483648) - 2147483648) < (bit32.bxor(v85, 2147483648) - 2147483648))
			if v86 then
				_dispatchPc = 24
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			v87 = (a0 + 60)
			v88 = mread("u32", v87)
			v89 = bit32.band((v88 + 4294967295), 4294967295)
			mwrite("u32", v87, v89)
			_dispatchPc = 24
		elseif _dispatchPc == 24 then
			return
		end
	end
end
_functab[231] = luaK_storevar
mwrite("u32", _mfunctab + 684, 231)

-- void (ptr, ptr, ptr)
function luaK_self(a0: ptr, a1: ptr, a2: ptr): unknown
	local v0: number, v1: boolean, v2: ptr, v3: number, v4: ptr, v5: number, v6: boolean, v7: ptr, v8: number, v9: ptr, v10: number, v11: number, v12: boolean, v13: number, v14: boolean, v15: ptr, v16: number, v17: number, v18: boolean, v19: ptr, v20: number, v21: number, v22: boolean, v23: ptr, v24: number, v25: number, v26: ptr, v27: number, v28: number, v29: ptr, v30: ptr, v31: number, v32: number, v33: boolean, v34: boolean, v35: ptr, v36: ptr, v37: ptr, v38: number, v39: number, v40: number, v41: ptr, v42: number, v43: ptr, v44: number, v45: ptr, v46: number, v47: number, v48: number, v49: number, v50: number, v51: number, v52: number, v53: number, v54: ptr, v55: ptr, v56: ptr, v57: number, v58: number, v59: number, v60: boolean, v61: ptr, v62: number, v63: number, v64: boolean, v65: ptr, v66: number, v67: number, v68: boolean, v69: number, v70: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			luaK_dischargevars(a0, a1)
			v0 = mread("u32", a1)
			v1 = (v0 == 12)
			if v1 then
				_dispatchPc = 1
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 1 then
			v2 = (a1 + 16)
			v3 = mread("u32", v2)
			v4 = (a1 + 20)
			v5 = mread("u32", v4)
			v6 = (v3 == v5)
			if v6 then
				_dispatchPc = 5
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v7 = (a1 + 8)
			v8 = mread("u32", v7)
			v9 = (a0 + 74)
			v10 = mread("u8", v9)
			v11 = v10
			v12 = ((bit32.bxor(v8, 2147483648) - 2147483648) < (bit32.bxor(v11, 2147483648) - 2147483648))
			if v12 then
				_dispatchPc = 4
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			exp2reg(a0, a1, v8)
			_dispatchPc = 5
		elseif _dispatchPc == 4 then
			luaK_exp2nextreg(a0, a1)
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v13 = mread("u32", a1)
			v14 = (v13 == 12)
			if v14 then
				_dispatchPc = 6
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 6 then
			v15 = (a1 + 8)
			v16 = mread("u32", v15)
			v17 = bit32.band(v16, 256)
			v18 = (v17 == 0)
			if v18 then
				_dispatchPc = 7
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 7 then
			v19 = (a0 + 74)
			v20 = mread("u8", v19)
			v21 = v20
			v22 = ((bit32.bxor(v16, 2147483648) - 2147483648) < (bit32.bxor(v21, 2147483648) - 2147483648))
			if v22 then
				_dispatchPc = 9
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v23 = (a0 + 60)
			v24 = mread("u32", v23)
			v25 = bit32.band((v24 + 4294967295), 4294967295)
			mwrite("u32", v23, v25)
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v26 = (a0 + 60)
			v27 = mread("u32", v26)
			v28 = bit32.band((v27 + 2), 4294967295)
			v29 = mread("ptr", a0)
			v30 = (v29 + 115)
			v31 = mread("u8", v30)
			v32 = v31
			v33 = ((bit32.bxor(v28, 2147483648) - 2147483648) > (bit32.bxor(v32, 2147483648) - 2147483648))
			if v33 then
				_dispatchPc = 10
			else
				v44 = v28
				_dispatchPc = 13
			end
		elseif _dispatchPc == 10 then
			v34 = ((bit32.bxor(v27, 2147483648) - 2147483648) > (bit32.bxor(247, 2147483648) - 2147483648))
			if v34 then
				_dispatchPc = 11
			else
				v40, v41 = v28, v29
				_dispatchPc = 12
			end
		elseif _dispatchPc == 11 then
			v35 = (a0 + 24)
			v36 = mread("ptr", v35)
			luaX_syntaxerror(v36, _str)
			v37 = mread("ptr", a0)
			v38 = mread("u32", v26)
			v39 = bit32.band((v38 + 2), 4294967295)
			v40, v41 = v39, v37
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v42 = bit32.band(v28, 255)
			v43 = (v41 + 115)
			mwrite("u8", v43, v42)
			v44 = v40
			_dispatchPc = 13
		elseif _dispatchPc == 13 then
			mwrite("u32", v26, v44)
			v45 = (a1 + 8)
			v46 = mread("u32", v45)
			v47 = luaK_exp2RK(a0, a2)
			v48 = bit32.band(bit32.lshift(v27, 6), 4294967295)
			v49 = bit32.band(bit32.lshift(v46, 23), 4294967295)
			v50 = bit32.band(bit32.lshift(v47, 14), 4294967295)
			v51 = bit32.bor(v48, v49)
			v52 = bit32.bor(v51, v50)
			v53 = bit32.bor(v52, 11)
			v54 = (a0 + 24)
			v55 = mread("ptr", v54)
			v56 = (v55 + 8)
			v57 = mread("u32", v56)
			v58 = luaK_code(a0, v53, v57)
			v59 = mread("u32", a2)
			v60 = (v59 == 12)
			if v60 then
				_dispatchPc = 14
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 14 then
			v61 = (a2 + 8)
			v62 = mread("u32", v61)
			v63 = bit32.band(v62, 256)
			v64 = (v63 == 0)
			if v64 then
				_dispatchPc = 15
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 15 then
			v65 = (a0 + 74)
			v66 = mread("u8", v65)
			v67 = v66
			v68 = ((bit32.bxor(v62, 2147483648) - 2147483648) < (bit32.bxor(v67, 2147483648) - 2147483648))
			if v68 then
				_dispatchPc = 17
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v69 = mread("u32", v26)
			v70 = bit32.band((v69 + 4294967295), 4294967295)
			mwrite("u32", v26, v70)
			_dispatchPc = 17
		elseif _dispatchPc == 17 then
			mwrite("u32", v45, v27)
			mwrite("u32", a1, 12)
			return
		end
	end
end
_functab[232] = luaK_self
mwrite("u32", _mfunctab + 688, 232)

-- void (ptr, ptr)
function luaK_goiftrue(a0: ptr, a1: ptr): unknown
	local v0: number, v1: ptr, v2: number, v3: ptr, v4: ptr, v5: ptr, v6lo: number, v6hi: number, v7: ptr, v8: boolean, v9: ptr, v10: number, v11: number, v12lo: number, v12hi: number, v13: ptr, v14: number, v15: boolean, v16: number, v17: number, v18: ptr, v19: number, v20: number, v21: boolean, v22: number, v23: number, v24: number, v25: number, v26: number, v27: ptr, v28: boolean, v29: number, v30: boolean, v31: ptr, v32: ptr, v33: ptr, v34: number, v35lo: number, v35hi: number, v36: ptr, v37: number, v38: number, v39: number, v40: boolean, v41: number, v42: number, v43: boolean, v44: boolean, v45: ptr, v46: number, v47: number, v48: number, v49: boolean, v50: ptr, v51: ptr, v52: number, v53: number, v54: number, v55: number, v56: number, v57: number, v58: ptr, v59: number, v60: ptr, v61: number, v62: ptr, v63: ptr, v64: boolean, v65: number, v66: boolean, v67: ptr, v68: ptr, v69: ptr, v70: number, v71lo: number, v71hi: number, v72: ptr, v73: number, v74: number, v75: number, v76: boolean, v77: number, v78: number, v79: boolean, v80: boolean, v81: ptr, v82: number, v83: number, v84: number, v85: boolean, v86: ptr, v87: ptr, v88: number, v89: number, v90: number, v91: number, v92: number, v93: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			luaK_dischargevars(a0, a1)
			v0 = mread("u32", a1)
			if v0 == 4 or v0 == 5 or v0 == 2 then
				_dispatchPc = 14
			elseif v0 == 10 then
				_dispatchPc = 1
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 1 then
			v1 = (a1 + 8)
			v2 = mread("u32", v1)
			v3 = mread("ptr", a0)
			v4 = (v3 + 24)
			v5 = mread("ptr", v4)
			v6lo, v6hi = v2, bit32.arshift(v2, 31)
			v7 = (v5 + (bit32.bxor(v6lo, 2147483648) - 2147483648) * 4)
			v8 = ((bit32.bxor(v2, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v8 then
				_dispatchPc = 2
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v9 = (v7 - 4)
			v10 = mread("u32", v9)
			v11 = bit32.band(v10, 63)
			v12lo, v12hi = v11, 0
			v13 = (luaP_opmodes + (bit32.bxor(v12lo, 2147483648) - 2147483648))
			v14 = mread("u8", v13)
			v15 = ((bit32.bxor(bit32.band(v14, 255), 128) - 128) > (bit32.bxor(bit32.band(255, 255), 128) - 128))
			if v15 then
				_dispatchPc = 3
			else
				v17, v18 = v10, v9
				_dispatchPc = 4
			end
		elseif _dispatchPc == 3 then
			v16 = mread("u32", v7)
			v17, v18 = v16, v7
			_dispatchPc = 4
		elseif _dispatchPc == 4 then
			v19 = bit32.band(v17, 4294950975)
			v20 = bit32.band(v17, 16320)
			v21 = (v20 == 0)
			v22 = (if v21 then 64 else 0)
			v23 = bit32.bor(v22, v19)
			mwrite("u32", v18, v23)
			v24 = mread("u32", v1)
			v26 = v24
			_dispatchPc = 6
		elseif _dispatchPc == 5 then
			v25 = jumponcond(a0, a1, 0)
			v26 = v25
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v27 = (a1 + 20)
			v28 = (v26 == 4294967295)
			if v28 then
				_dispatchPc = 14
			else
				_dispatchPc = 7
			end
		elseif _dispatchPc == 7 then
			v29 = mread("u32", v27)
			v30 = (v29 == 4294967295)
			if v30 then
				_dispatchPc = 13
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v31 = mread("ptr", a0)
			v32 = (v31 + 24)
			v33 = mread("ptr", v32)
			v34 = v29
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v35lo, v35hi = v34, bit32.arshift(v34, 31)
			v36 = (v33 + (bit32.bxor(v35lo, 2147483648) - 2147483648) * 4)
			v37 = mread("u32", v36)
			v38 = bit32.rshift(v37, 14)
			v39 = bit32.band((v38 + 4294836225), 4294967295)
			v40 = (v39 == 4294967295)
			v41 = bit32.band((v34 + 1), 4294967295)
			v42 = bit32.band((v41 + v39), 4294967295)
			v43 = (v42 == 4294967295)
			v44 = (if v40 then true else v43)
			if v44 then
				_dispatchPc = 10
			else
				v34 = v42
				_dispatchPc = 9
			end
		elseif _dispatchPc == 10 then
			v45 = (v33 + (bit32.bxor(v35lo, 2147483648) - 2147483648) * 4)
			v46 = bit32.bxor(v34, 4294967295)
			v47 = bit32.band((v26 + v46), 4294967295)
			v48 = bit32.band((v47 + 4294836224), 4294967295)
			v49 = (v48 < 4294705153)
			if v49 then
				_dispatchPc = 11
			else
				v53 = v37
				_dispatchPc = 12
			end
		elseif _dispatchPc == 11 then
			v50 = (a0 + 24)
			v51 = mread("ptr", v50)
			luaX_syntaxerror(v51, _str_1)
			v52 = mread("u32", v45)
			v53 = v52
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v54 = bit32.band(v53, 16383)
			v55 = bit32.band(bit32.lshift(v47, 14), 4294967295)
			v56 = bit32.band((v55 + 2147467264), 4294967295)
			v57 = bit32.bor(v54, v56)
			mwrite("u32", v45, v57)
			_dispatchPc = 14
		elseif _dispatchPc == 13 then
			mwrite("u32", v27, v26)
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			v58 = (a1 + 16)
			v59 = mread("u32", v58)
			v60 = (a0 + 48)
			v61 = mread("u32", v60)
			v62 = (a0 + 52)
			mwrite("u32", v62, v61)
			v63 = (a0 + 56)
			v64 = (v59 == 4294967295)
			if v64 then
				_dispatchPc = 22
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 15 then
			v65 = mread("u32", v63)
			v66 = (v65 == 4294967295)
			if v66 then
				_dispatchPc = 21
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 16 then
			v67 = mread("ptr", a0)
			v68 = (v67 + 24)
			v69 = mread("ptr", v68)
			v70 = v65
			_dispatchPc = 17
		elseif _dispatchPc == 17 then
			v71lo, v71hi = v70, bit32.arshift(v70, 31)
			v72 = (v69 + (bit32.bxor(v71lo, 2147483648) - 2147483648) * 4)
			v73 = mread("u32", v72)
			v74 = bit32.rshift(v73, 14)
			v75 = bit32.band((v74 + 4294836225), 4294967295)
			v76 = (v75 == 4294967295)
			v77 = bit32.band((v70 + 1), 4294967295)
			v78 = bit32.band((v77 + v75), 4294967295)
			v79 = (v78 == 4294967295)
			v80 = (if v76 then true else v79)
			if v80 then
				_dispatchPc = 18
			else
				v70 = v78
				_dispatchPc = 17
			end
		elseif _dispatchPc == 18 then
			v81 = (v69 + (bit32.bxor(v71lo, 2147483648) - 2147483648) * 4)
			v82 = bit32.bxor(v70, 4294967295)
			v83 = bit32.band((v59 + v82), 4294967295)
			v84 = bit32.band((v83 + 4294836224), 4294967295)
			v85 = (v84 < 4294705153)
			if v85 then
				_dispatchPc = 19
			else
				v89 = v73
				_dispatchPc = 20
			end
		elseif _dispatchPc == 19 then
			v86 = (a0 + 24)
			v87 = mread("ptr", v86)
			luaX_syntaxerror(v87, _str_1)
			v88 = mread("u32", v81)
			v89 = v88
			_dispatchPc = 20
		elseif _dispatchPc == 20 then
			v90 = bit32.band(v89, 16383)
			v91 = bit32.band(bit32.lshift(v83, 14), 4294967295)
			v92 = bit32.band((v91 + 2147467264), 4294967295)
			v93 = bit32.bor(v90, v92)
			mwrite("u32", v81, v93)
			_dispatchPc = 22
		elseif _dispatchPc == 21 then
			mwrite("u32", v63, v59)
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			mwrite("u32", v58, 4294967295)
			return
		end
	end
end
_functab[233] = luaK_goiftrue
mwrite("u32", _mfunctab + 692, 233)

-- i32 (ptr, ptr, i32)
function jumponcond(a0: ptr, a1: ptr, a2: number): number
	local v0: number, v1: ptr, v2: ptr, v3: ptr, v4: ptr, v5: number, v6lo: number, v6hi: number, v7: ptr, v8: number, v9: number, v10: boolean, v11: ptr, v12: number, v13: number, v14: number, v15: number, v16: number, v17: ptr, v18: number, v19: number, v20: ptr, v21: ptr, v22: number, v23: number, v24: boolean, v25: boolean, v26: ptr, v27: ptr, v28: ptr, v29: number, v30: number, v31: number, v32: ptr, v33: number, v34: ptr, v35: number, v36: number, v37: number, v38: boolean, v39: ptr, v40: number, v41: number, v42: boolean, v43: ptr, v44: number, v45: number, v46: boolean, v47: ptr, v48: number, v49: number, v50: ptr, v51: number, v52: number, v53: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = mread("u32", a1)
			if v0 == 11 then
				_dispatchPc = 1
			elseif v0 == 12 then
				_dispatchPc = 8
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 1 then
			v1 = mread("ptr", a0)
			v2 = (v1 + 24)
			v3 = mread("ptr", v2)
			v4 = (a1 + 8)
			v5 = mread("u32", v4)
			v6lo, v6hi = v5, bit32.arshift(v5, 31)
			v7 = (v3 + (bit32.bxor(v6lo, 2147483648) - 2147483648) * 4)
			v8 = mread("u32", v7)
			v9 = bit32.band(v8, 63)
			v10 = (v9 == 19)
			if v10 then
				_dispatchPc = 2
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 2 then
			v11 = (a0 + 48)
			v12 = mread("u32", v11)
			v13 = bit32.band((v12 + 4294967295), 4294967295)
			mwrite("u32", v11, v13)
			v14 = bit32.rshift(v8, 23)
			v15 = bit32.bxor(a2, 1)
			v16 = condjump(a0, 26, v14, 0, v15)
			v53 = v16
			_dispatchPc = 12
		elseif _dispatchPc == 3 then
			v17 = (a0 + 60)
			v18 = mread("u32", v17)
			v19 = bit32.band((v18 + 1), 4294967295)
			v20 = mread("ptr", a0)
			v21 = (v20 + 115)
			v22 = mread("u8", v21)
			v23 = v22
			v24 = ((bit32.bxor(v18, 2147483648) - 2147483648) < (bit32.bxor(v23, 2147483648) - 2147483648))
			if v24 then
				v35 = v19
				_dispatchPc = 7
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v25 = (v18 > 248)
			if v25 then
				_dispatchPc = 5
			else
				v31, v32 = v19, v20
				_dispatchPc = 6
			end
		elseif _dispatchPc == 5 then
			v26 = (a0 + 24)
			v27 = mread("ptr", v26)
			luaX_syntaxerror(v27, _str)
			v28 = mread("ptr", a0)
			v29 = mread("u32", v17)
			v30 = bit32.band((v29 + 1), 4294967295)
			v31, v32 = v30, v28
			_dispatchPc = 6
		elseif _dispatchPc == 6 then
			v33 = bit32.band(v19, 255)
			v34 = (v32 + 115)
			mwrite("u8", v34, v33)
			v35 = v31
			_dispatchPc = 7
		elseif _dispatchPc == 7 then
			mwrite("u32", v17, v35)
			v36 = bit32.band((v35 + 4294967295), 4294967295)
			discharge2reg(a0, a1, v36)
			v37 = mread("u32", a1)
			v38 = (v37 == 12)
			if v38 then
				_dispatchPc = 8
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 8 then
			v39 = (a1 + 8)
			v40 = mread("u32", v39)
			v41 = bit32.band(v40, 256)
			v42 = (v41 == 0)
			if v42 then
				_dispatchPc = 9
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 9 then
			v43 = (a0 + 74)
			v44 = mread("u8", v43)
			v45 = v44
			v46 = ((bit32.bxor(v40, 2147483648) - 2147483648) < (bit32.bxor(v45, 2147483648) - 2147483648))
			if v46 then
				_dispatchPc = 11
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v47 = (a0 + 60)
			v48 = mread("u32", v47)
			v49 = bit32.band((v48 + 4294967295), 4294967295)
			mwrite("u32", v47, v49)
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			v50 = (a1 + 8)
			v51 = mread("u32", v50)
			v52 = condjump(a0, 27, 255, v51, a2)
			v53 = v52
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			return v53
		end
	end
end
_functab[234] = jumponcond
mwrite("u32", _mfunctab + 696, 234)

-- void (ptr, ptr, ptr)
function luaK_indexed(a0: ptr, a1: ptr, a2: ptr): unknown
	local v0: number, v1: ptr
	v0 = luaK_exp2RK(a0, a2)
	v1 = (a1 + 12)
	mwrite("u32", v1, v0)
	mwrite("u32", a1, 9)
	return
end
_functab[235] = luaK_indexed
mwrite("u32", _mfunctab + 700, 235)

-- void (ptr, i32, ptr)
function luaK_prefix(a0: ptr, a1: number, a2: ptr): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5: boolean, v6: ptr, v7: number, v8: boolean, v9: ptr, v10: number, v11: boolean, v12: number, v13: boolean, v14: ptr, v15: number, v16: ptr, v17: number, v18: boolean, v19: ptr, v20: number, v21: ptr, v22: number, v23: number, v24: boolean, v25: number, v26: ptr, v27: number, v28: ptr, v29: ptr, v30: ptr, v31lo: number, v31hi: number, v32: ptr, v33: boolean, v34: ptr, v35: number, v36: number, v37lo: number, v37hi: number, v38: ptr, v39: number, v40: boolean, v41: number, v42: number, v43: ptr, v44: number, v45: number, v46: boolean, v47: number, v48: number, v49: ptr, v50: number, v51: number, v52: ptr, v53: ptr, v54: number, v55: number, v56: boolean, v57: boolean, v58: ptr, v59: ptr, v60: ptr, v61: number, v62: number, v63: number, v64: ptr, v65: number, v66: ptr, v67: number, v68: number, v69: number, v70: boolean, v71: ptr, v72: number, v73: number, v74: boolean, v75: ptr, v76: number, v77: number, v78: boolean, v79: ptr, v80: number, v81: number, v82: ptr, v83: number, v84: number, v85: number, v86: ptr, v87: ptr, v88: ptr, v89: number, v90: number, v91: ptr, v92: number, v93: ptr, v94: number, v95: boolean, v96: ptr, v97: ptr, v98: ptr, v99: number
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 24
			llvm_lifetime_start_p0(v0)
			v1 = (v0 + 20)
			mwrite("u32", v1, 4294967295)
			v2 = (v0 + 16)
			mwrite("u32", v2, 4294967295)
			mwrite("u32", v0, 5)
			v3 = (v0 + 8)
			mwrite("f64", v3, 0.0)
			if a1 == 0 then
				_dispatchPc = 39
			elseif a1 == 1 then
				_dispatchPc = 6
			elseif a1 == 2 then
				_dispatchPc = 1
			else
				_dispatchPc = 48
			end
		elseif _dispatchPc == 1 then
			luaK_dischargevars(a0, a2)
			__v[322] = mread("u32", a2)
			__v[324] = (__v[322] == 12)
			if __v[324] then
				_dispatchPc = 2
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 2 then
			__v[326] = (a2 + 16)
			__v[328] = mread("u32", __v[326])
			__v[330] = (a2 + 20)
			__v[332] = mread("u32", __v[330])
			__v[334] = (__v[328] == __v[332])
			if __v[334] then
				__v[348] = 20
				_dispatchPc = 47
			else
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			__v[336] = (a2 + 8)
			__v[338] = mread("u32", __v[336])
			__v[340] = (a0 + 74)
			__v[342] = mread("u8", __v[340])
			__v[344] = __v[342]
			__v[346] = ((bit32.bxor(__v[338], 2147483648) - 2147483648) < (bit32.bxor(__v[344], 2147483648) - 2147483648))
			if __v[346] then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			exp2reg(a0, a2, __v[338])
			__v[348] = 20
			_dispatchPc = 47
		elseif _dispatchPc == 5 then
			luaK_exp2nextreg(a0, a2)
			__v[348] = 20
			_dispatchPc = 47
		elseif _dispatchPc == 6 then
			luaK_dischargevars(a0, a2)
			v25 = mread("u32", a2)
			if v25 == 1 or v25 == 3 then
				_dispatchPc = 21
			elseif v25 == 4 or v25 == 5 or v25 == 2 then
				_dispatchPc = 20
			elseif v25 == 10 then
				_dispatchPc = 16
			elseif v25 == 12 then
				_dispatchPc = 12
			elseif v25 == 11 then
				_dispatchPc = 7
			else
				_dispatchPc = 22
			end
		elseif _dispatchPc == 7 then
			v49 = (a0 + 60)
			v50 = mread("u32", v49)
			v51 = bit32.band((v50 + 1), 4294967295)
			v52 = mread("ptr", a0)
			v53 = (v52 + 115)
			v54 = mread("u8", v53)
			v55 = v54
			v56 = ((bit32.bxor(v50, 2147483648) - 2147483648) < (bit32.bxor(v55, 2147483648) - 2147483648))
			if v56 then
				v67 = v51
				_dispatchPc = 11
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			v57 = (v50 > 248)
			if v57 then
				_dispatchPc = 9
			else
				v63, v64 = v51, v52
				_dispatchPc = 10
			end
		elseif _dispatchPc == 9 then
			v58 = (a0 + 24)
			v59 = mread("ptr", v58)
			luaX_syntaxerror(v59, _str)
			v60 = mread("ptr", a0)
			v61 = mread("u32", v49)
			v62 = bit32.band((v61 + 1), 4294967295)
			v63, v64 = v62, v60
			_dispatchPc = 10
		elseif _dispatchPc == 10 then
			v65 = bit32.band(v51, 255)
			v66 = (v64 + 115)
			mwrite("u8", v66, v65)
			v67 = v63
			_dispatchPc = 11
		elseif _dispatchPc == 11 then
			mwrite("u32", v49, v67)
			v68 = bit32.band((v67 + 4294967295), 4294967295)
			discharge2reg(a0, a2, v68)
			v69 = mread("u32", a2)
			v70 = (v69 == 12)
			if v70 then
				_dispatchPc = 12
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 12 then
			v71 = (a2 + 8)
			v72 = mread("u32", v71)
			v73 = bit32.band(v72, 256)
			v74 = (v73 == 0)
			if v74 then
				_dispatchPc = 13
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 13 then
			v75 = (a0 + 74)
			v76 = mread("u8", v75)
			v77 = v76
			v78 = ((bit32.bxor(v72, 2147483648) - 2147483648) < (bit32.bxor(v77, 2147483648) - 2147483648))
			if v78 then
				_dispatchPc = 15
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 14 then
			v79 = (a0 + 60)
			v80 = mread("u32", v79)
			v81 = bit32.band((v80 + 4294967295), 4294967295)
			mwrite("u32", v79, v81)
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v82 = (a2 + 8)
			v83 = mread("u32", v82)
			v84 = bit32.band(bit32.lshift(v83, 23), 4294967295)
			v85 = bit32.bor(v84, 19)
			v86 = (a0 + 24)
			v87 = mread("ptr", v86)
			v88 = (v87 + 8)
			v89 = mread("u32", v88)
			v90 = luaK_code(a0, v85, v89)
			mwrite("u32", v82, v90)
			mwrite("u32", a2, 11)
			_dispatchPc = 22
		elseif _dispatchPc == 16 then
			v26 = (a2 + 8)
			v27 = mread("u32", v26)
			v28 = mread("ptr", a0)
			v29 = (v28 + 24)
			v30 = mread("ptr", v29)
			v31lo, v31hi = v27, bit32.arshift(v27, 31)
			v32 = (v30 + (bit32.bxor(v31lo, 2147483648) - 2147483648) * 4)
			v33 = ((bit32.bxor(v27, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if v33 then
				_dispatchPc = 17
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 17 then
			v34 = (v32 - 4)
			v35 = mread("u32", v34)
			v36 = bit32.band(v35, 63)
			v37lo, v37hi = v36, 0
			v38 = (luaP_opmodes + (bit32.bxor(v37lo, 2147483648) - 2147483648))
			v39 = mread("u8", v38)
			v40 = ((bit32.bxor(bit32.band(v39, 255), 128) - 128) > (bit32.bxor(bit32.band(255, 255), 128) - 128))
			if v40 then
				_dispatchPc = 18
			else
				v42, v43 = v35, v34
				_dispatchPc = 19
			end
		elseif _dispatchPc == 18 then
			v41 = mread("u32", v32)
			v42, v43 = v41, v32
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			v44 = bit32.band(v42, 4294950975)
			v45 = bit32.band(v42, 16320)
			v46 = (v45 == 0)
			v47 = (if v46 then 64 else 0)
			v48 = bit32.bor(v47, v44)
			mwrite("u32", v43, v48)
			_dispatchPc = 22
		elseif _dispatchPc == 20 then
			mwrite("u32", a2, 3)
			_dispatchPc = 22
		elseif _dispatchPc == 21 then
			mwrite("u32", a2, 2)
			_dispatchPc = 22
		elseif _dispatchPc == 22 then
			v91 = (a2 + 20)
			v92 = mread("u32", v91)
			v93 = (a2 + 16)
			v94 = mread("u32", v93)
			mwrite("u32", v91, v94)
			mwrite("u32", v93, v92)
			v95 = (v94 == 4294967295)
			if v95 then
				__v[256] = v92
				_dispatchPc = 31
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			v96 = mread("ptr", a0)
			v97 = (v96 + 24)
			v98 = mread("ptr", v97)
			v99 = v94
			_dispatchPc = 24
		elseif _dispatchPc == 24 then
			__v[200], __v[201] = v99, bit32.arshift(v99, 31)
			__v[202] = (v98 + (bit32.bxor(__v[200], 2147483648) - 2147483648) * 4)
			__v[204] = ((bit32.bxor(v99, 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[204] then
				_dispatchPc = 25
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 25 then
			__v[206] = (__v[202] - 4)
			__v[208] = mread("u32", __v[206])
			__v[210] = bit32.band(__v[208], 63)
			__v[212], __v[213] = __v[210], 0
			__v[214] = (luaP_opmodes + (bit32.bxor(__v[212], 2147483648) - 2147483648))
			__v[216] = mread("u8", __v[214])
			__v[218] = ((bit32.bxor(bit32.band(__v[216], 255), 128) - 128) > (bit32.bxor(bit32.band(255, 255), 128) - 128))
			if __v[218] then
				_dispatchPc = 26
			else
				__v[222], __v[224] = __v[208], __v[206]
				_dispatchPc = 27
			end
		elseif _dispatchPc == 26 then
			__v[220] = mread("u32", __v[202])
			__v[222], __v[224] = __v[220], __v[202]
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			__v[226] = bit32.band(__v[222], 63)
			__v[228] = (__v[226] == 27)
			if __v[228] then
				_dispatchPc = 28
			else
				_dispatchPc = 29
			end
		elseif _dispatchPc == 28 then
			__v[230] = bit32.rshift(__v[222], 17)
			__v[232] = bit32.band(__v[230], 32704)
			__v[234] = bit32.band(__v[222], 8372250)
			__v[236] = bit32.bor(__v[232], __v[234])
			mwrite("u32", __v[224], __v[236])
			_dispatchPc = 29
		elseif _dispatchPc == 29 then
			__v[238] = mread("u32", __v[202])
			__v[240] = bit32.rshift(__v[238], 14)
			__v[242] = bit32.band((__v[240] + 4294836225), 4294967295)
			__v[244] = (__v[242] == 4294967295)
			__v[246] = bit32.band((v99 + 1), 4294967295)
			__v[248] = bit32.band((__v[246] + __v[242]), 4294967295)
			__v[250] = (__v[248] == 4294967295)
			__v[252] = (if __v[244] then true else __v[250])
			if __v[252] then
				_dispatchPc = 30
			else
				v99 = __v[248]
				_dispatchPc = 24
			end
		elseif _dispatchPc == 30 then
			__v[254] = mread("u32", v93)
			__v[256] = __v[254]
			_dispatchPc = 31
		elseif _dispatchPc == 31 then
			__v[258] = (__v[256] == 4294967295)
			if __v[258] then
				_dispatchPc = 48
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 32 then
			__v[260] = mread("ptr", a0)
			__v[262] = (__v[260] + 24)
			__v[264] = mread("ptr", __v[262])
			__v[266] = __v[256]
			_dispatchPc = 33
		elseif _dispatchPc == 33 then
			__v[268], __v[269] = __v[266], bit32.arshift(__v[266], 31)
			__v[270] = (__v[264] + (bit32.bxor(__v[268], 2147483648) - 2147483648) * 4)
			__v[272] = ((bit32.bxor(__v[266], 2147483648) - 2147483648) > (bit32.bxor(0, 2147483648) - 2147483648))
			if __v[272] then
				_dispatchPc = 34
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 34 then
			__v[274] = (__v[270] - 4)
			__v[276] = mread("u32", __v[274])
			__v[278] = bit32.band(__v[276], 63)
			__v[280], __v[281] = __v[278], 0
			__v[282] = (luaP_opmodes + (bit32.bxor(__v[280], 2147483648) - 2147483648))
			__v[284] = mread("u8", __v[282])
			__v[286] = ((bit32.bxor(bit32.band(__v[284], 255), 128) - 128) > (bit32.bxor(bit32.band(255, 255), 128) - 128))
			if __v[286] then
				_dispatchPc = 35
			else
				__v[290], __v[292] = __v[276], __v[274]
				_dispatchPc = 36
			end
		elseif _dispatchPc == 35 then
			__v[288] = mread("u32", __v[270])
			__v[290], __v[292] = __v[288], __v[270]
			_dispatchPc = 36
		elseif _dispatchPc == 36 then
			__v[294] = bit32.band(__v[290], 63)
			__v[296] = (__v[294] == 27)
			if __v[296] then
				_dispatchPc = 37
			else
				_dispatchPc = 38
			end
		elseif _dispatchPc == 37 then
			__v[298] = bit32.rshift(__v[290], 17)
			__v[300] = bit32.band(__v[298], 32704)
			__v[302] = bit32.band(__v[290], 8372250)
			__v[304] = bit32.bor(__v[300], __v[302])
			mwrite("u32", __v[292], __v[304])
			_dispatchPc = 38
		elseif _dispatchPc == 38 then
			__v[306] = mread("u32", __v[270])
			__v[308] = bit32.rshift(__v[306], 14)
			__v[310] = bit32.band((__v[308] + 4294836225), 4294967295)
			__v[312] = (__v[310] == 4294967295)
			__v[314] = bit32.band((__v[266] + 1), 4294967295)
			__v[316] = bit32.band((__v[314] + __v[310]), 4294967295)
			__v[318] = (__v[316] == 4294967295)
			__v[320] = (if __v[312] then true else __v[318])
			if __v[320] then
				_dispatchPc = 48
			else
				__v[266] = __v[316]
				_dispatchPc = 33
			end
		elseif _dispatchPc == 39 then
			v4 = mread("u32", a2)
			v5 = (v4 == 5)
			if v5 then
				_dispatchPc = 40
			else
				_dispatchPc = 42
			end
		elseif _dispatchPc == 40 then
			v6 = (a2 + 16)
			v7 = mread("u32", v6)
			v8 = (v7 == 4294967295)
			if v8 then
				_dispatchPc = 41
			else
				_dispatchPc = 42
			end
		elseif _dispatchPc == 41 then
			v9 = (a2 + 20)
			v10 = mread("u32", v9)
			v11 = (v10 == 4294967295)
			if v11 then
				__v[348] = 18
				_dispatchPc = 47
			else
				_dispatchPc = 42
			end
		elseif _dispatchPc == 42 then
			luaK_dischargevars(a0, a2)
			v12 = mread("u32", a2)
			v13 = (v12 == 12)
			if v13 then
				_dispatchPc = 43
			else
				_dispatchPc = 46
			end
		elseif _dispatchPc == 43 then
			v14 = (a2 + 16)
			v15 = mread("u32", v14)
			v16 = (a2 + 20)
			v17 = mread("u32", v16)
			v18 = (v15 == v17)
			if v18 then
				__v[348] = 18
				_dispatchPc = 47
			else
				_dispatchPc = 44
			end
		elseif _dispatchPc == 44 then
			v19 = (a2 + 8)
			v20 = mread("u32", v19)
			v21 = (a0 + 74)
			v22 = mread("u8", v21)
			v23 = v22
			v24 = ((bit32.bxor(v20, 2147483648) - 2147483648) < (bit32.bxor(v23, 2147483648) - 2147483648))
			if v24 then
				_dispatchPc = 46
			else
				_dispatchPc = 45
			end
		elseif _dispatchPc == 45 then
			exp2reg(a0, a2, v20)
			__v[348] = 18
			_dispatchPc = 47
		elseif _dispatchPc == 46 then
			luaK_exp2nextreg(a0, a2)
			__v[348] = 18
			_dispatchPc = 47
		elseif _dispatchPc == 47 then
			codearith(a0, __v[348], a2, v0)
			_dispatchPc = 48
		elseif _dispatchPc == 48 then
			llvm_lifetime_end_p0(v0)
			return
		end
	end
end
_functab[236] = luaK_prefix
mwrite("u32", _mfunctab + 704, 236)

-- void (ptr, i32, ptr, ptr)
function codearith(a0: ptr, a1: number, a2: ptr, a3: ptr): unknown
	local v0: number, v1: boolean, v2: ptr, v3: number, v4: boolean, v5: ptr, v6: number, v7: boolean, v8: number, v9: boolean, v10: ptr, v11: number, v12: boolean, v13: ptr, v14: number, v15: boolean, v16: ptr, v17: number, v18: ptr, v19: number, v20: number, v21: number, v22: number, v23: boolean, v24: number, v25: boolean, v26: number, v27: number, v28: number, v29: number, v30: number, v31: number, v32: number, v33: boolean, v34: number, v35: number, v36: number, v37: number, v38: boolean, v39: number, v40: boolean, v41: ptr, v42: number, v43: number, v44: boolean, v45: ptr, v46: number, v47: number, v48: boolean, v49: ptr, v50: number, v51: number, v52: number, v53: boolean, v54: ptr, v55: number, v56: number, v57: boolean, v58: ptr, v59: number, v60: number, v61: boolean, v62: number, v63: boolean, v64: ptr, v65: number, v66: number, v67: boolean, v68: ptr, v69: number, v70: number, v71: boolean, v72: ptr, v73: number, v74: number, v75: number, v76: boolean, v77: ptr, v78: number, v79: number, v80: boolean, v81: ptr, v82: number, v83: number, v84: boolean, v85: ptr, v86: number, v87: number, v88: number, v89: number, v90: number, v91: number, v92: ptr, v93: ptr, v94: ptr, v95: number, v96: number, v97: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			v0 = mread("u32", a2)
			v1 = (v0 == 5)
			if v1 then
				_dispatchPc = 1
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 1 then
			v2 = (a2 + 16)
			v3 = mread("u32", v2)
			v4 = (v3 == 4294967295)
			if v4 then
				_dispatchPc = 2
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 2 then
			v5 = (a2 + 20)
			v6 = mread("u32", v5)
			v7 = (v6 == 4294967295)
			if v7 then
				_dispatchPc = 3
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 3 then
			v8 = mread("u32", a3)
			v9 = (v8 == 5)
			if v9 then
				_dispatchPc = 4
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 4 then
			v10 = (a3 + 16)
			v11 = mread("u32", v10)
			v12 = (v11 == 4294967295)
			if v12 then
				_dispatchPc = 5
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 5 then
			v13 = (a3 + 20)
			v14 = mread("u32", v13)
			v15 = (v14 == 4294967295)
			if v15 then
				_dispatchPc = 6
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 6 then
			v16 = (a2 + 8)
			v17 = mread("f64", v16)
			v18 = (a3 + 8)
			v19 = mread("f64", v18)
			if a1 == 12 then
				_dispatchPc = 15
			elseif a1 == 13 then
				_dispatchPc = 14
			elseif a1 == 14 then
				_dispatchPc = 13
			elseif a1 == 15 then
				_dispatchPc = 11
			elseif a1 == 16 then
				_dispatchPc = 9
			elseif a1 == 17 then
				_dispatchPc = 8
			elseif a1 == 18 then
				_dispatchPc = 7
			elseif a1 == 20 then
				v36 = 0
				_dispatchPc = 19
			else
				v34 = 0.0
				_dispatchPc = 36
			end
		elseif _dispatchPc == 7 then
			v31 = (-v17)
			v32 = v31
			_dispatchPc = 16
		elseif _dispatchPc == 8 then
			v30 = pow(v17, v19)
			v32 = v30
			_dispatchPc = 16
		elseif _dispatchPc == 9 then
			v25 = (v19 == 0.0)
			if v25 then
				_dispatchPc = 18
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v26 = (v17 / v19)
			v27 = llvm_floor_f64(v26)
			v28 = (-v27)
			v29 = llvm_fmuladd_f64(v28, v19, v17)
			v32 = v29
			_dispatchPc = 16
		elseif _dispatchPc == 11 then
			v23 = (v19 == 0.0)
			if v23 then
				_dispatchPc = 18
			else
				_dispatchPc = 12
			end
		elseif _dispatchPc == 12 then
			v24 = (v17 / v19)
			v32 = v24
			_dispatchPc = 16
		elseif _dispatchPc == 13 then
			v22 = (v17 * v19)
			v32 = v22
			_dispatchPc = 16
		elseif _dispatchPc == 14 then
			v21 = (v17 - v19)
			v32 = v21
			_dispatchPc = 16
		elseif _dispatchPc == 15 then
			v20 = (v17 + v19)
			v32 = v20
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			v33 = (v32 == v32 and 0.0 == 0.0)
			if v33 then
				v34 = v32
				_dispatchPc = 36
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			if a1 == 20 or a1 == 18 then
				v36 = 0
				_dispatchPc = 19
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			v35 = luaK_exp2RK(a0, a3)
			v36 = v35
			_dispatchPc = 19
		elseif _dispatchPc == 19 then
			v37 = luaK_exp2RK(a0, a2)
			v38 = ((bit32.bxor(v37, 2147483648) - 2147483648) > (bit32.bxor(v36, 2147483648) - 2147483648))
			if v38 then
				_dispatchPc = 27
			else
				_dispatchPc = 20
			end
		elseif _dispatchPc == 20 then
			v62 = mread("u32", a3)
			v63 = (v62 == 12)
			if v63 then
				_dispatchPc = 21
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 21 then
			v64 = (a3 + 8)
			v65 = mread("u32", v64)
			v66 = bit32.band(v65, 256)
			v67 = (v66 == 0)
			if v67 then
				_dispatchPc = 22
			else
				_dispatchPc = 24
			end
		elseif _dispatchPc == 22 then
			v68 = (a0 + 74)
			v69 = mread("u8", v68)
			v70 = v69
			v71 = ((bit32.bxor(v65, 2147483648) - 2147483648) < (bit32.bxor(v70, 2147483648) - 2147483648))
			if v71 then
				_dispatchPc = 24
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 23 then
			v72 = (a0 + 60)
			v73 = mread("u32", v72)
			v74 = bit32.band((v73 + 4294967295), 4294967295)
			mwrite("u32", v72, v74)
			_dispatchPc = 24
		elseif _dispatchPc == 24 then
			v75 = mread("u32", a2)
			v76 = (v75 == 12)
			if v76 then
				_dispatchPc = 25
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 25 then
			v77 = (a2 + 8)
			v78 = mread("u32", v77)
			v79 = bit32.band(v78, 256)
			v80 = (v79 == 0)
			if v80 then
				_dispatchPc = 26
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 26 then
			v81 = (a0 + 74)
			v82 = mread("u8", v81)
			v83 = v82
			v84 = ((bit32.bxor(v78, 2147483648) - 2147483648) < (bit32.bxor(v83, 2147483648) - 2147483648))
			if v84 then
				_dispatchPc = 35
			else
				_dispatchPc = 34
			end
		elseif _dispatchPc == 27 then
			v39 = mread("u32", a2)
			v40 = (v39 == 12)
			if v40 then
				_dispatchPc = 28
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 28 then
			v41 = (a2 + 8)
			v42 = mread("u32", v41)
			v43 = bit32.band(v42, 256)
			v44 = (v43 == 0)
			if v44 then
				_dispatchPc = 29
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 29 then
			v45 = (a0 + 74)
			v46 = mread("u8", v45)
			v47 = v46
			v48 = ((bit32.bxor(v42, 2147483648) - 2147483648) < (bit32.bxor(v47, 2147483648) - 2147483648))
			if v48 then
				_dispatchPc = 31
			else
				_dispatchPc = 30
			end
		elseif _dispatchPc == 30 then
			v49 = (a0 + 60)
			v50 = mread("u32", v49)
			v51 = bit32.band((v50 + 4294967295), 4294967295)
			mwrite("u32", v49, v51)
			_dispatchPc = 31
		elseif _dispatchPc == 31 then
			v52 = mread("u32", a3)
			v53 = (v52 == 12)
			if v53 then
				_dispatchPc = 32
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 32 then
			v54 = (a3 + 8)
			v55 = mread("u32", v54)
			v56 = bit32.band(v55, 256)
			v57 = (v56 == 0)
			if v57 then
				_dispatchPc = 33
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 33 then
			v58 = (a0 + 74)
			v59 = mread("u8", v58)
			v60 = v59
			v61 = ((bit32.bxor(v55, 2147483648) - 2147483648) < (bit32.bxor(v60, 2147483648) - 2147483648))
			if v61 then
				_dispatchPc = 35
			else
				_dispatchPc = 34
			end
		elseif _dispatchPc == 34 then
			v85 = (a0 + 60)
			v86 = mread("u32", v85)
			v87 = bit32.band((v86 + 4294967295), 4294967295)
			mwrite("u32", v85, v87)
			_dispatchPc = 35
		elseif _dispatchPc == 35 then
			v88 = bit32.band(bit32.lshift(v37, 23), 4294967295)
			v89 = bit32.band(bit32.lshift(v36, 14), 4294967295)
			v90 = bit32.bor(v89, v88)
			v91 = bit32.bor(v90, a1)
			v92 = (a0 + 24)
			v93 = mread("ptr", v92)
			v94 = (v93 + 8)
			v95 = mread("u32", v94)
			v96 = luaK_code(a0, v91, v95)
			v97 = (a2 + 8)
			mwrite("u32", v97, v96)
			mwrite("u32", a2, 11)
			_dispatchPc = 37
		elseif _dispatchPc == 36 then
			mwrite("f64", v16, v34)
			_dispatchPc = 37
		elseif _dispatchPc == 37 then
			return
		end
	end
end
_functab[237] = codearith
mwrite("u32", _mfunctab + 708, 237)

-- void (ptr, i32, ptr)
function luaK_infix(a0: ptr, a1: number, a2: ptr): unknown
	local v0: number, v1: ptr, v2: number, v3: number, v4: number, v5: ptr, v6: boolean, v7: number, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12: number, v13lo: number, v13hi: number, v14: ptr, v15: number, v16: number, v17: number, v18: boolean, v19: number, v20: number, v21: boolean, v22: boolean, v23: ptr, v24: number, v25: number, v26: number, v27: boolean, v28: ptr, v29: ptr, v30: number, v31: number, v32: number, v33: number, v34: number, v35: number, v36: ptr, v37: number, v38: ptr, v39: number, v40: ptr, v41: ptr, v42: boolean, v43: number, v44: boolean, v45: ptr, v46: ptr, v47: ptr, v48: number, v49lo: number, v49hi: number, v50: ptr, v51: number, v52: number, v53: number, v54: boolean, v55: number, v56: number, v57: boolean, v58: boolean, v59: ptr, v60: number, v61: number, v62: number, v63: boolean, v64: ptr, v65: ptr, v66: number, v67: number, v68: number, v69: number, v70: number, v71: number, v72: number, v73: boolean, v74: ptr, v75: number, v76: boolean, v77: ptr, v78: number, v79: boolean, v80: number, v81: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			if a1 == 13 then
				_dispatchPc = 26
			elseif a1 == 14 then
				_dispatchPc = 6
			elseif a1 == 6 then
				_dispatchPc = 5
			elseif a1 == 0 or a1 == 1 or a1 == 2 or a1 == 3 or a1 == 4 or a1 == 5 then
				_dispatchPc = 1
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 1 then
			v72 = mread("u32", a2)
			v73 = (v72 == 5)
			if v73 then
				_dispatchPc = 2
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 2 then
			v74 = (a2 + 16)
			v75 = mread("u32", v74)
			v76 = (v75 == 4294967295)
			if v76 then
				_dispatchPc = 3
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 3 then
			v77 = (a2 + 20)
			v78 = mread("u32", v77)
			v79 = (v78 == 4294967295)
			if v79 then
				_dispatchPc = 28
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			v80 = luaK_exp2RK(a0, a2)
			_dispatchPc = 28
		elseif _dispatchPc == 5 then
			luaK_exp2nextreg(a0, a2)
			_dispatchPc = 28
		elseif _dispatchPc == 6 then
			luaK_dischargevars(a0, a2)
			v0 = mread("u32", a2)
			if v0 == 1 or v0 == 3 then
				_dispatchPc = 17
			elseif v0 == 10 then
				_dispatchPc = 7
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 7 then
			v1 = (a2 + 8)
			v2 = mread("u32", v1)
			v4 = v2
			_dispatchPc = 9
		elseif _dispatchPc == 8 then
			v3 = jumponcond(a0, a2, 1)
			v4 = v3
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			v5 = (a2 + 16)
			v6 = (v4 == 4294967295)
			if v6 then
				_dispatchPc = 17
			else
				_dispatchPc = 10
			end
		elseif _dispatchPc == 10 then
			v7 = mread("u32", v5)
			v8 = (v7 == 4294967295)
			if v8 then
				_dispatchPc = 16
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v9 = mread("ptr", a0)
			v10 = (v9 + 24)
			v11 = mread("ptr", v10)
			v12 = v7
			_dispatchPc = 12
		elseif _dispatchPc == 12 then
			v13lo, v13hi = v12, bit32.arshift(v12, 31)
			v14 = (v11 + (bit32.bxor(v13lo, 2147483648) - 2147483648) * 4)
			v15 = mread("u32", v14)
			v16 = bit32.rshift(v15, 14)
			v17 = bit32.band((v16 + 4294836225), 4294967295)
			v18 = (v17 == 4294967295)
			v19 = bit32.band((v12 + 1), 4294967295)
			v20 = bit32.band((v19 + v17), 4294967295)
			v21 = (v20 == 4294967295)
			v22 = (if v18 then true else v21)
			if v22 then
				_dispatchPc = 13
			else
				v12 = v20
				_dispatchPc = 12
			end
		elseif _dispatchPc == 13 then
			v23 = (v11 + (bit32.bxor(v13lo, 2147483648) - 2147483648) * 4)
			v24 = bit32.bxor(v12, 4294967295)
			v25 = bit32.band((v4 + v24), 4294967295)
			v26 = bit32.band((v25 + 4294836224), 4294967295)
			v27 = (v26 < 4294705153)
			if v27 then
				_dispatchPc = 14
			else
				v31 = v15
				_dispatchPc = 15
			end
		elseif _dispatchPc == 14 then
			v28 = (a0 + 24)
			v29 = mread("ptr", v28)
			luaX_syntaxerror(v29, _str_1)
			v30 = mread("u32", v23)
			v31 = v30
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v32 = bit32.band(v31, 16383)
			v33 = bit32.band(bit32.lshift(v25, 14), 4294967295)
			v34 = bit32.band((v33 + 2147467264), 4294967295)
			v35 = bit32.bor(v32, v34)
			mwrite("u32", v23, v35)
			_dispatchPc = 17
		elseif _dispatchPc == 16 then
			mwrite("u32", v5, v4)
			_dispatchPc = 17
		elseif _dispatchPc == 17 then
			v36 = (a2 + 20)
			v37 = mread("u32", v36)
			v38 = (a0 + 48)
			v39 = mread("u32", v38)
			v40 = (a0 + 52)
			mwrite("u32", v40, v39)
			v41 = (a0 + 56)
			v42 = (v37 == 4294967295)
			if v42 then
				_dispatchPc = 25
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 18 then
			v43 = mread("u32", v41)
			v44 = (v43 == 4294967295)
			if v44 then
				_dispatchPc = 24
			else
				_dispatchPc = 19
			end
		elseif _dispatchPc == 19 then
			v45 = mread("ptr", a0)
			v46 = (v45 + 24)
			v47 = mread("ptr", v46)
			v48 = v43
			_dispatchPc = 20
		elseif _dispatchPc == 20 then
			v49lo, v49hi = v48, bit32.arshift(v48, 31)
			v50 = (v47 + (bit32.bxor(v49lo, 2147483648) - 2147483648) * 4)
			v51 = mread("u32", v50)
			v52 = bit32.rshift(v51, 14)
			v53 = bit32.band((v52 + 4294836225), 4294967295)
			v54 = (v53 == 4294967295)
			v55 = bit32.band((v48 + 1), 4294967295)
			v56 = bit32.band((v55 + v53), 4294967295)
			v57 = (v56 == 4294967295)
			v58 = (if v54 then true else v57)
			if v58 then
				_dispatchPc = 21
			else
				v48 = v56
				_dispatchPc = 20
			end
		elseif _dispatchPc == 21 then
			v59 = (v47 + (bit32.bxor(v49lo, 2147483648) - 2147483648) * 4)
			v60 = bit32.bxor(v48, 4294967295)
			v61 = bit32.band((v37 + v60), 4294967295)
			v62 = bit32.band((v61 + 4294836224), 4294967295)
			v63 = (v62 < 4294705153)
			if v63 then
				_dispatchPc = 22
			else
				v67 = v51
				_dispatchPc = 23
			end
		elseif _dispatchPc == 22 then
			v64 = (a0 + 24)
			v65 = mread("ptr", v64)
			luaX_syntaxerror(v65, _str_1)
			v66 = mread("u32", v59)
			v67 = v66
			_dispatchPc = 23
		elseif _dispatchPc == 23 then
			v68 = bit32.band(v67, 16383)
			v69 = bit32.band(bit32.lshift(v61, 14), 4294967295)
			v70 = bit32.band((v69 + 2147467264), 4294967295)
			v71 = bit32.bor(v68, v70)
			mwrite("u32", v59, v71)
			_dispatchPc = 25
		elseif _dispatchPc == 24 then
			mwrite("u32", v41, v37)
			_dispatchPc = 25
		elseif _dispatchPc == 25 then
			mwrite("u32", v36, 4294967295)
			_dispatchPc = 28
		elseif _dispatchPc == 26 then
			luaK_goiftrue(a0, a2)
			_dispatchPc = 28
		elseif _dispatchPc == 27 then
			v81 = luaK_exp2RK(a0, a2)
			_dispatchPc = 28
		elseif _dispatchPc == 28 then
			return
		end
	end
end
_functab[238] = luaK_infix
mwrite("u32", _mfunctab + 712, 238)

-- void (ptr, i32, ptr, ptr)
function luaK_posfix(a0: ptr, a1: number, a2: ptr, a3: ptr): unknown
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: number, v5: boolean, v6: ptr, v7: ptr, v8: ptr, v9: number, v10lo: number, v10hi: number, v11: ptr, v12: number, v13: number, v14: number, v15: boolean, v16: number, v17: number, v18: boolean, v19: boolean, v20: ptr, v21: number, v22: number, v23: number, v24: boolean, v25: ptr, v26: ptr, v27: number, v28: number, v29: number, v30: number, v31: number, v32: number, v33: ptr, v34: ptr, v35: number, v36: boolean, v37: number, v38: boolean, v39: ptr, v40: ptr, v41: ptr, v42: number, v43lo: number, v43hi: number, v44: ptr, v45: number, v46: number, v47: number, v48: boolean, v49: number, v50: number, v51: boolean, v52: boolean, v53: ptr, v54: number, v55: number, v56: number, v57: boolean, v58: ptr, v59: ptr, v60: number, v61: number, v62: number, v63: number, v64: number, v65: number, v66: ptr, v67: number, v68: ptr, v69: number, v70: boolean, v71: number, v72: boolean, v73: number, v74: number, v75: boolean, v76: ptr, v77: number, v78: ptr, v79: number, v80: number, v81: boolean, v82: number, v83: boolean, v84: ptr, v85: ptr, v86: ptr, v87: ptr, v88: number, v89lo: number, v89hi: number, v90: ptr, v91: number, v92: number, v93: boolean, v94: number, v95: boolean, v96: ptr, v97: number, v98: number, v99: boolean
	local __v = {}
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			if a1 == 13 then
				_dispatchPc = 84
			elseif a1 == 14 then
				_dispatchPc = 75
			elseif a1 == 6 then
				_dispatchPc = 61
			elseif a1 == 0 then
				_dispatchPc = 60
			elseif a1 == 1 then
				_dispatchPc = 59
			elseif a1 == 2 then
				_dispatchPc = 58
			elseif a1 == 3 then
				_dispatchPc = 57
			elseif a1 == 4 then
				_dispatchPc = 56
			elseif a1 == 5 then
				_dispatchPc = 55
			elseif a1 == 8 then
				_dispatchPc = 46
			elseif a1 == 7 then
				_dispatchPc = 37
			elseif a1 == 9 then
				_dispatchPc = 28
			elseif a1 == 10 then
				_dispatchPc = 19
			elseif a1 == 11 then
				_dispatchPc = 10
			elseif a1 == 12 then
				_dispatchPc = 1
			else
				_dispatchPc = 93
			end
		elseif _dispatchPc == 1 then
			__v[540] = luaK_exp2RK(a0, a2)
			__v[542] = luaK_exp2RK(a0, a3)
			__v[544] = mread("u32", a3)
			__v[546] = (__v[544] == 12)
			if __v[546] then
				_dispatchPc = 2
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 2 then
			__v[548] = (a3 + 8)
			__v[550] = mread("u32", __v[548])
			__v[552] = bit32.band(__v[550], 256)
			__v[554] = (__v[552] == 0)
			if __v[554] then
				_dispatchPc = 3
			else
				_dispatchPc = 5
			end
		elseif _dispatchPc == 3 then
			__v[556] = (a0 + 74)
			__v[558] = mread("u8", __v[556])
			__v[560] = __v[558]
			__v[562] = ((bit32.bxor(__v[550], 2147483648) - 2147483648) < (bit32.bxor(__v[560], 2147483648) - 2147483648))
			if __v[562] then
				_dispatchPc = 5
			else
				_dispatchPc = 4
			end
		elseif _dispatchPc == 4 then
			__v[564] = (a0 + 60)
			__v[566] = mread("u32", __v[564])
			__v[568] = bit32.band((__v[566] + 4294967295), 4294967295)
			mwrite("u32", __v[564], __v[568])
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			__v[570] = mread("u32", a2)
			__v[572] = (__v[570] == 12)
			if __v[572] then
				_dispatchPc = 6
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 6 then
			__v[574] = (a2 + 8)
			__v[576] = mread("u32", __v[574])
			__v[578] = bit32.band(__v[576], 256)
			__v[580] = (__v[578] == 0)
			if __v[580] then
				_dispatchPc = 7
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 7 then
			__v[582] = (a0 + 74)
			__v[584] = mread("u8", __v[582])
			__v[586] = __v[584]
			__v[588] = ((bit32.bxor(__v[576], 2147483648) - 2147483648) < (bit32.bxor(__v[586], 2147483648) - 2147483648))
			if __v[588] then
				_dispatchPc = 9
			else
				_dispatchPc = 8
			end
		elseif _dispatchPc == 8 then
			__v[590] = (a0 + 60)
			__v[592] = mread("u32", __v[590])
			__v[594] = bit32.band((__v[592] + 4294967295), 4294967295)
			mwrite("u32", __v[590], __v[594])
			_dispatchPc = 9
		elseif _dispatchPc == 9 then
			__v[596] = condjump(a0, 25, 1, __v[542], __v[540])
			__v[598] = (a2 + 8)
			mwrite("u32", __v[598], __v[596])
			mwrite("u32", a2, 10)
			_dispatchPc = 93
		elseif _dispatchPc == 10 then
			__v[480] = luaK_exp2RK(a0, a2)
			__v[482] = luaK_exp2RK(a0, a3)
			__v[484] = mread("u32", a3)
			__v[486] = (__v[484] == 12)
			if __v[486] then
				_dispatchPc = 11
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 11 then
			__v[488] = (a3 + 8)
			__v[490] = mread("u32", __v[488])
			__v[492] = bit32.band(__v[490], 256)
			__v[494] = (__v[492] == 0)
			if __v[494] then
				_dispatchPc = 12
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 12 then
			__v[496] = (a0 + 74)
			__v[498] = mread("u8", __v[496])
			__v[500] = __v[498]
			__v[502] = ((bit32.bxor(__v[490], 2147483648) - 2147483648) < (bit32.bxor(__v[500], 2147483648) - 2147483648))
			if __v[502] then
				_dispatchPc = 14
			else
				_dispatchPc = 13
			end
		elseif _dispatchPc == 13 then
			__v[504] = (a0 + 60)
			__v[506] = mread("u32", __v[504])
			__v[508] = bit32.band((__v[506] + 4294967295), 4294967295)
			mwrite("u32", __v[504], __v[508])
			_dispatchPc = 14
		elseif _dispatchPc == 14 then
			__v[510] = mread("u32", a2)
			__v[512] = (__v[510] == 12)
			if __v[512] then
				_dispatchPc = 15
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 15 then
			__v[514] = (a2 + 8)
			__v[516] = mread("u32", __v[514])
			__v[518] = bit32.band(__v[516], 256)
			__v[520] = (__v[518] == 0)
			if __v[520] then
				_dispatchPc = 16
			else
				_dispatchPc = 18
			end
		elseif _dispatchPc == 16 then
			__v[522] = (a0 + 74)
			__v[524] = mread("u8", __v[522])
			__v[526] = __v[524]
			__v[528] = ((bit32.bxor(__v[516], 2147483648) - 2147483648) < (bit32.bxor(__v[526], 2147483648) - 2147483648))
			if __v[528] then
				_dispatchPc = 18
			else
				_dispatchPc = 17
			end
		elseif _dispatchPc == 17 then
			__v[530] = (a0 + 60)
			__v[532] = mread("u32", __v[530])
			__v[534] = bit32.band((__v[532] + 4294967295), 4294967295)
			mwrite("u32", __v[530], __v[534])
			_dispatchPc = 18
		elseif _dispatchPc == 18 then
			__v[536] = condjump(a0, 24, 1, __v[482], __v[480])
			__v[538] = (a2 + 8)
			mwrite("u32", __v[538], __v[536])
			mwrite("u32", a2, 10)
			_dispatchPc = 93
		elseif _dispatchPc == 19 then
			__v[420] = luaK_exp2RK(a0, a2)
			__v[422] = luaK_exp2RK(a0, a3)
			__v[424] = mread("u32", a3)
			__v[426] = (__v[424] == 12)
			if __v[426] then
				_dispatchPc = 20
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 20 then
			__v[428] = (a3 + 8)
			__v[430] = mread("u32", __v[428])
			__v[432] = bit32.band(__v[430], 256)
			__v[434] = (__v[432] == 0)
			if __v[434] then
				_dispatchPc = 21
			else
				_dispatchPc = 23
			end
		elseif _dispatchPc == 21 then
			__v[436] = (a0 + 74)
			__v[438] = mread("u8", __v[436])
			__v[440] = __v[438]
			__v[442] = ((bit32.bxor(__v[430], 2147483648) - 2147483648) < (bit32.bxor(__v[440], 2147483648) - 2147483648))
			if __v[442] then
				_dispatchPc = 23
			else
				_dispatchPc = 22
			end
		elseif _dispatchPc == 22 then
			__v[444] = (a0 + 60)
			__v[446] = mread("u32", __v[444])
			__v[448] = bit32.band((__v[446] + 4294967295), 4294967295)
			mwrite("u32", __v[444], __v[448])
			_dispatchPc = 23
		elseif _dispatchPc == 23 then
			__v[450] = mread("u32", a2)
			__v[452] = (__v[450] == 12)
			if __v[452] then
				_dispatchPc = 24
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 24 then
			__v[454] = (a2 + 8)
			__v[456] = mread("u32", __v[454])
			__v[458] = bit32.band(__v[456], 256)
			__v[460] = (__v[458] == 0)
			if __v[460] then
				_dispatchPc = 25
			else
				_dispatchPc = 27
			end
		elseif _dispatchPc == 25 then
			__v[462] = (a0 + 74)
			__v[464] = mread("u8", __v[462])
			__v[466] = __v[464]
			__v[468] = ((bit32.bxor(__v[456], 2147483648) - 2147483648) < (bit32.bxor(__v[466], 2147483648) - 2147483648))
			if __v[468] then
				_dispatchPc = 27
			else
				_dispatchPc = 26
			end
		elseif _dispatchPc == 26 then
			__v[470] = (a0 + 60)
			__v[472] = mread("u32", __v[470])
			__v[474] = bit32.band((__v[472] + 4294967295), 4294967295)
			mwrite("u32", __v[470], __v[474])
			_dispatchPc = 27
		elseif _dispatchPc == 27 then
			__v[476] = condjump(a0, 25, 1, __v[420], __v[422])
			__v[478] = (a2 + 8)
			mwrite("u32", __v[478], __v[476])
			mwrite("u32", a2, 10)
			_dispatchPc = 93
		elseif _dispatchPc == 28 then
			__v[360] = luaK_exp2RK(a0, a2)
			__v[362] = luaK_exp2RK(a0, a3)
			__v[364] = mread("u32", a3)
			__v[366] = (__v[364] == 12)
			if __v[366] then
				_dispatchPc = 29
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 29 then
			__v[368] = (a3 + 8)
			__v[370] = mread("u32", __v[368])
			__v[372] = bit32.band(__v[370], 256)
			__v[374] = (__v[372] == 0)
			if __v[374] then
				_dispatchPc = 30
			else
				_dispatchPc = 32
			end
		elseif _dispatchPc == 30 then
			__v[376] = (a0 + 74)
			__v[378] = mread("u8", __v[376])
			__v[380] = __v[378]
			__v[382] = ((bit32.bxor(__v[370], 2147483648) - 2147483648) < (bit32.bxor(__v[380], 2147483648) - 2147483648))
			if __v[382] then
				_dispatchPc = 32
			else
				_dispatchPc = 31
			end
		elseif _dispatchPc == 31 then
			__v[384] = (a0 + 60)
			__v[386] = mread("u32", __v[384])
			__v[388] = bit32.band((__v[386] + 4294967295), 4294967295)
			mwrite("u32", __v[384], __v[388])
			_dispatchPc = 32
		elseif _dispatchPc == 32 then
			__v[390] = mread("u32", a2)
			__v[392] = (__v[390] == 12)
			if __v[392] then
				_dispatchPc = 33
			else
				_dispatchPc = 36
			end
		elseif _dispatchPc == 33 then
			__v[394] = (a2 + 8)
			__v[396] = mread("u32", __v[394])
			__v[398] = bit32.band(__v[396], 256)
			__v[400] = (__v[398] == 0)
			if __v[400] then
				_dispatchPc = 34
			else
				_dispatchPc = 36
			end
		elseif _dispatchPc == 34 then
			__v[402] = (a0 + 74)
			__v[404] = mread("u8", __v[402])
			__v[406] = __v[404]
			__v[408] = ((bit32.bxor(__v[396], 2147483648) - 2147483648) < (bit32.bxor(__v[406], 2147483648) - 2147483648))
			if __v[408] then
				_dispatchPc = 36
			else
				_dispatchPc = 35
			end
		elseif _dispatchPc == 35 then
			__v[410] = (a0 + 60)
			__v[412] = mread("u32", __v[410])
			__v[414] = bit32.band((__v[412] + 4294967295), 4294967295)
			mwrite("u32", __v[410], __v[414])
			_dispatchPc = 36
		elseif _dispatchPc == 36 then
			__v[416] = condjump(a0, 24, 1, __v[360], __v[362])
			__v[418] = (a2 + 8)
			mwrite("u32", __v[418], __v[416])
			mwrite("u32", a2, 10)
			_dispatchPc = 93
		elseif _dispatchPc == 37 then
			__v[300] = luaK_exp2RK(a0, a2)
			__v[302] = luaK_exp2RK(a0, a3)
			__v[304] = mread("u32", a3)
			__v[306] = (__v[304] == 12)
			if __v[306] then
				_dispatchPc = 38
			else
				_dispatchPc = 41
			end
		elseif _dispatchPc == 38 then
			__v[308] = (a3 + 8)
			__v[310] = mread("u32", __v[308])
			__v[312] = bit32.band(__v[310], 256)
			__v[314] = (__v[312] == 0)
			if __v[314] then
				_dispatchPc = 39
			else
				_dispatchPc = 41
			end
		elseif _dispatchPc == 39 then
			__v[316] = (a0 + 74)
			__v[318] = mread("u8", __v[316])
			__v[320] = __v[318]
			__v[322] = ((bit32.bxor(__v[310], 2147483648) - 2147483648) < (bit32.bxor(__v[320], 2147483648) - 2147483648))
			if __v[322] then
				_dispatchPc = 41
			else
				_dispatchPc = 40
			end
		elseif _dispatchPc == 40 then
			__v[324] = (a0 + 60)
			__v[326] = mread("u32", __v[324])
			__v[328] = bit32.band((__v[326] + 4294967295), 4294967295)
			mwrite("u32", __v[324], __v[328])
			_dispatchPc = 41
		elseif _dispatchPc == 41 then
			__v[330] = mread("u32", a2)
			__v[332] = (__v[330] == 12)
			if __v[332] then
				_dispatchPc = 42
			else
				_dispatchPc = 45
			end
		elseif _dispatchPc == 42 then
			__v[334] = (a2 + 8)
			__v[336] = mread("u32", __v[334])
			__v[338] = bit32.band(__v[336], 256)
			__v[340] = (__v[338] == 0)
			if __v[340] then
				_dispatchPc = 43
			else
				_dispatchPc = 45
			end
		elseif _dispatchPc == 43 then
			__v[342] = (a0 + 74)
			__v[344] = mread("u8", __v[342])
			__v[346] = __v[344]
			__v[348] = ((bit32.bxor(__v[336], 2147483648) - 2147483648) < (bit32.bxor(__v[346], 2147483648) - 2147483648))
			if __v[348] then
				_dispatchPc = 45
			else
				_dispatchPc = 44
			end
		elseif _dispatchPc == 44 then
			__v[350] = (a0 + 60)
			__v[352] = mread("u32", __v[350])
			__v[354] = bit32.band((__v[352] + 4294967295), 4294967295)
			mwrite("u32", __v[350], __v[354])
			_dispatchPc = 45
		elseif _dispatchPc == 45 then
			__v[356] = condjump(a0, 23, 0, __v[300], __v[302])
			__v[358] = (a2 + 8)
			mwrite("u32", __v[358], __v[356])
			mwrite("u32", a2, 10)
			_dispatchPc = 93
		elseif _dispatchPc == 46 then
			__v[240] = luaK_exp2RK(a0, a2)
			__v[242] = luaK_exp2RK(a0, a3)
			__v[244] = mread("u32", a3)
			__v[246] = (__v[244] == 12)
			if __v[246] then
				_dispatchPc = 47
			else
				_dispatchPc = 50
			end
		elseif _dispatchPc == 47 then
			__v[248] = (a3 + 8)
			__v[250] = mread("u32", __v[248])
			__v[252] = bit32.band(__v[250], 256)
			__v[254] = (__v[252] == 0)
			if __v[254] then
				_dispatchPc = 48
			else
				_dispatchPc = 50
			end
		elseif _dispatchPc == 48 then
			__v[256] = (a0 + 74)
			__v[258] = mread("u8", __v[256])
			__v[260] = __v[258]
			__v[262] = ((bit32.bxor(__v[250], 2147483648) - 2147483648) < (bit32.bxor(__v[260], 2147483648) - 2147483648))
			if __v[262] then
				_dispatchPc = 50
			else
				_dispatchPc = 49
			end
		elseif _dispatchPc == 49 then
			__v[264] = (a0 + 60)
			__v[266] = mread("u32", __v[264])
			__v[268] = bit32.band((__v[266] + 4294967295), 4294967295)
			mwrite("u32", __v[264], __v[268])
			_dispatchPc = 50
		elseif _dispatchPc == 50 then
			__v[270] = mread("u32", a2)
			__v[272] = (__v[270] == 12)
			if __v[272] then
				_dispatchPc = 51
			else
				_dispatchPc = 54
			end
		elseif _dispatchPc == 51 then
			__v[274] = (a2 + 8)
			__v[276] = mread("u32", __v[274])
			__v[278] = bit32.band(__v[276], 256)
			__v[280] = (__v[278] == 0)
			if __v[280] then
				_dispatchPc = 52
			else
				_dispatchPc = 54
			end
		elseif _dispatchPc == 52 then
			__v[282] = (a0 + 74)
			__v[284] = mread("u8", __v[282])
			__v[286] = __v[284]
			__v[288] = ((bit32.bxor(__v[276], 2147483648) - 2147483648) < (bit32.bxor(__v[286], 2147483648) - 2147483648))
			if __v[288] then
				_dispatchPc = 54
			else
				_dispatchPc = 53
			end
		elseif _dispatchPc == 53 then
			__v[290] = (a0 + 60)
			__v[292] = mread("u32", __v[290])
			__v[294] = bit32.band((__v[292] + 4294967295), 4294967295)
			mwrite("u32", __v[290], __v[294])
			_dispatchPc = 54
		elseif _dispatchPc == 54 then
			__v[296] = condjump(a0, 23, 1, __v[240], __v[242])
			__v[298] = (a2 + 8)
			mwrite("u32", __v[298], __v[296])
			mwrite("u32", a2, 10)
			_dispatchPc = 93
		elseif _dispatchPc == 55 then
			codearith(a0, 17, a2, a3)
			_dispatchPc = 93
		elseif _dispatchPc == 56 then
			codearith(a0, 16, a2, a3)
			_dispatchPc = 93
		elseif _dispatchPc == 57 then
			codearith(a0, 15, a2, a3)
			_dispatchPc = 93
		elseif _dispatchPc == 58 then
			codearith(a0, 14, a2, a3)
			_dispatchPc = 93
		elseif _dispatchPc == 59 then
			codearith(a0, 13, a2, a3)
			_dispatchPc = 93
		elseif _dispatchPc == 60 then
			codearith(a0, 12, a2, a3)
			_dispatchPc = 93
		elseif _dispatchPc == 61 then
			v66 = (a3 + 16)
			v67 = mread("u32", v66)
			v68 = (a3 + 20)
			v69 = mread("u32", v68)
			v70 = (v67 == v69)
			luaK_dischargevars(a0, a3)
			if v70 then
				_dispatchPc = 67
			else
				_dispatchPc = 62
			end
		elseif _dispatchPc == 62 then
			v71 = mread("u32", a3)
			v72 = (v71 == 12)
			if v72 then
				_dispatchPc = 63
			else
				_dispatchPc = 66
			end
		elseif _dispatchPc == 63 then
			v73 = mread("u32", v66)
			v74 = mread("u32", v68)
			v75 = (v73 == v74)
			if v75 then
				_dispatchPc = 67
			else
				_dispatchPc = 64
			end
		elseif _dispatchPc == 64 then
			v76 = (a3 + 8)
			v77 = mread("u32", v76)
			v78 = (a0 + 74)
			v79 = mread("u8", v78)
			v80 = v79
			v81 = ((bit32.bxor(v77, 2147483648) - 2147483648) < (bit32.bxor(v80, 2147483648) - 2147483648))
			if v81 then
				_dispatchPc = 66
			else
				_dispatchPc = 65
			end
		elseif _dispatchPc == 65 then
			exp2reg(a0, a3, v77)
			_dispatchPc = 67
		elseif _dispatchPc == 66 then
			luaK_exp2nextreg(a0, a3)
			_dispatchPc = 67
		elseif _dispatchPc == 67 then
			v82 = mread("u32", a3)
			v83 = (v82 == 11)
			if v83 then
				_dispatchPc = 68
			else
				_dispatchPc = 69
			end
		elseif _dispatchPc == 68 then
			v84 = mread("ptr", a0)
			v85 = (v84 + 24)
			v86 = mread("ptr", v85)
			v87 = (a3 + 8)
			v88 = mread("u32", v87)
			v89lo, v89hi = v88, bit32.arshift(v88, 31)
			v90 = (v86 + (bit32.bxor(v89lo, 2147483648) - 2147483648) * 4)
			v91 = mread("u32", v90)
			v92 = bit32.band(v91, 63)
			v93 = (v92 == 21)
			if v93 then
				_dispatchPc = 70
			else
				_dispatchPc = 69
			end
		elseif _dispatchPc == 69 then
			luaK_exp2nextreg(a0, a3)
			codearith(a0, 21, a2, a3)
			_dispatchPc = 93
		elseif _dispatchPc == 70 then
			v94 = mread("u32", a2)
			v95 = (v94 == 12)
			if v95 then
				_dispatchPc = 71
			else
				__v[222], __v[223], __v[224] = v89lo, v89hi, v91
				_dispatchPc = 74
			end
		elseif _dispatchPc == 71 then
			v96 = (a2 + 8)
			v97 = mread("u32", v96)
			v98 = bit32.band(v97, 256)
			v99 = (v98 == 0)
			if v99 then
				_dispatchPc = 72
			else
				__v[222], __v[223], __v[224] = v89lo, v89hi, v91
				_dispatchPc = 74
			end
		elseif _dispatchPc == 72 then
			__v[200] = (a0 + 74)
			__v[202] = mread("u8", __v[200])
			__v[204] = __v[202]
			__v[206] = ((bit32.bxor(v97, 2147483648) - 2147483648) < (bit32.bxor(__v[204], 2147483648) - 2147483648))
			if __v[206] then
				__v[222], __v[223], __v[224] = v89lo, v89hi, v91
				_dispatchPc = 74
			else
				_dispatchPc = 73
			end
		elseif _dispatchPc == 73 then
			__v[208] = (a0 + 60)
			__v[210] = mread("u32", __v[208])
			__v[212] = bit32.band((__v[210] + 4294967295), 4294967295)
			mwrite("u32", __v[208], __v[212])
			__v[214] = mread("u32", v87)
			__v[216], __v[217] = __v[214], bit32.arshift(__v[214], 31)
			__v[218] = (v86 + (bit32.bxor(__v[216], 2147483648) - 2147483648) * 4)
			__v[220] = mread("u32", __v[218])
			__v[222], __v[223], __v[224] = __v[216], __v[217], __v[220]
			_dispatchPc = 74
		elseif _dispatchPc == 74 then
			__v[226] = (v86 + (bit32.bxor(__v[222], 2147483648) - 2147483648) * 4)
			__v[228] = bit32.band(__v[224], 8388607)
			__v[230] = (a2 + 8)
			__v[232] = mread("u32", __v[230])
			__v[234] = bit32.band(bit32.lshift(__v[232], 23), 4294967295)
			__v[236] = bit32.bor(__v[234], __v[228])
			mwrite("u32", __v[226], __v[236])
			mwrite("u32", a2, 11)
			__v[238] = mread("u32", v87)
			mwrite("u32", __v[230], __v[238])
			_dispatchPc = 93
		elseif _dispatchPc == 75 then
			luaK_dischargevars(a0, a3)
			v33 = (a3 + 16)
			v34 = (a2 + 16)
			v35 = mread("u32", v34)
			v36 = (v35 == 4294967295)
			if v36 then
				_dispatchPc = 83
			else
				_dispatchPc = 76
			end
		elseif _dispatchPc == 76 then
			v37 = mread("u32", v33)
			v38 = (v37 == 4294967295)
			if v38 then
				_dispatchPc = 82
			else
				_dispatchPc = 77
			end
		elseif _dispatchPc == 77 then
			v39 = mread("ptr", a0)
			v40 = (v39 + 24)
			v41 = mread("ptr", v40)
			v42 = v37
			_dispatchPc = 78
		elseif _dispatchPc == 78 then
			v43lo, v43hi = v42, bit32.arshift(v42, 31)
			v44 = (v41 + (bit32.bxor(v43lo, 2147483648) - 2147483648) * 4)
			v45 = mread("u32", v44)
			v46 = bit32.rshift(v45, 14)
			v47 = bit32.band((v46 + 4294836225), 4294967295)
			v48 = (v47 == 4294967295)
			v49 = bit32.band((v42 + 1), 4294967295)
			v50 = bit32.band((v49 + v47), 4294967295)
			v51 = (v50 == 4294967295)
			v52 = (if v48 then true else v51)
			if v52 then
				_dispatchPc = 79
			else
				v42 = v50
				_dispatchPc = 78
			end
		elseif _dispatchPc == 79 then
			v53 = (v41 + (bit32.bxor(v43lo, 2147483648) - 2147483648) * 4)
			v54 = bit32.bxor(v42, 4294967295)
			v55 = bit32.band((v35 + v54), 4294967295)
			v56 = bit32.band((v55 + 4294836224), 4294967295)
			v57 = (v56 < 4294705153)
			if v57 then
				_dispatchPc = 80
			else
				v61 = v45
				_dispatchPc = 81
			end
		elseif _dispatchPc == 80 then
			v58 = (a0 + 24)
			v59 = mread("ptr", v58)
			luaX_syntaxerror(v59, _str_1)
			v60 = mread("u32", v53)
			v61 = v60
			_dispatchPc = 81
		elseif _dispatchPc == 81 then
			v62 = bit32.band(v61, 16383)
			v63 = bit32.band(bit32.lshift(v55, 14), 4294967295)
			v64 = bit32.band((v63 + 2147467264), 4294967295)
			v65 = bit32.bor(v62, v64)
			mwrite("u32", v53, v65)
			_dispatchPc = 83
		elseif _dispatchPc == 82 then
			mwrite("u32", v33, v35)
			_dispatchPc = 83
		elseif _dispatchPc == 83 then
			llvm_memcpy_p0_p0_i64(a2, a3, 24, 0, false)
			_dispatchPc = 93
		elseif _dispatchPc == 84 then
			luaK_dischargevars(a0, a3)
			v0 = (a3 + 20)
			v1 = (a2 + 20)
			v2 = mread("u32", v1)
			v3 = (v2 == 4294967295)
			if v3 then
				_dispatchPc = 92
			else
				_dispatchPc = 85
			end
		elseif _dispatchPc == 85 then
			v4 = mread("u32", v0)
			v5 = (v4 == 4294967295)
			if v5 then
				_dispatchPc = 91
			else
				_dispatchPc = 86
			end
		elseif _dispatchPc == 86 then
			v6 = mread("ptr", a0)
			v7 = (v6 + 24)
			v8 = mread("ptr", v7)
			v9 = v4
			_dispatchPc = 87
		elseif _dispatchPc == 87 then
			v10lo, v10hi = v9, bit32.arshift(v9, 31)
			v11 = (v8 + (bit32.bxor(v10lo, 2147483648) - 2147483648) * 4)
			v12 = mread("u32", v11)
			v13 = bit32.rshift(v12, 14)
			v14 = bit32.band((v13 + 4294836225), 4294967295)
			v15 = (v14 == 4294967295)
			v16 = bit32.band((v9 + 1), 4294967295)
			v17 = bit32.band((v16 + v14), 4294967295)
			v18 = (v17 == 4294967295)
			v19 = (if v15 then true else v18)
			if v19 then
				_dispatchPc = 88
			else
				v9 = v17
				_dispatchPc = 87
			end
		elseif _dispatchPc == 88 then
			v20 = (v8 + (bit32.bxor(v10lo, 2147483648) - 2147483648) * 4)
			v21 = bit32.bxor(v9, 4294967295)
			v22 = bit32.band((v2 + v21), 4294967295)
			v23 = bit32.band((v22 + 4294836224), 4294967295)
			v24 = (v23 < 4294705153)
			if v24 then
				_dispatchPc = 89
			else
				v28 = v12
				_dispatchPc = 90
			end
		elseif _dispatchPc == 89 then
			v25 = (a0 + 24)
			v26 = mread("ptr", v25)
			luaX_syntaxerror(v26, _str_1)
			v27 = mread("u32", v20)
			v28 = v27
			_dispatchPc = 90
		elseif _dispatchPc == 90 then
			v29 = bit32.band(v28, 16383)
			v30 = bit32.band(bit32.lshift(v22, 14), 4294967295)
			v31 = bit32.band((v30 + 2147467264), 4294967295)
			v32 = bit32.bor(v29, v31)
			mwrite("u32", v20, v32)
			_dispatchPc = 92
		elseif _dispatchPc == 91 then
			mwrite("u32", v0, v2)
			_dispatchPc = 92
		elseif _dispatchPc == 92 then
			llvm_memcpy_p0_p0_i64(a2, a3, 24, 0, false)
			_dispatchPc = 93
		elseif _dispatchPc == 93 then
			return
		end
	end
end
_functab[239] = luaK_posfix
mwrite("u32", _mfunctab + 716, 239)

-- void (ptr, i32)
function luaK_fixline(a0: ptr, a1: number): unknown
	local v0: ptr, v1: ptr, v2: ptr, v3: ptr, v4: number, v5lo: number, v5hi: number, v6: ptr, v7: ptr
	v0 = mread("ptr", a0)
	v1 = (v0 + 40)
	v2 = mread("ptr", v1)
	v3 = (a0 + 48)
	v4 = mread("u32", v3)
	v5lo, v5hi = v4, bit32.arshift(v4, 31)
	v6 = (v2 + (bit32.bxor(v5lo, 2147483648) - 2147483648) * 4)
	v7 = (v6 - 4)
	mwrite("u32", v7, a1)
	return
end
_functab[240] = luaK_fixline
mwrite("u32", _mfunctab + 720, 240)

-- i32 (ptr, i32, i32)
function luaK_code(a0: ptr, a1: number, a2: number): number
	local v0: ptr, v1: ptr, v2: number, v3: ptr, v4: number, v5: number, v6: ptr, v7: number, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12: ptr, v13: ptr, v14: ptr, v15: ptr, v16: number, v17: number, v18: ptr, v19lo: number, v19hi: number, v20: ptr, v21: number, v22: ptr, v23: number, v24: boolean, v25: ptr, v26: ptr, v27: ptr, v28: ptr, v29: ptr, v30: ptr, v31: ptr, v32: number, v33: number, v34: ptr, v35lo: number, v35hi: number, v36: ptr, v37: number, v38: number
	v0 = mread("ptr", a0)
	v1 = (a0 + 56)
	v2 = mread("u32", v1)
	v3 = (a0 + 48)
	v4 = mread("u32", v3)
	patchlistaux(a0, v2, v4, 255, v4)
	mwrite("u32", v1, 4294967295)
	v5 = mread("u32", v3)
	v6 = (v0 + 80)
	v7 = mread("u32", v6)
	v8 = ((bit32.bxor(v5, 2147483648) - 2147483648) < (bit32.bxor(v7, 2147483648) - 2147483648))
	if v8 then
		v9 = (v0 + 24)
		v10 = mread("ptr", v9)
		v17, v18 = v5, v10
	else
		v11 = (a0 + 32)
		v12 = mread("ptr", v11)
		v13 = (v0 + 24)
		v14 = mread("ptr", v13)
		v15 = luaM_growaux_(v12, v14, v6, 4, 0, 2147483645, _str_3)
		mwrite("ptr", v13, v15)
		v16 = mread("u32", v3)
		v17, v18 = v16, v15
	end
	v19lo, v19hi = v17, bit32.arshift(v17, 31)
	v20 = (v18 + (bit32.bxor(v19lo, 2147483648) - 2147483648) * 4)
	mwrite("u32", v20, a1)
	v21 = mread("u32", v3)
	v22 = (v0 + 84)
	v23 = mread("u32", v22)
	v24 = ((bit32.bxor(v21, 2147483648) - 2147483648) < (bit32.bxor(v23, 2147483648) - 2147483648))
	if v24 then
		v25 = (v0 + 40)
		v26 = mread("ptr", v25)
		v33, v34 = v21, v26
	else
		v27 = (a0 + 32)
		v28 = mread("ptr", v27)
		v29 = (v0 + 40)
		v30 = mread("ptr", v29)
		v31 = luaM_growaux_(v28, v30, v22, 4, 0, 2147483645, _str_3)
		mwrite("ptr", v29, v31)
		v32 = mread("u32", v3)
		v33, v34 = v32, v31
	end
	v35lo, v35hi = v33, bit32.arshift(v33, 31)
	v36 = (v34 + (bit32.bxor(v35lo, 2147483648) - 2147483648) * 4)
	mwrite("u32", v36, a2)
	v37 = mread("u32", v3)
	v38 = bit32.band((v37 + 1), 4294967295)
	mwrite("u32", v3, v38)
	return v37
end
_functab[241] = luaK_code
mwrite("u32", _mfunctab + 724, 241)

-- void (ptr, i32, i32, i32)
function luaK_setlist(a0: ptr, a1: number, a2: number, a3: number): unknown
	local v0: number, v1: number, v2: number, v3: boolean, v4: boolean, v5: number, v6: number, v7: number, v8: number, v9: number, v10: number, v11: number, v12: ptr, v13: number, v14: number, v15: ptr, v16: ptr, v17: ptr, v18: number, v19: number, v20: ptr, v21: number, v22: ptr, v23: ptr, v24: number, v25: number, v26: number, v27: ptr
	v0 = bit32.band((a2 + 4294967295), 4294967295)
	v1 = bit32.band(math.modf((bit32.bxor(v0, 2147483648) - 2147483648) / (bit32.bxor(50, 2147483648) - 2147483648)), 4294967295)
	v2 = bit32.band((v1 + 1), 4294967295)
	v3 = (a3 == 4294967295)
	v4 = ((bit32.bxor(a2, 2147483648) - 2147483648) < (bit32.bxor(25551, 2147483648) - 2147483648))
	v5 = bit32.band(bit32.lshift(a1, 6), 4294967295)
	v6 = bit32.band(bit32.lshift(a3, 23), 4294967295)
	v7 = (if v3 then 0 else v6)
	if v4 then
		v8 = bit32.band(bit32.lshift(v2, 14), 4294967295)
		v9 = bit32.bor(v7, v8)
		v10 = bit32.bor(v9, v5)
		v11 = bit32.bor(v10, 34)
		v12 = (a0 + 24)
		v20, v21 = v12, v11
	else
		v13 = bit32.bor(v5, v7)
		v14 = bit32.bor(v13, 34)
		v15 = (a0 + 24)
		v16 = mread("ptr", v15)
		v17 = (v16 + 8)
		v18 = mread("u32", v17)
		v19 = luaK_code(a0, v14, v18)
		v20, v21 = v15, v2
	end
	v22 = mread("ptr", v20)
	v23 = (v22 + 8)
	v24 = mread("u32", v23)
	v25 = luaK_code(a0, v21, v24)
	v26 = bit32.band((a1 + 1), 4294967295)
	v27 = (a0 + 60)
	mwrite("u32", v27, v26)
	return
end
_functab[242] = luaK_setlist
mwrite("u32", _mfunctab + 728, 242)

-- void (ptr, ptr, i32)
function discharge2reg(a0: ptr, a1: ptr, a2: number): unknown
	local v0: ptr, v1: number, v2: ptr, v3: number, v4: ptr, v5: number, v6: boolean, v7: boolean, v8: ptr, v9: number, v10: number, v11: boolean, v12: ptr, v13: ptr, v14: ptr, v15lo: number, v15hi: number, v16: ptr, v17: ptr, v18: number, v19: number, v20: boolean, v21: number, v22: number, v23: number, v24: boolean, v25: number, v26: boolean, v27: boolean, v28: boolean, v29: number, v30: number, v31: number, v32: number, v33: number, v34: number, v35: number, v36: ptr, v37: ptr, v38: ptr, v39: number, v40: number, v41: boolean, v42: number, v43: number, v44: number, v45: number, v46: ptr, v47: ptr, v48: ptr, v49: number, v50: number, v51: ptr, v52: number, v53: number, v54: number, v55: number, v56: number, v57: ptr, v58: ptr, v59: ptr, v60: number, v61: number, v62: ptr, v63: number, v64: ptr, v65: number, v66: number, v67: number, v68: number, v69: number, v70: ptr, v71: ptr, v72: ptr, v73: number, v74: number, v75: ptr, v76: ptr, v77: ptr, v78: ptr, v79: number, v80lo: number, v80hi: number, v81: ptr, v82: number, v83: number, v84: number, v85: number, v86: number, v87: ptr, v88: number, v89: boolean, v90: number, v91: number, v92: number, v93: ptr, v94: ptr, v95: ptr, v96: number, v97: number, v98: ptr
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 16
			luaK_dischargevars(a0, a1)
			v1 = mread("u32", a1)
			if v1 == 1 then
				_dispatchPc = 7
			elseif v1 == 3 or v1 == 2 then
				_dispatchPc = 6
			elseif v1 == 4 then
				_dispatchPc = 5
			elseif v1 == 5 then
				_dispatchPc = 4
			elseif v1 == 11 then
				_dispatchPc = 3
			elseif v1 == 12 then
				_dispatchPc = 1
			else
				_dispatchPc = 16
			end
		elseif _dispatchPc == 1 then
			v87 = (a1 + 8)
			v88 = mread("u32", v87)
			v89 = (a2 == v88)
			if v89 then
				_dispatchPc = 15
			else
				_dispatchPc = 2
			end
		elseif _dispatchPc == 2 then
			v90 = bit32.band(bit32.lshift(a2, 6), 4294967295)
			v91 = bit32.band(bit32.lshift(v88, 23), 4294967295)
			v92 = bit32.bor(v91, v90)
			v93 = (a0 + 24)
			v94 = mread("ptr", v93)
			v95 = (v94 + 8)
			v96 = mread("u32", v95)
			v97 = luaK_code(a0, v92, v96)
			_dispatchPc = 15
		elseif _dispatchPc == 3 then
			v75 = mread("ptr", a0)
			v76 = (v75 + 24)
			v77 = mread("ptr", v76)
			v78 = (a1 + 8)
			v79 = mread("u32", v78)
			v80lo, v80hi = v79, bit32.arshift(v79, 31)
			v81 = (v77 + (bit32.bxor(v80lo, 2147483648) - 2147483648) * 4)
			v82 = mread("u32", v81)
			v83 = bit32.band(v82, 4294950975)
			v84 = bit32.band(bit32.lshift(a2, 6), 4294967295)
			v85 = bit32.band(v84, 16320)
			v86 = bit32.bor(v83, v85)
			mwrite("u32", v81, v86)
			_dispatchPc = 15
		elseif _dispatchPc == 4 then
			v62 = (a1 + 8)
			v63 = mread("f64", v62)
			llvm_lifetime_start_p0(v0)
			mwrite("f64", v0, v63)
			v64 = (v0 + 8)
			mwrite("u32", v64, 3)
			v65 = addk(a0, v0, v0)
			llvm_lifetime_end_p0(v0)
			v66 = bit32.band(bit32.lshift(a2, 6), 4294967295)
			v67 = bit32.band(bit32.lshift(v65, 14), 4294967295)
			v68 = bit32.bor(v66, v67)
			v69 = bit32.bor(v68, 1)
			v70 = (a0 + 24)
			v71 = mread("ptr", v70)
			v72 = (v71 + 8)
			v73 = mread("u32", v72)
			v74 = luaK_code(a0, v69, v73)
			_dispatchPc = 15
		elseif _dispatchPc == 5 then
			v51 = (a1 + 8)
			v52 = mread("u32", v51)
			v53 = bit32.band(bit32.lshift(a2, 6), 4294967295)
			v54 = bit32.band(bit32.lshift(v52, 14), 4294967295)
			v55 = bit32.bor(v53, v54)
			v56 = bit32.bor(v55, 1)
			v57 = (a0 + 24)
			v58 = mread("ptr", v57)
			v59 = (v58 + 8)
			v60 = mread("u32", v59)
			v61 = luaK_code(a0, v56, v60)
			_dispatchPc = 15
		elseif _dispatchPc == 6 then
			v41 = (v1 == 2)
			v42 = bit32.band(bit32.lshift(a2, 6), 4294967295)
			v43 = (if v41 then 8388608 else 2)
			v44 = bit32.bor(v42, v43)
			v45 = bit32.bor(v44, 2)
			v46 = (a0 + 24)
			v47 = mread("ptr", v46)
			v48 = (v47 + 8)
			v49 = mread("u32", v48)
			v50 = luaK_code(a0, v45, v49)
			_dispatchPc = 15
		elseif _dispatchPc == 7 then
			v2 = (a0 + 48)
			v3 = mread("u32", v2)
			v4 = (a0 + 52)
			v5 = mread("u32", v4)
			v6 = ((bit32.bxor(v3, 2147483648) - 2147483648) > (bit32.bxor(v5, 2147483648) - 2147483648))
			if v6 then
				_dispatchPc = 8
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 8 then
			v7 = (v3 == 0)
			if v7 then
				_dispatchPc = 13
			else
				_dispatchPc = 9
			end
		elseif _dispatchPc == 9 then
			v12 = mread("ptr", a0)
			v13 = (v12 + 24)
			v14 = mread("ptr", v13)
			v15lo, v15hi = v3, bit32.arshift(v3, 31)
			v16 = (v14 + (bit32.bxor(v15lo, 2147483648) - 2147483648) * 4)
			v17 = (v16 - 4)
			v18 = mread("u32", v17)
			v19 = bit32.band(v18, 63)
			v20 = (v19 == 3)
			if v20 then
				_dispatchPc = 10
			else
				_dispatchPc = 14
			end
		elseif _dispatchPc == 10 then
			v21 = bit32.rshift(v18, 6)
			v22 = bit32.band(v21, 255)
			v23 = bit32.rshift(v18, 23)
			v24 = ((bit32.bxor(v22, 2147483648) - 2147483648) > (bit32.bxor(a2, 2147483648) - 2147483648))
			v25 = bit32.band((v23 + 1), 4294967295)
			v26 = ((bit32.bxor(a2, 2147483648) - 2147483648) > (bit32.bxor(v25, 2147483648) - 2147483648))
			v27 = (if v24 then true else v26)
			if v27 then
				_dispatchPc = 14
			else
				_dispatchPc = 11
			end
		elseif _dispatchPc == 11 then
			v28 = (a2 > v23)
			if v28 then
				_dispatchPc = 12
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 12 then
			v29 = bit32.band(v18, 8388547)
			v30 = bit32.band(bit32.lshift(a2, 23), 4294967295)
			v31 = bit32.bor(v29, v30)
			mwrite("u32", v17, v31)
			_dispatchPc = 15
		elseif _dispatchPc == 13 then
			v8 = (a0 + 74)
			v9 = mread("u8", v8)
			v10 = v9
			v11 = ((bit32.bxor(a2, 2147483648) - 2147483648) < (bit32.bxor(v10, 2147483648) - 2147483648))
			if v11 then
				_dispatchPc = 14
			else
				_dispatchPc = 15
			end
		elseif _dispatchPc == 14 then
			v32 = bit32.band(bit32.lshift(a2, 6), 4294967295)
			v33 = bit32.band(bit32.lshift(a2, 23), 4294967295)
			v34 = bit32.bor(v33, v32)
			v35 = bit32.bor(v34, 3)
			v36 = (a0 + 24)
			v37 = mread("ptr", v36)
			v38 = (v37 + 8)
			v39 = mread("u32", v38)
			v40 = luaK_code(a0, v35, v39)
			_dispatchPc = 15
		elseif _dispatchPc == 15 then
			v98 = (a1 + 8)
			mwrite("u32", v98, a2)
			mwrite("u32", a1, 12)
			_dispatchPc = 16
		elseif _dispatchPc == 16 then
			return
		end
	end
end
_functab[244] = discharge2reg
mwrite("u32", _mfunctab + 732, 244)

-- i32 (ptr, i32, i32, i32, i32)
function condjump(a0: ptr, a1: number, a2: number, a3: number, a4: number): number
	local v0: number, v1: number, v2: number, v3: number, v4: number, v5: number, v6: ptr, v7: ptr, v8: ptr, v9: number, v10: number, v11: ptr, v12: number, v13: ptr, v14: ptr, v15: number, v16: number, v17: boolean, v18: boolean, v19: ptr, v20: ptr, v21: ptr, v22: number, v23lo: number, v23hi: number, v24: ptr, v25: number, v26: number, v27: number, v28: boolean, v29: number, v30: number, v31: boolean, v32: boolean, v33: ptr, v34: number, v35: number, v36: number, v37: boolean, v38: ptr, v39: number, v40: number, v41: number, v42: number, v43: number, v44: number, v45: number
	v0 = bit32.band(bit32.lshift(a2, 6), 4294967295)
	v1 = bit32.bor(v0, a1)
	v2 = bit32.band(bit32.lshift(a3, 23), 4294967295)
	v3 = bit32.bor(v1, v2)
	v4 = bit32.band(bit32.lshift(a4, 14), 4294967295)
	v5 = bit32.bor(v3, v4)
	v6 = (a0 + 24)
	v7 = mread("ptr", v6)
	v8 = (v7 + 8)
	v9 = mread("u32", v8)
	v10 = luaK_code(a0, v5, v9)
	v11 = (a0 + 56)
	v12 = mread("u32", v11)
	mwrite("u32", v11, 4294967295)
	v13 = mread("ptr", v6)
	v14 = (v13 + 8)
	v15 = mread("u32", v14)
	v16 = luaK_code(a0, 2147450902, v15)
	v17 = (v12 == 4294967295)
	if v17 then
		v45 = v16
	else
		v18 = (v16 == 4294967295)
		if v18 then
			v45 = v12
		else
			v19 = mread("ptr", a0)
			v20 = (v19 + 24)
			v21 = mread("ptr", v20)
			v22 = v16
			while true do
				v23lo, v23hi = v22, bit32.arshift(v22, 31)
				v24 = (v21 + (bit32.bxor(v23lo, 2147483648) - 2147483648) * 4)
				v25 = mread("u32", v24)
				v26 = bit32.rshift(v25, 14)
				v27 = bit32.band((v26 + 4294836225), 4294967295)
				v28 = (v27 == 4294967295)
				v29 = bit32.band((v22 + 1), 4294967295)
				v30 = bit32.band((v29 + v27), 4294967295)
				v31 = (v30 == 4294967295)
				v32 = (if v28 then true else v31)
				if v32 then
					break
				end
				v22 = v30
			end
			v33 = (v21 + (bit32.bxor(v23lo, 2147483648) - 2147483648) * 4)
			v34 = bit32.bxor(v22, 4294967295)
			v35 = bit32.band((v12 + v34), 4294967295)
			v36 = bit32.band((v35 + 4294836224), 4294967295)
			v37 = (v36 < 4294705153)
			if v37 then
				v38 = mread("ptr", v6)
				luaX_syntaxerror(v38, _str_1)
				v39 = mread("u32", v33)
				v40 = v39
			else
				v40 = v25
			end
			v41 = bit32.band(v40, 16383)
			v42 = bit32.band(bit32.lshift(v35, 14), 4294967295)
			v43 = bit32.band((v42 + 2147467264), 4294967295)
			v44 = bit32.bor(v41, v43)
			mwrite("u32", v33, v44)
			v45 = v16
		end
	end
	return v45
end
_functab[245] = condjump
mwrite("u32", _mfunctab + 736, 245)

mwrite("u8", _str + 0, 102)
mwrite("u8", _str + 1, 117)
mwrite("u8", _str + 2, 110)
mwrite("u8", _str + 3, 99)
mwrite("u8", _str + 4, 116)
mwrite("u8", _str + 5, 105)
mwrite("u8", _str + 6, 111)
mwrite("u8", _str + 7, 110)
mwrite("u8", _str + 8, 32)
mwrite("u8", _str + 9, 111)
mwrite("u8", _str + 10, 114)
mwrite("u8", _str + 11, 32)
mwrite("u8", _str + 12, 101)
mwrite("u8", _str + 13, 120)
mwrite("u8", _str + 14, 112)
mwrite("u8", _str + 15, 114)
mwrite("u8", _str + 16, 101)
mwrite("u8", _str + 17, 115)
mwrite("u8", _str + 18, 115)
mwrite("u8", _str + 19, 105)
mwrite("u8", _str + 20, 111)
mwrite("u8", _str + 21, 110)
mwrite("u8", _str + 22, 32)
mwrite("u8", _str + 23, 116)
mwrite("u8", _str + 24, 111)
mwrite("u8", _str + 25, 111)
mwrite("u8", _str + 26, 32)
mwrite("u8", _str + 27, 99)
mwrite("u8", _str + 28, 111)
mwrite("u8", _str + 29, 109)
mwrite("u8", _str + 30, 112)
mwrite("u8", _str + 31, 108)
mwrite("u8", _str + 32, 101)
mwrite("u8", _str + 33, 120)
mwrite("u8", _str_1 + 0, 99)
mwrite("u8", _str_1 + 1, 111)
mwrite("u8", _str_1 + 2, 110)
mwrite("u8", _str_1 + 3, 116)
mwrite("u8", _str_1 + 4, 114)
mwrite("u8", _str_1 + 5, 111)
mwrite("u8", _str_1 + 6, 108)
mwrite("u8", _str_1 + 7, 32)
mwrite("u8", _str_1 + 8, 115)
mwrite("u8", _str_1 + 9, 116)
mwrite("u8", _str_1 + 10, 114)
mwrite("u8", _str_1 + 11, 117)
mwrite("u8", _str_1 + 12, 99)
mwrite("u8", _str_1 + 13, 116)
mwrite("u8", _str_1 + 14, 117)
mwrite("u8", _str_1 + 15, 114)
mwrite("u8", _str_1 + 16, 101)
mwrite("u8", _str_1 + 17, 32)
mwrite("u8", _str_1 + 18, 116)
mwrite("u8", _str_1 + 19, 111)
mwrite("u8", _str_1 + 20, 111)
mwrite("u8", _str_1 + 21, 32)
mwrite("u8", _str_1 + 22, 108)
mwrite("u8", _str_1 + 23, 111)
mwrite("u8", _str_1 + 24, 110)
mwrite("u8", _str_1 + 25, 103)
mwrite("u8", _str_2 + 0, 99)
mwrite("u8", _str_2 + 1, 111)
mwrite("u8", _str_2 + 2, 110)
mwrite("u8", _str_2 + 3, 115)
mwrite("u8", _str_2 + 4, 116)
mwrite("u8", _str_2 + 5, 97)
mwrite("u8", _str_2 + 6, 110)
mwrite("u8", _str_2 + 7, 116)
mwrite("u8", _str_2 + 8, 32)
mwrite("u8", _str_2 + 9, 116)
mwrite("u8", _str_2 + 10, 97)
mwrite("u8", _str_2 + 11, 98)
mwrite("u8", _str_2 + 12, 108)
mwrite("u8", _str_2 + 13, 101)
mwrite("u8", _str_2 + 14, 32)
mwrite("u8", _str_2 + 15, 111)
mwrite("u8", _str_2 + 16, 118)
mwrite("u8", _str_2 + 17, 101)
mwrite("u8", _str_2 + 18, 114)
mwrite("u8", _str_2 + 19, 102)
mwrite("u8", _str_2 + 20, 108)
mwrite("u8", _str_2 + 21, 111)
mwrite("u8", _str_2 + 22, 119)
mwrite("u8", _str_3 + 0, 99)
mwrite("u8", _str_3 + 1, 111)
mwrite("u8", _str_3 + 2, 100)
mwrite("u8", _str_3 + 3, 101)
mwrite("u8", _str_3 + 4, 32)
mwrite("u8", _str_3 + 5, 115)
mwrite("u8", _str_3 + 6, 105)
mwrite("u8", _str_3 + 7, 122)
mwrite("u8", _str_3 + 8, 101)
mwrite("u8", _str_3 + 9, 32)
mwrite("u8", _str_3 + 10, 111)
mwrite("u8", _str_3 + 11, 118)
mwrite("u8", _str_3 + 12, 101)
mwrite("u8", _str_3 + 13, 114)
mwrite("u8", _str_3 + 14, 102)
mwrite("u8", _str_3 + 15, 108)
mwrite("u8", _str_3 + 16, 111)
mwrite("u8", _str_3 + 17, 119)
