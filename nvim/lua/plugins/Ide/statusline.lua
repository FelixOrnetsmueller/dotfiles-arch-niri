return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },

	opts = {
		options = {
			theme = "auto",
			icons_enabled = false,
			globalstatus = true,
			section_separators = "",
			component_separators = "",
		},

		sections = {
			lualine_a = { "mode" },

			lualine_b = {
				"branch",
				"diff",
			},

			lualine_c = {
				{
					function()
						local d = vim.diagnostic.count(0) or {}
						local e = d[vim.diagnostic.severity.ERROR] or 0
						return "E:" .. e
					end,
					color = function()
						local d = vim.diagnostic.count(0) or {}
						local e = d[vim.diagnostic.severity.ERROR] or 0
						if e > 0 then
							return { fg = "#ff5555" }
						end
						return { fg = "#555555" }
					end,
				},

				{
					function()
						local d = vim.diagnostic.count(0) or {}
						local w = d[vim.diagnostic.severity.WARN] or 0
						return "W:" .. w
					end,
					color = function()
						local d = vim.diagnostic.count(0) or {}
						local w = d[vim.diagnostic.severity.WARN] or 0
						if w > 0 then
							return { fg = "#f1fa8c" }
						end
						return { fg = "#555555" }
					end,
				},

				{
					function()
						local d = vim.diagnostic.count(0) or {}
						local i = d[vim.diagnostic.severity.INFO] or 0
						return "I:" .. i
					end,
					color = function()
						local d = vim.diagnostic.count(0) or {}
						local i = d[vim.diagnostic.severity.INFO] or 0
						if i > 0 then
							return { fg = "#8be9fd" }
						end
						return { fg = "#555555" }
					end,
				},

				{
					function()
						local d = vim.diagnostic.count(0) or {}
						local h = d[vim.diagnostic.severity.HINT] or 0
						return "H:" .. h
					end,
					color = function()
						local d = vim.diagnostic.count(0) or {}
						local h = d[vim.diagnostic.severity.HINT] or 0
						if h > 0 then
							return { fg = "#50fa7b" }
						end
						return { fg = "#555555" }
					end,
				},

				{ "filename", path = 1 },
			},

			lualine_w = {
				function()
					return require("easy-dotnet").lualine.active_project()
				end,
			},
			lualine_x = {
				"filetype",

				{
					function()
						local file = vim.fn.expand("%:p")
						if file == "" then
							return ""
						end

						local size = vim.fn.getfsize(file)
						if size < 0 then
							return ""
						end

						if size < 1024 then
							return size .. " B"
						elseif size < 1024 * 1024 then
							return math.floor(size / 1024) .. " KB"
						else
							return string.format("%.1f MB", size / (1024 * 1024))
						end
					end,
				},

				{
					function()
						local reg = vim.fn.reg_recording()
						if reg == "" then
							return ""
						end
						return "REC " .. reg
					end,
				},
			},

			lualine_y = { "progress" },

			lualine_z = {
				function()
					return vim.fn.line(".") .. "/" .. vim.fn.line("$")
				end,
			},
		},

		extensions = {
			"nvim-tree",
			"lazy",
			"trouble",
		},
	},
}
