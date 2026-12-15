-- lualine theme for Basalt Shore. Follows `background` like the colourscheme.
local c = require("basalt_shore.palette").get()

local function mode(colour)
	return {
		a = { fg = c.accent_fg, bg = colour, gui = "bold" },
		b = { fg = c.fg, bg = c.bg_raised },
		c = { fg = c.fg_muted, bg = c.bg_dark },
	}
end

return {
	normal = mode(c.accent),
	insert = mode(c.cyan),
	visual = mode(c.yellow),
	replace = mode(c.red),
	command = mode(c.blue),
	terminal = mode(c.blue_bright),
	inactive = {
		a = { fg = c.fg_muted, bg = c.bg_dark },
		b = { fg = c.fg_muted, bg = c.bg_dark },
		c = { fg = c.nontext, bg = c.bg_dark },
	},
}
