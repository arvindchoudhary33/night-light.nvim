-- blink.cmp and nvim-cmp
local M = {}

function M.get(p, _)
	return {
		BlinkCmpMenuBorder = "FloatBorder",
		BlinkCmpDocBorder = "FloatBorder",
		BlinkCmpSignatureHelpBorder = "FloatBorder",
		BlinkCmpLabelMatch = { fg = p.blue, bold = true },
		BlinkCmpLabelDeprecated = { fg = p.subtle, strikethrough = true },
		BlinkCmpGhostText = { fg = p.subtle },
		BlinkCmpKind = { fg = p.navy },

		CmpItemAbbr = { fg = p.fg },
		CmpItemAbbrMatch = { fg = p.blue, bold = true },
		CmpItemAbbrMatchFuzzy = { fg = p.blue, bold = true },
		CmpItemAbbrDeprecated = { fg = p.subtle, strikethrough = true },
		CmpItemKind = { fg = p.navy },
		CmpItemMenu = { fg = p.muted },
	}
end

return M
