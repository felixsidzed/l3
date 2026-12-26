--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 3476
local _str_1 = _mglobals + 3477
local _str_2 = _mglobals + 3485
local _str_3 = _mglobals + 3491
local _str_4 = _mglobals + 3494
local _str_5 = _mglobals + 3497
local _str_6 = _mglobals + 3504
local _str_7 = _mglobals + 3509

-- void (ptr)
function luaL_openlibs(a0: ptr): unknown
	lua_pushcclosure(a0, luaopen_base, 0)
	lua_pushstring(a0, _str)
	lua_call(a0, 1, 0)
	lua_pushcclosure(a0, luaopen_package, 0)
	lua_pushstring(a0, _str_1)
	lua_call(a0, 1, 0)
	lua_pushcclosure(a0, luaopen_table, 0)
	lua_pushstring(a0, _str_2)
	lua_call(a0, 1, 0)
	lua_pushcclosure(a0, luaopen_io, 0)
	lua_pushstring(a0, _str_3)
	lua_call(a0, 1, 0)
	lua_pushcclosure(a0, luaopen_os, 0)
	lua_pushstring(a0, _str_4)
	lua_call(a0, 1, 0)
	lua_pushcclosure(a0, luaopen_string, 0)
	lua_pushstring(a0, _str_5)
	lua_call(a0, 1, 0)
	lua_pushcclosure(a0, luaopen_math, 0)
	lua_pushstring(a0, _str_6)
	lua_call(a0, 1, 0)
	lua_pushcclosure(a0, luaopen_debug, 0)
	lua_pushstring(a0, _str_7)
	lua_call(a0, 1, 0)
	return
end
_functab[267] = luaL_openlibs
mwrite("u32", _mfunctab + 1064, 267)

mwrite("u8", _str_1 + 0, 112)
mwrite("u8", _str_1 + 1, 97)
mwrite("u8", _str_1 + 2, 99)
mwrite("u8", _str_1 + 3, 107)
mwrite("u8", _str_1 + 4, 97)
mwrite("u8", _str_1 + 5, 103)
mwrite("u8", _str_1 + 6, 101)
mwrite("u8", _str_2 + 0, 116)
mwrite("u8", _str_2 + 1, 97)
mwrite("u8", _str_2 + 2, 98)
mwrite("u8", _str_2 + 3, 108)
mwrite("u8", _str_2 + 4, 101)
mwrite("u8", _str_3 + 0, 105)
mwrite("u8", _str_3 + 1, 111)
mwrite("u8", _str_4 + 0, 111)
mwrite("u8", _str_4 + 1, 115)
mwrite("u8", _str_5 + 0, 115)
mwrite("u8", _str_5 + 1, 116)
mwrite("u8", _str_5 + 2, 114)
mwrite("u8", _str_5 + 3, 105)
mwrite("u8", _str_5 + 4, 110)
mwrite("u8", _str_5 + 5, 103)
mwrite("u8", _str_6 + 0, 109)
mwrite("u8", _str_6 + 1, 97)
mwrite("u8", _str_6 + 2, 116)
mwrite("u8", _str_6 + 3, 104)
mwrite("u8", _str_7 + 0, 100)
mwrite("u8", _str_7 + 1, 101)
mwrite("u8", _str_7 + 2, 98)
mwrite("u8", _str_7 + 3, 117)
mwrite("u8", _str_7 + 4, 103)
