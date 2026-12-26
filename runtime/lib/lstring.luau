--!strict
--!optimize 2

type ptr = number

return function(env: {[string]: any}, help: any)
	local function compare(a: string, b: string): number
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
		return compare(help.readcstr(a), help.readcstr(b))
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
end
