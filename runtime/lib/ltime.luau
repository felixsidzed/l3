--!strict
--!optimize 2

type ptr = number

local DAYS = {"Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"}
local MONTHS = {"January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"}

local function daysFromCivil(y: number, m: number, d: number): number
	y -= if m <= 2 then 1 else 0
	local era = y // 400
	local yoe = y - era * 400
	local doy = (153 * ((m + 9) % 12) + 2) // 5 + d - 1
	local doe = yoe * 365 + yoe // 4 - yoe // 100 + doy
	return era * 146097 + doe - 719468
end

local function civilFromDays(z: number): (number, number, number)
	z += 719468
	local era = z // 146097
	local doe = z - era * 146097
	local yoe = (doe - doe // 1460 + doe // 36524 - doe // 146096) // 365
	local doy = doe - (365 * yoe + yoe // 4 - yoe // 100)
	local mp = (5 * doy + 2) // 153
	local d = doy - (153 * mp + 2) // 5 + 1
	local m = if mp < 10 then mp + 3 else mp - 9
	return yoe + era * 400 + (if m <= 2 then 1 else 0), m, d
end

local function isoWeeksInYear(y: number): number
	local function p(year: number): number
		return (year + year // 4 - year // 100 + year // 400) % 7
	end

	return if p(y) == 4 or p(y - 1) == 3 then 53 else 52
end

return function(env: {[string]: any}, help: any)
	local ptm: ptr = env._mbuiltins
	env._mbuiltins += 44
	local pzone = help.builtinstaticstr("UTC")

	-- fil lme up lol
	local function filltm(t: number, tm: ptr)
		local days = t // 86400
		local secs = t % 86400
		local y, m, d = civilFromDays(days)

		env.mwrite("i32", tm, secs % 60)
		env.mwrite("i32", tm + 4, secs // 60 % 60)
		env.mwrite("i32", tm + 8, secs // 3600)
		env.mwrite("i32", tm + 12, d)
		env.mwrite("i32", tm + 16, m - 1)
		env.mwrite("i32", tm + 20, y - 1900)
		env.mwrite("i32", tm + 24, (days + 4) % 7)
		env.mwrite("i32", tm + 28, days - daysFromCivil(y, 1, 1))
		env.mwrite("i32", tm + 32, 0)
		env.mwrite("i32", tm + 36, 0)
		env.mwrite("u32", tm + 40, pzone)
	end

	function env.time(tloc: ptr): number
		local t = os.time()
		if tloc ~= 0 then
			env.mwrite("i32", tloc, t)
		end

		return t
	end

	function env.clock(): number
		return math.floor(os.clock() * 1000000)
	end

	function env.difftime(a: number, b: number): number
		return a - b
	end

	function env.gmtime(timer: ptr): ptr
		filltm(env.mread("i32", timer), ptm)
		return ptm
	end

	env.localtime = env.gmtime

	function env.gmtime_r(timer: ptr, result: ptr): ptr
		filltm(env.mread("i32", timer), result)
		return result
	end

	env.localtime_r = env.gmtime_r

	function env.mktime(tm: ptr): number
		local sec: number = env.mread("i32", tm)
		local min: number = env.mread("i32", tm + 4)
		local hour: number = env.mread("i32", tm + 8)
		local mday: number = env.mread("i32", tm + 12)
		local mon: number = env.mread("i32", tm + 16)
		local year: number = env.mread("i32", tm + 20)

		year += mon // 12
		mon %= 12

		local days = daysFromCivil(year + 1900, mon + 1, 1) + mday - 1
		local t = days * 86400 + hour * 3600 + min * 60 + sec
		if t < -2147483648 or t > 2147483647 then
			env.set_errno(75) -- EOVERFLOW
			return -1
		end

		filltm(t, tm)
		return t
	end

	function env.timespec_get(ts: ptr, base: number): number
		if base ~= 1 then
			return 0
		end

		env.mwrite("i32", ts, os.time())
		env.mwrite("i32", ts + 4, math.floor(os.clock() % 1 * 1000000000))
		return base
	end

	function env.strftime(s: ptr, max: number, fmt: ptr, tm: ptr): number
		local format: string = help.readcstr(fmt)

		local sec: number = env.mread("i32", tm)
		local min: number = env.mread("i32", tm + 4)
		local hour: number = env.mread("i32", tm + 8)
		local mday: number = env.mread("i32", tm + 12)
		local mon: number = env.mread("i32", tm + 16)
		local year: number = env.mread("i32", tm + 20) + 1900
		local wday: number = env.mread("i32", tm + 24)
		local yday: number = env.mread("i32", tm + 28)

		local hour12 = if hour % 12 == 0 then 12 else hour % 12
		local ampm = if hour < 12 then "AM" else "PM"

		local function isoWeek(): (number, number)
			local week = (yday + 1 - ((wday + 6) % 7 + 1) + 10) // 7
			local isoYear = year

			if week < 1 then
				isoYear -= 1
				week = isoWeeksInYear(isoYear)
			elseif week > isoWeeksInYear(year) then
				isoYear += 1
				week = 1
			end

			return week, isoYear
		end

		local expand: (string) -> string?
		local function expandAll(f: string): string
			return (f:gsub("%%[EO]?.", function(whole: string): string
				return expand(whole:sub(-1)) or whole
			end))
		end

		expand = function(c: string): string?
			if c == "a" then return DAYS[wday + 1]:sub(1, 3)
			elseif c == "A" then return DAYS[wday + 1]
			elseif c == "b" or c == "h" then return MONTHS[mon + 1]:sub(1, 3)
			elseif c == "B" then return MONTHS[mon + 1]
			elseif c == "c" then return expandAll("%a %b %e %H:%M:%S %Y")
			elseif c == "C" then return string.format("%02d", year // 100)
			elseif c == "d" then return string.format("%02d", mday)
			elseif c == "D" or c == "x" then return expandAll("%m/%d/%y")
			elseif c == "e" then return string.format("%2d", mday)
			elseif c == "F" then return expandAll("%Y-%m-%d")
			elseif c == "g" then
				local _, y = isoWeek()
				return string.format("%02d", y % 100)
			elseif c == "G" then
				local _, y = isoWeek()
				return tostring(y)
			elseif c == "H" then return string.format("%02d", hour)
			elseif c == "I" then return string.format("%02d", hour12)
			elseif c == "j" then return string.format("%03d", yday + 1)
			elseif c == "k" then return string.format("%2d", hour)
			elseif c == "l" then return string.format("%2d", hour12)
			elseif c == "m" then return string.format("%02d", mon + 1)
			elseif c == "M" then return string.format("%02d", min)
			elseif c == "n" then return "\n"
			elseif c == "p" then return ampm
			elseif c == "P" then return ampm:lower()
			elseif c == "r" then return expandAll("%I:%M:%S %p")
			elseif c == "R" then return expandAll("%H:%M")
			elseif c == "s" then
				return tostring(daysFromCivil(year, mon + 1, mday) * 86400 + hour * 3600 + min * 60 + sec)
			elseif c == "S" then return string.format("%02d", sec)
			elseif c == "t" then return "\t"
			elseif c == "T" or c == "X" then return expandAll("%H:%M:%S")
			elseif c == "u" then return tostring(if wday == 0 then 7 else wday)
			elseif c == "U" then return string.format("%02d", (yday + 7 - wday) // 7)
			elseif c == "V" then
				local w = isoWeek()
				return string.format("%02d", w)
			elseif c == "w" then return tostring(wday)
			elseif c == "W" then return string.format("%02d", (yday + 7 - (wday + 6) % 7) // 7)
			elseif c == "y" then return string.format("%02d", year % 100)
			elseif c == "Y" then return tostring(year)
			elseif c == "z" then return "+0000"
			elseif c == "Z" then return "UTC"
			elseif c == "%" then return "%"
			end

			return nil
		end

		local result = expandAll(format)
		if #result + 1 > max then
			return 0
		end

		env.mwrite("raw", s, result .. "\0")
		return #result
	end
end
