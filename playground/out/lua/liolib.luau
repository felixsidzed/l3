--!native
--!optimize 2

type ptr = number

local _str = _mglobals + 3515
local iolib = _mglobals + 3520
local _str_1 = _mglobals + 3712
local _str_2 = _mglobals + 3718
local _str_3 = _mglobals + 3725
local _str_4 = _mglobals + 3732
local _str_5 = _mglobals + 3738
local _str_6 = _mglobals + 3744
local flib = _mglobals + 3752
local _str_7 = _mglobals + 3912
local _str_8 = _mglobals + 3918
local _str_9 = _mglobals + 3924
local _str_10 = _mglobals + 3930
local _str_11 = _mglobals + 3935
local _str_12 = _mglobals + 3940
local _str_13 = _mglobals + 3948
local _str_14 = _mglobals + 3954
local _str_15 = _mglobals + 3959
local _str_16 = _mglobals + 3970
local _str_17 = _mglobals + 3999
local _str_18 = _mglobals + 4007
local _str_19 = _mglobals + 4014
local _str_20 = _mglobals + 4017
local _str_21 = _mglobals + 4040
local _str_22 = _mglobals + 4059
local _str_23 = _mglobals + 4074
local _str_24 = _mglobals + 4089
local f_seek_mode = _mglobals + 4096
local f_seek_modenames = _mglobals + 4112
local _str_25 = _mglobals + 4144
local _str_26 = _mglobals + 4148
local _str_27 = _mglobals + 4152
local f_setvbuf_mode = _mglobals + 4156
local f_setvbuf_modenames = _mglobals + 4168
local _str_28 = _mglobals + 4200
local _str_29 = _mglobals + 4203
local _str_30 = _mglobals + 4208
local _str_31 = _mglobals + 4213
local _str_32 = _mglobals + 4219
local _str_33 = _mglobals + 4233
local _str_34 = _mglobals + 4243
local _str_35 = _mglobals + 4249
local _str_36 = _mglobals + 4254
local _str_37 = _mglobals + 4261
local _str_38 = _mglobals + 4269
local _str_39 = _mglobals + 4274
local _str_40 = _mglobals + 4301
local _str_41 = _mglobals + 4303
local _str_42 = _mglobals + 4305
local _str_43 = _mglobals + 4327
local _str_44 = _mglobals + 4339
local _str_45 = _mglobals + 4344

-- i32 (ptr)
function luaopen_io(a0: ptr): number
	local v0: number, v1: ptr, v2: ptr, v3: number, v4: number, v5: ptr, v6: ptr, v7: number, v8: number, v9: ptr, v10: ptr, v11: number, v12: number, v13: number
	v0 = luaL_newmetatable(a0, _str_5)
	lua_pushvalue(a0, 4294967295)
	lua_setfield(a0, 4294967294, _str_6)
	luaL_register(a0, 0, flib)
	lua_createtable(a0, 0, 1)
	lua_pushcclosure(a0, 269, 0)
	lua_setfield(a0, 4294967294, _str_17)
	lua_replace(a0, 4294957295)
	luaL_register(a0, _str, iolib)
	lua_createtable(a0, 0, 1)
	lua_pushcclosure(a0, 270, 0)
	lua_setfield(a0, 4294967294, _str_17)
	v1 = mread("ptr", stdin)
	v2 = lua_newuserdata(a0, 8, 0)
	mwrite("ptr", v2, 0)
	lua_getfield(a0, 4294957296, _str_5)
	v3 = lua_setmetatable(a0, 4294967294)
	mwrite("ptr", v2, v1)
	lua_pushvalue(a0, 4294967295)
	lua_rawseti(a0, 4294957295, 1)
	lua_pushvalue(a0, 4294967294)
	v4 = lua_setfenv(a0, 4294967294)
	lua_setfield(a0, 4294967293, _str_1)
	v5 = mread("ptr", stdout)
	v6 = lua_newuserdata(a0, 8, 0)
	mwrite("ptr", v6, 0)
	lua_getfield(a0, 4294957296, _str_5)
	v7 = lua_setmetatable(a0, 4294967294)
	mwrite("ptr", v6, v5)
	lua_pushvalue(a0, 4294967295)
	lua_rawseti(a0, 4294957295, 2)
	lua_pushvalue(a0, 4294967294)
	v8 = lua_setfenv(a0, 4294967294)
	lua_setfield(a0, 4294967293, _str_2)
	v9 = mread("ptr", stderr)
	v10 = lua_newuserdata(a0, 8, 0)
	mwrite("ptr", v10, 0)
	lua_getfield(a0, 4294957296, _str_5)
	v11 = lua_setmetatable(a0, 4294967294)
	mwrite("ptr", v10, v9)
	lua_pushvalue(a0, 4294967294)
	v12 = lua_setfenv(a0, 4294967294)
	lua_setfield(a0, 4294967293, _str_3)
	lua_settop(a0, 4294967294)
	lua_getfield(a0, 4294967295, _str_4)
	lua_createtable(a0, 0, 1)
	lua_pushcclosure(a0, 271, 0)
	lua_setfield(a0, 4294967294, _str_17)
	v13 = lua_setfenv(a0, 4294967294)
	lua_settop(a0, 4294967294)
	return 1
end
_functab[268] = luaopen_io
mwrite("u32", _mfunctab + 1068, 268)

-- i32 (ptr)
function io_fclose(a0: ptr): number
	local v0: ptr, v1: ptr, v2: number, v3: boolean, v4: ptr, v5: number, v6: ptr, v7: ptr, v8lo: number, v8hi: number, v9: number
	v0 = luaL_checkudata(a0, 1, _str_5)
	v1 = mread("ptr", v0)
	v2 = fclose(v1)
	v3 = (v2 == 0)
	mwrite("ptr", v0, 0)
	if v3 then
		lua_pushboolean(a0, 1)
		v9 = 1
	else
		v4 = __errno_location()
		v5 = mread("u32", v4)
		lua_pushnil(a0)
		v6 = strerror(v5)
		v7 = lua_pushfstring(a0, _str_19, v6)
		v8lo, v8hi = bit32.arshift(bit32.lshift(v5, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v5, 32 - 32), 32 - 32), 31)
		lua_pushinteger(a0, v8lo, v8hi)
		v9 = 3
	end
	return v9
end
_functab[269] = io_fclose
mwrite("u32", _mfunctab + 1072, 269)

-- i32 (ptr)
function io_noclose(a0: ptr): number
	lua_pushnil(a0)
	lua_pushlstring(a0, _str_45, 26, 0)
	return 2
end
_functab[270] = io_noclose
mwrite("u32", _mfunctab + 1076, 270)

-- i32 (ptr)
function io_pclose(a0: ptr): number
	local v0: ptr, v1: ptr, v2: number, v3: ptr, v4: ptr, v5lo: number, v5hi: number
	v0 = luaL_checkudata(a0, 1, _str_5)
	mwrite("ptr", v0, 0)
	v1 = __errno_location()
	v2 = mread("u32", v1)
	lua_pushnil(a0)
	v3 = strerror(v2)
	v4 = lua_pushfstring(a0, _str_19, v3)
	v5lo, v5hi = bit32.arshift(bit32.lshift(v2, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v2, 32 - 32), 32 - 32), 31)
	lua_pushinteger(a0, v5lo, v5hi)
	return 3
end
_functab[271] = io_pclose
mwrite("u32", _mfunctab + 1080, 271)

-- i32 (ptr)
function io_close(a0: ptr): number
	local v0: number, v1: boolean, v2: ptr, v3: ptr, v4: boolean, v5: number, v6: ptr, v7: number
	v0 = lua_type(a0, 1)
	v1 = (v0 == 4294967295)
	if v1 then
		lua_rawgeti(a0, 4294957295, 2)
	end
	v2 = luaL_checkudata(a0, 1, _str_5)
	v3 = mread("ptr", v2)
	v4 = (v3 == 0)
	if v4 then
		v5 = luaL_error(a0, _str_16)
	end
	lua_getfenv(a0, 1)
	lua_getfield(a0, 4294967295, _str_17)
	v6 = lua_tocfunction(a0, 4294967295)
	v7 = _functab[v6](a0)
	return v7
end
_functab[272] = io_close
mwrite("u32", _mfunctab + 1084, 272)

