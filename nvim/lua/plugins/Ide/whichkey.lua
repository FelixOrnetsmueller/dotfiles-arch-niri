return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	config = function()
		require("which-key").setup()

		require("which-key").add({
			{ "<leader>f", group = "Find" },
			{ "<leader>d", group = "Debug" },
			{ "<leader>g", group = "GoTo" },
			{ "<leader>a", group = "Arduino" },
			{ "<leader>e", group = "EasyDotnet" },
			{ "<leader>h", group = "Hunk" },
			{ "<leader>m", group = "Harpoon" },
			{ "<leader>r", group = "Replace" },
			{ "<leader>x", group = "Troubles" },
			{ "<leader>t", group = "Toggle" },
			{ "<leader>b", group = "Buffer" },
			{ "<leader>c", group = "Extra" },
			{ "<leader>l", group = "LazyGit" },
			{ "<leader>w", group = "Web" },
		})
	end,
}
