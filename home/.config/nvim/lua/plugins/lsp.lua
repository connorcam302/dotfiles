local vscode = require("config.vscode")

return {
	{
		"neovim/nvim-lspconfig",
		enabled = not vscode.is_disabled("nvim-lspconfig"),
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim",
			{ "j-hui/fidget.nvim", opts = {} },
			"saghen/blink.cmp",
			"ibhagwan/fzf-lua",
		},
		config = function()
			require("mason").setup({
				PATH = "append",
				registries = {
					"github:mason-org/mason-registry",
					"github:Crashdummyy/mason-registry", -- roslyn
				},
			})

			-- Defaults for every server (nvim-lspconfig supplies each server's base config).
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			-- Tailwind: not in markdown, and treat Phoenix templates as HTML.
			-- (The base config comes from nvim-lspconfig; it's nil on versions
			-- older than the one in lazy-lock.json, so run :Lazy restore.)
			local tailwind_base = vim.lsp.config.tailwindcss or {}
			vim.lsp.config("tailwindcss", {
				filetypes = tailwind_base.filetypes and vim.tbl_filter(function(ft)
					return ft ~= "markdown"
				end, tailwind_base.filetypes),
				settings = {
					tailwindCSS = {
						includeLanguages = {
							elixir = "html-eex",
							eelixir = "html-eex",
							heex = "html-eex",
						},
					},
				},
			})

			-- Installs ts_ls, and enables every server installed through Mason.
			require("mason-lspconfig").setup({
				ensure_installed = { "ts_ls" },
			})

			-- Neovim already maps K (hover), grn (rename), gra (code action),
			-- grr (references), gri (implementation), gO (symbols), <C-s> (signature).
			-- These swap in fzf-lua pickers for definitions and references.
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("lsp-attach-keymaps", { clear = true }),
				callback = function(args)
					local fzf = require("fzf-lua")
					local function map(lhs, fn, desc)
						vim.keymap.set("n", lhs, fn, { buffer = args.buf, desc = desc })
					end
					map("gd", fzf.lsp_definitions, "Goto definition")
					map("grr", fzf.lsp_references, "Goto references")
				end,
			})
		end,
	},
}
