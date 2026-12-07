--!strict
--!optimize 2

type ptr = number

return function(env: any, help: any)
	function env.llvm_memset_p0_i64(dest: ptr, value: number, length: number, isvolatile: boolean)
		for i = 1, length do
			env.mwrite("u8", dest, value)
			dest += 1
		end

		return nil
	end
end
