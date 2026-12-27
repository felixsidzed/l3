--!strict
--!optimize 2

type ptr = number

type Block = {
	addr: ptr,
	size: number,
}

const ALIGNMENT = 16

return function(env: {[string]: any}, help: any)
	local heapend = env._mstack

	local brk: ptr = (env._mheap + ALIGNMENT - 1) // ALIGNMENT * ALIGNMENT
	local sizes: {[ptr]: number} = {}
	local free: {Block} = {}

	local function ispow2(n: number): boolean
		return n > 0 and bit32.band(n, n - 1) == 0
	end

	local function carve(index: number, addr: ptr, size: number)
		local block = free[index]
		local head = addr - block.addr
		local tail = block.addr + block.size - (addr + size)

		if head > 0 and tail > 0 then
			block.size = head
			table.insert(free, index + 1, {addr = addr + size, size = tail})
		elseif head > 0 then
			block.size = head
		elseif tail > 0 then
			block.addr = addr + size
			block.size = tail
		else
			table.remove(free, index)
		end
	end

	local function insertFree(addr: ptr, size: number, shrink: boolean)
		local lo, hi = 1, #free + 1
		while lo < hi do
			local mid = (lo + hi) // 2
			if free[mid].addr < addr then
				lo = mid + 1
			else
				hi = mid
			end
		end

		local index = lo
		local prev = free[index - 1]
		local nextBlock = free[index]

		if prev and prev.addr + prev.size == addr then
			prev.size += size
			index -= 1
			addr = prev.addr
			size = prev.size

			if nextBlock and addr + size == nextBlock.addr then
				prev.size += nextBlock.size
				table.remove(free, index + 1)
			end
		elseif nextBlock and addr + size == nextBlock.addr then
			nextBlock.addr = addr
			nextBlock.size += size
		else
			table.insert(free, index, {addr = addr, size = size})
		end

		local last = free[#free]
		if shrink and last and last.addr + last.size == brk then
			brk = last.addr
			table.remove(free)
		end
	end

	local function allocate(size: number, alignment: number): ptr
		local rounded = math.max(ALIGNMENT, (size + ALIGNMENT - 1) // ALIGNMENT * ALIGNMENT)
		alignment = math.max(alignment, ALIGNMENT)

		for i, block in free do
			local addr = (block.addr + alignment - 1) // alignment * alignment
			if addr + rounded <= block.addr + block.size then
				carve(i, addr, rounded)
				sizes[addr] = rounded
				return addr
			end
		end

		local addr = (brk + alignment - 1) // alignment * alignment
		if addr + rounded > heapend then
			env.set_errno(12) -- ENOMEM
			return 0
		end

		local start = brk
		brk = addr + rounded
		if addr > start then
			insertFree(start, addr - start, false)
		end

		sizes[addr] = rounded
		return addr
	end

	function env.malloc(size: number): ptr
		return allocate(size, ALIGNMENT)
	end

	function env.calloc(count: number, size: number): ptr
		local total = count * size
		if total >= 4294967296 then
			env.set_errno(12) -- ENOMEM
			return 0
		end

		local addr = allocate(total, ALIGNMENT)
		if addr ~= 0 then
			help.fill(addr, 0, sizes[addr])
		end

		return addr
	end

	function env.free(addr: ptr)
		if addr == 0 then
			return
		end

		local size = sizes[addr]
		if size == nil then
			env.raise(11) -- SIGSEGV
			return
		end

		sizes[addr] = nil
		insertFree(addr, size, true)
	end

	function env.realloc(addr: ptr, size: number): ptr
		if addr == 0 then
			return allocate(size, ALIGNMENT)
		end

		local old = sizes[addr]
		if old == nil then
			env.raise(11) -- SIGSEGV
			return 0;
		end

		if size == 0 then
			env.free(addr)
			return 0
		end

		local rounded = math.max(ALIGNMENT, (size + ALIGNMENT - 1) // ALIGNMENT * ALIGNMENT)
		if rounded <= old then
			return addr
		end

		if addr + old == brk and addr + rounded <= heapend then
			brk = addr + rounded
			sizes[addr] = rounded
			return addr
		end

		local new = allocate(size, ALIGNMENT)
		if new == 0 then
			return 0
		end

		env.mwrite("raw", new, env.mread("raw", addr, old))
		env.free(addr)
		return new
	end

	function env.aligned_alloc(alignment: number, size: number): ptr
		if not ispow2(alignment) then
			env.set_errno(22) -- EINVAL
			return 0
		end

		return allocate(size, alignment)
	end

	function env.posix_memalign(memptr: ptr, alignment: number, size: number): number
		if alignment < 4 or not ispow2(alignment) then
			return 22 -- EINVAL
		end

		local addr = allocate(size, alignment)
		if addr == 0 then
			return 12 -- ENOMEM
		end

		env.mwrite("u32", memptr, addr)
		return 0
	end

	function env.memcpy(dest: ptr, src: ptr, len: number): ptr
		if len > 0 and dest ~= src then
			env.mwrite("raw", dest, env.mread("raw", src, len))
		end

		return dest
	end
	env.memmove = env.memcpy

	function env.memset(dest: ptr, value: number, len: number): ptr
		if len > 0 then
			help.fill(dest, value, len)
		end

		return dest
	end

	function env.memcmp(a: ptr, b: ptr, len: number): number
		if len <= 0 or a == b then
			return 0
		end

		local sa: string = env.mread("raw", a, len)
		local sb: string = env.mread("raw", b, len)
		if sa == sb then
			return 0
		end

		for i = 1, len do
			local ca = sa:byte(i)
			local cb = sb:byte(i)
			if ca ~= cb then
				return ca - cb
			end
		end

		return 0
	end
	env.bcmp = env.memcmp

	function env.memchr(s: ptr, char: number, len: number): ptr
		if len <= 0 then
			return 0
		end

		local data: string = env.mread("raw", s, len)
		local index = data:find(string.char(char % 256), 1, true)
		return if index then s + index - 1 else 0
	end
end
