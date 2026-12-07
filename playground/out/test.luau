--!native
--!optimize 2

type ptr = number


-- i32 (i32, ptr)
function main(a0: number, a1: ptr): number
	local v0: ptr = malloc(8, 0)
	mwrite("u32", v0, a0)
	local v1: number = mread("u32", v0)
	return v1
end
_functab[1] = main
mwrite("u32", _mfunctab + 0, 1)

