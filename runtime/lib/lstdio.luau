--!strict
--!optimize 2

type ptr = number
type va_list = {any}

type File = {
	path: string?,
	mode: string,
	fileno: number,
	content: {string},
	size: number,
	position: number,
	closed: boolean,
	error: boolean,
	eof: boolean,
	dirty: boolean,
	standard: boolean?,
}

const fs = (require :: any)("@merry/fs")

return function(env: {[string]: any}, help: any)
	local function contentString(file: File, trim: boolean?): string
		if trim then
			local t = table.clone(file.content)
			local last = t[#t]
			if last and last:sub(#last) == "\n" then
				t[#t] = last:sub(1, #last - 1)
			end
			return table.concat(t)
		else
			if #file.content > 1 then
				file.content = {table.concat(file.content)}
			end

			return file.content[1] or ""
		end
	end

	local no2file: {[number]: File} = {}
	local function newFile(path: string?, mode: string, content: string?, standard: boolean?, fileno: number?): File
		local value = content or ""
		local t = {
			path = path,
			mode = mode,
			fileno = fileno or #no2file + 1,
			content = if #value > 0 then {value} else {},
			size = #value,
			position = if mode:find("a") then #value else 0,
			closed = false,
			error = false,
			eof = false,
			dirty = false,
			standard = standard,
		}
		no2file[t.fileno] = t
		return t
	end

	local stdin: File = newFile(nil, "r", "", true)
	local stdout: File = newFile(nil, "w", "", true)
	local stderr: File = newFile(nil, "w", "", true)

	-- TODO: prob a helper for this
	env.stdin = env._mbuiltins; env.mwrite("u32", env._mbuiltins, stdin.fileno); env._mbuiltins += 4
	env.stdout = env._mbuiltins; env.mwrite("u32", env._mbuiltins, stdout.fileno); env._mbuiltins += 4
	env.stderr = env._mbuiltins; env.mwrite("u32", env._mbuiltins, stderr.fileno); env._mbuiltins += 4

	local function readable(file: File): boolean
		return file.mode:sub(1, 1) == "r" or file.mode:find("+", 1, true) ~= nil
	end

	local function writable(file: File): boolean
		return file.mode:sub(1, 1) ~= "r" or file.mode:find("+", 1, true) ~= nil
	end

	local function save(file: File): boolean
		local path = file.path
		if path == nil then
			return true
		end

		if fs.writeFile(path, contentString(file)) == false then
			file.error = true
			return false
		end

		file.dirty = false
		return true
	end

	local function fflush(file: File)
		if file.standard == true and file ~= stdin then
			if #file.content > 0 then
				print(contentString(file, true))
				table.clear(file.content)
			end
		elseif file.dirty and not file.closed then
			save(file)
		end
	end

	local function flush()
		fflush(stdout)
		fflush(stderr)

		for _, file in no2file do
			if file.dirty and not file.closed then
				save(file)
			end
		end
	end

	local function putData(file: File, data: string)
		if #data == 0 then
			return
		end

		if file.mode:find("a") then
			file.position = file.size
		end

		if file.position > file.size then
			table.insert(file.content, string.rep("\0", file.position - file.size))
			file.size = file.position
		end

		if file.position == file.size then
			table.insert(file.content, data)
			file.size += #data
		else
			local current = contentString(file)
			local joined = current:sub(1, file.position) .. data .. current:sub(file.position + #data + 1)
			file.content = {joined}
			file.size = #joined
		end

		file.position += #data
		file.dirty = true
	end

	local function writeStream(file: File, data: string)
		if file.closed then
			file.error = true
			return
		end

		if file.standard == true then
			local last = data:find("\n[^\n]*$")
			if last then
				table.insert(file.content, data:sub(1, last))
				fflush(file)

				if last < #data then
					table.insert(file.content, data:sub(last + 1))
				end
			elseif #data > 0 then
				table.insert(file.content, data)
			end
		else
			putData(file, data)
		end
	end

	local function fscan(file: File, fmt: string, args: va_list): number
		local result, newpos, eof = help.fmtscan(contentString(file), file.position, fmt, args)
		file.position = newpos

		if eof then
			file.eof = true
		end

		return result
	end

	local function openContent(path: string, mode: string): string?
		local first = mode:sub(1, 1)
		if first ~= "r" and first ~= "w" and first ~= "a" then
			env.set_errno(22) -- EINVAL
			return nil
		end

		if first == "w" then
			if fs.writeFile(path, "") == false then
				env.set_errno(13) -- EACCES
				return nil
			end

			return ""
		end

		local existing = fs.readFile(path)
		if existing == nil then
			if first == "r" then
				env.set_errno(2) -- ENOENT
				return nil
			end

			if fs.writeFile(path, "") == false then
				env.set_errno(13) -- EACCES
				return nil
			end

			return ""
		end

		return existing
	end

	table.insert(help.atexit, flush)

	function env.printf(fmt: ptr, ...: any): number
		return env.vprintf(fmt, {...})
	end

	function env.vprintf(fmt: ptr, args: va_list): number
		local value = help.format(fmt, args)
		writeStream(stdout, value)
		return #value
	end

	function env.puts(str: ptr): number
		writeStream(stdout, help.readcstr(str) .. "\n")
		return 0
	end

	function env.putchar(char: number): number
		writeStream(stdout, string.char(char % 256))
		return char
	end

	function env.fputs(str: ptr, fileno: number): number
		local stream = no2file[fileno]
		if not stream or stream.closed or not writable(stream) then
			env.set_errno(9) -- EBADF
			return -1
		end

		local value = help.readcstr(str)
		writeStream(stream, value)
		return #value
	end

	function env.fputc(char: number, fileno: number): number
		local stream = no2file[fileno]
		if not stream or stream.closed or not writable(stream) then
			env.set_errno(9) -- EBADF
			return -1
		end

		writeStream(stream, string.char(char % 256))
		return char
	end

	env.putc = env.fputc

	function env.fflush(fileno: number?): number
		if fileno == nil or fileno == 0 then
			flush()
		else
			local stream = no2file[fileno]
			if not stream or stream.closed then
				env.set_errno(9) -- EBADF
				return -1
			end
			fflush(stream)
		end

		return 0
	end

	function env.fprintf(fileno: number, fmt: ptr, ...: any): number
		return env.vfprintf(fileno, fmt, {...})
	end

	function env.vfprintf(fileno: number, fmt: ptr, args: va_list): number
		local stream = no2file[fileno]
		if not stream or stream.closed or not writable(stream) then
			env.set_errno(9) -- EBADF
			return -1
		end

		local value = help.format(fmt, args)
		writeStream(stream, value)
		return #value
	end

	function env.sprintf(buffer: ptr, fmt: ptr, ...: any): number
		return env.vsprintf(buffer, fmt, {...})
	end

	function env.vsprintf(buffer: ptr, fmt: ptr, args: va_list): number
		local value = help.format(fmt, args)
		env.mwrite("raw", buffer, value .. "\0")
		return #value
	end

	function env.snprintf(buffer: ptr, size: number, fmt: ptr, ...: any): number
		return env.vsnprintf(buffer, size, fmt, {...})
	end

	function env.vsnprintf(buffer: ptr, size: number, fmt: ptr, args: va_list): number
		local value = help.format(fmt, args)
		local written = value:sub(1, math.max(0, size - 1))

		if size > 0 then
			env.mwrite("raw", buffer, written .. "\0")
		end

		return #value
	end

	function env.scanf(fmt: ptr, ...: any): number
		return env.vfscanf(stdin.fileno, fmt, {...})
	end

	function env.vscanf(fmt: ptr, args: va_list): number
		return env.vfscanf(stdin.fileno, fmt, args)
	end

	function env.fscanf(fileno: number, fmt: ptr, ...: any): number
		return env.vfscanf(fileno, fmt, {...})
	end

	function env.vfscanf(fileno: number, fmt: ptr, args: va_list): number
		local file = no2file[fileno]
		if not file or file.closed or not readable(file) then
			env.set_errno(9) -- EBADF
			return -1
		end

		return fscan(file, help.readcstr(fmt), args)
	end

	function env.sscanf(str: ptr, fmt: ptr, ...: any): number
		return env.vsscanf(str, fmt, {...})
	end

	function env.vsscanf(str: ptr, fmt: ptr, args: va_list): number
		return help.fmtscan(help.readcstr(str), 0, help.readcstr(fmt), args)
	end

	function env.fopen(path: ptr, mode: ptr): number
		local filePath = help.readcstr(path)
		local fileMode = help.readcstr(mode)

		local content = openContent(filePath, fileMode)
		if content == nil then
			return 0
		end

		return newFile(filePath, fileMode, content).fileno
	end

	function env.freopen(path: ptr, mode: ptr, fileno: number): number
		local file = no2file[fileno]
		if not file then
			env.set_errno(9) -- EBADF
			return 0
		end

		local fileMode = help.readcstr(mode)
		local filePath = if path == 0 then file.path else help.readcstr(path)
		if filePath == nil then
			if file.standard == true then
				return fileno
			end

			env.set_errno(9) -- EBADF
			return 0
		end

		if not file.closed then
			fflush(file)
		end

		local content = openContent(filePath, fileMode)
		if content == nil then
			file.closed = true
			return 0
		end

		file.path = filePath
		file.mode = fileMode
		file.content = if #content > 0 then {content} else {}
		file.size = #content
		file.position = if fileMode:find("a") then #content else 0
		file.closed = false
		file.error = false
		file.eof = false
		file.dirty = false
		file.standard = false
		return fileno
	end

	function env.fclose(fileno: number): number
		local file = no2file[fileno]
		if not file or file == stdin or file == stdout or file == stderr or file.closed then
			env.set_errno(9) -- EBADF
			return -1
		end

		local result = 0
		if file.dirty and not save(file) then
			env.set_errno(5) -- EIO
			result = -1
		end

		file.closed = true
		return result
	end

	function env.fread(buffer: ptr, size: number, count: number, fileno: number): number
		local file = no2file[fileno]
		if not file or file.closed then
			env.set_errno(9) -- EBADF
			return 0
		end

		if size <= 0 or count <= 0 then
			env.set_errno(22) -- EINVAL
			return 0
		end

		if not readable(file) then
			env.set_errno(9) -- EBADF
			return 0
		end

		local data = contentString(file)
		local length = size * count
		local chunk = data:sub(file.position + 1, file.position + length)
		file.position += #chunk

		if #chunk > 0 then
			env.mwrite("raw", buffer, chunk)
		end

		if #chunk < length then
			file.eof = true
		end

		return math.floor(#chunk / size)
	end

	function env.fwrite(buffer: ptr, size: number, count: number, fileno: number): number
		local file = no2file[fileno]
		if not file or file.closed then
			env.set_errno(9) -- EBADF
			return 0
		end

		if size <= 0 or count <= 0 then
			env.set_errno(22) -- EINVAL
			return 0
		end

		if not writable(file) then
			env.set_errno(9) -- EBADF
			return 0
		end

		writeStream(file, env.mread("raw", buffer, size * count))
		return count
	end

	function env.fseek(fileno: number, offset: number, whence: number?): number
		local file = no2file[fileno]
		if not file or file.closed then
			env.set_errno(9) -- EBADF
			return -1
		end

		local origin = whence or 0
		if origin == 0 then
			file.position = offset
		elseif origin == 1 then
			file.position += offset
		elseif origin == 2 then
			file.position = #contentString(file) + offset
		else
			env.set_errno(22) -- EINVAL
			return -1
		end

		file.position = math.max(0, file.position)
		file.eof = false
		return 0
	end

	function env.ftell(fileno: number): number
		local file = no2file[fileno]
		if not file or file.closed then
			return -1
		end
		return file.position
	end

	function env.rewind(fileno: number)
		local file = no2file[fileno]
		if file and not file.closed then
			file.position = 0
			file.error = false
			file.eof = false
		end
	end

	function env.feof(fileno: number): number
		local file = no2file[fileno]
		return if file and file.eof then 1 else 0
	end

	function env.ferror(fileno: number): number
		local file = no2file[fileno]
		return if file and file.error then 1 else 0
	end

	function env.clearerr(fileno: number)
		local file = no2file[fileno]
		if file then
			file.error = false
			file.eof = false
		end
	end

	function env.remove(path: ptr): number
		if fs.deleteFile(help.readcstr(path)) then
			return 0
		end

		env.set_errno(2) -- ENOENT
		return -1
	end

	function env.rename(old: ptr, new: ptr): number
		local opath = help.readcstr(old)
		local npath = help.readcstr(new)
		local content = fs.readFile(opath)

		if content == nil then
			env.set_errno(2) -- ENOENT
			return -1
		end

		if not fs.writeFile(npath, content) then
			env.set_errno(5) -- EIO
			return -1
		end

		fs.deleteFile(opath)
		return 0
	end

	function env.tmpfile(): number
		return newFile(nil, "w+", "").fileno
	end

	function env.tmpnam(): any
		return nil
	end

	function env.getchar(): number
		return env.fgetc(stdin.fileno)
	end

	function env.getc(fileno: number): number
		return env.fgetc(fileno)
	end

	function env.fgetc(fileno: number): number
		local file = no2file[fileno]
		if not file or file.closed or not readable(file) then
			env.set_errno(9) -- EBADF
			return -1
		end

		local byte = contentString(file):byte(file.position + 1)
		if byte == nil then
			file.eof = true
			return -1
		end

		file.position += 1
		return byte
	end

	function env.fgets(buffer: ptr, size: number, fileno: number): ptr
		local file = no2file[fileno]
		if not file or file.closed or not readable(file) then
			env.set_errno(9) -- EBADF
			return 0
		end

		if size <= 0 then
			return 0
		end

		local data = contentString(file)
		if size == 1 then
			env.mwrite("raw", buffer, "\0")
			return buffer
		end

		if file.position >= #data then
			file.eof = true
			return 0
		end

		local limit = math.min(#data, file.position + size - 1)
		local newline = data:find("\n", file.position + 1, true)
		local last = if newline and newline <= limit then newline else limit
		local chunk = data:sub(file.position + 1, last)

		file.position = last
		if not (newline and newline <= limit) and #chunk < size - 1 then
			file.eof = true
		end

		env.mwrite("raw", buffer, chunk .. "\0")
		return buffer
	end

	function env.ungetc(char: number, fileno: number): number
		local file = no2file[fileno]
		if not file or file.closed or char % 4294967296 == 4294967295 or file.position <= 0 then
			return -1
		end

		file.position -= 1
		file.eof = false
		return char
	end

	function env.setvbuf(fileno: number, buffer: ptr, mode: number, size: number): number
		local stream = no2file[fileno]
		return if not stream or stream.closed then -1 else 0
	end

	function env.fgetpos(fileno: number, pos: ptr): number
		local file = no2file[fileno]
		if not file or file.closed then
			env.set_errno(9) -- EBADF
			return -1
		end

		env.mwrite("u32", pos, file.position)
		env.mwrite("u32", pos + 4, 0)
		return 0
	end

	function env.fsetpos(fileno: number, pos: ptr): number
		local file = no2file[fileno]
		if not file or file.closed then
			env.set_errno(9) -- EBADF
			return -1
		end

		file.position = env.mread("u32", pos)
		file.eof = false
		return 0
	end

	function env.fileno(fileno: number): number
		return if no2file[fileno] then fileno else -1
	end
end
