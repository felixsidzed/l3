--!strict
--!optimize 2

type ptr = number

return function(env: any, help: any)
	local abs = math.abs
	local min = math.min
	local max = math.max
	local ceil = math.ceil
	local sqrt = math.sqrt
	local floor = math.floor

	local function sext(x: number, bits: number): number
		local m = 2 ^ bits
		x %= m
		return if x >= m / 2 then x - m else x
	end

	local function memcpy(dest: ptr, src: ptr, len: number)
		if len <= 0 or dest == src then
			return
		end

		if dest > src and dest < src + len then
			for i = len - 1, 0, -1 do
				env.mwrite("u8", dest + i, env.mread("u8", src + i))
			end
		else
			for i = 0, len - 1 do
				env.mwrite("u8", dest + i, env.mread("u8", src + i))
			end
		end
	end

	local function memset(dest: ptr, value: number, len: number)
		value %= 256

		for i = 0, len - 1 do
			env.mwrite("u8", dest + i, value)
		end
	end

	function env.llvm_memcpy_p0_p0_i64(dest: ptr, src: ptr, len_lo: number, len_hi: number, isvolatile: boolean) memcpy(dest, src, len_lo + len_hi * 4294967296) end
	function env.llvm_memset_p0_i64(dest: ptr, value: number, len_lo: number, len_hi: number, isvolatile: boolean) memset(dest, value, len_lo + len_hi * 4294967296) end
	env.llvm_memmove_p0_p0_i64 = env.llvm_memcpy_p0_p0_i64
	env.llvm_memcpy_inline_p0_p0_i64 = env.llvm_memcpy_p0_p0_i64
	env.llvm_memset_inline_p0_i64 = env.llvm_memset_p0_i64

	function env.llvm_bswap_i16(x: number): number
		return ((x % 256) * 256 + floor(x / 256) % 256) % 65536
	end
	function env.llvm_bswap_i32(x: number): number
		return ((x % 256) * 16777216 + (floor(x / 256) % 256) * 65536 + (floor(x / 65536) % 256) * 256 + floor(x / 16777216) % 256) % 4294967296
	end
	function env.llvm_bswap_i64(lo: number, hi: number): (number, number)
		return env.llvm_bswap_i32(hi), env.llvm_bswap_i32(lo)
	end
	local function funnel(hi: number, lo: number, shift: number): number
		return if shift == 0 then hi else bit32.bor(bit32.lshift(hi, shift), bit32.rshift(lo, 32 - shift))
	end
	function env.llvm_fshl_i64(al: number, ah: number, bl: number, bh: number, shiftl: number, shifth: number): (number, number)
		local shift = shiftl % 64
		if shift < 32 then
			return funnel(al, bh, shift), funnel(ah, al, shift)
		end
		shift -= 32
		return funnel(bh, bl, shift), funnel(al, bh, shift)
	end
	function env.llvm_fshr_i64(al: number, ah: number, bl: number, bh: number, shiftl: number, shifth: number): (number, number)
		local shift = shiftl % 64
		if shift == 0 then
			return bl, bh
		elseif shift <= 32 then
			return funnel(bh, bl, 32 - shift), funnel(al, bh, 32 - shift)
		end
		return funnel(al, bh, 64 - shift), funnel(ah, al, 64 - shift)
	end
	function env.llvm_fshl_i32(a: number, b: number, shift: number): number
		shift %= 32
		if shift == 0 then return a end
		return bit32.bor(bit32.lshift(a, shift), bit32.rshift(b, 32 - shift))
	end
	function env.llvm_fshr_i32(a: number, b: number, shift: number): number
		shift %= 32
		if shift == 0 then return b end
		return bit32.bor(bit32.rshift(b, shift), bit32.lshift(a, 32 - shift))
	end


	function env.llvm_ctlz_i32(x: number, is_zero_undef: boolean): number
		return bit32.countlz(x)
	end

	function env.llvm_cttz_i32(x: number, is_zero_undef: boolean): number
		return bit32.countrz(x)
	end

	function env.llvm_ctpop_i32(x: number): number
		x %= 4294967296

		local n = 0
		while x ~= 0 do
			x = x - (x % 2)
			x = floor(x / 2)
			n += 1
		end

		return n
	end

	function env.llvm_abs_i32(x: number, is_int_min_poison: boolean): number return abs(sext(x, 32)) end
	function env.llvm_smax_i32(a: number, b: number): number return if sext(a, 32) >= sext(b, 32) then a else b end
	function env.llvm_umax_i32(a: number, b: number): number return if a % 4294967296 >= b % 4294967296 then a else b end
	function env.llvm_smin_i32(a: number, b: number): number return if sext(a, 32) <= sext(b, 32) then a else b end
	function env.llvm_umin_i32(a: number, b: number): number return if a % 4294967296 <= b % 4294967296 then a else b end
	function env.llvm_fabs_f32(x: number): number return abs(x) end
	env.llvm_fabs_f64 = env.llvm_fabs_f32
	function env.llvm_sqrt_f32(x: number): number return sqrt(x) end
	env.llvm_sqrt_f64 = env.llvm_sqrt_f32
	function env.llvm_floor_f32(x: number): number return floor(x) end
	env.llvm_floor_f64 = env.llvm_floor_f32
	function env.llvm_ceil_f32(x: number): number return ceil(x) end
	env.llvm_ceil_f64 = env.llvm_ceil_f32
	function env.llvm_abs_i64(lo: number, hi: number, is_int_min_poison: boolean): (number, number)
		if hi >= 0x80000000 then
			return env._i64_neg(lo, hi)
		end
		return lo, hi
	end
	function env.llvm_smax_i64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		if env._i64_scmp(alo, ahi, blo, bhi) >= 0 then
			return alo, ahi
		end
		return blo, bhi
	end

	function env.llvm_umax_i64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		if env._i64_cmp(alo, ahi, blo, bhi) >= 0 then
			return alo, ahi
		end
		return blo, bhi
	end

	function env.llvm_smin_i64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		if env._i64_scmp(alo, ahi, blo, bhi) <= 0 then
			return alo, ahi
		end
		return blo, bhi
	end

	function env.llvm_umin_i64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
		if env._i64_cmp(alo, ahi, blo, bhi) <= 0 then
			return alo, ahi
		end
		return blo, bhi
	end

	function env.llvm_trunc_f32(x: number): number return x < 0 and ceil(x) or floor(x) end
	env.llvm_trunc_f64 = env.llvm_trunc_f32

	function env.llvm_nearbyint_f32(x: number): number
		local f = floor(x)
		local fraction = x - f

		if fraction < 0.5 then
			return f
		elseif fraction > 0.5 then
			return f + 1
		end

		return f % 2 == 0 and f or f + 1
	end
	env.llvm_nearbyint_f64 = env.llvm_nearbyint_f32
	env.llvm_round_f32 = math.round
	env.llvm_round_f64 = math.round

	function env.llvm_copysign_f32(x: number, y: number): number return if y < 0 or 1 / y < 0 then -abs(x) else abs(x) end
	env.llvm_copysign_f64 = env.llvm_copysign_f32

	function env.llvm_fma_f32(a: number, b: number, c: number): number return a * b + c end
	env.llvm_fma_f64 = env.llvm_fma_f32

	local function sadd_sat(a: number, b: number, bits: number): number local h = 2 ^ (bits - 1); return max(-h, min(h - 1, sext(a, bits) + sext(b, bits))) end
	local function uadd_sat(a: number, b: number, bits: number): number local m = 2 ^ bits; return min(m - 1, a % m + b % m) end
	local function ssub_sat(a: number, b: number, bits: number): number local h = 2 ^ (bits - 1); return max(-h, min(h - 1, sext(a, bits) - sext(b, bits))) end
	local function usub_sat(a: number, b: number, bits: number): number local m = 2 ^ bits; return max(0, a % m - b % m) end
	function env.llvm_sadd_sat_i8(a: number, b: number): number return sadd_sat(a, b, 8) end
	function env.llvm_sadd_sat_i16(a: number, b: number): number return sadd_sat(a, b, 16) end
	function env.llvm_sadd_sat_i32(a: number, b: number): number return sadd_sat(a, b, 32) end
	function env.llvm_uadd_sat_i8(a: number, b: number): number return uadd_sat(a, b, 8) end
	function env.llvm_uadd_sat_i16(a: number, b: number): number return uadd_sat(a, b, 16) end
	function env.llvm_uadd_sat_i32(a: number, b: number): number return uadd_sat(a, b, 32) end
	function env.llvm_ssub_sat_i8(a: number, b: number): number return ssub_sat(a, b, 8) end
	function env.llvm_ssub_sat_i16(a: number, b: number): number return ssub_sat(a, b, 16) end
	function env.llvm_ssub_sat_i32(a: number, b: number): number return ssub_sat(a, b, 32) end
	function env.llvm_usub_sat_i8(a: number, b: number): number return usub_sat(a, b, 8) end
	function env.llvm_usub_sat_i16(a: number, b: number): number return usub_sat(a, b, 16) end
	function env.llvm_usub_sat_i32(a: number, b: number): number return usub_sat(a, b, 32) end

	function env.llvm_expect_i32(value: number, expected: number): number return value end
	function env.llvm_expect_i1(value: boolean, expected: boolean): boolean return value end
	function env.llvm_assume(condition: boolean) if not condition then error(help.etrap) end end
	function env.llvm_expect_with_probability_i1(value: boolean, expected: boolean, probability: number): boolean return value end
	
	function env.llvm_is_constant_i32(x: number): boolean return false end
	function env.llvm_lifetime_end_p0(size_lo: number, size_hi: number, ptr: ptr) end
	function env.llvm_is_constant_i64(lo: number, hi: number): boolean return false end
	function env.llvm_lifetime_start_p0(size_lo: number, size_hi: number, ptr: ptr) end
	function env.llvm_invariant_end_p0(token: any, size_lo: number, size_hi: number, ptr: ptr) end
	function env.llvm_invariant_start_p0(size_lo: number, size_hi: number, ptr: ptr) return nil end

	function env.llvm_donothing() end

	function env.llvm_stacksave(): number return env._msp end
	function env.llvm_stackrestore(ptr: ptr) env._msp = ptr end

	function env.llvm_returnaddress(level: number): number
		local want = debug.info(level, "f")
		for i, f in env._functab do
			if f == want then
				return env._mfunctab + (i * 4)
			end
		end
		return 0
	end

	-- ???
	function env.llvm_frameaddress(level: number): number return env.llvm_returnaddress(level) end
	function env.llvm_trap() error(help.etrap) end
	function env.llvm_debugtrap() error(help.edebugtrap) end

	-- TODO: we assume sysv x86-64 -- make this normal pls
	function env.llvm_va_start_p0(ap: ptr, sp: ptr, ngp: number, ...)
		local va = table.pack(...)
		local bp = sp + (-sp) % 16 -- brootal black pile
		local overflow = bp + 176
		local used = math.min(ngp, 6)
		local free = 6 - used

		env.mwrite("u32", ap, used * 8)
		env.mwrite("u32", ap + 4, 48)
		env.mwrite("ptr", ap + 8, overflow)
		env.mwrite("ptr", ap + 16, bp)

		for i = 1, va.n do
			local addr = if i <= free
				then bp + (used + i - 1) * 8
				else overflow + (i - free - 1) * 8
			env.mwrite("ptr", addr, va[i] or 0)
		end

		env._msp = overflow + math.max(0, va.n - free) * 8
	end
	function env.llvm_va_end_p0(ap, ...)
		
	end
	function env.llvm_va_copy_p0(dest: ptr, src: ptr)
		memcpy(dest, src, 24)
	end
end
