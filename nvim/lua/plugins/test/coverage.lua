return {
	"andythigpen/nvim-coverage",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		require("coverage").setup({
			auto_reload = true,
			lang = {
				cs = {
					coverage_file = "coverage/lcov.info",
				},
			},
		})
	end,
}
