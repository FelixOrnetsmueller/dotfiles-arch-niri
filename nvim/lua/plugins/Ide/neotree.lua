return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	config = function()
		require("neo-tree").setup({
			close_if_last_window = false,
			enable_git_status = true,
			enable_diagnostics = true,
			filesystem = {
				follow_current_file = true,
				hijack_netrw_behavior = "open_default",
			},
			window = {
				position = "left",
				width = 35,
				mappings = {
					["<space>"] = "toggle_node",
					["<cr>"] = "open",
					["h"] = "close_node",
					["l"] = "open",
				},
			},
			default_component_configs = {
				diagnostics = {
					symbols = {
						error = "●",
						warn = "",
						info = "",
						hint = "󰌵",
					},
					highlights = {
						error = "DiagnosticError",
						warn = "DiagnosticWarn",
						info = "DiagnosticInfo",
						hint = "DiagnosticHint",
					},
				},
				icon = {
					folder_closed = "",
					folder_open = "",
					folder_empty = "ﰊ",
				},
				name = {
					use_git_status_colors = true,
					highlight = "NeoTreeGitModified",
				},
			},
		})
	end,
}
