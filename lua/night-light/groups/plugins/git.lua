-- gitsigns and git-conflict
local blend = require("night-light.util").blend

local M = {}

function M.get(p, _)
	-- Staged hunks are a quieter version of unstaged ones; gitsigns' own fade is too faint on paper.
	local function staged(color)
		return { fg = blend(color, p.bg, 0.7) }
	end

	local hl = {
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
	local kinds = { Add = p.green, Change = p.amber, Delete = p.red, Topdelete = p.red, Changedelete = p.amber, Untracked = p.teal }
	for kind, color in pairs(kinds) do
		for _, suffix in ipairs({ "", "Nr", "Cul" }) do
			hl["GitSignsStaged" .. kind .. suffix] = staged(color)
		end
	end
	return hl
end

return M
