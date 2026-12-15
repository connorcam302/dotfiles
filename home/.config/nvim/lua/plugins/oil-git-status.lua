local vscode = require("config.vscode")

-- Git status in oil's sign columns: left = staged (index), right = unstaged
-- (working tree), like `git status --short`. M modified, A added, ? untracked,
-- D deleted, R renamed, U conflict. Colours are set in the Basalt Shore theme.
return {
	"refractalize/oil-git-status.nvim",
	enabled = not vscode.is_disabled("oil-git-status.nvim"),
	dependencies = { "stevearc/oil.nvim" },
	lazy = false,
	opts = {
		show_ignored = false, -- no !! on gitignored files (node_modules etc.)
	},
}
