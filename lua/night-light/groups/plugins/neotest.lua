-- neotest ships fixed neon colours.
local M = {}

function M.get(p, _)
	return {
		NeotestPassed = { fg = p.green },
		NeotestFailed = { fg = p.red },
		NeotestRunning = { fg = p.amber },
		NeotestSkipped = { fg = p.muted },
		NeotestWatching = { fg = p.amber },
		NeotestNamespace = { fg = p.plum },
		NeotestFile = { fg = p.navy },
		NeotestDir = { fg = p.navy, bold = true },
		NeotestAdapterName = { fg = p.rose, bold = true },
		NeotestIndent = { fg = p.border },
		NeotestExpandMarker = { fg = p.muted },
		NeotestWinSelect = { fg = p.blue, bold = true },
		NeotestMarked = { fg = p.orange, bold = true },
		NeotestTarget = { fg = p.red },
		NeotestFocused = { bold = true, underline = true },
	}
end

return M
