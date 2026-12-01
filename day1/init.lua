return {
	--- @type PartFn
	Part1 = function(input)
		local first, second, third = 0, 0, 0
		local first_amount, second_amount, third_amount = 0, 0, 0

		--- @type table
		local total = {}

		for key in string.gmatch(input, "[^\n]+") do
			if total[key] then
				total[key] = total[key] + 1
			else
				total[key] = 1
			end
		end

		for key, amount in pairs(total) do
			if amount > first_amount then
				third = second
				third_amount = second_amount

				second = first
				second_amount = first_amount

				first_amount = amount
				first = key
			elseif amount > second_amount then
				third = second
				third_amount = second_amount

				second_amount = amount
				second = key
			elseif amount > third_amount then
				third_amount = amount
				third = key
			end
		end

		return tonumber(first) * tonumber(second) * tonumber(third)
	end,

	--- @type PartFn
	Part2 = function(input)
		local max_amount = 0

		--- @type table
		local total = {}

		for key in string.gmatch(input, "[^\n]+") do
			if total[key] then
				total[key] = total[key] + 1
			else
				total[key] = 1
			end

			if max_amount < total[key] then
				max_amount = total[key] + 1
			end
		end

		local first, second, third = 0, 0, 0
		local first_amount, second_amount, third_amount = max_amount, max_amount, max_amount

		for key, amount in pairs(total) do
			if amount < first_amount then
				third = second
				third_amount = second_amount

				second = first
				second_amount = first_amount

				first_amount = amount
				first = key
			elseif amount < second_amount then
				third = second
				third_amount = second_amount

				second_amount = amount
				second = key
			elseif amount < third_amount then
				third_amount = amount
				third = key
			end
		end

		return tonumber(first) * tonumber(second) * tonumber(third)
	end,
}
