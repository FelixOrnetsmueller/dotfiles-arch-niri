return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			{
				"mason-org/mason.nvim",
				---@module 'mason.settings'
				---@type MasonSettings
				---@diagnostic disable-next-line: missing-fields
				opts = {},
			},
			"mason-org/mason-lspconfig.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim",
			{ "j-hui/fidget.nvim", opts = {} },
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			local is_nixos = vim.fn.filereadable("/etc/NIXOS") == 1
			local clangd_cmd = is_nixos and { "/run/current-system/sw/bin/clangd" } or { "clangd" }

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
				callback = function(event)
					local map = function(keys, func, desc, mode)
						mode = mode or "n"
						vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
					end
					map("grn", vim.lsp.buf.rename, "[R]e[n]ame")
					map("gra", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })
					map("grD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
					local client = vim.lsp.get_client_by_id(event.data.client_id)
					if client and client:supports_method("textDocument/documentHighlight", event.buf) then
						local highlight_augroup =
							vim.api.nvim_create_augroup("kickstart-lsp-highlight", { clear = false })
						vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
							buffer = event.buf,
							group = highlight_augroup,
							callback = vim.lsp.buf.document_highlight,
						})

						vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
							buffer = event.buf,
							group = highlight_augroup,
							callback = vim.lsp.buf.clear_references,
						})

						vim.api.nvim_create_autocmd("LspDetach", {
							group = vim.api.nvim_create_augroup("kickstart-lsp-detach", { clear = true }),
							callback = function(event2)
								vim.lsp.buf.clear_references()
								vim.api.nvim_clear_autocmds({
									group = "kickstart-lsp-highlight",
									buffer = event2.buf,
								})
							end,
						})
					end
				end,
			})
			---@type table<string, vim.lsp.Config>
			local servers = {
				bashls = {
					filetypes = { "sh", "zsh" },
				},
				clangd = {
					cmd = clangd_cmd,
				},
				html = {
					filetypes = { "html", "razor" },
					settings = {
						html = {
							format = {
								indentInnerHtml = true,
								preserveNewLines = true,
								extraLiners = "head, body",
							},
						},
					},
				},

				cssls = {
					filetypes = { "css", "scss", "less", "razor" },
				},

				--[[
				nil_ls = {
					filetypes = { "nix" },
				},
				]]
				pyright = {
					settings = {
						python = {
							analysis = {
								typeCheckingMode = "basic", -- oder "strict"
								autoSearchPaths = true,
								useLibraryCodeForTypes = true,
							},
						},
					},
				},
			}
			local arduino_cli = is_nixos and "/home/tobias/bin/arduino-cli" or vim.fn.exepath("arduino-cli")
			if arduino_cli ~= "" then
				local arduino_cmd = { "arduino-language-server", "-cli", arduino_cli }
				if is_nixos then
					vim.list_extend(arduino_cmd, {
						"-cli-config",
						"/home/tobias/.arduino15/arduino-cli.yaml",
						"-clangd",
						"/home/tobias/.local/share/nvim/mason/bin/clangd",
					})
				end
				vim.list_extend(arduino_cmd, { "-fqbn", "arduino:avr:uno" })
				servers.arduino_language_server = {
					cmd = arduino_cmd,
					filetypes = { "arduino" },
				}
			end
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			for server_name, server_opts in pairs(servers) do
				server_opts.capabilities =
					vim.tbl_deep_extend("force", {}, capabilities, server_opts.capabilities or {})
				vim.lsp.config(server_name, server_opts)
			end

			vim.lsp.enable(vim.tbl_keys(servers))
			local ensure_installed = {}

			if not is_nixos then
				ensure_installed = vim.tbl_keys(servers or {})
				vim.list_extend(ensure_installed, {
					-- zusätzliche Tools
				})
			end

			require("mason-tool-installer").setup({
				ensure_installed = ensure_installed,
			})
		end,
	},
}
