return {
	"kdheepak/lazygit.nvim",

	init = function()
		vim.g.lazygit_use_neovim_remote = 1
	end,

	config = function()
		vim.api.nvim_create_autocmd("BufEnter", {
			pattern = "term://*lazygit*",
			callback = function()
				vim.cmd("startinsert")
			end,
		})
	end,
	cmd = {
		"LazyGit",
		"LazyGitConfig",
		"LazyGitCurrentFile",
		"LazyGitFilter",
	},

	dependencies = {
		"nvim-lua/plenary.nvim",
	},

	keys = {
		{ "<leader>lg", "<cmd>LazyGit<cr>", desc = "Open LazyGit" },
	},

	event = "VeryLazy",
}
