-- snacks.nvim links most groups to core ones; only the indent guides need softening.
local M = {}

function M.get(p, _)
	return {
		SnacksIndent = { fg = p.line },
		SnacksIndentScope = { fg = p.border },
		SnacksDashboardHeader = { fg = p.blue },
		SnacksDashboardKey = { fg = p.orange },
	}
end

return M
