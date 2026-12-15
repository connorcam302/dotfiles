local vscode = require("config.vscode")

-- Colour brackets by nesting depth (treesitter-based, so only where a parser
-- is running). Colours come from the Basalt Shore theme.
return {
	"HiPhish/rainbow-delimiters.nvim",
	enabled = not vscode.is_disabled("rainbow-delimiters.nvim"),
	lazy = false, -- attaches on FileType; it's light and not meant to be lazy-loaded
	main = "rainbow-delimiters.setup",
	opts = {
		-- Depth order: yellow, lilac, blue, mint, cyan, red, then repeat.
		highlight = {
			"RainbowDelimiterYellow",
			"RainbowDelimiterViolet",
			"RainbowDelimiterBlue",
			"RainbowDelimiterGreen",
			"RainbowDelimiterCyan",
			"RainbowDelimiterRed",
		},
	},
}
