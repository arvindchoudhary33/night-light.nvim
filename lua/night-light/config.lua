local M = {}

M.defaults = {
	transparent = false,
	dark_sidebar = true,
	italic_comments = true,
	terminal_colors = true,
	on_colors = function(_, _) end,
	on_highlights = function(_, _) end,
}

M.options = vim.deepcopy(M.defaults)

function M.setup(opts)
	M.options = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

return M