-- i32 (ptr)
function f_flush(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: ptr, v5: ptr, v6: number, v7: boolean, v8: ptr, v9: number, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13: number
	v0 = luaL_checkudata(a0, 1, _str_5)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_16)
		v4 = mread("ptr", v0)
		v5 = v4
	else
		v5 = v1
	end
	v6 = fflush(v5)
	v7 = (v6 == 0)
	if v7 then
		lua_pushboolean(a0, 1)
		v13 = 1
	else
		v8 = __errno_location()
		v9 = mread("u32", v8)
		lua_pushnil(a0)
		v10 = strerror(v9)
		v11 = lua_pushfstring(a0, _str_19, v10)
		v12lo, v12hi = bit32.arshift(bit32.lshift(v9, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v9, 32 - 32), 32 - 32), 31)
		lua_pushinteger(a0, v12lo, v12hi)
		v13 = 3
	end
	return v13
end
_functab[273] = f_flush
mwrite("u32", _mfunctab + 1088, 273)

-- i32 (ptr)
function f_lines(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number
	v0 = luaL_checkudata(a0, 1, _str_5)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_16)
	end
	lua_pushvalue(a0, 1)
	lua_pushboolean(a0, 0)
	lua_pushcclosure(a0, 281, 2)
	return 1
end
_functab[274] = f_lines
mwrite("u32", _mfunctab + 1092, 274)

-- i32 (ptr)
function f_read(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: ptr, v5: ptr, v6: number
	v0 = luaL_checkudata(a0, 1, _str_5)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_16)
		v4 = mread("ptr", v0)
		v5 = v4
	else
		v5 = v1
	end
	v6 = g_read(a0, v5, 2)
	return v6
end
_functab[275] = f_read
mwrite("u32", _mfunctab + 1096, 275)

-- i32 (ptr)
function f_seek(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: ptr, v5: ptr, v6: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: ptr, v10: number, v11: number, v12: boolean, v13: ptr, v14: number, v15: ptr, v16: ptr, v17lo: number, v17hi: number, v18lo: number, v18hi: number, v19lo: number, v19hi: number, v20: number
	v0 = luaL_checkudata(a0, 1, _str_5)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_16)
		v4 = mread("ptr", v0)
		v5 = v4
	else
		v5 = v1
	end
	v6 = luaL_checkoption(a0, 2, _str_26, f_seek_modenames)
	v7lo, v7hi = luaL_optinteger(a0, 3, 0, 0)
	v8lo, v8hi = bit32.arshift(bit32.lshift(v6, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v6, 32 - 32), 32 - 32), 31)
	v9 = (f_seek_mode + bit32.arshift(bit32.lshift(v8lo, 32 - 32), 32 - 32) * 4)
	v10 = mread("u32", v9)
	v11 = fseek(v5, v7lo, v7hi, v10)
	v12 = (v11 == 0)
	if v12 then
		v18lo, v18hi = ftell(v5)
		v19lo, v19hi, v20 = v18lo, v18hi, 1
	else
		v13 = __errno_location()
		v14 = mread("u32", v13)
		lua_pushnil(a0)
		v15 = strerror(v14)
		v16 = lua_pushfstring(a0, _str_19, v15)
		v17lo, v17hi = bit32.arshift(bit32.lshift(v14, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v14, 32 - 32), 32 - 32), 31)
		v19lo, v19hi, v20 = v17lo, v17hi, 3
	end
	lua_pushinteger(a0, v19lo, v19hi)
	return v20
end
_functab[276] = f_seek
mwrite("u32", _mfunctab + 1100, 276)

-- i32 (ptr)
function f_setvbuf(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: ptr, v5: ptr, v6: number, v7lo: number, v7hi: number, v8lo: number, v8hi: number, v9: ptr, v10: number, v11: number, v12: boolean, v13: ptr, v14: number, v15: ptr, v16: ptr, v17lo: number, v17hi: number, v18: number
	v0 = luaL_checkudata(a0, 1, _str_5)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_16)
		v4 = mread("ptr", v0)
		v5 = v4
	else
		v5 = v1
	end
	v6 = luaL_checkoption(a0, 2, 0, f_setvbuf_modenames)
	v7lo, v7hi = luaL_optinteger(a0, 3, 8192, 0)
	v8lo, v8hi = bit32.arshift(bit32.lshift(v6, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v6, 32 - 32), 32 - 32), 31)
	v9 = (f_setvbuf_mode + bit32.arshift(bit32.lshift(v8lo, 32 - 32), 32 - 32) * 4)
	v10 = mread("u32", v9)
	v11 = setvbuf(v5, 0, v10, v7lo, v7hi)
	v12 = (v11 == 0)
	if v12 then
		lua_pushboolean(a0, 1)
		v18 = 1
	else
		v13 = __errno_location()
		v14 = mread("u32", v13)
		lua_pushnil(a0)
		v15 = strerror(v14)
		v16 = lua_pushfstring(a0, _str_19, v15)
		v17lo, v17hi = bit32.arshift(bit32.lshift(v14, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v14, 32 - 32), 32 - 32), 31)
		lua_pushinteger(a0, v17lo, v17hi)
		v18 = 3
	end
	return v18
end
_functab[277] = f_setvbuf
mwrite("u32", _mfunctab + 1104, 277)

-- i32 (ptr)
function f_write(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: ptr, v5: ptr, v6: number
	v0 = luaL_checkudata(a0, 1, _str_5)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_16)
		v4 = mread("ptr", v0)
		v5 = v4
	else
		v5 = v1
	end
	v6 = g_write(a0, v5, 2)
	return v6
end
_functab[278] = f_write
mwrite("u32", _mfunctab + 1108, 278)

