--!strict
--!optimize 2

const HIDE_RUNTIME_IN_STACK = false

const fs = (require)("@merry/fs")

local stdlib: any = {"lstdio", "linstrin", "lerrno"}
for i, v in fs.listDir("runtime/lib") do
	stdlib[i] = (require)(`lib/{v:split(".")[1]}`)
end

local mpages = {}
local function mgetpage(va: number)
	local pgidx = va // 4096
	assert(pgidx ~= 0, `access violation attempting to access address {va}`)
	local page = mpages[pgidx]
	if not page then
		page = buffer.create(4096)
		mpages[pgidx] = page
	end
	return page
end

local function mread(ty: string, va: number, count: number?)
	return (buffer :: any)[`read{ty}`](mgetpage(va), va % 4096, count)
end

local function mwrite(ty: string, va: number, value: any, count: number?)
	(buffer :: any)[`write{ty}`](mgetpage(va), va % 4096, value, count)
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
	_mstack		= 0x40000000,
}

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
end

for _, f in stdlib do f(env, help) end

env = setmetatable({}, { __index = env })
assert(setfenv(assert(loadstring(fs.readFile("playground/out/test.luau"), "l3")), env))()

xpcall(env.main, function(err)
	for _, f in help.atexit do f() end
	local lines = {}
	for i, v in debug.traceback():split("\n") do
		if (not HIDE_RUNTIME_IN_STACK or not v:find("runtime")) and #v > 0 then
			table.insert(lines, `    {v}`)
		end
	end
	print(`\27[31m{err}\n\27[90m[\27[34mStack Begin\27[90m]\n\27[0m{table.concat(lines, "\n")}\n\27[90m[\27[34mStack End\27[90m]`)
end, 0, 0)
for _, f in help.atexit do f() end
