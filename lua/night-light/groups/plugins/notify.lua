-- nvim-notify ships fixed colours made for dark themes.
local M = {}

function M.get(p, _)
	local levels = {
		ERROR = p.red,
		WARN = p.amber,
		INFO = p.blue,
		DEBUG = p.muted,
		TRACE = p.plum,
	}
	local hl = { NotifyBackground = { bg = p.bg_soft } }
	for level, color in pairs(levels) do
		hl["Notify" .. level .. "Border"] = { fg = color }
		hl["Notify" .. level .. "Icon"] = { fg = color }
		hl["Notify" .. level .. "Title"] = { fg = color, bold = true }
		hl["Notify" .. level .. "Body"] = "NormalFloat"
	end
	return hl
end

return M
