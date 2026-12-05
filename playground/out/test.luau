--!native
--!optimize 2

type ptr = number

-- @result = global i32 41
local result = _mglobals + 0
_mwrite("u32", result, 41)

-- i32 ()
function main(): number
	_mwrite("u32", result, 67)
	local v0: number = qwerty()
	return v0
end
_mfunctab[1] = main

-- i32 ()
function qwerty(): number
	local v0: number = _mread("u32", result)
	return v0
end
_mfunctab[2] = qwerty

