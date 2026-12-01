return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown" },

	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},

	opts = {
		html = {
			tag = {
				ul = {},
				li = { icon = "• ", highlight = "RenderMarkdownBullet" },
			},
		},
		pipe_table = {
			-- Make the table outline and header separator easier to follow.
			style = "full",
			preset = "heavy",
			-- Wrap long cell contents inside their columns when a table is too wide.
			wrap = true,
		},
	},

	keys = {
		{
			"<leader>tm",
			"<cmd>RenderMarkdown toggle<cr>",
			desc = "Toggle Markdown Rendering",
		},
	},
}
