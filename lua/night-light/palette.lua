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
	subtle = "#5c5852",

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
		black_bright = "#5c5852",
		red_bright = "#f5aaa2",
		green_bright = "#b4e3b8",
		yellow_bright = "#efd6a3",
		blue_bright = "#adb8e6",
		magenta_bright = "#d9c3f2",
		cyan_bright = "#9adde1",
		white_bright = "#f2ede2",
	},
}

-- Night Light Ink: blue ink at night, lit by a warm lamp.
M.ink = {
	bg = "#171824",
	bg_soft = "#1f2030",
	bg_cursor = "#282a3c",
	bg_visual = "#303651",
	line = "#282a3c",
	border = "#3e4058",

	fg = "#e3dccb",
	muted = "#9092ac",
	subtle = "#4f5170",

	blue = "#8aa0f0",
	navy = "#b5c0ee",
	teal = "#8fd0d0",
	green = "#a8c99a",
	amber = "#f0c27f",
	orange = "#eba77e",
	plum = "#c7a8e8",
	rose = "#e79ec0",
	param = "#e7c2a5",
	red = "#eb8a8a",

	search_fg = "#171824",
	search_bg = "#f0c27f",

	diff_add = "#2b3135",
	diff_change = "#212436",
	diff_text = "#303651",
	diff_delete = "#352832",

	sidebar = {
		bg = "#12131c",
		bg_soft = "#1f2030",
		cursor = "#282a3c",
		line = "#282a3c",
		fg = "#e3dccb",
		muted = "#9092ac",
		dir = "#8aa0f0",
		green = "#a8c99a",
		cyan = "#8fd0d0",
		amber = "#f0c27f",
		red = "#eb8a8a",
	},

	icon = {
		azure = "#9cc4f0",
		blue = "#8aa0f0",
		cyan = "#8fd0d0",
		green = "#a8c99a",
		grey = "#9092ac",
		orange = "#eba77e",
		purple = "#c7a8e8",
		red = "#eb8a8a",
		yellow = "#f0c27f",
	},

	terminal = {
		black = "#282a3c",
		red = "#eb8a8a",
		green = "#a8c99a",
		yellow = "#f0c27f",
		blue = "#8aa0f0",
		magenta = "#c7a8e8",
		cyan = "#8fd0d0",
		white = "#e3dccb",
		black_bright = "#4f5170",
		red_bright = "#f2a8a8",
		green_bright = "#c0dab4",
		yellow_bright = "#f5d4a1",
		blue_bright = "#b5c0ee",
		magenta_bright = "#dac6f0",
		cyan_bright = "#b0e0e0",
		white_bright = "#f3eee2",
	},
}

return M
