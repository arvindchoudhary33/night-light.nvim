local M = {}

-- Night Light: the default look of amlp33.xyz.
-- Black and blue ink on beige paper, with the dark terminal sidebar.
M.light = {
	bg = "#f5e4ad",
	bg_soft = "#ebd89d",
	bg_cursor = "#e5d093",
	bg_visual = "#cec6b0",
	line = "#d8c387",
	border = "#aea589",

	fg = "#1a1a1a",
	muted = "#57585e",
	subtle = "#8f8160",

	blue = "#1f3fbf",
	navy = "#2a4a9a",
	teal = "#0b5e66",
	green = "#33601a",
	amber = "#7a4f00",
	orange = "#8a3d00",
	plum = "#723a93",
	rose = "#9c1f66",
	param = "#522c0d",
	red = "#a51f18",

	search_fg = "#1a1a1a",
	search_bg = "#e5c07b",

	diff_add = "#d6cf95",
	diff_change = "#e0d4af",
	diff_text = "#c6c0b1",
	diff_delete = "#eac898",

	-- Status bar: on paper, so diagnostics and diff counts keep their ink colours.
	status = {
		bg = "#ebd89d",
		alt = "#e5d093",
		fg = "#1a1a1a",
		muted = "#57585e",
		on_mode = "#f5e4ad",
		normal = "#1f3fbf",
		insert = "#33601a",
		visual = "#7a4f00",
		replace = "#a51f18",
		command = "#0b5e66",
	},

	sidebar = {
		bg = "#111213",
		bg_soft = "#1c1d1f",
		cursor = "#3a3b3d",
		line = "#2b2c2e",
		fg = "#d0d0d0",
		muted = "#7d7f83",
		dir = "#7a96ff",
		green = "#7ee787",
		cyan = "#56d4dd",
		amber = "#e5c07b",
		red = "#ff7b72",
	},

	-- Mid tones that read on both the paper and the dark sidebar.
	icon = {
		azure = "#3a86b8",
		blue = "#4d6fe0",
		cyan = "#18868e",
		green = "#44862a",
		grey = "#7a7a7a",
		orange = "#b4651a",
		purple = "#9b62c4",
		red = "#d4483f",
		yellow = "#9e7a10",
	},

	terminal = {
		black = "#1a1a1a",
		red = "#a51f18",
		green = "#33601a",
		yellow = "#7a4f00",
		blue = "#1f3fbf",
		magenta = "#723a93",
		cyan = "#0b5e66",
		white = "#d8c387",
		black_bright = "#57585e",
		red_bright = "#d4483f",
		green_bright = "#44862a",
		yellow_bright = "#9e7a10",
		blue_bright = "#2a4a9a",
		magenta_bright = "#9b62c4",
		cyan_bright = "#18868e",
		white_bright = "#ebd89d",
	},
}

-- Night Light Dark: the site's terminal sidebar, warmed for long coding sessions.
M.dark = {
	bg = "#161513",
	bg_soft = "#1f1d1b",
	bg_cursor = "#2a2825",
	bg_visual = "#2e3244",
	line = "#2a2825",
	border = "#57534d",

	fg = "#dcd5c6",
	muted = "#9e988c",
	subtle = "#6e6a62",

	blue = "#8199f0",
	navy = "#adb8e6",
	teal = "#6dc9cf",
	green = "#94d49a",
	amber = "#e5c07b",
	orange = "#eda672",
	plum = "#c4a4ea",
	rose = "#e590b8",
	param = "#e5be9c",
	red = "#f08a80",

	search_fg = "#161513",
	search_bg = "#e5c07b",

	diff_add = "#262e25",
	diff_change = "#202127",
	diff_text = "#2e3244",
	diff_delete = "#352522",

	status = {
		bg = "#1e1c1a",
		alt = "#34312d",
		fg = "#dcd5c6",
		muted = "#9e988c",
		on_mode = "#161513",
		normal = "#8199f0",
		insert = "#94d49a",
		visual = "#e5c07b",
		replace = "#f08a80",
		command = "#6dc9cf",
	},

	sidebar = {
		bg = "#1e1c1a",
		bg_soft = "#272522",
		cursor = "#34312d",
		line = "#2a2825",
		fg = "#dcd5c6",
		muted = "#9e988c",
		dir = "#8199f0",
		green = "#94d49a",
		cyan = "#6dc9cf",
		amber = "#e5c07b",
		red = "#f08a80",
	},

	icon = {
		azure = "#8cbbe8",
		blue = "#8199f0",
		cyan = "#6dc9cf",
		green = "#94d49a",
		grey = "#9e988c",
		orange = "#eda672",
		purple = "#c4a4ea",
		red = "#f08a80",
		yellow = "#e5c07b",
	},

	terminal = {
		black = "#34312d",
		red = "#f08a80",
		green = "#94d49a",
		yellow = "#e5c07b",
		blue = "#8199f0",
		magenta = "#c4a4ea",
		cyan = "#6dc9cf",
		white = "#dcd5c6",
		black_bright = "#6e6a62",
		red_bright = "#f5aaa2",
		green_bright = "#b4e3b8",
		yellow_bright = "#efd6a3",
		blue_bright = "#adb8e6",
		magenta_bright = "#d9c3f2",
		cyan_bright = "#9adde1",
		white_bright = "#f2ede2",
	},
}

return M
