--!native
--!optimize 2

type ptr = number


-- i32 (i32, i32, ptr)
function _Z3fooiiPVi(a0: number, a1: number, a2: ptr): number
	local v0: number = mread("u32", a2)
	local v1: boolean = (v0 == 0)
	local v2: number = (if v1 then a1 else a0)
	local v3: number = bit32.band((v2 + 1), 4294967295)
	return v3
end
_functab[1] = _Z3fooiiPVi
mwrite("u32", _mfunctab + 0, 1)

-- i32 (i32, ptr)
function main(a0: number, a1: ptr): number
	_msp += (-_msp) % 4
	local v0: ptr = _msp
	_msp += 4
	llvm_lifetime_start_p0(v0)
	local v1: boolean = (a1 ~= nil)
	local v2: number = (v1 and 1 or 0)
	mwrite("u32", v0, v2)
	local v3lo: number, v3hi: number = a1, 0
	local v4: number = bit32.band(v3lo, 4294967295)
	local v5: number = _Z3fooiiPVi(a0, v4, v0)
	llvm_lifetime_end_p0(v0)
	return v5
end
_functab[2] = main
mwrite("u32", _mfunctab + 4, 2)

