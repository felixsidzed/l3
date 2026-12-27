--!strict
--!optimize 2

type ptr = number

return function(env: {[string]: any}, help: any)
	local ignored = {[17] = true, [18] = true, [19] = true, [20] = true, [21] = true, [22] = true, [23] = true, [28] = true}
	local handlers: {[number]: number} = {}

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

		error(help.eexit(128 + sig))
	end

	local _setjmpFrameCount = 0
	function env._setjmpNewFrame()
		_setjmpFrameCount += 1
		return _setjmpFrameCount
	end

	function env._setjmpSave(buf: ptr, frame: number, pc: number, sp: number)
		env.mwrite("u32", buf, frame)
		env.mwrite("u32", buf + 4, pc)
		env.mwrite("u32", buf + 8, sp)
	end

	function env.setjmp()
		error("setjmp must be lowered by the lifter", 2)
	end
	env._setjmp = env.setjmp
	env.__sigsetjmp = env.setjmp

	function env.longjmp(buf: ptr, val: number)
		error({
			frame = env.mread("u32", buf),
			pc = env.mread("u32", buf + 4),
			sp = env.mread("u32", buf + 8),
			val = if val == 0 then 1 else val,
		}, 0)
	end
	env._longjmp = env.longjmp
	env.siglongjmp = env.longjmp
	env.__longjmp_chk = env.longjmp
end