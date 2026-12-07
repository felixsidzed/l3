--!strict
--!optimize 2

const PAGESIZE = 4096
const HIDE_RUNTIME_IN_STACK = false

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

local function mread(ty: string, va: number, count: number?)
	if ty == "ptr" then
		return buffer.readu32(mgetpage(va), va % PAGESIZE) + bit32.rshift(buffer.readu32(mgetpage(va + 4), (va + 4) % PAGESIZE), 0x100000)
	else
		return (buffer :: any)[`read{ty}`](mgetpage(va), va % PAGESIZE, count)
	end
end

local function mwrite(ty: string, va: number, value: any, count: number?)
	if ty == "ptr" then
		buffer.writeu32(mgetpage(va), va % PAGESIZE, bit32.band(value))
		buffer.writeu32(mgetpage(va + 4), (va + 4) % PAGESIZE, bit32.rshift(value, 20))
	else
		(buffer :: any)[`write{ty}`](mgetpage(va), va % PAGESIZE, value, count)
	end
end

local env: any = {
	bit32 = bit32,

	mread = mread,
	mwrite = mwrite,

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
table.insert(args2, 1, "test")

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
do
	function help.readcstr(va: number)
		local p = va
		local s = {}
		while true do
			local ch = mread("u8", p)
			if ch == 0 then break end
			table.insert(s, string.char(ch))
			p += 1
		end
		return table.concat(s)
	end

	help.etrap = newproxy(false)
	help.edebugtrap = newproxy(false)
end

for _, f in stdlib do f(env, help) end

env = setmetatable({}, { __index = env })
for _, f in fs.listDir("playground/out") do
	assert(setfenv(assert(loadstring(fs.readFile(`playground/out/{f}`), `@{f}`)), env))()
end

local succ, result = xpcall(env.main, function(err)
	for _, f in help.atexit do f() end
	local lines = {}
	for i, v in debug.traceback(nil, 2):split("\n") do
		if (not HIDE_RUNTIME_IN_STACK or not v:find("runtime")) and #v > 0 then
			table.insert(lines, `    {v}`)
		end
	end
	table.remove(lines)
	print(`\27[31m{err}\n\27[90m[\27[34mStack Begin\27[90m]\n\27[0m{table.concat(lines, "\n")}\n\27[90m[\27[34mStack End\27[90m]`)
end, argc, argv)
for _, f in help.atexit do f() end
if succ then
	print(`\nmain() returned {result}`)
end
