return {
	"hyperstown/nvim-live-server",
	main = "live-server",
	cmd = { "LiveServerStart", "LiveServerStop", "LiveServerToggle" },
	opts = {
		host = "127.0.0.1",
		port = 8080,
		open_browser = true,
	},
	keys = {
		{ "<leader>ws", "<cmd>LiveServerStart<cr>", desc = "Start Live Server" },
		{ "<leader>wq", "<cmd>LiveServerStop<cr>", desc = "Stop Live Server" },
		{ "<leader>wt", "<cmd>LiveServerToggle<cr>", desc = "Toggle Live Server" },
	},
}
