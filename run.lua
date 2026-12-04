local function usage_err()
	print("Usage: lua init.lua {day number} {part number}")
	os.exit(1)
end

--- @alias PartFn fun(input: string): any

--- @class Day
--- @field Part1 PartFn
--- @field Part2 PartFn

--- @param day string
--- @param example_filename string
--- @return string
local function read_input(day, example_filename)
	local filename = "input.txt"
	if example_filename then
		filename = example_filename
	end
	local filepath = "day" .. day .. "/" .. filename

	local f = io.open(filepath)
	if not f then
		print("Failed to open file " .. filepath .. "\n")
		usage_err()
		return "Failed to open file"
	end
	return f:read("*all")
end

if #arg < 2 then
	usage_err()
	return
end

--- @type string|nil
local day = arg[1]
local example_filename = arg[3]

if not day or tonumber(day) == nil then
	usage_err()
	return
end

local input = read_input(day, example_filename)

--- @type Day
local mod = require("day" .. day)
print("======")
print("Day " .. day .. " part 1 results: \n")
print(mod.Part1(input))
print("======")
print("Day " .. day .. " part 2 results: \n")
print(mod.Part2(input))
