local vscode = require("config.vscode")

return {
	"ibhagwan/fzf-lua",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		-- In Rex, the default background process that lists files and grep
		-- results sometimes leaks stray text (e.g. ^D) into the prompt.
		files = { multiprocess = false },
		grep = { multiprocess = false },
	},
	enabled = not vscode.is_disabled("fzf-lua"),
	keys = {
		{ "<leader>pf", "<cmd>lua require('fzf-lua').files()<CR>", desc = "Find files" },
		{ "<leader>ps", "<cmd>lua require('fzf-lua').live_grep()<CR>", desc = "Find line" },
		{ "<C-l>", "<cmd>lua require('fzf-lua').quickfix()<CR>", desc = "Quickfix list" },
		{ "<leader>sp", "<cmd>lua require('fzf-lua').spell_suggest()<CR>", desc = "Spelling suggestions" },
	},
	-- Other plugins and the LSP (code actions etc.) pick through vim.ui.select:
	-- route it through fzf-lua, loading the plugin on first use.
	init = function()
		local builtin = vim.ui.select
		local function stub(...)
			require("lazy").load({ plugins = { "fzf-lua" } })
			if vim.ui.select == stub then
				vim.ui.select = builtin -- fzf-lua didn't take over; use Neovim's own
			end
			return vim.ui.select(...)
		end
		vim.ui.select = stub
	end,
	config = function(_, opts)
		local fzf = require("fzf-lua")
		fzf.setup(opts)
		fzf.register_ui_select(function(_, items)
			return { winopts = { height = math.min(0.15 + #items * 0.05, 0.6), width = 0.5 } }
		end)
	end,
}
