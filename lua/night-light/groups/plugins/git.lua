-- gitsigns and git-conflict
local M = {}

function M.get(p, _)
	return {
		GitSignsAdd = { fg = p.green },
		GitSignsChange = { fg = p.amber },
		GitSignsDelete = { fg = p.red },
		GitSignsTopdelete = { fg = p.red },
		GitSignsChangedelete = { fg = p.amber },
		GitSignsUntracked = { fg = p.teal },
		GitSignsAddLn = "DiffAdd",
		GitSignsChangeLn = "DiffChange",
		GitSignsDeleteLn = "DiffDelete",
		GitSignsAddInline = "DiffText",
		GitSignsChangeInline = "DiffText",
		GitSignsDeleteInline = { bg = p.diff_delete },
		GitSignsCurrentLineBlame = { fg = p.subtle, italic = true },

		GitConflictCurrent = { bg = p.diff_change },
		GitConflictCurrentLabel = { bg = p.diff_text, bold = true },
		GitConflictIncoming = { bg = p.diff_add },
		GitConflictIncomingLabel = { bg = p.line, bold = true },
		GitConflictAncestor = { bg = p.diff_delete },
		GitConflictAncestorLabel = { bg = p.bg_cursor, bold = true },
	}
end

return M
