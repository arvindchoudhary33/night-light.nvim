-- mason.nvim ships fixed colours made for dark themes.
local M = {}

function M.get(p, _)
	return {
		MasonHeader = { fg = p.bg, bg = p.blue, bold = true },
		MasonHeaderSecondary = { fg = p.bg, bg = p.teal, bold = true },
		MasonHighlight = { fg = p.blue },
		MasonHighlightBlock = { fg = p.bg, bg = p.blue },
		MasonHighlightBlockBold = { fg = p.bg, bg = p.blue, bold = true },
		MasonHighlightSecondary = { fg = p.amber },
		MasonHighlightBlockSecondary = { fg = p.bg, bg = p.amber },
		MasonHighlightBlockBoldSecondary = { fg = p.bg, bg = p.amber, bold = true },
		MasonMuted = { fg = p.muted },
		MasonMutedBlock = { fg = p.fg, bg = p.line },
		MasonMutedBlockBold = { fg = p.fg, bg = p.line, bold = true },
	}
end

return M
