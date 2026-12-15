local vscode = require("config.vscode")

return {
	"ThePrimeagen/harpoon",
	enabled = not vscode.is_disabled("harpoon"),
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local harpoon = require("harpoon")

		harpoon:setup({
			settings = {
				-- Keep edits made in the quick menu (delete/reorder lines) however
				-- it's closed (q, <Esc>, <C-e>, leaving it), not only on :w
				save_on_toggle = true,
				-- ...and write the list to disk when the menu closes
				sync_on_ui_close = true,
			},
		})

		vim.keymap.set("n", "<leader>a", function()
			harpoon:list():add()
		end, { desc = "Harpoon: add file" })
		vim.keymap.set("n", "<C-e>", function()
			harpoon.ui:toggle_quick_menu(harpoon:list())
		end, { desc = "Harpoon: menu" })

		for i, key in ipairs({ "q", "w", "e", "r" }) do
			vim.keymap.set("n", "<leader>" .. key, function()
				harpoon:list():select(i)
			end, { desc = "Harpoon: file " .. i })
		end
	end,
}
