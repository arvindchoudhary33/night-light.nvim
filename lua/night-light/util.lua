local M = {}

-- Mixes `fg` over `bg`; `alpha` is how much of `fg` shows.
function M.blend(fg, bg, alpha)
	local function channel(hex, i)
		return tonumber(hex:sub(i, i + 1), 16)
	end
	local out = "#"
	for _, i in ipairs({ 2, 4, 6 }) do
		local v = channel(fg, i) * alpha + channel(bg, i) * (1 - alpha)
		out = out .. string.format("%02x", math.floor(v + 0.5))
	end
	return out
end

return M
