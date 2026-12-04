-- snacks.picker, telescope and fzf-lua: matches look the same everywhere, like the completion menu.
local M = {}

function M.get(p, _)
	local match = { fg = p.blue, bold = true }
	return {
		SnacksPickerMatch = match,
		TelescopeMatching = match,
		FzfLuaFzfMatch = match,
		TelescopePromptPrefix = { fg = p.blue },
		TelescopeSelectionCaret = { fg = p.blue },
	}
end

return M
