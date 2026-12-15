local vscode = require("config.vscode")

-- nvim-treesitter `main` branch: it installs parsers and queries, and Neovim
-- itself does the highlighting. Needs Neovim 0.12+, `tree-sitter-cli` and a
-- C compiler (both in the Brewfile / Xcode command line tools).
-- It does not support lazy-loading.

local ensure_installed = {
	"bash",
	"c",
	"diff",
	"html",
	"lua",
	"luadoc",
	"markdown",
	"markdown_inline",
	"query",
	"vim",
	"vimdoc",
}

-- Languages that keep Vim's regex syntax on as well, and skip treesitter
-- indent, because their indent rules rely on it.
local regex_highlight = { ruby = true }

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	enabled = not vscode.is_disabled("nvim-treesitter"),
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		if vim.fn.has("nvim-0.12") == 0 then
			vim.notify("nvim-treesitter needs Neovim 0.12 or newer", vim.log.levels.WARN)
			return
		end
		if type(ts.install) ~= "function" then
			-- Older nvim-treesitter (pre-rewrite API) than the one in lazy-lock.json.
			-- If :Lazy restore doesn't fix it, lazy-lock.json was rewritten with the
			-- old version: git checkout it from the dotfiles repo, then restore.
			vim.notify(
				"nvim-treesitter is older than lazy-lock.json: run :Lazy restore",
				vim.log.levels.WARN
			)
			return
		end
		ts.install(ensure_installed)

		local available = {}
		for _, lang in ipairs(ts.get_available()) do
			available[lang] = true
		end

		local function attach(buf, lang)
			if not vim.api.nvim_buf_is_valid(buf) then
				return
			end
			-- Starting treesitter turns off regex highlighting, so only do it when
			-- there are highlight queries for this language (otherwise: no colour).
			local ok, query = pcall(vim.treesitter.query.get, lang, "highlights")
			if not ok or not query or not pcall(vim.treesitter.start, buf, lang) then
				return
			end
			if regex_highlight[lang] then
				vim.bo[buf].syntax = "on"
			else
				vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end
		end

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if not lang then
					return
				end
				-- Go by what this nvim-treesitter installed, not by any parser on the
				-- runtimepath: parsers left by the old version don't match its queries.
				if vim.tbl_contains(ts.get_installed("parsers"), lang) then
					attach(args.buf, lang)
				elseif available[lang] then
					-- Auto-install parsers for new languages, then start on this buffer.
					ts.install(lang):await(function()
						vim.schedule(function()
							attach(args.buf, lang)
						end)
					end)
				elseif vim.treesitter.language.add(lang) then
					attach(args.buf, lang) -- parsers that only ship with Neovim itself
				end
			end,
		})
	end,
}
