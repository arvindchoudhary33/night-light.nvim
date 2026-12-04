-- Small fixes for plugins whose defaults clash with the theme.
local M = {}

function M.get(p, _)
	return {
		-- lspsaga
		SagaBeacon = { bg = p.blue },
		SagaVirtLine = { fg = p.line },

		-- nvim-treesitter-context: a thin line where the sticky context ends
		TreesitterContextBottom = { underline = true, sp = p.border },
		TreesitterContextLineNumberBottom = { underline = true, sp = p.border },
	}
end

return M
