-- blink.cmp, nvim-cmp and nvim-navic
local M = {}

local ai = { Copilot = true, Codeium = true, Supermaven = true }

function M.get(p, _)
	local hl = {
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

		NavicText = { fg = p.fg },
		NavicSeparator = { fg = p.muted },
	}
	for kind, color in pairs(require("night-light.kinds")(p)) do
		hl["BlinkCmpKind" .. kind] = { fg = color }
		hl["CmpItemKind" .. kind] = { fg = color }
		hl["NavicIcons" .. kind] = { fg = color }
	end
	for kind in pairs(ai) do
		hl["BlinkCmpKind" .. kind] = { fg = p.teal }
		hl["CmpItemKind" .. kind] = { fg = p.teal }
	end
	return hl
end

return M
