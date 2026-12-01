return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = function()
		if vim.fn.filereadable("/etc/NIXOS") == 0 then
			require("nvim-treesitter").update()
		end
	end,
	event = { "BufReadPost", "BufNewFile" },

	config = function()
		vim.treesitter.language.register("c_sharp", "cs")
		vim.treesitter.language.register("cpp", "arduino")

		local is_nixos = vim.fn.filereadable("/etc/NIXOS") == 1

		local parsers = {
			"c",
			"python",
			"c_sharp",
			"javascript",
			"typescript",
			"html",
			"css",
			"scss",
			"json",
			"yaml",
			"toml",
			"dockerfile",
			"bash",
			"markdown",
			"markdown_inline",
			"asciidoc",
			"asciidoc_inline",
			"razor",
			"cpp",
			"zsh",
			"arduino",
			"nix",
		}
		vim.api.nvim_create_autocmd("User", {
			pattern = "TSUpdate",
			callback = function()
				local parsers = require("nvim-treesitter.parsers")
				local asciidoc_repo = "https://github.com/cathaysia/tree-sitter-asciidoc"

				parsers.asciidoc = {
					install_info = {
						url = asciidoc_repo,
						branch = "master",
						location = "tree-sitter-asciidoc",
						queries = "queries/asciidoc/",
					},
					requires = { "asciidoc_inline" },
					filetype = "asciidoc",
				}
				parsers.asciidoc_inline = {
					install_info = {
						url = asciidoc_repo,
						branch = "master",
						location = "tree-sitter-asciidoc_inline",
						queries = "queries/asciidoc_inline",
					},
				}
			end,
		})
		require("nvim-treesitter").setup({
			install_dir = vim.fn.stdpath("data") .. "/site",
		})
		require("nvim-treesitter").install(parsers)
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "*",
			callback = function(args)
				if vim.g.treesitter_enabled ~= false then
					pcall(vim.treesitter.start, args.buf)
				end
			end,
		})
	end,
}