-- i32 (ptr)
function io_gc(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr, v4: number
	v0 = luaL_checkudata(a0, 1, _str_5)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
	else
		lua_getfenv(a0, 1)
		lua_getfield(a0, 4294967295, _str_17)
		v3 = lua_tocfunction(a0, 4294967295)
		v4 = _functab[v3](a0)
	end
	return 0
end
_functab[279] = io_gc
mwrite("u32", _mfunctab + 1112, 279)

-- i32 (ptr)
function io_tostring(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: ptr
	v0 = luaL_checkudata(a0, 1, _str_5)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		lua_pushlstring(a0, _str_32, 13, 0)
	else
		v3 = lua_pushfstring(a0, _str_33, v1)
	end
	return 1
end
_functab[280] = io_tostring
mwrite("u32", _mfunctab + 1116, 280)

-- i32 (ptr)
function io_readline(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: number, v5: number, v6: boolean, v7: ptr, v8: number, v9: ptr, v10: number, v11: boolean, v12: number, v13: boolean, v14: ptr, v15: number, v16: number
	v0 = lua_touserdata(a0, 4294957293)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_20)
	end
	v4 = read_line(a0, v1)
	v5 = ferror(v1)
	v6 = (v5 == 0)
	if v6 then
		v11 = (v4 == 0)
		if v11 then
			v12 = lua_toboolean(a0, 4294957292)
			v13 = (v12 == 0)
			if v13 then
				v16 = 0
			else
				lua_settop(a0, 0)
				lua_pushvalue(a0, 4294957293)
				lua_getfenv(a0, 1)
				lua_getfield(a0, 4294967295, _str_17)
				v14 = lua_tocfunction(a0, 4294967295)
				v15 = _functab[v14](a0)
				v16 = 0
			end
		else
			v16 = 1
		end
	else
		v7 = __errno_location()
		v8 = mread("u32", v7)
		v9 = strerror(v8)
		v10 = luaL_error(a0, _str_19, v9)
		v16 = v10
	end
	return v16
end
_functab[281] = io_readline
mwrite("u32", _mfunctab + 1120, 281)

-- i32 (ptr, ptr)
function read_line(a0: ptr, a1: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: boolean, v4lo: number, v4hi: number, v5: boolean, v6: number, v7: ptr, v8lo: number, v8hi: number, v9: boolean, v10lo: number, v10hi: number, v11: ptr, v12: number, v13: boolean, v14: ptr, v15: ptr, v16: ptr, v17: ptr, v18: ptr, v19: ptr, v20: boolean, v21: number
	local __PC = 0
	while true do
		if __PC == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8216
			llvm_lifetime_start_p0(v0)
			luaL_buffinit(a0, v0)
			v1 = luaL_prepbuffer(v0)
			v2 = fgets(v1, 8192, a1)
			v3 = (v2 == 0)
			if v3 then
				__PC = 5
			else
				v7 = v1
				__PC = 1
			end
		elseif __PC == 1 then
			v8lo, v8hi = strlen(v7)
			v9 = (v8lo == 0 and v8hi == 0)
			if v9 then
				__PC = 4
			else
				__PC = 2
			end
		elseif __PC == 2 then
			v10lo, v10hi = bit32.band(v8lo + 4294967295, 0xFFFFFFFF), bit32.band(v8hi + 4294967295 + (v8lo + 4294967295 >= 0xFFFFFFFF and 1 or 0), 0xFFFFFFFF)
			v11 = (v7 + bit32.arshift(bit32.lshift(v10lo, 32 - 32), 32 - 32))
			v12 = mread("u8", v11)
			v13 = (v12 == 10)
			if v13 then
				__PC = 3
			else
				__PC = 4
			end
		elseif __PC == 3 then
			v14 = mread("ptr", v0)
			v15 = (v14 + bit32.arshift(bit32.lshift(v10lo, 32 - 32), 32 - 32))
			mwrite("ptr", v0, v15)
			luaL_pushresult(v0)
			v21 = 1
			__PC = 6
		elseif __PC == 4 then
			v16 = mread("ptr", v0)
			v17 = (v16 + bit32.arshift(bit32.lshift(v8lo, 32 - 32), 32 - 32))
			mwrite("ptr", v0, v17)
			v18 = luaL_prepbuffer(v0)
			v19 = fgets(v18, 8192, a1)
			v20 = (v19 == 0)
			if v20 then
				__PC = 5
			else
				v7 = v18
				__PC = 1
			end
		elseif __PC == 5 then
			luaL_pushresult(v0)
			v4lo, v4hi = lua_objlen(a0, 4294967295)
			v5 = (v4lo ~= 0 or v4hi ~= 0)
			v6 = (v5 and 1 or 0)
			v21 = v6
			__PC = 6
		elseif __PC == 6 then
			llvm_lifetime_end_p0(v0)
			return v21
		end
	end
end
_functab[282] = read_line
mwrite("u32", _mfunctab + 1124, 282)

-- i32 (ptr, ptr, i32)
function g_read(a0: ptr, a1: ptr, a2: number): number
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: boolean, v5: number, v6: number, v7: number, v8: number, v9: number, v10: number, v11: number, v12: boolean, v13lo: number, v13hi: number, v14: boolean, v15: number, v16: number, v17: boolean, v18: number, v19lo: number, v19hi: number, v20lo: number, v20hi: number, v21: ptr, v22lo: number, v22hi: number, v23lo: number, v23hi: number, v24: ptr, v25: ptr, v26lo: number, v26hi: number, v27: boolean, v28: boolean, v29: boolean, v30: boolean, v31lo: number, v31hi: number, v32: boolean, v33: number, v34: number, v35: ptr, v36: boolean, v37: number, v38: boolean, v39: number, v40: ptr, v41: number, v42: number, v43: boolean, v44: number, v45: number, v46: number, v47lo: number, v47hi: number, v48lo: number, v48hi: number, v49: ptr, v50lo: number, v50hi: number, v51lo: number, v51hi: number, v52: ptr, v53: ptr, v54lo: number, v54hi: number, v55: boolean, v56: boolean, v57: boolean, v58: boolean, v59lo: number, v59hi: number, v60: number, v61: number, v62: number, v63: number, v64: boolean, v65: boolean, v66: boolean, v67: number, v68: number, v69: number, v70: boolean, v71: ptr, v72: number, v73: ptr, v74: ptr, v75lo: number, v75hi: number, v76: boolean, v77: number, v78: number
	local __PC = 0
	while true do
		if __PC == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8216
			_msp += (-_msp) % 8
			v1 = _msp
			_msp += 8
			_msp += (-_msp) % 8
			v2 = _msp
			_msp += 8216
			v3 = lua_gettop(a0)
			clearerr(a1)
			v4 = (v3 == 1)
			if v4 then
				__PC = 26
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v7 = bit32.band((v3 + 19), 4294967295)
			luaL_checkstack(a0, v7, _str_21)
			v8 = bit32.band((v3 + 4294967294), 4294967295)
			v9, v10 = v8, a2
			__PC = 2
		elseif __PC == 2 then
			v11 = lua_type(a0, v10)
			v12 = (v11 == 3)
			if v12 then
				__PC = 18
			else
				__PC = 3
			end
		elseif __PC == 3 then
			v35 = lua_tolstring(a0, v10, 0)
			v36 = (v35 == 0)
			if v36 then
				__PC = 5
			else
				__PC = 4
			end
		elseif __PC == 4 then
			v37 = mread("u8", v35)
			v38 = (v37 == 42)
			if v38 then
				__PC = 6
			else
				__PC = 5
			end
		elseif __PC == 5 then
			v39 = luaL_argerror(a0, v10, _str_22)
			__PC = 6
		elseif __PC == 6 then
			v40 = (v35 + 1)
			v41 = mread("u8", v40)
			if v41 == 110 then
				__PC = 13
			elseif v41 == 108 then
				__PC = 12
			elseif v41 == 97 then
				__PC = 7
			else
				__PC = 17
			end
		elseif __PC == 7 then
			llvm_lifetime_start_p0(v0)
			luaL_buffinit(a0, v0)
			v47lo, v47hi, v48lo, v48hi = 8192, 0, 4294967295, 4294967295
			__PC = 8
		elseif __PC == 8 then
			v49 = luaL_prepbuffer(v0)
			v50lo, v50hi = llvm_umin_i64(v47lo, v47hi, v48lo, v48hi)
			v51lo, v51hi = fread(v49, 1, 0, v50lo, v50hi, a1)
			v52 = mread("ptr", v0)
			v53 = (v52 + bit32.arshift(bit32.lshift(v51lo, 32 - 32), 32 - 32))
			mwrite("ptr", v0, v53)
			v54lo, v54hi = bit32.band(v48lo - v51lo, 0xFFFFFFFF), bit32.band(v48hi - v51hi - (v48lo < v51lo and 1 or 0), 0xFFFFFFFF)
			v55 = (v54lo ~= 0 or v54hi ~= 0)
			v56 = (v51lo == v50lo and v51hi == v50hi)
			v57 = (v56 and v55)
			if v57 then
				v47lo, v47hi, v48lo, v48hi = v50lo, v50hi, v54lo, v54hi
				__PC = 8
			else
				__PC = 9
			end
		elseif __PC == 9 then
			luaL_pushresult(v0)
			v58 = (v54lo == 0 and v54hi == 0)
			if v58 then
				__PC = 11
			else
				__PC = 10
			end
		elseif __PC == 10 then
			v59lo, v59hi = lua_objlen(a0, 4294967295)
			__PC = 11
		elseif __PC == 11 then
			llvm_lifetime_end_p0(v0)
			v61 = 1
			__PC = 25
		elseif __PC == 12 then
			v46 = read_line(a0, a1)
			v61 = v46
			__PC = 25
		elseif __PC == 13 then
			llvm_lifetime_start_p0(v1)
			v42 = __isoc99_fscanf(a1, _str_24, v1)
			v43 = (v42 == 1)
			if v43 then
				__PC = 15
			else
				__PC = 14
			end
		elseif __PC == 14 then
			lua_pushnil(a0)
			v45 = 0
			__PC = 16
		elseif __PC == 15 then
			v44 = mread("f64", v1)
			lua_pushnumber(a0, v44)
			v45 = 1
			__PC = 16
		elseif __PC == 16 then
			llvm_lifetime_end_p0(v1)
			v61 = v45
			__PC = 25
		elseif __PC == 17 then
			v60 = luaL_argerror(a0, v10, _str_23)
			v78 = v60
			__PC = 32
		elseif __PC == 18 then
			v13lo, v13hi = lua_tointeger(a0, v10)
			v14 = (v13lo == 0 and v13hi == 0)
			if v14 then
				__PC = 24
			else
				__PC = 19
			end
		elseif __PC == 19 then
			llvm_lifetime_start_p0(v2)
			luaL_buffinit(a0, v2)
			v19lo, v19hi, v20lo, v20hi = 8192, 0, v13lo, v13hi
			__PC = 20
		elseif __PC == 20 then
			v21 = luaL_prepbuffer(v2)
			v22lo, v22hi = llvm_umin_i64(v19lo, v19hi, v20lo, v20hi)
			v23lo, v23hi = fread(v21, 1, 0, v22lo, v22hi, a1)
			v24 = mread("ptr", v2)
			v25 = (v24 + bit32.arshift(bit32.lshift(v23lo, 32 - 32), 32 - 32))
			mwrite("ptr", v2, v25)
			v26lo, v26hi = bit32.band(v20lo - v23lo, 0xFFFFFFFF), bit32.band(v20hi - v23hi - (v20lo < v23lo and 1 or 0), 0xFFFFFFFF)
			v27 = (v26lo ~= 0 or v26hi ~= 0)
			v28 = (v23lo == v22lo and v23hi == v22hi)
			v29 = (v28 and v27)
			if v29 then
				v19lo, v19hi, v20lo, v20hi = v22lo, v22hi, v26lo, v26hi
				__PC = 20
			else
				__PC = 21
			end
		elseif __PC == 21 then
			luaL_pushresult(v2)
			v30 = (v26lo == 0 and v26hi == 0)
			if v30 then
				v34 = 1
				__PC = 23
			else
				__PC = 22
			end
		elseif __PC == 22 then
			v31lo, v31hi = lua_objlen(a0, 4294967295)
			v32 = (v31lo ~= 0 or v31hi ~= 0)
			v33 = (v32 and 1 or 0)
			v34 = v33
			__PC = 23
		elseif __PC == 23 then
			llvm_lifetime_end_p0(v2)
			v61 = v34
			__PC = 25
		elseif __PC == 24 then
			v15 = getc(a1)
			v16 = ungetc(v15, a1)
			lua_pushlstring(a0, 0, 0, 0)
			v17 = (v15 ~= 4294967295)
			v18 = (v17 and 1 or 0)
			v61 = v18
			__PC = 25
		elseif __PC == 25 then
			v62 = bit32.band((v10 + 1), 4294967295)
			v63 = bit32.band((v9 + 4294967295), 4294967295)
			v64 = (v9 ~= 0)
			v65 = (v61 ~= 0)
			v66 = (if v64 then v65 else false)
			if v66 then
				v9, v10 = v63, v62
				__PC = 2
			else
				v67, v68 = v61, v62
				__PC = 27
			end
		elseif __PC == 26 then
			v5 = read_line(a0, a1)
			v6 = bit32.band((a2 + 1), 4294967295)
			v67, v68 = v5, v6
			__PC = 27
		elseif __PC == 27 then
			v69 = ferror(a1)
			v70 = (v69 == 0)
			if v70 then
				__PC = 29
			else
				__PC = 28
			end
		elseif __PC == 28 then
			v71 = __errno_location()
			v72 = mread("u32", v71)
			lua_pushnil(a0)
			v73 = strerror(v72)
			v74 = lua_pushfstring(a0, _str_19, v73)
			v75lo, v75hi = bit32.arshift(bit32.lshift(v72, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v72, 32 - 32), 32 - 32), 31)
			lua_pushinteger(a0, v75lo, v75hi)
			v78 = 3
			__PC = 32
		elseif __PC == 29 then
			v76 = (v67 == 0)
			if v76 then
				__PC = 30
			else
				__PC = 31
			end
		elseif __PC == 30 then
			lua_settop(a0, 4294967294)
			lua_pushnil(a0)
			__PC = 31
		elseif __PC == 31 then
			v77 = bit32.band((v68 - a2), 4294967295)
			v78 = v77
			__PC = 32
		elseif __PC == 32 then
			return v78
		end
	end
end
_functab[283] = g_read
mwrite("u32", _mfunctab + 1128, 283)

-- i32 (ptr, ptr, i32)
function g_write(a0: ptr, a1: ptr, a2: number): number
	local v0: ptr, v1: number, v2: number, v3: boolean, v4: number, v5: number, v6: number, v7: number, v8: boolean, v9: boolean, v10: number, v11: number, v12: boolean, v13: number, v14: ptr, v15: boolean, v16lo: number, v16hi: number, v17lo: number, v17hi: number, v18lo: number, v18hi: number, v19: boolean, v20: number, v21: number, v22: number, v23: number, v24: boolean, v25: number, v26: number, v27: number, v28: number, v29: boolean, v30: boolean, v31: ptr, v32: number, v33: ptr, v34: ptr, v35lo: number, v35hi: number, v36: number
	local __PC = 0
	while true do
		if __PC == 0 then
			_msp += (-_msp) % 8
			v0 = _msp
			_msp += 8
			v1 = lua_gettop(a0)
			v2 = bit32.band((v1 + 4294967295), 4294967295)
			v3 = (v2 == 0)
			if v3 then
				__PC = 12
			else
				v4, v5, v6 = v2, a2, 1
				__PC = 1
			end
		elseif __PC == 1 then
			v7 = lua_type(a0, v5)
			v8 = (v7 == 3)
			if v8 then
				__PC = 5
			else
				__PC = 2
			end
		elseif __PC == 2 then
			llvm_lifetime_start_p0(v0)
			v14 = luaL_checklstring(a0, v5, v0)
			v15 = (v6 == 0)
			if v15 then
				v21 = 0
				__PC = 4
			else
				__PC = 3
			end
		elseif __PC == 3 then
			v16lo, v16hi = mread("u32", v0), mread("u32", (v0 + 4))
			v17lo, v17hi = fwrite(v14, 1, 0, v16lo, v16hi, a1)
			v18lo, v18hi = mread("u32", v0), mread("u32", (v0 + 4))
			v19 = (v17lo == v18lo and v17hi == v18hi)
			v20 = (v19 and 1 or 0)
			v21 = v20
			__PC = 4
		elseif __PC == 4 then
			llvm_lifetime_end_p0(v0)
			v22 = v21
			__PC = 7
		elseif __PC == 5 then
			v9 = (v6 == 0)
			if v9 then
				__PC = 9
			else
				__PC = 6
			end
		elseif __PC == 6 then
			v10 = lua_tonumber(a0, v5)
			v11 = fprintf(a1, _str_31, v10)
			v12 = (bit32.arshift(bit32.lshift(v11, 32 - 32), 32 - 32) > bit32.arshift(bit32.lshift(0, 32 - 32), 32 - 32))
			v13 = (v12 and 1 or 0)
			v22 = v13
			__PC = 7
		elseif __PC == 7 then
			v23 = bit32.band((v4 + 4294967295), 4294967295)
			v24 = (v23 == 0)
			if v24 then
				__PC = 8
			else
				v25, v26 = v23, v22
				__PC = 10
			end
		elseif __PC == 8 then
			v30 = (v22 == 0)
			if v30 then
				__PC = 11
			else
				__PC = 12
			end
		elseif __PC == 9 then
			v28 = bit32.band((v4 + 4294967295), 4294967295)
			v29 = (v28 == 0)
			if v29 then
				__PC = 11
			else
				v25, v26 = v28, 0
				__PC = 10
			end
		elseif __PC == 10 then
			v27 = bit32.band((v5 + 1), 4294967295)
			v4, v5, v6 = v25, v27, v26
			__PC = 1
		elseif __PC == 11 then
			v31 = __errno_location()
			v32 = mread("u32", v31)
			lua_pushnil(a0)
			v33 = strerror(v32)
			v34 = lua_pushfstring(a0, _str_19, v33)
			v35lo, v35hi = bit32.arshift(bit32.lshift(v32, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v32, 32 - 32), 32 - 32), 31)
			lua_pushinteger(a0, v35lo, v35hi)
			v36 = 3
			__PC = 13
		elseif __PC == 12 then
			lua_pushboolean(a0, 1)
			v36 = 1
			__PC = 13
		elseif __PC == 13 then
			return v36
		end
	end
end
_functab[284] = g_write
mwrite("u32", _mfunctab + 1132, 284)

-- i32 (ptr)
function io_flush(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: number, v5: boolean, v6: ptr, v7: number, v8: ptr, v9: ptr, v10lo: number, v10hi: number, v11: number
	lua_rawgeti(a0, 4294957295, 2)
	v0 = lua_touserdata(a0, 4294967295)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_39, _str_36)
	end
	v4 = fflush(v1)
	v5 = (v4 == 0)
	if v5 then
		lua_pushboolean(a0, 1)
		v11 = 1
	else
		v6 = __errno_location()
		v7 = mread("u32", v6)
		lua_pushnil(a0)
		v8 = strerror(v7)
		v9 = lua_pushfstring(a0, _str_19, v8)
		v10lo, v10hi = bit32.arshift(bit32.lshift(v7, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v7, 32 - 32), 32 - 32), 31)
		lua_pushinteger(a0, v10lo, v10hi)
		v11 = 3
	end
	return v11
