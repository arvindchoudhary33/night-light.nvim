-- Loads every Night Light variant and checks that each code colour reads at 4.5:1 or better.
-- Run from the repo root: nvim --clean --headless -l scripts/check.lua
vim.opt.rtp:prepend(".")

local text_colors = { "fg", "muted", "blue", "navy", "teal", "green", "amber", "orange", "plum", "rose", "param", "red" }
local surfaces = { "bg", "bg_soft", "bg_cursor" }
local min_contrast = 4.5

local function luminance(hex)
	local c = {}
	for i = 0, 2 do
		local v = tonumber(hex:sub(2 + i * 2, 3 + i * 2), 16) / 255
		c[i + 1] = v <= 0.03928 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4
	end
	return 0.2126 * c[1] + 0.7152 * c[2] + 0.0722 * c[3]
end

local function contrast(a, b)
	local x, y = luminance(a), luminance(b)
	if x < y then
		x, y = y, x
	end
	return (x + 0.05) / (y + 0.05)
end

local failed = false
for style, name in pairs(require("night-light").names) do
	local ok, err = pcall(vim.cmd.colorscheme, name)
	if not ok then
		print(name .. ": failed to load: " .. err)
		failed = true
	else
		local p = require("night-light.palette")[style]
		local worst = math.huge
		for _, key in ipairs(text_colors) do
			for _, surface in ipairs(surfaces) do
				local c = contrast(p[key], p[surface])
				worst = math.min(worst, c)
				if c < min_contrast then
					print(string.format("%s: %s on %s is %.2f:1 (needs %.1f)", name, key, surface, c, min_contrast))
					failed = true
				end
			end
		end
		print(string.format("%s: loaded, lowest code contrast %.2f:1", name, worst))
	end
end

os.exit(failed and 1 or 0)
