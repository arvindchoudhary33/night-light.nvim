-- Writes one colour block to assets/swatches/ for every swatch README.md uses, and deletes unused ones.
-- Each swatch must be a colour from palette.lua, so a colour changed there but not in the README fails here.
-- Run from the repo root: nvim --clean --headless -l scripts/swatches.lua
vim.opt.rtp:prepend(".")

local dir = "assets/swatches"
local svg = '<svg xmlns="http://www.w3.org/2000/svg" width="48" height="20"><rect width="48" height="20" fill="#%s"/></svg>'

local palette = {}
local function collect(t)
	for _, v in pairs(t) do
		if type(v) == "table" then
			collect(v)
		elseif type(v) == "string" and v:match("^#%x%x%x%x%x%x$") then
			palette[v:sub(2):lower()] = true
		end
	end
end
collect(require("night-light.palette"))

local readme = table.concat(vim.fn.readfile("README.md"), "\n")

local failed = false
local used = {}
for hex, label in readme:gmatch('swatches/(%x+)%.svg"[^>]*> `#(%x+)`') do
	if hex:lower() ~= label:lower() then
		print(string.format("README: swatch %s is labelled #%s", hex, label))
		failed = true
	end
	if not palette[hex:lower()] then
		print(string.format("README: #%s is not in palette.lua", hex))
		failed = true
	end
	used[hex:lower()] = true
end

if failed then
	os.exit(1)
end

vim.fn.mkdir(dir, "p")
local written = 0
for hex in pairs(used) do
	vim.fn.writefile({ svg:format(hex) }, dir .. "/" .. hex .. ".svg")
	written = written + 1
end

local removed = 0
for name in vim.fs.dir(dir) do
	local hex = name:match("^(%x+)%.svg$")
	if hex and not used[hex] then
		os.remove(dir .. "/" .. name)
		removed = removed + 1
	end
end

print(string.format("swatches: wrote %d, removed %d", written, removed))