end
_functab[285] = io_flush
mwrite("u32", _mfunctab + 1136, 285)

-- i32 (ptr)
function io_input(a0: ptr): number
	g_iofile(a0, 1, _str_40)
	return 1
end
_functab[286] = io_input
mwrite("u32", _mfunctab + 1140, 286)

-- i32 (ptr)
function io_lines(a0: ptr): number
	local v0: number, v1: boolean, v2: ptr, v3: ptr, v4: boolean, v5: number, v6: ptr, v7: ptr, v8: number, v9: ptr, v10: boolean, v11: ptr, v12: number, v13: ptr, v14: ptr, v15: ptr, v16: number, v17: number, v18: number, v19: number
	v0 = lua_type(a0, 1)
	v1 = (bit32.arshift(bit32.lshift(v0, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(1, 32 - 32), 32 - 32))
	if v1 then
		lua_rawgeti(a0, 4294957295, 1)
		v2 = luaL_checkudata(a0, 1, _str_5)
		v3 = mread("ptr", v2)
		v4 = (v3 == 0)
		if v4 then
			v5 = luaL_error(a0, _str_16)
			v18, v19 = 1, 0
		else
			v18, v19 = 1, 0
		end
	else
		v6 = luaL_checklstring(a0, 1, 0)
		v7 = lua_newuserdata(a0, 8, 0)
		mwrite("ptr", v7, 0)
		lua_getfield(a0, 4294957296, _str_5)
		v8 = lua_setmetatable(a0, 4294967294)
		v9 = fopen(v6, _str_40)
		mwrite("ptr", v7, v9)
		v10 = (v9 == 0)
		if v10 then
			v11 = __errno_location()
			v12 = mread("u32", v11)
			v13 = strerror(v12)
			v14 = lua_pushfstring(a0, _str_18, v6, v13)
			v15 = lua_tolstring(a0, 4294967295, 0)
			v16 = luaL_argerror(a0, 1, v15)
		end
		v17 = lua_gettop(a0)
		v18, v19 = v17, 1
	end
	lua_pushvalue(a0, v18)
	lua_pushboolean(a0, v19)
	lua_pushcclosure(a0, 281, 2)
	return 1
end
_functab[287] = io_lines
mwrite("u32", _mfunctab + 1144, 287)

-- i32 (ptr)
function io_open(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: ptr, v5: boolean, v6: ptr, v7: number, v8: boolean, v9: ptr, v10: ptr, v11: ptr, v12lo: number, v12hi: number, v13: number
	v0 = luaL_checklstring(a0, 1, 0)
	v1 = luaL_optlstring(a0, 2, _str_40, 0)
	v2 = lua_newuserdata(a0, 8, 0)
	mwrite("ptr", v2, 0)
	lua_getfield(a0, 4294957296, _str_5)
	v3 = lua_setmetatable(a0, 4294967294)
	v4 = fopen(v0, v1)
	mwrite("ptr", v2, v4)
	v5 = (v4 == 0)
	if v5 then
		v6 = __errno_location()
		v7 = mread("u32", v6)
		lua_pushnil(a0)
		v8 = (v0 == 0)
		v9 = strerror(v7)
		if v8 then
			v11 = lua_pushfstring(a0, _str_19, v9)
		else
			v10 = lua_pushfstring(a0, _str_18, v0, v9)
		end
		v12lo, v12hi = bit32.arshift(bit32.lshift(v7, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v7, 32 - 32), 32 - 32), 31)
		lua_pushinteger(a0, v12lo, v12hi)
		v13 = 3
	else
		v13 = 1
	end
	return v13
end
_functab[288] = io_open
mwrite("u32", _mfunctab + 1148, 288)

-- i32 (ptr)
function io_output(a0: ptr): number
	g_iofile(a0, 2, _str_41)
	return 1
end
_functab[289] = io_output
mwrite("u32", _mfunctab + 1152, 289)

-- i32 (ptr)
function io_popen(a0: ptr): number
	local v0: ptr, v1: ptr, v2: ptr, v3: number, v4: number, v5: ptr, v6: number, v7: boolean, v8: ptr, v9: ptr, v10: ptr, v11lo: number, v11hi: number
	v0 = luaL_checklstring(a0, 1, 0)
	v1 = luaL_optlstring(a0, 2, _str_40, 0)
	v2 = lua_newuserdata(a0, 8, 0)
	mwrite("ptr", v2, 0)
	lua_getfield(a0, 4294957296, _str_5)
	v3 = lua_setmetatable(a0, 4294967294)
	v4 = luaL_error(a0, _str_42)
	mwrite("ptr", v2, 0)
	v5 = __errno_location()
	v6 = mread("u32", v5)
	lua_pushnil(a0)
	v7 = (v0 == 0)
	v8 = strerror(v6)
	if v7 then
		v10 = lua_pushfstring(a0, _str_19, v8)
	else
		v9 = lua_pushfstring(a0, _str_18, v0, v8)
	end
	v11lo, v11hi = bit32.arshift(bit32.lshift(v6, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v6, 32 - 32), 32 - 32), 31)
	lua_pushinteger(a0, v11lo, v11hi)
	return 3
