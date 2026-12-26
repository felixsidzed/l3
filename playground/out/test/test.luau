--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 0

-- i32 ()
function main(): number
	local v0: ptr, v1lo: number, v1hi: number
	v0 = mread("ptr", stderr)
	v1lo, v1hi = fwrite(_str, 14, 0, 1, 0, v0)
	return 0
end
_functab[1] = main
mwrite("u32", _mfunctab + 0, 1)

mwrite("u8", _str + 0, 72)
mwrite("u8", _str + 1, 101)
mwrite("u8", _str + 2, 108)
mwrite("u8", _str + 3, 108)
mwrite("u8", _str + 4, 111)
mwrite("u8", _str + 5, 44)
mwrite("u8", _str + 6, 32)
mwrite("u8", _str + 7, 87)
mwrite("u8", _str + 8, 111)
mwrite("u8", _str + 9, 114)
mwrite("u8", _str + 10, 108)
mwrite("u8", _str + 11, 100)
mwrite("u8", _str + 12, 33)
mwrite("u8", _str + 13, 10)
