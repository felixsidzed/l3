--!strict
--!optimize 2

const PAGESIZE = 4096
const DEBUGENV = true
const RTSTACKHIDDEN = true

const fs = (require)("@merry/fs")
const process = (require)("@merry/process")

local stdlib: any = {}
for i, v in fs.listDir("runtime/lib") do
	table.insert(stdlib, (require)(`lib/{v:split(".")[1]}`))
end

local mpages = {}
local function mgetpage(va: number)
	local pgidx = va // PAGESIZE
	assert(pgidx ~= 0, `access violation attempting to access address {va}`)
	local page = mpages[pgidx]
	if not page then
		page = buffer.create(PAGESIZE)
		mpages[pgidx] = page
	end
	return page
end

local sz4ty = {
	u8 = 1, i8 = 1,
	u16 = 2, i16 = 2,
	u32 = 4, i32 = 4,
	f32 = 4,
	u64 = 8, i64 = 8,
	f64 = 8,
}

-- TODO: this sucks!
local function mread(ty: string, va: number, count: number?)
	if ty == "raw" then
		if not count or count <= 0 then
			return ""
		end

		local parts: {string} = {}

		while count > 0 do
			local n = math.min(count, PAGESIZE - va % PAGESIZE)
			table.insert(parts, buffer.readstring(mgetpage(va), va % PAGESIZE, n))
			va += n
			count -= n
		end

		return table.concat(parts)
	elseif ty == "ptr" then
		return mread("u32", va) + mread("u32", va + 4) * 0x100000000
	else
		local size = sz4ty[ty]
		assert(size, `unsupported read type: {ty}`)
		if va % PAGESIZE + size <= PAGESIZE then
			return (buffer :: any)[`read{ty}`](mgetpage(va), va % PAGESIZE)
		end

		local bytes = mread("raw", va, size)
		return (buffer :: any)[`read{ty}`](buffer.fromstring(bytes))
	end
end

local function mwrite(ty: string, va: number, value: any, count: number?)
	if ty == "raw" then
		local i = 1
		local len = #value

		while i <= len do
			local n = math.min(len - i + 1, PAGESIZE - va % PAGESIZE)
			buffer.writestring(mgetpage(va), va % PAGESIZE, value:sub(i, i + n - 1))
			va += n
			i += n
		end
	elseif ty == "ptr" then
		mwrite("u32", va, bit32.band(value, 0xFFFFFFFF))
		mwrite("u32", va + 4, bit32.rshift(value, 32))
	else
		local size = sz4ty[ty]
		assert(size, `unsupported write type: {ty}`)
		if va % PAGESIZE + size <= PAGESIZE then
			(buffer :: any)[`write{ty}`](mgetpage(va), va % PAGESIZE, value)
			return
		end

		local temp = buffer.create(size)
		;(buffer :: any)[`write{ty}`](temp, 0, value)
		mwrite("raw", va, buffer.tostring(temp))
	end
end

local function mreadbounded(va: number, len: number): string
	if len <= 0 then
		return ""
	end

	local parts: {string} = {}

	while len > 0 do
		local n = math.min(len, PAGESIZE - va % PAGESIZE)
		local data: string = mread("raw", va, n)
		local nul = data:find("\0", 1, true)

		if nul then
			table.insert(parts, data:sub(1, nul - 1))
			break
		end

		table.insert(parts, data)
		va += n
		len -= n
	end

	return table.concat(parts)
end

local function traceback(...)
	local lines = {}
	for _, v in debug.traceback(...):split("\n") do
		if (not RTSTACKHIDDEN or not v:find("runtime")) and #v > 0 then
			table.insert(lines, `    {v}`)
		end
	end
	return table.concat(lines, "\n")
end

local env: any = {
	debugprint = print,
	bit32 = bit32,
	math = math,

	table = table, -- preciate it
	_backtrace = traceback,
	xpcall = xpcall,
	luatype = type,
	error = error,
	string = string,

	mread = mread,
	mwrite = mwrite,
	mreadbounded = mreadbounded,

	-- TODO: find out the limits
	_functab = {},
	_mfunctab	= 0x1000000,
	_mbuiltins	= 0x8000000,
	_mglobals	= 0x10000000,
	_mheap		= 0x20000000,
	_mstack		= 0x40000000
}
env._msp = env._mstack