end
_functab[290] = io_popen
mwrite("u32", _mfunctab + 1156, 290)

-- i32 (ptr)
function io_read(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: number
	lua_rawgeti(a0, 4294957295, 1)
	v0 = lua_touserdata(a0, 4294967295)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_39, _str_34)
	end
	v4 = g_read(a0, v1, 1)
	return v4
end
_functab[291] = io_read
mwrite("u32", _mfunctab + 1160, 291)

-- i32 (ptr)
function io_tmpfile(a0: ptr): number
	local v0: ptr, v1: number, v2: ptr, v3: boolean, v4: ptr, v5: number, v6: ptr, v7: ptr, v8lo: number, v8hi: number, v9: number
	v0 = lua_newuserdata(a0, 8, 0)
	mwrite("ptr", v0, 0)
	lua_getfield(a0, 4294957296, _str_5)
	v1 = lua_setmetatable(a0, 4294967294)
	v2 = tmpfile()
	mwrite("ptr", v0, v2)
	v3 = (v2 == 0)
	if v3 then
		v4 = __errno_location()
		v5 = mread("u32", v4)
		lua_pushnil(a0)
		v6 = strerror(v5)
		v7 = lua_pushfstring(a0, _str_19, v6)
		v8lo, v8hi = bit32.arshift(bit32.lshift(v5, 32 - 32), 32 - 32), bit32.arshift(bit32.arshift(bit32.lshift(v5, 32 - 32), 32 - 32), 31)
		lua_pushinteger(a0, v8lo, v8hi)
		v9 = 3
	else
		v9 = 1
	end
	return v9
end
_functab[292] = io_tmpfile
mwrite("u32", _mfunctab + 1164, 292)

-- i32 (ptr)
function io_type(a0: ptr): number
	local v0: ptr, v1: boolean, v2: number, v3: boolean, v4: number, v5: boolean, v6: ptr, v7: boolean
	local __PC = 0
	while true do
		if __PC == 0 then
			luaL_checkany(a0, 1)
			v0 = lua_touserdata(a0, 1)
			lua_getfield(a0, 4294957296, _str_5)
			v1 = (v0 == 0)
			if v1 then
				__PC = 6
			else
				__PC = 1
			end
		elseif __PC == 1 then
			v2 = lua_getmetatable(a0, 1)
			v3 = (v2 == 0)
			if v3 then
				__PC = 6
			else
				__PC = 2
			end
		elseif __PC == 2 then
			v4 = lua_rawequal(a0, 4294967294, 4294967295)
			v5 = (v4 == 0)
			if v5 then
				__PC = 6
			else
				__PC = 3
			end
		elseif __PC == 3 then
			v6 = mread("ptr", v0)
			v7 = (v6 == 0)
			if v7 then
				__PC = 5
			else
				__PC = 4
			end
		elseif __PC == 4 then
			lua_pushlstring(a0, _str_44, 4, 0)
			__PC = 7
		elseif __PC == 5 then
			lua_pushlstring(a0, _str_43, 11, 0)
			__PC = 7
		elseif __PC == 6 then
			lua_pushnil(a0)
			__PC = 7
		elseif __PC == 7 then
			return 1
		end
	end
