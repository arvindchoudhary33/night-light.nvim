local config = require("night-light.config")

local M = {}

function M.setup(opts)
	config.setup(opts)
end

M.names = { light = "night-light", dark = "night-light-dark", soft = "night-light-soft" }

local backgrounds = { light = "light", dark = "dark", soft = "dark" }

function M.load(style)
	style = style or "light"
	local opts = config.options
	local p = vim.deepcopy(require("night-light.palette")[style])
	opts.on_colors(p, style)
	M.colors, M.style = p, style

	if vim.g.colors_name then
		vim.cmd("highlight clear")
	end
	vim.o.background = backgrounds[style]
	vim.o.termguicolors = true
	vim.g.colors_name = M.names[style]

	local highlights = require("night-light.groups").get(p, opts)
	opts.on_highlights(highlights, p)
	for group, hl in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, type(hl) == "string" and { link = hl } or hl)
	end

	if opts.terminal_colors then
		local t = p.terminal
		local order = {
			"black", "red", "green", "yellow", "blue", "magenta", "cyan", "white",
			"black_bright", "red_bright", "green_bright", "yellow_bright",
			"blue_bright", "magenta_bright", "cyan_bright", "white_bright",
		}
		for i, name in ipairs(order) do
			vim.g["terminal_color_" .. (i - 1)] = t[name]
		end
	end
end

return M
