return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local harpoon = require("harpoon")
		harpoon:setup()
		local map = vim.keymap.set
		map("n", "<leader>ma", function()
			harpoon:list():add()
		end, { desc = "Harpoon: add file" })
		map("n", "<leader>mc", function()
			harpoon:list():clear()
		end, { desc = "Harpoon: clear" })
		map("n", "<leader>me", function()
			harpoon.ui:toggle_quick_menu(harpoon:list())
		end, { desc = "Harpoon: menu" })
		map("n", "<leader>m1", function()
			harpoon:list():select(1)
		end, { desc = "Harpoon: file 1" })
		map("n", "<leader>m2", function()
			harpoon:list():select(2)
		end, { desc = "Harpoon: file 2" })
		map("n", "<leader>m3", function()
			harpoon:list():select(3)
		end, { desc = "Harpoon: file 3" })
		map("n", "<leader>m4", function()
			harpoon:list():select(4)
		end, { desc = "Harpoon: file 4" })
		map("n", "<leader>mp", function()
			harpoon:list():prev()
		end, { desc = "Harpoon: prev" })
		map("n", "<leader>mn", function()
			harpoon:list():next()
		end, { desc = "Harpoon: next" })
	end,
}
