-- render-markdown.nvim borrows the diff colours for heading backgrounds; give each heading a tint of its own colour.
local blend = require("night-light.util").blend

local M = {}

function M.get(p, _)
	local hl = {
		RenderMarkdownCode = { bg = p.bg_soft },
		RenderMarkdownCodeInline = { fg = p.orange, bg = p.bg_soft },
		RenderMarkdownBullet = { fg = p.blue },
		RenderMarkdownDash = { fg = p.border },
		RenderMarkdownTableHead = { fg = p.blue, bold = true },
		RenderMarkdownTableRow = { fg = p.fg },
	}
	local headings = { p.blue, p.navy, p.teal, p.plum, p.amber, p.muted }
	for i, color in ipairs(headings) do
		hl["RenderMarkdownH" .. i .. "Bg"] = { bg = blend(color, p.bg, 0.12) }
	end
	return hl
end

return M
