return {
	"folke/flash.nvim",
	event = "VeryLazy",
	opts = {
		modes = {
			char = {
				enabled = false,
			},
		},
	},

	keys = {
		{
			"s",
			mode = { "n", "x", "o" },
			function()
				require("flash").jump()
			end,
			desc = "Flash Jump",
		},
		{
			"S",
			mode = { "n", "x", "o" },
			function()
				require("flash").treesitter()
			end,
			desc = "Flash Treesitter",
		},
		{
			"r",
			mode = "o",
			function()
				require("flash").remote()
			end,
			desc = "Remote Flash",
		},
		{
			"R",
			mode = { "o", "x" },
			function()
				require("flash").treesitter_search()
			end,
			desc = "Flash Treesitter Search",
		},
	},

	config = function(_, opts)
		require("flash").setup(opts)

		local function set_flash_highlights()
			-- Normale Sprung-Buchstaben
			vim.api.nvim_set_hl(0, "FlashLabel", {
				fg = "#000000",
				bg = "#FFD75F",
				bold = true,
				italic = false,
				nocombine = true,
			})

			-- Aktueller Treffer
			vim.api.nvim_set_hl(0, "FlashCurrent", {
				fg = "#FFFFFF",
				bg = "#FF005F",
				bold = true,
				italic = false,
				nocombine = true,
			})
		end

		set_flash_highlights()

		-- Highlights nach einem Colorscheme-Wechsel erneut anwenden
		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("FlashHighlights", {
				clear = true,
			}),
			callback = set_flash_highlights,
		})
	end,
}
