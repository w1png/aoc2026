return {
	--- @type PartFn
	Part1 = function(input)
		local result = 0

		local map = {}

		for row in input:gmatch("[^\n]+") do
			local cells = {}

			for col = 1, #row do
				cells[col] = row:sub(col, col) == "#"
			end

			map[#map + 1] = cells
		end

		for row_index = 1, #map do
			local row = map[row_index]

			for col_index = 1, #row do
				local cell = row[col_index]

				if cell then
					for other_col_index = col_index + 1, #row do
						local other = row[other_col_index]

						if other then
							local delta = other_col_index - col_index
							if
								row_index + delta <= #map
								and map[row_index + delta][col_index]
								and map[row_index + delta][other_col_index]
							then
								result = result + 1
							end
						end
					end
				end
			end
		end

		return result
	end,

	--- @type PartFn
	Part2 = function(input)
		local result = 0

		local map = {}

		for row in input:gmatch("[^\n]+") do
			local cells = {}

			for col = 1, #row do
				cells[col] = row:sub(col, col) == "#"
			end

			map[#map + 1] = cells
		end

		for row_index = 1, #map do
			local row = map[row_index]
			for col_index = 1, #row do
				local cell = row[col_index]
				if cell then
					for other_row_index = row_index, #map do
						for other_col_index = col_index + 1, #row do
							local other_cell = map[other_row_index][other_col_index]
							if other_cell then
								local x_delta = other_col_index - col_index
								local y_delta = other_row_index - row_index

								if
									row_index + x_delta <= #map
									and other_row_index + x_delta <= #map
									and col_index - y_delta <= #map
									and other_col_index - y_delta <= #map
									and map[row_index + x_delta][col_index - y_delta]
									and map[other_row_index + x_delta][other_col_index - y_delta]
								then
									result = result + 1
								end
							end
						end
					end
				end
			end
		end

		return result
	end,
}
