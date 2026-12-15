-- Basalt Shore: dark blue-grey basalt with a mint accent, and a pale light variant.
-- Values come from the Basalt Shore theme (by ultramenid) used in Rex.
-- Entries marked "derived" have no equivalent in the theme's palette and were
-- chosen to fit next to it (comment grey, the lilac used for properties and the
-- magenta ANSI slot, bright ANSI colours).

local M = {}

M.dark = {
	bg = "#181c1e", -- canvas / terminalBackground
	bg_dark = "#14181a", -- chrome / codeBackground
	bg_float = "#1b1f21", -- surface / sidebar
	bg_raised = "#25282a", -- surfaceRaised / muted
	bg_control = "#282c2e", -- input / secondary
	bg_hover = "#33383a", -- toolbarControlHover
	bg_line = "#222628", -- sidebarRowHover
	bg_visual = "#2b3e3c", -- terminalSelection
	bg_search = "#2d423f", -- searchMatchBackground

	border = "#33383a",
	nontext = "#464c4e", -- terminalScrollbar
	gutter = "#535a5b", -- terminalScrollbarHover

	fg = "#c8d3d3", -- text
	fg_muted = "#879090", -- textMuted
	fg_dim = "#8b9494", -- placeholder
	comment = "#6b7476", -- derived
	fg_bright = "#e6eded", -- derived

	accent = "#7fd8c4", -- mint
	accent_fg = "#14181a", -- accentForeground
	accent_surface = "#273837",

	red = "#dd7a72", -- error
	red_bright = "#ea948d", -- errorForeground
	red_surface = "#302727",
	yellow = "#d2b071", -- warning
	yellow_bright = "#e3c78e", -- warningForeground
	yellow_surface = "#2e2d28",
	blue = "#729fc0", -- update
	blue_bright = "#8fb8d4", -- updateForeground
	blue_surface = "#212b31",
	cyan = "#93d9f8", -- messageAction
	cyan_bright = "#a7edff", -- messageActionHover
	mint_bright = "#a7e8d8", -- derived
	magenta = "#b49ac9", -- derived
	magenta_bright = "#c9b4db", -- derived
}

M.light = {
	bg = "#f4f6f6",
	bg_dark = "#e9eded",
	bg_float = "#eef1f1",
	bg_raised = "#ffffff",
	bg_control = "#e2e7e7",
	bg_hover = "#d8dddd",
	bg_line = "#e4e8e8",
	bg_visual = "#c5e8e0",
	bg_search = "#c5e8e0",

	border = "#d3d9d9",
	nontext = "#b9c1c1",
	gutter = "#a3acac",

	fg = "#25292b",
	fg_muted = "#576162",
	fg_dim = "#5f696a",
	comment = "#7a8485", -- derived
	fg_bright = "#14181a", -- derived

	accent = "#0e7c69",
	accent_fg = "#ffffff",
	accent_surface = "#d9efea",

	red = "#c2453c",
	red_bright = "#a8362e",
	red_surface = "#fbe9e7",
	yellow = "#8f620f",
	yellow_bright = "#7d560c",
	yellow_surface = "#f8efd9",
	blue = "#2f6f9c",
	blue_bright = "#265d85",
	blue_surface = "#e3eef6",
	cyan = "#206e8a",
	cyan_bright = "#015d78",
	mint_bright = "#0b6656", -- accentSurfaceForeground
	magenta = "#7d5a9e", -- derived
	magenta_bright = "#6a4a8a", -- derived
}

function M.get()
	return vim.o.background == "light" and M.light or M.dark
end

return M
