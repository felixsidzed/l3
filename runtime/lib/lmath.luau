--!strict
--!optimize 2

type ptr = number

return function(env: {[string]: any}, help: any)
	local abs = math.abs
	local floor = math.floor
	local ceil = math.ceil
	local HUGE = math.huge

	local scratch = buffer.create(8)

	local function trunc(x: number): number
		return if x < 0 then ceil(x) else floor(x)
	end

	env.sqrt = math.sqrt
	env.pow = math.pow
	env.exp = math.exp
	function env.exp2(x: number): number return 2 ^ x end
	env.log = math.log
	function env.log2(x: number): number return math.log(x, 2) end
	env.log10 = math.log10
	env.sin = math.sin
	env.cos = math.cos
	env.tan = math.tan
	env.asin = math.asin
	env.acos = math.acos
	env.atan = math.atan
	env.atan2 = math.atan2
	env.sinh = math.sinh
	env.cosh = math.cosh
	env.tanh = math.tanh
	env.floor = math.floor
	env.ceil = math.ceil
	env.round = math.round
	env.fmod = math.fmod

	function env.remainder(x: number, y: number): number
		if x ~= x or y ~= y or abs(x) == HUGE or y == 0 then
			return 0 / 0
		elseif abs(y) == HUGE then
			return x
		end

		local r = math.fmod(x, y)
		local ay = abs(y)
		local ar = abs(r)
		local half = ay / 2

		if ar > half or (ar == half and math.fmod(floor(abs(x) / ay), 2) == 1) then
			r = if r < 0 then r + ay else r - ay
		end

		if r == 0 then
			return if x < 0 then -0.0 else 0.0
		end

		return r
	end

	function env.hypot(x: number, y: number): number
		x = abs(x)
		y = abs(y)

		if x == HUGE or y == HUGE then
			return HUGE
		end

		local a = math.max(x, y)
		local b = math.min(x, y)
		if a == 0 then
			return 0
		end

		local r = b / a
		return a * math.sqrt(1 + r * r)
	end

	function env.nextafter(x: number, y: number): number
		if x ~= x or y ~= y then
			return x + y
		elseif x == y then
			return y
		elseif x == 0 then
			return if y > 0 then 5e-324 else -5e-324
		end

		buffer.writef64(scratch, 0, x)
		local lo = buffer.readu32(scratch, 0)
		local hi = buffer.readu32(scratch, 4)

		if (y > x) == (x > 0) then
			lo += 1
			if lo == 4294967296 then
				lo = 0
				hi += 1
			end
		elseif lo == 0 then
			lo = 4294967295
			hi -= 1
		else
			lo -= 1
		end

		buffer.writeu32(scratch, 0, lo)
		buffer.writeu32(scratch, 4, hi)
		return buffer.readf64(scratch, 0)
	end

	function env.frexp(x: number, pexp: ptr): number
		if x ~= x or abs(x) == HUGE then
			env.mwrite("i32", pexp, 0)
			return x
		end

		local m, e = math.frexp(x)
		env.mwrite("i32", pexp, e)
		return m
	end

	function env.ldexp(x: number, exp: number): number
		return math.ldexp(x, exp)
	end

	env.scalbn = env.ldexp

	function env.modf(x: number, piptr: ptr): number
		if abs(x) == HUGE then
			env.mwrite("f64", piptr, x)
			return if x < 0 then -0.0 else 0.0
		end

		local ip = trunc(x)
		env.mwrite("f64", piptr, ip)

		local frac = x - ip
		if frac == 0 then
			return if x < 0 or 1 / x < 0 then -0.0 else 0.0
		end

		return frac
	end
end
