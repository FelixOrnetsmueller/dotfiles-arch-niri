return {
	"folke/todo-comments.nvim",
	event = { "BufReadPost", "BufNewFile" },
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	opts = {},
	keys = {
		{
			"]t",
			function()
				require("todo-comments").jump_next()
			end,
			desc = "Next Todo Comment",
		},
		{
			"[t",
			function()
				require("todo-comments").jump_prev()
			end,
			desc = "Previous Todo Comment",
		},
		{
			"<leader>ft",
			"<cmd>TodoTelescope<cr>",
			desc = "Find Todo Comments",
		},
		{
			"<leader>xt",
			"<cmd>Trouble todo<cr>",
			desc = "Todo Comments",
		},
	},
}
