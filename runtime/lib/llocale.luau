--!strict
--!optimize 2

type ptr = number

return function(env: {[string]: any}, help: any)
	local pC = help.builtinstaticstr("C")
	local pdot = help.builtinstaticstr(".")
	local pempty = help.builtinstaticstr("")

	local plconv: ptr = env._mbuiltins
	env._mbuiltins += 56 -- sizeof(char*) * 10 + 14
	for i = 0, 9 do
		env.mwrite("u32", plconv + i * 4, if i == 0 then pdot else pempty)
	end

	for i = 0, 13 do
		env.mwrite("u8", plconv + 40 + i, 0x7F)
	end

	function env.setlocale(category: number, locale: ptr): ptr
		if locale == 0 then
			return pC
		end

		local name: string = help.readcstr(locale)
		if name == "" or name == "C" or name == "POSIX" then
			return pC
		end

		return 0
	end

	function env.localeconv(): ptr
		return plconv
	end
end
