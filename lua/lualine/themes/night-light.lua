local s = (require("night-light").colors or require("night-light.palette")).sidebar

local function mode(color)
	return {
		a = { fg = s.bg, bg = color, gui = "bold" },
		b = { fg = s.fg, bg = s.cursor },
		c = { fg = s.fg, bg = s.bg },
	}
end

return {
	normal = mode(s.dir),
	insert = mode(s.green),
	visual = mode(s.amber),
	replace = mode(s.red),
	command = mode(s.cyan),
	terminal = mode(s.green),
	inactive = {
		a = { fg = s.muted, bg = s.bg_soft },
		b = { fg = s.muted, bg = s.bg_soft },
		c = { fg = s.muted, bg = s.bg_soft },
	},
}
