local vscode = require("config.vscode")

-- Edit directories like buffers: rename/create/delete/move by editing lines,
-- then :w to apply (it shows what will change and asks first). g? for keys.
return {
	"stevearc/oil.nvim",
	enabled = not vscode.is_disabled("oil.nvim"),
	dependencies = { "nvim-tree/nvim-web-devicons" },
	lazy = false, -- replaces netrw, so `nvim .` opens oil
	keys = {
		{ "-", "<cmd>Oil<cr>", desc = "Open parent directory" },
		{ "<leader>pv", "<cmd>Oil<cr>", desc = "Open parent directory" },
	},
	---@module 'oil'
	---@type oil.SetupOpts
	opts = {
		default_file_explorer = true,
		delete_to_trash = true, -- dd + :w goes to the macOS Trash, not gone for good
		skip_confirm_for_simple_edits = false,
		win_options = {
			signcolumn = "yes:2", -- room for git status (oil-git-status.lua)
		},
		view_options = {
			show_hidden = true, -- g. to toggle
		},
	},
}