local args2 = process.args
table.remove(args2, 1)

local argc = #args2
local argv = env._mbuiltins

local pargv = argv
local pstr = argv + (argc + 1) * 8
for i, arg in args2 do
	mwrite("ptr", pargv, pstr)
	
	for j = 1, #arg do
		mwrite("u8", pstr, arg:byte(j))
		pstr += 1
	end

	mwrite("u8", pstr, 0)
	pargv += 8
	pstr += 1
end
mwrite("ptr", pargv, 0)
env._mbuiltins = pstr

local help = { atexit = {} :: any }
local TOKEN4: {[string]: { [number]: any, me: string }} = {}
do
	function help.readcstr(va: number, len: number?): string
		if len == 0 then
			return ""
		end
		
		local parts: {string} = {}

		while len == nil or len > 0 do
			local n = len and math.min(len, PAGESIZE - va % PAGESIZE) or PAGESIZE - va % PAGESIZE
			local data: string = mread("raw", va, n)
			local nul = data:find("\0", 1, true)

			if nul then
				table.insert(parts, data:sub(1, nul - 1))
				break
			end

			table.insert(parts, data)
			va += n

			if len then
				len -= n
			end
		end

		return table.concat(parts)
	end

	function help.builtinstaticstr(s: string): number
		local p: number = env._mbuiltins
		for i = 1, #s do
			env.mwrite("u8", p + i - 1, s:byte(i))
		end

		env.mwrite("u8", p + #s, 0)
		env._mbuiltins += #s + 1
		return p
	end
	
	local function ewrap(me: string, tokenize: boolean)
		local ud = newproxy(true)
		local mt = getmetatable(ud)
		if tokenize then
			mt.__call = function(self, ...)
				-- local tok = ('xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'):gsub('[xy]', function(c)
				-- 	return ('%x'):format(c == 'x' and math.random(0, 15) or math.random(8, 11))
				-- end)
				local tok = newproxy(false)
				TOKEN4[tok] = { me = me, ... }
				return tok
			end
		end
		mt.__tostring = function()
			return me
		end
		mt.__metatable = math.random()
		return ud
	end

	help.eexit = ewrap("E:EXIT", true)
	help.etrap = ewrap("E:TRAP", false)
	help.elongjmp = ewrap("E:LONGJMP", true)
	help.edebugtrap = ewrap("E:DEBUGTRAP", false)
end

for _, f in stdlib do f(env, help) end

local rawenv = {} -- raw honeyyyy -rpimal
if DEBUGENV then
	local oenv = env
	env = setmetatable(rawenv, { __index = function(t,k)
		local v = oenv[k]
		if not v then
			--							BOTSWANNA ANTI DEBUG.INFO WAFFEN
			print(`!! undefined reference '{k}' @ {debug.traceback():split("\n")[2]}`)
		end
		return v
	end })
else
	env = setmetatable(rawenv, { __index = env })
end

local OUTDIR = process.args[1]
for _, f in fs.listDir(OUTDIR) do
	local fnsplit = f:split(".")
	if fnsplit[#fnsplit] == "luau" then
		assert(setfenv(assert(getfenv().loadstring(fs.readFile(`{OUTDIR}/{f}`), `@{f}`)), env))()
	end
end

local entryp
local entryPoints = {"main", "_start", "WinMain", "wmain"}
for _, v in entryPoints do
	entryp = rawenv[v]
	if entryp then
		break
	end
end

if not entryp then
	error(`no entry point ({table.concat(entryPoints, "/")})`)
end

local _, result = xpcall(entryp, function(err: string)
	local err2 = err:split("\n")[1]:split(" ")
	local untok = TOKEN4[err2[#err2]]
	if untok then
		if untok.me == "E:EXIT" then
			return untok[1]
		end
	end

	for _, f in help.atexit do f() end
	print(`\27[31m{err}\n\27[90m[\27[34mStack Begin\27[90m]\n\27[0m{traceback(nil, 3)}\n\27[90m[\27[34mStack End\27[90m]`)
	return nil
end, argc, argv)
for _, f in help.atexit do f() end
if type(result) == "number" then
	process.exit(result)
end
