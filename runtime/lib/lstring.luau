--!strict
--!optimize 2

type ptr = number

return function(env: {[string]: any}, help: any)
	local function strcmp(a: string, b: string): number
		if a == b then
			return 0
		end

		local n = math.min(#a, #b)
		for i = 1, n do
			local ca = a:byte(i)
			local cb = b:byte(i)
			if ca ~= cb then
				return ca - cb
			end
		end

		if #a < #b then
			local next = b:byte(#a + 1) :: number
			return -next
		end

		local next = a:byte(#b + 1) :: number
		return next
	end

	local function byteset(chars: string): {[number]: boolean}
		local set: {[number]: boolean} = {}
		for i = 1, #chars do
			set[chars:byte(i)] = true
		end

		return set
	end

	local tokenSave: ptr = 0
	local function tokenize(str: ptr, delim: string, save: ptr): (ptr, ptr)
		local set = byteset(delim)

		local p = if str == 0 then save else str
		if p == 0 then
			return 0, 0
		end

		while true do
			local c: number = env.mread("u8", p)
			if c == 0 then
				return 0, 0
			elseif not set[c] then
				break
			end

			p += 1
		end

		local token = p
		while true do
			local c: number = env.mread("u8", p)
			if c == 0 then
				return token, p
			elseif set[c] then
				env.mwrite("u8", p, 0)
				return token, p + 1
			end

			p += 1
		end
	end

	local ctypeLoc: ptr = 0
	function env.__ctype_b_loc(): ptr
		if ctypeLoc ~= 0 then
			return ctypeLoc
		end

		local block: ptr = env.malloc(4 + 384 * 2)
		if block == 0 then
			return 0
		end

		local entries = table.create(384, "\0\0")
		for c = 0, 127 do
			local upper = c >= 65 and c <= 90
			local lower = c >= 97 and c <= 122
			local digit = c >= 48 and c <= 57
			local alpha = upper or lower
			local alnum = alpha or digit
			local graph = c >= 33 and c <= 126

			local flags = 0
			if upper then flags += 0x0100 end
			if lower then flags += 0x0200 end
			if alpha then flags += 0x0400 end
			if digit then flags += 0x0800 end
			if digit or (c >= 65 and c <= 70) or (c >= 97 and c <= 102) then flags += 0x1000 end
			if c == 32 or (c >= 9 and c <= 13) then flags += 0x2000 end
			if graph or c == 32 then flags += 0x4000 end
			if graph then flags += 0x8000 end
			if c == 32 or c == 9 then flags += 0x0001 end
			if c < 32 or c == 127 then flags += 0x0002 end 
			if graph and not alnum then flags += 0x0004 end
			if alnum then flags += 0x0008 end

			entries[c + 129] = string.char(flags % 256, flags // 256)
		end

		env.mwrite("raw", block + 4, table.concat(entries))
		env.mwrite("u32", block, block + 4 + 128 * 2)

		ctypeLoc = block
		return ctypeLoc
	end

	function env.strdup(s: ptr): ptr
		local str: string = help.readcstr(s)
		local copy: ptr = env.malloc(#str + 1)
		if copy ~= 0 then
			env.mwrite("raw", copy, str .. "\0")
		end

		return copy
	end

	function env.strndup(s: ptr, len: number): ptr
		local str = help.readcstr(s, len)
		local copy: ptr = env.malloc(#str + 1)
		if copy ~= 0 then
			env.mwrite("raw", copy, str .. "\0")
		end

		return copy
	end

	function env.strcoll(a: ptr, b: ptr): number
		return strcmp(help.readcstr(a), help.readcstr(b))
	end

	function env.strxfrm(dest: ptr, src: ptr, len: number): number
		local str: string = help.readcstr(src)
		if len > 0 then
			env.mwrite("raw", dest, str:sub(1, len - 1) .. "\0")
		end

		return #str
	end

	function env.strtok(str: ptr, delim: ptr): ptr
		local token: ptr
		token, tokenSave = tokenize(str, help.readcstr(delim), tokenSave)
		return token
	end

	function env.strtok_r(str: ptr, delim: ptr, saveptr: ptr): ptr
		local save: ptr = env.mread("u32", saveptr)
		local token: ptr
		token, save = tokenize(str, help.readcstr(delim), save)
		env.mwrite("u32", saveptr, save)
		return token
	end

	function env.strcasestr(haystack: ptr, needle: ptr): ptr
		local h: string = help.readcstr(haystack)
		local n: string = help.readcstr(needle)
		local index = h:lower():find(n:lower(), 1, true)
		return if index then haystack + index - 1 else 0
	end

	function env.strspn(s: ptr, accept: ptr): number
		local str: string = help.readcstr(s)
		local set = byteset(help.readcstr(accept))

		local n = 0
		while n < #str and set[str:byte(n + 1)] do
			n += 1
		end

		return n
	end

	function env.strcspn(s: ptr, reject: ptr): number
		local str: string = help.readcstr(s)
		local set = byteset(help.readcstr(reject))

		local n = 0
		while n < #str and not set[str:byte(n + 1)] do
			n += 1
		end

		return n
	end

	function env.strpbrk(s: ptr, accept: ptr): ptr
		local str: string = help.readcstr(s)
		local set = byteset(help.readcstr(accept))

		for i = 1, #str do
			if set[str:byte(i)] then
				return s + i - 1
			end
		end

		return 0
	end

	function env.strstr(haystack: ptr, needle: ptr): ptr
		local h: string = help.readcstr(haystack)
		local n: string = help.readcstr(needle)
		local index = h:find(n, 1, true)
		return if index then haystack + index - 1 else 0
	end

	function env.strchr(s: ptr, char: number): ptr
		local str: string = help.readcstr(s)
		char %= 256

		if char == 0 then
			return s + #str
		end

		local index = str:find(string.char(char), 1, true)
		return if index then s + index - 1 else 0
	end

	function env.strrchr(s: ptr, char: number): ptr
		local str: string = help.readcstr(s)
		char %= 256

		if char == 0 then
			return s + #str
		end

		local index = str:reverse():find(string.char(char), 1, true)
		return if index then s + #str - index else 0
	end

	function env.strlen(s: ptr): (number, number)
		return #help.readcstr(s), 0
	end

	function env.strnlen(s: ptr, n: number): number
		return #help.readcstr(s, n)
	end

	function env.strcpy(dest: ptr, src: ptr): ptr
		env.mwrite("raw", dest, help.readcstr(src) .. "\0")
		return dest
	end

	function env.stpcpy(dest: ptr, src: ptr): ptr
		local str: string = help.readcstr(src)
		env.mwrite("raw", dest, str .. "\0")
		return dest + #str
	end

	-- copies at most n bytes and zero-fills the rest; no terminator if src is too long
	local function copyPadded(dest: ptr, src: ptr, n: number): number
		local str = help.readcstr(src, n)
		if n > 0 then
			env.mwrite("raw", dest, str .. string.rep("\0", n - #str))
		end

		return #str
	end

	function env.strncpy(dest: ptr, src: ptr, n: number): ptr
		copyPadded(dest, src, n)
		return dest
	end

	function env.stpncpy(dest: ptr, src: ptr, n: number): ptr
		return dest + copyPadded(dest, src, n)
	end

	function env.strcat(dest: ptr, src: ptr): ptr
		local str: string = help.readcstr(src)
		env.mwrite("raw", dest + #help.readcstr(dest), str .. "\0")
		return dest
	end

	function env.strncat(dest: ptr, src: ptr, n: number): ptr
		local str = help.readcstr(src, n)
		env.mwrite("raw", dest + #help.readcstr(dest), str .. "\0")
		return dest
	end

	function env.strlcpy(dest: ptr, src: ptr, size: number): number
		local str: string = help.readcstr(src)
		if size > 0 then
			env.mwrite("raw", dest, str:sub(1, size - 1) .. "\0")
		end

		return #str
	end

	function env.strlcat(dest: ptr, src: ptr, size: number): number
		local str: string = help.readcstr(src)
		local len = #help.readcstr(dest, size)
		if len < size then
			env.mwrite("raw", dest + len, str:sub(1, size - len - 1) .. "\0")
		end

		return len + #str
	end

	function env.strcmp(a: ptr, b: ptr): number
		return strcmp(help.readcstr(a), help.readcstr(b))
	end

	function env.strncmp(a: ptr, b: ptr, n: number): number
		return strcmp(help.readcstr(a, n), help.readcstr(b, n))
	end

	function env.strcasecmp(a: ptr, b: ptr): number
		return strcmp(help.readcstr(a):lower(), help.readcstr(b):lower())
	end

	function env.strncasecmp(a: ptr, b: ptr, n: number): number
		return strcmp(help.readcstr(a, n):lower(), help.readcstr(b, n):lower())
	end

	function env.strsep(stringp: ptr, delim: ptr): ptr
		local s: ptr = env.mread("u32", stringp)
		if s == 0 then
			return 0
		end

		local str: string = help.readcstr(s)
		local set = byteset(help.readcstr(delim))
		for i = 1, #str do
			if set[str:byte(i)] then
				env.mwrite("u8", s + i - 1, 0)
				env.mwrite("u32", stringp, s + i)
				return s
			end
		end

		env.mwrite("u32", stringp, 0)
		return s
	end

	function env.strchrnul(s: ptr, char: number): ptr
		local str: string = help.readcstr(s)
		char %= 256

		local index = if char == 0 then nil else str:find(string.char(char), 1, true)
		return if index then s + index - 1 else s + #str
	end

end