end
_functab[293] = io_type
mwrite("u32", _mfunctab + 1168, 293)

-- i32 (ptr)
function io_write(a0: ptr): number
	local v0: ptr, v1: ptr, v2: boolean, v3: number, v4: number
	lua_rawgeti(a0, 4294957295, 2)
	v0 = lua_touserdata(a0, 4294967295)
	v1 = mread("ptr", v0)
	v2 = (v1 == 0)
	if v2 then
		v3 = luaL_error(a0, _str_39, _str_36)
	end
	v4 = g_write(a0, v1, 1)
	return v4
end
_functab[294] = io_write
mwrite("u32", _mfunctab + 1172, 294)

-- void (ptr, i32, ptr)
function g_iofile(a0: ptr, a1: number, a2: ptr): unknown
	local v0: number, v1: boolean, v2: ptr, v3: boolean, v4: ptr, v5: number, v6: ptr, v7: boolean, v8: ptr, v9: number, v10: ptr, v11: ptr, v12: ptr, v13: number, v14: ptr, v15: ptr, v16: boolean, v17: number
	v0 = lua_type(a0, 1)
	v1 = (bit32.arshift(bit32.lshift(v0, 32 - 32), 32 - 32) < bit32.arshift(bit32.lshift(1, 32 - 32), 32 - 32))
	if v1 then
	else
		v2 = lua_tolstring(a0, 1, 0)
		v3 = (v2 == 0)
		if v3 then
			v14 = luaL_checkudata(a0, 1, _str_5)
			v15 = mread("ptr", v14)
			v16 = (v15 == 0)
			if v16 then
				v17 = luaL_error(a0, _str_16)
			end
			lua_pushvalue(a0, 1)
		else
			v4 = lua_newuserdata(a0, 8, 0)
			mwrite("ptr", v4, 0)
			lua_getfield(a0, 4294957296, _str_5)
			v5 = lua_setmetatable(a0, 4294967294)
			v6 = fopen(v2, a2)
			mwrite("ptr", v4, v6)
			v7 = (v6 == 0)
			if v7 then
				v8 = __errno_location()
				v9 = mread("u32", v8)
				v10 = strerror(v9)
				v11 = lua_pushfstring(a0, _str_18, v2, v10)
				v12 = lua_tolstring(a0, 4294967295, 0)
				v13 = luaL_argerror(a0, 1, v12)
			end
		end
		lua_rawseti(a0, 4294957295, a1)
	end
	lua_rawgeti(a0, 4294957295, a1)
	return
end
_functab[295] = g_iofile
mwrite("u32", _mfunctab + 1176, 295)

