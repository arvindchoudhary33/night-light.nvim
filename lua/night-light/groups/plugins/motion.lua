-- hop.nvim ships fixed colours; flash.nvim and leap link to Search and Substitute already.
local M = {}

function M.get(p, _)
	return {
		HopNextKey = { fg = p.red, bold = true },
		HopNextKey1 = { fg = p.blue, bold = true },
		HopNextKey2 = { fg = p.teal },
		HopUnmatched = { fg = p.subtle, sp = p.subtle },
		HopCursor = "Cursor",
		HopPreview = "IncSearch",
	}
end

return M
