--!strict
--!optimize 2

type ptr = number
type va_list = {any}

type File = {
	path: string?,
	mode: string,
	fileno: number,
	content: {string},
	position: number,
	closed: boolean,
	error: boolean,
	standard: boolean?,
}

local fs = (require :: any)("@merry/fs")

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
			return table.concat(file.content)
		end
	end

	local no2file = {}
	local function newFile(path: string?, mode: string, content: string?, standard: boolean?): File
		local value = content or ""
		local t = {
			path = path,
			mode = mode,
			fileno = #no2file + 1,
			content = if #value > 0 then {value} else {},
			position = if mode:find("a") then #value else 0,
			closed = false,
			error = false,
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

	local function fflush(file: File)
		if file == stdout or file == stderr then
			if #file.content > 0 then
				print(contentString(file, true))
				table.clear(file.content)
			end
		end
	end

	local function flush()
		fflush(stdout)
		fflush(stderr)
	end

	local function writeStream(file: File, data: string)
		if file.closed then
			file.error = true
			return
		end

		if #data > 0 then
			table.insert(file.content, data)
		end

		if (file == stdout or file == stderr) and data:find("\n", 1, true) then
			fflush(file)
		end
	end

	-- TODO: proper formatting
	local function format(pfmt: ptr, args: va_list): string
		local i = 1
		local fmt = help.readcstr(pfmt)

		fmt = fmt:gsub("%%([+-#0 ]*)(%d*)(%.?%d*)(l?l?)([diuoxX])", function(flags: string, width: string, precision: string, length: string, spec: string)
			local hi = 0
			local lo = args[i] % 0x100000000

			if length == "ll" then
				hi = args[i + 1] % 0x100000000
				i += 2
			else
				i += 1
			end

			local result
			if length == "l" then
				if spec == "d" or spec == "i" then
					result = tostring(lo >= 2147483648 and lo - 0x100000000 or lo)
				else
					result = tostring(lo)
				end
			else
				local base = (spec == "x" or spec == "X") and 16
					or spec == "o" and 8
					or 10

				local negative = (spec == "d" or spec == "i") and hi >= 2147483648

				if negative then
					lo = 0x100000000 - lo
					if lo == 0x100000000 then
						lo = 0
					else
						hi = 0xFFFFFFFF - hi
					end

					if lo ~= 0 then
						hi -= 1
					end
				end

				local digits = spec == "X" and "0123456789ABCDEF" or "0123456789abcdef"
				result = ""

				repeat
					local qhi = math.floor(hi / base)
					local rem = hi - qhi * base

					local combined = rem * 0x100000000 + lo
					local qlo = math.floor(combined / base)
					local remainder = combined - qlo * base

					result = digits:sub(remainder + 1, remainder + 1) .. result
					lo, hi = qlo, qhi
				until lo == 0 and hi == 0

				if negative then
					result = "-" .. result
				end
			end

			local p = tonumber(precision:sub(2)) or 0
			if precision ~= "" then
				local sign = result:sub(1, 1) == "-" and "-" or ""
				local body = sign ~= "" and result:sub(2) or result
				result = sign .. string.rep("0", math.max(0, p - #body)) .. body
			end

			local w = tonumber(width) or 0
			if #result < w then
				local pad = string.rep(" ", w - #result)
				result = flags:find("-", 1, true) and result .. pad or pad .. result
			end

			return result
		end)

		fmt = fmt:gsub("%%[+-#0 ]*%d*%.?%d*[hlLzjt]*[diouxXfFeEgGaAcspn]", function(specifier)
			if specifier:sub(-1) == "s" then
				args[i] = help.readcstr(args[i])
			end

			i += 1
			return specifier
		end)

		return string.format(fmt, table.unpack(args))
	end

	table.insert(help.atexit, flush)

	function env.printf(fmt: ptr, ...: any): number
		return env.vprintf(fmt, {...})
	end

	function env.vprintf(fmt: ptr, args: va_list): number
		local value = format(fmt, args)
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
		if not stream or stream == stdin or stream.closed then
			env.set_errno(9) -- EBADF
			return -1
		end

		local value = help.readcstr(str)
		writeStream(stream, value)
		return #value
	end

	function env.fputc(char: number, fileno: number): number
		local stream = no2file[fileno]
		if not stream or stream == stdin or stream.closed then
			env.set_errno(9) -- EBADF
			return -1
		end

		writeStream(stream, string.char(char % 256))
		return char
	end

	function env.fflush(fileno: number?): number
		if fileno == nil then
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
		if not stream or stream.closed or stream == stdin then
			env.set_errno(9) -- EBADF
			return -1
		end

		local value = format(fmt, args)
		writeStream(stream, value)
		return #value
	end

	function env.sprintf(buffer: ptr, fmt: ptr, ...: any): number
		return env.vsprintf(buffer, fmt, {...})
	end

	function env.vsprintf(buffer: ptr, fmt: ptr, args: va_list): number
		local value = format(fmt, args)
		env.mwrite("string", buffer, value .. "\0")
		return #value
	end

	function env.snprintf(buffer: ptr, size: number, fmt: ptr, ...: any): number
		return env.vsnprintf(buffer, size, fmt, {...})
	end

	function env.vsnprintf(buffer: ptr, size: number, fmt: ptr, args: va_list): number
		local value = format(fmt, args)
		local written = value:sub(1, math.max(0, size - 1))

		if size > 0 then
			env.mwrite("string", buffer, written .. "\0")
		end

		return #value
	end

	function env.fopen(path: ptr, mode: ptr): number?
		local filePath = help.readcstr(path)
		local fileMode = help.readcstr(mode)
		local content = ""

		if fileMode:find("r") or fileMode:find("a") then
			local existing = fs.readFile(filePath)
			if existing == nil and fileMode:find("r") and not fileMode:find("%+") then
				env.set_errno(2) -- ENOENT
				return nil
			end
			content = existing or ""
		elseif not fileMode:find("w") then
			env.set_errno(22) -- EINVAL
			return nil
		end

		if fileMode:find("w") then
			content = ""
		end

		return newFile(filePath, fileMode, content).fileno
	end

	function env.fclose(fileno: number): number
		local file = no2file[fileno]
		if not file or file == stdin or file == stdout or file == stderr or file.closed then
			env.set_errno(9) -- EBADF
			return -1
		end

		if file.mode:find("w") or file.mode:find("a") or file.mode:find("%+") then
			fs.writeFile(file.path, contentString(file))
			if not file.path then
				file.error = true
				env.set_errno(5) -- EIO
				return -1
			end
		end

		file.closed = true
		return 0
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

		if not file.mode:find("r") then
			env.set_errno(9) -- EBADF
			return 0
		end

		local data = contentString(file)
		local length = size * count
		local chunk = data:sub(file.position + 1, file.position + length)
		file.position += #chunk

		if #chunk > 0 then
			env.mwrite("string", buffer, chunk)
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

		if not file.mode:find("w") and not file.mode:find("a") and not file.mode:find("%+") then
			env.set_errno(9) -- EBADF
			return 0
		end

		if not file.mode:find("w") and not file.mode:find("a") and not file.mode:find("%+") then
			return 0
		end

		local data = help.read(buffer, size * count)
		local current = contentString(file)
		local before = current:sub(1, file.position)
		local after = current:sub(file.position + #data + 1)

		file.content = {}
		if #before > 0 then table.insert(file.content, before) end
		if #data > 0 then table.insert(file.content, data) end
		if #after > 0 then table.insert(file.content, after) end

		file.position += #data
		return math.floor(#data / size)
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
		end
	end

	function env.feof(fileno: number): number
		local file = no2file[fileno]
		if not file then return 0 end
		return file.position >= #contentString(file) and 1 or 0
	end

	function env.ferror(fileno: number): number
		local file = no2file[fileno]
		return if file and file.error then 1 else 0
	end

	function env.clearerr(fileno: number)
		local file = no2file[fileno]
		if file then
			file.error = false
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

	function env.tmpfile(): number?
		return nil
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
		if not file or file.closed or not file.mode:find("r")  then
			env.set_errno(9) -- EBADF
			return -1
		end

		file.position += 1
		return contentString(file):byte(file.position) or -1
	end

	function env.ungetc(char: number, fileno: number): number
		local file = no2file[fileno]
		if not file or file.closed or file.position <= 0 then
			return -1
		end

		file.position -= 1
		return char
	end

	function env.setvbuf(fileno: number, buffer: ptr, mode: number, size: number): number
		local stream = no2file[fileno]
		return if not stream or stream.closed then -1 else 0
	end

	function env.fgetpos(fileno: number): number
		return env.ftell(fileno)
	end

	function env.fsetpos(fileno: number, position: number): number
		local file = no2file[fileno]
		if not file or file.closed then
			env.set_errno(9) -- EBADF
			return -1
		end

		if position < 0 then
			env.set_errno(22) -- EINVAL
			return -1
		end

		file.position = position
		return 0
	end

	function env.fileno(fileno: number): number
		return if no2file[fileno] then fileno else -1
	end
end
