return {
	"gbprod/yanky.nvim",
	event = { "BufReadPost", "BufNewFile" },
	opts = {
		highlight = {
			on_yank = true,
			on_put = true,
			timer = 300,
		},
		preserve_cursor_position = {
			enabled = true,
		},
	},
	keys = {
		{
			"y",
			"<Plug>(YankyYank)",
			mode = { "n", "x" },
			desc = "Yank text",
		},
		{
			"p",
			"<Plug>(YankyPutAfter)",
			mode = { "n", "x" },
			desc = "Paste after cursor",
		},
		{
			"P",
			"<Plug>(YankyPutBefore)",
			mode = { "n", "x" },
			desc = "Paste before cursor",
		},
		{
			"gp",
			"<Plug>(YankyGPutAfter)",
			mode = { "n", "x" },
			desc = "Paste after and move cursor",
		},
		{
			"gP",
			"<Plug>(YankyGPutBefore)",
			mode = { "n", "x" },
			desc = "Paste before and move cursor",
		},
		{
			"[y",
			"<Plug>(YankyPreviousEntry)",
			desc = "Previous yank",
		},
		{
			"]y",
			"<Plug>(YankyNextEntry)",
			desc = "Next yank",
		},
		{
			"<leader>fy",
			"<cmd>YankyRingHistory<cr>",
			mode = { "n", "x" },
			desc = "Yank history",
		},
	},
}
