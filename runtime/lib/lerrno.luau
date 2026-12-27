
--!strict
--!optimize 2

type ptr = number
type ErrorCode = number

local errors: {[ErrorCode]: string} = {
	[0] = "No error",
	[1] = "Operation not permitted",
	[2] = "No such file or directory",
	[3] = "No such process",
	[4] = "Interrupted system call",
	[5] = "Input/output error",
	[6] = "No such device or address",
	[7] = "Argument list too long",
	[8] = "Exec format error",
	[9] = "Bad file descriptor",
	[10] = "No child processes",
	[11] = "Resource temporarily unavailable",
	[12] = "Cannot allocate memory",
	[13] = "Permission denied",
	[14] = "Bad address",
	[16] = "Device or resource busy",
	[17] = "File exists",
	[18] = "Invalid cross-device link",
	[19] = "No such device",
	[20] = "Not a directory",
	[21] = "Is a directory",
	[22] = "Invalid argument",
	[23] = "Too many open files in system",
	[24] = "Too many open files",
	[25] = "Inappropriate ioctl for device",
	[26] = "Text file busy",
	[27] = "File too large",
	[28] = "No space left on device",
	[29] = "Illegal seek",
	[30] = "Read-only file system",
	[31] = "Too many links",
	[32] = "Broken pipe",
	[33] = "Numerical argument out of domain",
	[34] = "Numerical result out of range",
	[35] = "Resource deadlock avoided",
	[36] = "File name too long",
	[37] = "No locks available",
	[38] = "Function not implemented",
	[39] = "Directory not empty",
	[40] = "Too many levels of symbolic links",
	[75] = "Value too large for defined data type",
	[84] = "Invalid or incomplete multibyte character",
	[95] = "Operation not supported",
	[110] = "Connection timed out",
	[111] = "Connection refused",
	[115] = "Operation in progress",
}

return function(env: {[string]: any}, help: any)
	-- TODO: prob a helper for this
	local perrno = env._mbuiltins; env.mwrite("u32", perrno, 0); env._mbuiltins += 4
	function env.__errno_location(): number
		return perrno
	end

	function env.errno(): number
		return env.mread("u32", perrno)
	end

	function env.set_errno(value: ErrorCode)
		env.mwrite("u32", perrno, value)
	end

	local function message(code: ErrorCode): string
		return errors[code] or "Unknown error"
	end

	local cache: {[string]: ptr} = {}
	function env.strerror(code: ErrorCode): ptr
		local text = message(code)
		local addr = cache[text]
		if addr == nil then
			addr = env.malloc(#text + 1) :: number
			if addr ~= 0 then
				env.mwrite("raw", addr, text .. "\0")
				cache[text] = addr
			end
		end

		return addr
	end

	function env.strerror_r(code: ErrorCode, buffer: number, size: number): number
		local text = message(code)
		local written = text:sub(1, math.max(0, size - 1))

		if size > 0 then
			env.mwrite("raw", buffer, written .. "\0")
		end

		return if #text >= size then 34 else 0
	end

	function env.perror(prefix: number)
		local head = if prefix == 0 then "" else help.readcstr(prefix)
		print((if head == "" then "" else head .. ": ") .. message(env.errno()))
	end
end
