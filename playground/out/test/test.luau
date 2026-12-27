--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 0
local _str_1 = _mglobals + 11

-- i32 (i32, ...)
function _Z4testiz(a0: number, ...): number
	local v0: ptr, v1: number, v2: boolean, v3: ptr, v4: ptr, v5: ptr, v6: number, v7: ptr, v8: ptr, v9lo: number, v9hi: number, v10: ptr, v11: number, v12: number, v13: boolean, v14: ptr, v15: ptr, v16lo: number, v16hi: number, v17: ptr, v18: number, v19: number, v20: ptr, v21: ptr, v22: ptr, v23: number, v24: ptr, v25: number, v26: number, v27: number
	local _dispatchPc = 0
	while true do
		if _dispatchPc == 0 then
			_msp += (-_msp) % 16
			v0 = _msp
			_msp += 24
			llvm_lifetime_start_p0(v0)
			llvm_va_start_p0(v0, _msp, 1, ...)
			v1 = mread("u32", v0)
			v2 = (v1 < 41)
			if v2 then
				_dispatchPc = 2
			else
				_dispatchPc = 1
			end
		elseif _dispatchPc == 1 then
			v3 = (v0 + 8)
			v4 = mread("ptr", v3)
			v5 = (v4 + 8)
			mwrite("ptr", v3, v5)
			v6 = mread("u32", v4)
			v19 = v6
			_dispatchPc = 3
		elseif _dispatchPc == 2 then
			v7 = (v0 + 16)
			v8 = mread("ptr", v7)
			v9lo, v9hi = v1, 0
			v10 = (v8 + bit32.arshift(bit32.lshift(v9lo, 32 - 32), 32 - 32))
			v11 = bit32.band((v1 + 8), 4294967295)
			mwrite("u32", v0, v11)
			v12 = mread("u32", v10)
			v13 = (v1 < 33)
			if v13 then
				_dispatchPc = 4
			else
				v19 = v12
				_dispatchPc = 3
			end
		elseif _dispatchPc == 3 then
			v20 = (v0 + 8)
			v21 = mread("ptr", v20)
			v22 = (v21 + 8)
			mwrite("ptr", v20, v22)
			v23, v24 = v19, v21
			_dispatchPc = 5
		elseif _dispatchPc == 4 then
			v14 = (v0 + 16)
			v15 = mread("ptr", v14)
			v16lo, v16hi = v11, 0
			v17 = (v15 + bit32.arshift(bit32.lshift(v16lo, 32 - 32), 32 - 32))
			v18 = bit32.band((v1 + 16), 4294967295)
			mwrite("u32", v0, v18)
			v23, v24 = v12, v17
			_dispatchPc = 5
		elseif _dispatchPc == 5 then
			v25 = mread("u32", v24)
			v26 = printf(_str, v23, v25)
			llvm_va_end_p0(v0)
			v27 = bit32.band((v25 + v23), 4294967295)
			llvm_lifetime_end_p0(v0)
			return v27
		end
	end
end
_functab[1] = _Z4testiz
mwrite("u32", _mfunctab + 0, 1)

-- i32 ()
function main(): number
	local v0: number, v1: number
	v0 = _Z4testiz(nil, 6, 7)
	v1 = printf(_str_1, v0)
	return v0
end
_functab[2] = main
mwrite("u32", _mfunctab + 4, 2)

mwrite("u8", _str + 0, 97)
mwrite("u8", _str + 1, 61)
mwrite("u8", _str + 2, 37)
mwrite("u8", _str + 3, 117)
mwrite("u8", _str + 4, 32)
mwrite("u8", _str + 5, 98)
mwrite("u8", _str + 6, 61)
mwrite("u8", _str + 7, 37)
mwrite("u8", _str + 8, 117)
mwrite("u8", _str + 9, 10)
mwrite("u8", _str_1 + 0, 37)
mwrite("u8", _str_1 + 1, 100)
mwrite("u8", _str_1 + 2, 10)
