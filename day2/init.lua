local distance = {
	r = 0,
	o = 1,
	y = 2,
	g = 3,
	b = 4,
	v = 5,
}

return {
	--- @type PartFn
	Part1 = function(input)
		local result = 0

		local current = "r"

      print("current", "instr", "result")
		for i = 0, #input do
			local c = input:sub(i, i)

			local current_position = distance[current]
			local target_position = distance[c]

			if not target_position then
				goto continue
			end

      local delta = (target_position - current_position)

      if delta < 1 then
        result = result + 6
      end

			result = result + delta

			current = c

			::continue::
		end

		return result
	end,

	--- @type PartFn
	Part2 = function(input)
    local amounts = {
      r = 0,
      o = 0,
      y = 0,
      g = 0,
      b = 0,
      v = 0,
    }

    local result = 0

		local current = "r"

		for i = 0, #input do
			local c = input:sub(i, i)

			if not distance[c] then
				goto continue
			end

      amounts[c] = amounts[c] + 1

			::continue::
		end

    while true do
      local current_position = distance[current]

      --- @type nil | string
      local highest_char = nil

      --- @type nil | number
      local highest_distance = 0

      local had_instructions = false
      for instruction, amount in pairs(amounts) do
        if amount ~= 0 then
          local current_distance = 0

          had_instructions = true
          local target_position = distance[instruction]
          local delta = target_position - current_position
          if delta < 1 then
            current_distance = 6
          end

          current_distance = current_distance + delta

          if current_distance > highest_distance then
            highest_char = instruction
            highest_distance = current_distance
          end
        end
      end

      if highest_char then
        amounts[highest_char] = amounts[highest_char] - 1
        result = result + highest_distance
        -- print("current_char="..current,"highest char=" .. highest_char, "highest_distance="..highest_distance, "result="..result)
        current = highest_char
      end

      if not had_instructions then break end

    end

		return result
	end,
}
