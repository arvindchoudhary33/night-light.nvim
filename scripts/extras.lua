-- Writes the kitty and tmux themes in extras/ from palette.lua, so they match the Neovim themes.
-- Run from the repo root: nvim --clean --headless -l scripts/extras.lua
vim.opt.rtp:prepend(".")

local palette = require("night-light.palette")
local upstream = "https://github.com/arvindchoudhary33/night-light.nvim"

local function title(name)
	return (name:gsub("%-", " "):gsub("(%a)(%w*)", function(first, rest)
		return first:upper() .. rest
	end))
end

local function kitty(p, name)
	local t = p.terminal
	return {
		"# vim:ft=kitty",
		"",
		"## name: " .. title(name),
		"## author: Arvind Choudhary",
		"## license: MIT",
		"## upstream: " .. upstream,
		"",
		"background " .. p.bg,
		"foreground " .. p.fg,
		"selection_background " .. p.bg_visual,
		"selection_foreground " .. p.fg,
		"url_color " .. p.blue,
		"cursor " .. p.fg,
		"cursor_text_color " .. p.bg,
		"",
		"active_border_color " .. p.blue,
		"inactive_border_color " .. p.border,
		"bell_border_color " .. p.amber,
		"",
		"tab_bar_background " .. p.bg,
		"active_tab_background " .. p.bg,
		"active_tab_foreground " .. p.fg,
		"inactive_tab_background " .. p.bg,
		"inactive_tab_foreground " .. p.muted,
		"",
		"# normal",
		"color0 " .. t.black,
		"color1 " .. t.red,
		"color2 " .. t.green,
		"color3 " .. t.yellow,
		"color4 " .. t.blue,
		"color5 " .. t.magenta,
		"color6 " .. t.cyan,
		"color7 " .. t.white,
		"",
		"# bright",
		"color8 " .. t.black_bright,
		"color9 " .. t.red_bright,
		"color10 " .. t.green_bright,
		"color11 " .. t.yellow_bright,
		"color12 " .. t.blue_bright,
		"color13 " .. t.magenta_bright,
		"color14 " .. t.cyan_bright,
		"color15 " .. t.white_bright,
	}
end

local function tmux(p, name)
	local s = p.status
	return {
		"# " .. title(name) .. " for tmux",
		"# " .. upstream,
		"",
		string.format('set -g status-style "bg=%s,fg=%s"', s.bg, s.fg),
		string.format(
			'set -g status-left "#[fg=%s,bold,bg=#{?client_prefix,%s,%s}] #S #[default] "',
			s.on_mode,
			s.visual,
			s.normal
		),
		string.format('set -g status-right "#[fg=%s]%%H:%%M "', s.muted),
		'set -g window-status-separator ""',
		string.format('set -g window-status-format "#[fg=%s] #I:#W "', s.muted),
		string.format('set -g window-status-current-format "#[fg=%s,bold] #I:#W "', s.fg),
		"",
		string.format('set -g pane-border-style "fg=%s"', p.border),
		string.format('set -g pane-active-border-style "fg=%s"', p.blue),
		string.format('set -g message-style "bg=%s,fg=%s"', p.bg_soft, p.fg),
		string.format('set -g message-command-style "bg=%s,fg=%s"', p.bg_soft, p.fg),
		string.format('set -g mode-style "bg=%s,fg=%s"', p.bg_visual, p.fg),
		string.format('set -g clock-mode-colour "%s"', p.blue),
		string.format('set -g display-panes-colour "%s"', p.border),
		string.format('set -g display-panes-active-colour "%s"', p.blue),
		"",
		"# Newer tmux only; -q skips them quietly on older versions.",
		string.format('set -gq copy-mode-match-style "bg=%s,fg=%s"', p.search_bg, p.search_fg),
		string.format('set -gq copy-mode-current-match-style "bg=%s,fg=%s,bold"', p.blue, p.bg),
		string.format('set -gq menu-style "bg=%s,fg=%s"', p.bg_soft, p.fg),
		string.format('set -gq menu-selected-style "bg=%s,fg=%s"', p.blue, p.bg),
		string.format('set -gq menu-border-style "fg=%s"', p.border),
		string.format('set -gq popup-style "bg=%s,fg=%s"', p.bg_soft, p.fg),
		string.format('set -gq popup-border-style "fg=%s"', p.border),
	}
end

local targets = {
	{ dir = "extras/kitty", ext = ".conf", build = kitty },
	{ dir = "extras/tmux", ext = ".tmux", build = tmux },
}

for _, target in ipairs(targets) do
	vim.fn.mkdir(target.dir, "p")
	for style, name in pairs(require("night-light").names) do
		vim.fn.writefile(target.build(palette[style], name), target.dir .. "/" .. name .. target.ext)
	end
end

print("extras: wrote kitty and tmux themes")
