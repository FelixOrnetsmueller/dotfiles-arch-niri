return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			-- Windows braucht cmake, Unix/Mac nimmt make
			build = vim.fn.has("win32") == 1
					and "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build"
				or "make",
			cond = function()
				-- Nur laden wenn der jeweilige Build-Tool verfügbar ist
				if vim.fn.has("win32") == 1 then
					return vim.fn.executable("cmake") == 1
				end
				return vim.fn.executable("make") == 1
			end,
		},
	},
	config = function()
		local telescope = require("telescope")
		local actions = require("telescope.actions")
		telescope.setup({
			defaults = {
				layout_strategy = "horizontal",
				sorting_strategy = "ascending",
				layout_config = {
					prompt_position = "top",
					width = 0.85,
					height = 0.85,
				},
				mappings = {
					i = {
						["<C-n>"] = actions.move_selection_next,
						["<C-k>"] = "move_selection_previous",
						["<C-j>"] = "move_selection_next",
						["<C-q>"] = "send_to_qflist",
						["<esc>"] = "close",
					},
					n = {
						["<C-n>"] = actions.move_selection_next,
					},
				},
			},
		})
		-- FZF-Extension laden (falls installiert
		pcall(telescope.load_extension, "fzf")
	end,
}
