local M = {}

local modules = {
	"editor",
	"syntax",
	"lsp",
	"plugins.sidebar",
	"plugins.git",
	"plugins.completion",
	"plugins.mini_icons",
	"plugins.snacks",
	"plugins.mason",
	"plugins.notify",
	"plugins.rainbow_delimiters",
	"plugins.pickers",
	"plugins.neotest",
	"plugins.motion",
	"plugins.markdown",
	"plugins.misc",
}

function M.get(p, opts)
	local all = {}
	for _, name in ipairs(modules) do
		for group, hl in pairs(require("night-light.groups." .. name).get(p, opts)) do
			all[group] = hl
		end
	end
	return all
end

return M
