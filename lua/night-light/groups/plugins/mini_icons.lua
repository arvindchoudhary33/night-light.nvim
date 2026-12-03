-- Icons sit on both the paper and the dark sidebar, so they use mid tones.
local M = {}

function M.get(p, _)
	local i = p.icon
	return {
		MiniIconsAzure = { fg = i.azure },
		MiniIconsBlue = { fg = i.blue },
		MiniIconsCyan = { fg = i.cyan },
		MiniIconsGreen = { fg = i.green },
		MiniIconsGrey = { fg = i.grey },
		MiniIconsOrange = { fg = i.orange },
		MiniIconsPurple = { fg = i.purple },
		MiniIconsRed = { fg = i.red },
		MiniIconsYellow = { fg = i.yellow },
	}
end

return M
