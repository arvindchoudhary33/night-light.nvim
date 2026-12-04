return function(style)
	local nl = require("night-light")
	local p = nl.style == style and nl.colors or require("night-light.palette")[style]
	local s = p.status

	local function mode(color)
		return {
			a = { fg = s.on_mode, bg = color, gui = "bold" },
			b = { fg = s.fg, bg = s.alt },
			c = { fg = s.fg, bg = s.bg },
		}
	end

	return {
		normal = mode(s.normal),
		insert = mode(s.insert),
		visual = mode(s.visual),
		replace = mode(s.replace),
		command = mode(s.command),
		terminal = mode(s.insert),
		inactive = {
			a = { fg = s.muted, bg = s.bg },
			b = { fg = s.muted, bg = s.bg },
			c = { fg = s.muted, bg = s.bg },
		},
	}
end
