local M = {}

function M.get(p, _)
	return {
		RainbowDelimiterRed = { fg = p.red },
		RainbowDelimiterOrange = { fg = p.orange },
		RainbowDelimiterYellow = { fg = p.amber },
		RainbowDelimiterGreen = { fg = p.green },
		RainbowDelimiterCyan = { fg = p.teal },
		RainbowDelimiterBlue = { fg = p.blue },
		RainbowDelimiterViolet = { fg = p.plum },
	}
end

return M
