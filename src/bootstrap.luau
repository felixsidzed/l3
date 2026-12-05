--!strict
--!optimize 2

const fs = (require)("@merry/fs")

local mpages = {}
local function mgetpage(va: number)
	local pgidx = va // 4096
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

local function mwrite(ty: string, va: number, count: number?)
	(buffer :: any)[`write{ty}`](mgetpage(va), va % 4096, count)
end

local f = assert(loadstring(fs.readFile("playground/out/test.luau"), "=[string \"=\"]"))
local oenv = getfenv(f)
local env = setmetatable({
	_mread = mread,
	_mwrite = mwrite,

	_mfunctab = {},
	_mheap = 0x20000000,
	_mstack = 0x40000000,
	_mglobals = 0x10000000,
}, { __index = oenv }) :: any
assert(setfenv(f, env))()

print("! main returned", env.main())