mwrite("u8", _str + 0, 105)
mwrite("u8", _str + 1, 111)
mwrite("ptr", iolib + 0, _str_7)
mwrite("ptr", iolib + 8, 272)
mwrite("ptr", iolib + 16, _str_8)
mwrite("ptr", iolib + 24, 285)
mwrite("ptr", iolib + 32, _str_34)
mwrite("ptr", iolib + 40, 286)
mwrite("ptr", iolib + 48, _str_9)
mwrite("ptr", iolib + 56, 287)
mwrite("ptr", iolib + 64, _str_35)
mwrite("ptr", iolib + 72, 288)
mwrite("ptr", iolib + 80, _str_36)
mwrite("ptr", iolib + 88, 289)
mwrite("ptr", iolib + 96, _str_4)
mwrite("ptr", iolib + 104, 290)
mwrite("ptr", iolib + 112, _str_10)
mwrite("ptr", iolib + 120, 291)
mwrite("ptr", iolib + 128, _str_37)
mwrite("ptr", iolib + 136, 292)
mwrite("ptr", iolib + 144, _str_38)
mwrite("ptr", iolib + 152, 293)
mwrite("ptr", iolib + 160, _str_13)
mwrite("ptr", iolib + 168, 294)
mwrite("u8", _str_1 + 0, 115)
mwrite("u8", _str_1 + 1, 116)
mwrite("u8", _str_1 + 2, 100)
mwrite("u8", _str_1 + 3, 105)
mwrite("u8", _str_1 + 4, 110)
mwrite("u8", _str_2 + 0, 115)
mwrite("u8", _str_2 + 1, 116)
mwrite("u8", _str_2 + 2, 100)
mwrite("u8", _str_2 + 3, 111)
mwrite("u8", _str_2 + 4, 117)
mwrite("u8", _str_2 + 5, 116)
mwrite("u8", _str_3 + 0, 115)
mwrite("u8", _str_3 + 1, 116)
mwrite("u8", _str_3 + 2, 100)
mwrite("u8", _str_3 + 3, 101)
mwrite("u8", _str_3 + 4, 114)
mwrite("u8", _str_3 + 5, 114)
mwrite("u8", _str_4 + 0, 112)
mwrite("u8", _str_4 + 1, 111)
mwrite("u8", _str_4 + 2, 112)
mwrite("u8", _str_4 + 3, 101)
mwrite("u8", _str_4 + 4, 110)
mwrite("u8", _str_5 + 0, 70)
mwrite("u8", _str_5 + 1, 73)
mwrite("u8", _str_5 + 2, 76)
mwrite("u8", _str_5 + 3, 69)
mwrite("u8", _str_5 + 4, 42)
mwrite("u8", _str_6 + 0, 95)
mwrite("u8", _str_6 + 1, 95)
mwrite("u8", _str_6 + 2, 105)
mwrite("u8", _str_6 + 3, 110)
mwrite("u8", _str_6 + 4, 100)
mwrite("u8", _str_6 + 5, 101)
mwrite("u8", _str_6 + 6, 120)
mwrite("ptr", flib + 0, _str_7)
mwrite("ptr", flib + 8, 272)
mwrite("ptr", flib + 16, _str_8)
mwrite("ptr", flib + 24, 273)
mwrite("ptr", flib + 32, _str_9)
mwrite("ptr", flib + 40, 274)
mwrite("ptr", flib + 48, _str_10)
mwrite("ptr", flib + 56, 275)
mwrite("ptr", flib + 64, _str_11)
mwrite("ptr", flib + 72, 276)
mwrite("ptr", flib + 80, _str_12)
mwrite("ptr", flib + 88, 277)
mwrite("ptr", flib + 96, _str_13)
mwrite("ptr", flib + 104, 278)
mwrite("ptr", flib + 112, _str_14)
mwrite("ptr", flib + 120, 279)
mwrite("ptr", flib + 128, _str_15)
mwrite("ptr", flib + 136, 280)
mwrite("u8", _str_7 + 0, 99)
mwrite("u8", _str_7 + 1, 108)
mwrite("u8", _str_7 + 2, 111)
mwrite("u8", _str_7 + 3, 115)
mwrite("u8", _str_7 + 4, 101)
mwrite("u8", _str_8 + 0, 102)
mwrite("u8", _str_8 + 1, 108)
mwrite("u8", _str_8 + 2, 117)
mwrite("u8", _str_8 + 3, 115)
mwrite("u8", _str_8 + 4, 104)
mwrite("u8", _str_9 + 0, 108)
mwrite("u8", _str_9 + 1, 105)
mwrite("u8", _str_9 + 2, 110)
mwrite("u8", _str_9 + 3, 101)
mwrite("u8", _str_9 + 4, 115)
mwrite("u8", _str_10 + 0, 114)
mwrite("u8", _str_10 + 1, 101)
mwrite("u8", _str_10 + 2, 97)
mwrite("u8", _str_10 + 3, 100)
mwrite("u8", _str_11 + 0, 115)
mwrite("u8", _str_11 + 1, 101)
mwrite("u8", _str_11 + 2, 101)
mwrite("u8", _str_11 + 3, 107)
mwrite("u8", _str_12 + 0, 115)
mwrite("u8", _str_12 + 1, 101)
mwrite("u8", _str_12 + 2, 116)
mwrite("u8", _str_12 + 3, 118)
mwrite("u8", _str_12 + 4, 98)
mwrite("u8", _str_12 + 5, 117)
mwrite("u8", _str_12 + 6, 102)
mwrite("u8", _str_13 + 0, 119)
mwrite("u8", _str_13 + 1, 114)
mwrite("u8", _str_13 + 2, 105)
mwrite("u8", _str_13 + 3, 116)
mwrite("u8", _str_13 + 4, 101)
mwrite("u8", _str_14 + 0, 95)
mwrite("u8", _str_14 + 1, 95)
mwrite("u8", _str_14 + 2, 103)
mwrite("u8", _str_14 + 3, 99)
mwrite("u8", _str_15 + 0, 95)
mwrite("u8", _str_15 + 1, 95)
mwrite("u8", _str_15 + 2, 116)
mwrite("u8", _str_15 + 3, 111)
mwrite("u8", _str_15 + 4, 115)
mwrite("u8", _str_15 + 5, 116)
mwrite("u8", _str_15 + 6, 114)
mwrite("u8", _str_15 + 7, 105)
mwrite("u8", _str_15 + 8, 110)
mwrite("u8", _str_15 + 9, 103)
mwrite("u8", _str_16 + 0, 97)
mwrite("u8", _str_16 + 1, 116)
mwrite("u8", _str_16 + 2, 116)
mwrite("u8", _str_16 + 3, 101)
mwrite("u8", _str_16 + 4, 109)
mwrite("u8", _str_16 + 5, 112)
mwrite("u8", _str_16 + 6, 116)
mwrite("u8", _str_16 + 7, 32)
mwrite("u8", _str_16 + 8, 116)
mwrite("u8", _str_16 + 9, 111)
mwrite("u8", _str_16 + 10, 32)
mwrite("u8", _str_16 + 11, 117)
mwrite("u8", _str_16 + 12, 115)
mwrite("u8", _str_16 + 13, 101)
mwrite("u8", _str_16 + 14, 32)
mwrite("u8", _str_16 + 15, 97)
mwrite("u8", _str_16 + 16, 32)
mwrite("u8", _str_16 + 17, 99)
mwrite("u8", _str_16 + 18, 108)
mwrite("u8", _str_16 + 19, 111)
mwrite("u8", _str_16 + 20, 115)
mwrite("u8", _str_16 + 21, 101)
mwrite("u8", _str_16 + 22, 100)
mwrite("u8", _str_16 + 23, 32)
mwrite("u8", _str_16 + 24, 102)
mwrite("u8", _str_16 + 25, 105)
mwrite("u8", _str_16 + 26, 108)
mwrite("u8", _str_16 + 27, 101)
mwrite("u8", _str_17 + 0, 95)
mwrite("u8", _str_17 + 1, 95)
mwrite("u8", _str_17 + 2, 99)
mwrite("u8", _str_17 + 3, 108)
mwrite("u8", _str_17 + 4, 111)
mwrite("u8", _str_17 + 5, 115)
mwrite("u8", _str_17 + 6, 101)
mwrite("u8", _str_18 + 0, 37)
mwrite("u8", _str_18 + 1, 115)
mwrite("u8", _str_18 + 2, 58)
mwrite("u8", _str_18 + 3, 32)
mwrite("u8", _str_18 + 4, 37)
mwrite("u8", _str_18 + 5, 115)
mwrite("u8", _str_19 + 0, 37)
mwrite("u8", _str_19 + 1, 115)
mwrite("u8", _str_20 + 0, 102)
mwrite("u8", _str_20 + 1, 105)
mwrite("u8", _str_20 + 2, 108)
mwrite("u8", _str_20 + 3, 101)
mwrite("u8", _str_20 + 4, 32)
mwrite("u8", _str_20 + 5, 105)
mwrite("u8", _str_20 + 6, 115)
mwrite("u8", _str_20 + 7, 32)
mwrite("u8", _str_20 + 8, 97)
mwrite("u8", _str_20 + 9, 108)
mwrite("u8", _str_20 + 10, 114)
mwrite("u8", _str_20 + 11, 101)
mwrite("u8", _str_20 + 12, 97)
mwrite("u8", _str_20 + 13, 100)
mwrite("u8", _str_20 + 14, 121)
mwrite("u8", _str_20 + 15, 32)
mwrite("u8", _str_20 + 16, 99)
mwrite("u8", _str_20 + 17, 108)
mwrite("u8", _str_20 + 18, 111)
mwrite("u8", _str_20 + 19, 115)
mwrite("u8", _str_20 + 20, 101)
mwrite("u8", _str_20 + 21, 100)
mwrite("u8", _str_21 + 0, 116)
mwrite("u8", _str_21 + 1, 111)
mwrite("u8", _str_21 + 2, 111)
mwrite("u8", _str_21 + 3, 32)
mwrite("u8", _str_21 + 4, 109)
mwrite("u8", _str_21 + 5, 97)
mwrite("u8", _str_21 + 6, 110)
mwrite("u8", _str_21 + 7, 121)
mwrite("u8", _str_21 + 8, 32)
mwrite("u8", _str_21 + 9, 97)
mwrite("u8", _str_21 + 10, 114)
mwrite("u8", _str_21 + 11, 103)
mwrite("u8", _str_21 + 12, 117)
mwrite("u8", _str_21 + 13, 109)
mwrite("u8", _str_21 + 14, 101)
mwrite("u8", _str_21 + 15, 110)
mwrite("u8", _str_21 + 16, 116)
mwrite("u8", _str_21 + 17, 115)
mwrite("u8", _str_22 + 0, 105)
mwrite("u8", _str_22 + 1, 110)
mwrite("u8", _str_22 + 2, 118)
mwrite("u8", _str_22 + 3, 97)
mwrite("u8", _str_22 + 4, 108)
mwrite("u8", _str_22 + 5, 105)
mwrite("u8", _str_22 + 6, 100)
mwrite("u8", _str_22 + 7, 32)
mwrite("u8", _str_22 + 8, 111)
mwrite("u8", _str_22 + 9, 112)
mwrite("u8", _str_22 + 10, 116)
mwrite("u8", _str_22 + 11, 105)
mwrite("u8", _str_22 + 12, 111)
mwrite("u8", _str_22 + 13, 110)
mwrite("u8", _str_23 + 0, 105)
mwrite("u8", _str_23 + 1, 110)
mwrite("u8", _str_23 + 2, 118)
mwrite("u8", _str_23 + 3, 97)
mwrite("u8", _str_23 + 4, 108)
mwrite("u8", _str_23 + 5, 105)
mwrite("u8", _str_23 + 6, 100)
mwrite("u8", _str_23 + 7, 32)
mwrite("u8", _str_23 + 8, 102)
mwrite("u8", _str_23 + 9, 111)
mwrite("u8", _str_23 + 10, 114)
mwrite("u8", _str_23 + 11, 109)
mwrite("u8", _str_23 + 12, 97)
mwrite("u8", _str_23 + 13, 116)
mwrite("u8", _str_24 + 0, 37)
mwrite("u8", _str_24 + 1, 108)
mwrite("u8", _str_24 + 2, 102)
mwrite("u32", f_seek_mode + 4, 1)
mwrite("u32", f_seek_mode + 8, 2)
mwrite("ptr", f_seek_modenames + 0, _str_25)
mwrite("ptr", f_seek_modenames + 8, _str_26)
mwrite("ptr", f_seek_modenames + 16, _str_27)
mwrite("u8", _str_25 + 0, 115)
mwrite("u8", _str_25 + 1, 101)
mwrite("u8", _str_25 + 2, 116)
mwrite("u8", _str_26 + 0, 99)
mwrite("u8", _str_26 + 1, 117)
mwrite("u8", _str_26 + 2, 114)
mwrite("u8", _str_27 + 0, 101)
mwrite("u8", _str_27 + 1, 110)
mwrite("u8", _str_27 + 2, 100)
mwrite("u32", f_setvbuf_mode + 0, 2)
mwrite("u32", f_setvbuf_mode + 8, 1)
mwrite("ptr", f_setvbuf_modenames + 0, _str_28)
mwrite("ptr", f_setvbuf_modenames + 8, _str_29)
mwrite("ptr", f_setvbuf_modenames + 16, _str_30)
mwrite("u8", _str_28 + 0, 110)
mwrite("u8", _str_28 + 1, 111)
mwrite("u8", _str_29 + 0, 102)
mwrite("u8", _str_29 + 1, 117)
mwrite("u8", _str_29 + 2, 108)
mwrite("u8", _str_29 + 3, 108)
mwrite("u8", _str_30 + 0, 108)
mwrite("u8", _str_30 + 1, 105)
mwrite("u8", _str_30 + 2, 110)
mwrite("u8", _str_30 + 3, 101)
mwrite("u8", _str_31 + 0, 37)
mwrite("u8", _str_31 + 1, 46)
mwrite("u8", _str_31 + 2, 49)
mwrite("u8", _str_31 + 3, 52)
mwrite("u8", _str_31 + 4, 103)
mwrite("u8", _str_32 + 0, 102)
mwrite("u8", _str_32 + 1, 105)
mwrite("u8", _str_32 + 2, 108)
mwrite("u8", _str_32 + 3, 101)
mwrite("u8", _str_32 + 4, 32)
mwrite("u8", _str_32 + 5, 40)
mwrite("u8", _str_32 + 6, 99)
mwrite("u8", _str_32 + 7, 108)
mwrite("u8", _str_32 + 8, 111)
mwrite("u8", _str_32 + 9, 115)
mwrite("u8", _str_32 + 10, 101)
mwrite("u8", _str_32 + 11, 100)
mwrite("u8", _str_32 + 12, 41)
mwrite("u8", _str_33 + 0, 102)
mwrite("u8", _str_33 + 1, 105)
mwrite("u8", _str_33 + 2, 108)
mwrite("u8", _str_33 + 3, 101)
mwrite("u8", _str_33 + 4, 32)
mwrite("u8", _str_33 + 5, 40)
mwrite("u8", _str_33 + 6, 37)
mwrite("u8", _str_33 + 7, 112)
mwrite("u8", _str_33 + 8, 41)
mwrite("u8", _str_34 + 0, 105)
mwrite("u8", _str_34 + 1, 110)
mwrite("u8", _str_34 + 2, 112)
mwrite("u8", _str_34 + 3, 117)
mwrite("u8", _str_34 + 4, 116)
mwrite("u8", _str_35 + 0, 111)
mwrite("u8", _str_35 + 1, 112)
mwrite("u8", _str_35 + 2, 101)
mwrite("u8", _str_35 + 3, 110)
mwrite("u8", _str_36 + 0, 111)
mwrite("u8", _str_36 + 1, 117)
mwrite("u8", _str_36 + 2, 116)
mwrite("u8", _str_36 + 3, 112)
mwrite("u8", _str_36 + 4, 117)
mwrite("u8", _str_36 + 5, 116)
mwrite("u8", _str_37 + 0, 116)
mwrite("u8", _str_37 + 1, 109)
mwrite("u8", _str_37 + 2, 112)
mwrite("u8", _str_37 + 3, 102)
mwrite("u8", _str_37 + 4, 105)
mwrite("u8", _str_37 + 5, 108)
mwrite("u8", _str_37 + 6, 101)
mwrite("u8", _str_38 + 0, 116)
mwrite("u8", _str_38 + 1, 121)
mwrite("u8", _str_38 + 2, 112)
mwrite("u8", _str_38 + 3, 101)
mwrite("u8", _str_39 + 0, 115)
mwrite("u8", _str_39 + 1, 116)
mwrite("u8", _str_39 + 2, 97)
mwrite("u8", _str_39 + 3, 110)
mwrite("u8", _str_39 + 4, 100)
mwrite("u8", _str_39 + 5, 97)
mwrite("u8", _str_39 + 6, 114)
mwrite("u8", _str_39 + 7, 100)
mwrite("u8", _str_39 + 8, 32)
mwrite("u8", _str_39 + 9, 37)
mwrite("u8", _str_39 + 10, 115)
mwrite("u8", _str_39 + 11, 32)
mwrite("u8", _str_39 + 12, 102)
mwrite("u8", _str_39 + 13, 105)
mwrite("u8", _str_39 + 14, 108)
mwrite("u8", _str_39 + 15, 101)
mwrite("u8", _str_39 + 16, 32)
mwrite("u8", _str_39 + 17, 105)
mwrite("u8", _str_39 + 18, 115)
mwrite("u8", _str_39 + 19, 32)
mwrite("u8", _str_39 + 20, 99)
mwrite("u8", _str_39 + 21, 108)
mwrite("u8", _str_39 + 22, 111)
mwrite("u8", _str_39 + 23, 115)
mwrite("u8", _str_39 + 24, 101)
mwrite("u8", _str_39 + 25, 100)
mwrite("u8", _str_40 + 0, 114)
mwrite("u8", _str_41 + 0, 119)
mwrite("u8", _str_42 + 0, 39)
mwrite("u8", _str_42 + 1, 112)
mwrite("u8", _str_42 + 2, 111)
mwrite("u8", _str_42 + 3, 112)
mwrite("u8", _str_42 + 4, 101)
mwrite("u8", _str_42 + 5, 110)
mwrite("u8", _str_42 + 6, 39)
mwrite("u8", _str_42 + 7, 32)
mwrite("u8", _str_42 + 8, 110)
mwrite("u8", _str_42 + 9, 111)
mwrite("u8", _str_42 + 10, 116)
mwrite("u8", _str_42 + 11, 32)
mwrite("u8", _str_42 + 12, 115)
mwrite("u8", _str_42 + 13, 117)
mwrite("u8", _str_42 + 14, 112)
mwrite("u8", _str_42 + 15, 112)
mwrite("u8", _str_42 + 16, 111)
mwrite("u8", _str_42 + 17, 114)
mwrite("u8", _str_42 + 18, 116)
mwrite("u8", _str_42 + 19, 101)
mwrite("u8", _str_42 + 20, 100)
mwrite("u8", _str_43 + 0, 99)
mwrite("u8", _str_43 + 1, 108)
mwrite("u8", _str_43 + 2, 111)
mwrite("u8", _str_43 + 3, 115)
mwrite("u8", _str_43 + 4, 101)
mwrite("u8", _str_43 + 5, 100)
mwrite("u8", _str_43 + 6, 32)
mwrite("u8", _str_43 + 7, 102)
mwrite("u8", _str_43 + 8, 105)
mwrite("u8", _str_43 + 9, 108)
mwrite("u8", _str_43 + 10, 101)
mwrite("u8", _str_44 + 0, 102)
mwrite("u8", _str_44 + 1, 105)
mwrite("u8", _str_44 + 2, 108)
mwrite("u8", _str_44 + 3, 101)
mwrite("u8", _str_45 + 0, 99)
mwrite("u8", _str_45 + 1, 97)
mwrite("u8", _str_45 + 2, 110)
mwrite("u8", _str_45 + 3, 110)
mwrite("u8", _str_45 + 4, 111)
mwrite("u8", _str_45 + 5, 116)
mwrite("u8", _str_45 + 6, 32)
mwrite("u8", _str_45 + 7, 99)
mwrite("u8", _str_45 + 8, 108)
mwrite("u8", _str_45 + 9, 111)
mwrite("u8", _str_45 + 10, 115)
mwrite("u8", _str_45 + 11, 101)
mwrite("u8", _str_45 + 12, 32)
mwrite("u8", _str_45 + 13, 115)
mwrite("u8", _str_45 + 14, 116)
mwrite("u8", _str_45 + 15, 97)
mwrite("u8", _str_45 + 16, 110)
mwrite("u8", _str_45 + 17, 100)
mwrite("u8", _str_45 + 18, 97)
mwrite("u8", _str_45 + 19, 114)
mwrite("u8", _str_45 + 20, 100)
mwrite("u8", _str_45 + 21, 32)
mwrite("u8", _str_45 + 22, 102)
mwrite("u8", _str_45 + 23, 105)
mwrite("u8", _str_45 + 24, 108)
mwrite("u8", _str_45 + 25, 101)
