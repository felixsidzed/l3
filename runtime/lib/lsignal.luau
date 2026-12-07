--!strict
--!optimize 2

type ptr = number

return function(env: {[string]: any}, help: any)
	local ignored = {[17] = true, [18] = true, [19] = true, [20] = true, [21] = true, [22] = true, [23] = true, [28] = true}
	local handlers: {[number]: number} = {}

	help.elongjmp = newproxy(false)

	function env.signal(sig: number, handler: ptr): number
		if sig < 1 or sig > 64 or sig == 9 or sig == 19 then
			env.set_errno(22) -- EINVAL
			return 4294967295
		end

		local old = handlers[sig] or 0
		handlers[sig] = handler % 4294967296
		return old
	end

	function env.raise(sig: number): number
		if sig < 1 or sig > 64 then
			env.set_errno(22) -- EINVAL
			return -1
		end

		local handler = handlers[sig] or 0
		if handler == 1 then
			return 0
		elseif handler ~= 0 and handler ~= 4294967295 then
			help.pfunc(handler)(sig)
			return 0
		elseif ignored[sig] then
			return 0
		end

		error(`terminated by signal {sig}`)
	end

	function env.longjmp(buf: ptr, value: number)
		error({
			tag = help.elongjmp,
			jmpbuf = buf,
			value = if value == 0 then 1 else value,
		})
	end
end