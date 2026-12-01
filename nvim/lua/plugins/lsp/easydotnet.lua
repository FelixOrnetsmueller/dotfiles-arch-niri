return {
	"GustavEikaas/easy-dotnet.nvim",
	dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim", "mfussenegger/nvim-dap" },
	config = function()
		local is_windows = vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1

		-- Expose OpenSSL without adding nix-ld's older glibc to the SDK's libraries.
		local nix_ld_lib = "/run/current-system/sw/share/nix-ld/lib"
		if not is_windows and vim.fn.isdirectory(nix_ld_lib) == 1 then
			local library_paths = vim.split(vim.env.LD_LIBRARY_PATH or "", ":", { trimempty = true })
			library_paths = vim.tbl_filter(function(path)
				return path ~= nix_ld_lib
			end, library_paths)
			local libssl = vim.uv.fs_realpath(nix_ld_lib .. "/libssl.so.3")
			if libssl then
				local openssl_lib = vim.fs.dirname(libssl)
				if not vim.tbl_contains(library_paths, openssl_lib) then
					table.insert(library_paths, 1, openssl_lib)
				end
			end
			vim.env.LD_LIBRARY_PATH = table.concat(library_paths, ":")

			-- The global tool's apphost can be patched to an older glibc. Run its
			-- managed DLL through dotnet so it uses the SDK's own loader instead.
			local wrapper_dir = vim.fn.stdpath("config") .. "/bin"
			local apphost = vim.fn.exepath("dotnet-easydotnet")
			if apphost ~= "" and apphost ~= wrapper_dir .. "/dotnet-easydotnet" then
				vim.env.NVIM_EASY_DOTNET_APPHOST = apphost
				vim.env.PATH = wrapper_dir .. ":" .. vim.env.PATH
			end

			-- Roslyn's native launcher also uses nix-ld; its DLL uses the SDK host.
			local roslyn = vim.uv.fs_realpath(vim.fn.exepath("roslyn-language-server"))
			local roslyn_dll = roslyn and (vim.fs.dirname(roslyn) .. "/Microsoft.CodeAnalysis.LanguageServer.dll")
			if not vim.env.EASY_DOTNET_ROSLYN_DLL_PATH and roslyn_dll and vim.fn.filereadable(roslyn_dll) == 1 then
				vim.env.EASY_DOTNET_ROSLYN_DLL_PATH = roslyn_dll
			end
		end

		if vim.fn.exepath("dotnet") ~= "" then
			local runtimes = vim.fn.system({ "dotnet", "--list-runtimes" })
			local runtime_dir = runtimes:match("Microsoft%.NETCore%.App%s+[^%s]+%s+%[([^%]]+)%]")
			local separator = package.config:sub(1, 1)
			local runtime_suffix = separator .. "shared" .. separator .. "Microsoft.NETCore.App"
			local dotnet_root
			if runtime_dir and runtime_dir:sub(-#runtime_suffix) == runtime_suffix then
				dotnet_root = runtime_dir:sub(1, #runtime_dir - #runtime_suffix)
			end
			if dotnet_root and vim.fn.isdirectory(dotnet_root) == 1 then
				vim.env.DOTNET_ROOT = dotnet_root
			end
		end

		require("easy-dotnet").setup({
			auto_bootstrap_namespace = false,
			lsp = {
				enabled = true,
				config = {
					settings = {
						["csharp|background_analysis"] = {
							dotnet_analyzer_diagnostics_scope = "openFiles",
							dotnet_compiler_diagnostics_scope = "openFiles",
						},
					},
				},
				set_fold_expr = false,
				preload_roslyn = true,
				roslynator_enabled = false, -- Roslynator Analyzer aus
				easy_dotnet_analyzer_enabled = true, -- easy-dotnet Analyzer aus
				auto_refresh_codelens = false, -- Code Lens auto-refresh aus
			},
			test_runner = {
				auto_start_testrunner = true,
				viewmode = "float",
				icons = {
					passed = "+",
					failed = "-",
					skipped = "~",
				},
				mappings = {
					run_test_from_buffer = { lhs = "<leader>b", desc = "run test from buffer" },
					run_all_tests_from_buffer = { lhs = "<leader>B", desc = "run all tests in file" },
					get_build_errors = { lhs = "<leader>e", desc = "get build errors" },
					peek_stack_trace_from_buffer = { lhs = "<leader>p", desc = "peek stack trace from buffer" },
					debug_test = { lhs = "<leader>dt", desc = "debug test" },
					go_to_file = { lhs = "g", desc = "go to file" },
					run_all = { lhs = "<leader>R", desc = "run all tests" },
					run = { lhs = "<leader>r", desc = "run test" },
					peek_stacktrace = { lhs = "<leader>p", desc = "peek stacktrace of failed test" },
					expand = { lhs = "o", desc = "expand" },
					expand_node = { lhs = "E", desc = "expand node" },
					collapse_all = { lhs = "W", desc = "collapse all" },
					close = { lhs = "q", desc = "close testrunner" },
					refresh_testrunner = { lhs = "<C-r>", desc = "refresh testrunner" },
					cancel = { lhs = "<C-c>", desc = "cancel in-flight operation" },
				},
			},
			managed_terminal = {
				auto_hide = false,
			},
		})

		-- Neo-tree can only show diagnostics Neovim knows about. Ask Roslyn for
		-- workspace diagnostics so unopened C# files are included too.
		local diagnostic_roots = {}
		local refresh_timers = {}
		local pending_requests = {}
		local buffer_diagnostic_ticks = {}
		local buffer_diagnostic_requests = {}
		local workspace_diagnostic_ns = vim.api.nvim_create_namespace("csharp-workspace-diagnostics")
		local diagnostic_group = vim.api.nvim_create_augroup("EasyDotnetWorkspaceDiagnostics", { clear = true })
		local function is_roslyn_client(client)
			return client and (client.name == "easy_dotnet" or client.name == "roslyn")
		end

		local function absolute_matches(root, pattern)
			return vim.tbl_map(function(path)
				return vim.fs.normalize(vim.fn.fnamemodify(path, ":p"))
			end, vim.fn.globpath(root, pattern, false, true))
		end

		local function workspace_targets(root, current_file)
			local solutions = absolute_matches(root, "**/*.sln")
			vim.list_extend(solutions, absolute_matches(root, "**/*.slnx"))
			if #solutions == 1 then
				return solutions
			end

			local selected_solution = require("easy-dotnet.current_solution").try_get_selected_solution()
			if selected_solution then
				selected_solution = vim.fs.normalize(vim.fn.fnamemodify(selected_solution, ":p"))
				if vim.startswith(selected_solution, root .. "/") then
					return { selected_solution }
				end
			end

			if #solutions > 1 then
				local project = vim.fs.find(function(name)
					return name:match("%.csproj$") ~= nil
				end, { path = vim.fs.dirname(current_file), upward = true })[1]
				if project then
					return { vim.fs.normalize(vim.fn.fnamemodify(project, ":p")) }
				end
			end

			return absolute_matches(root, "**/*.csproj")
		end

		local function publish_workspace_diagnostics(diagnostics, generation, root)
			if diagnostic_roots[root] ~= generation then
				return
			end

			vim.diagnostic.reset(workspace_diagnostic_ns)
			local by_file = {}
			for _, item in ipairs(diagnostics) do
				local path = item.filePath
				if
					type(path) == "string"
					and path:match("%.cs$")
					and not path:match("[/\\]obj[/\\]")
					and not path:match("[/\\]bin[/\\]")
				then
					local entries = by_file[path] or {}
					by_file[path] = entries
					table.insert(entries, {
						lnum = item.range.start.line,
						col = item.range.start.character,
						end_lnum = item.range["end"].line,
						end_col = item.range["end"].character,
						severity = item.severity,
						message = item.message,
						source = item.source or "roslyn",
						code = item.code,
					})
				end
			end

			for path, file_diagnostics in pairs(by_file) do
				local bufnr
				for _, candidate in ipairs(vim.api.nvim_list_bufs()) do
					if vim.api.nvim_buf_get_name(candidate) == path then
						bufnr = candidate
						break
					end
				end
				if not bufnr and vim.fn.filereadable(path) == 1 then
					bufnr = vim.fn.bufadd(path)
				end
				if bufnr then
					local live_clients = vim.tbl_filter(is_roslyn_client, vim.lsp.get_clients({ bufnr = bufnr }))
					-- Disk-based workspace results must not duplicate or replace
					-- the live diagnostics for buffers attached to Roslyn.
					if #live_clients == 0 then
						vim.diagnostic.set(workspace_diagnostic_ns, bufnr, file_diagnostics)
					end
				end
			end
		end

		local function refresh_workspace_diagnostics(root, current_file, generation)
			local targets = workspace_targets(root, current_file)
			if #targets == 0 then
				return
			end

			local rpc_client = require("easy-dotnet.rpc.rpc").global_rpc_client
			rpc_client:initialize(function()
				if diagnostic_roots[root] ~= generation then
					return
				end

				local collected = {}
				local remaining = #targets
				local function collect(response)
					if diagnostic_roots[root] ~= generation then
						return
					end
					vim.list_extend(collected, response or {})
					remaining = remaining - 1
					if remaining == 0 then
						pending_requests[root] = nil
						publish_workspace_diagnostics(collected, generation, root)
					end
				end

				for _, target in ipairs(targets) do
					local request_id = rpc_client.roslyn._client:request_enumerate(
						"roslyn/get-workspace-diagnostics",
						{ targetPath = target, includeWarnings = false },
						nil,
						collect,
						function()
							if diagnostic_roots[root] == generation then
								remaining = remaining - 1
								if remaining == 0 then
									pending_requests[root] = nil
									publish_workspace_diagnostics(collected, generation, root)
								end
							end
						end
					)
					if request_id then
						pending_requests[root] = pending_requests[root] or {}
						table.insert(pending_requests[root], request_id)
					else
						remaining = remaining - 1
					end
				end
			end)
		end

		local function queue_workspace_diagnostics(root, current_file, buf)
			diagnostic_roots[root] = (diagnostic_roots[root] or 0) + 1
			local generation = diagnostic_roots[root]
			for _, request_id in ipairs(pending_requests[root] or {}) do
				require("easy-dotnet.rpc.rpc").global_rpc_client.roslyn._client.cancel(request_id)
			end
			pending_requests[root] = nil

			local timer = refresh_timers[root]
			if timer then
				timer:stop()
				timer:close()
			end
			refresh_timers[root] = vim.defer_fn(function()
				refresh_timers[root] = nil
				-- Native pull diagnostics handle the live buffer first. A completed
				-- response for an older edit must not release the workspace scan.
				if
					not vim.api.nvim_buf_is_valid(buf)
					or buffer_diagnostic_ticks[buf] ~= vim.api.nvim_buf_get_changedtick(buf)
				then
					return
				end
				refresh_workspace_diagnostics(root, current_file, generation)
			end, 3000)
		end

		vim.api.nvim_create_autocmd("LspAttach", {
			group = diagnostic_group,
			callback = function(event)
				local client = vim.lsp.get_client_by_id(event.data.client_id)
				if not is_roslyn_client(client) or vim.bo[event.buf].filetype ~= "cs" then
					return
				end

				local root = client.root_dir
				local current_file = vim.api.nvim_buf_get_name(event.buf)
				if not root or current_file == "" then
					return
				end
				root = vim.fs.normalize(root)
				if not diagnostic_roots[root] then
					queue_workspace_diagnostics(root, current_file, event.buf)
				end
			end,
		})

		local function refresh_for_buffer(buf)
			if not buf or not vim.api.nvim_buf_is_valid(buf) or vim.bo[buf].filetype ~= "cs" then
				return
			end

			local clients = vim.lsp.get_clients({ bufnr = buf })
			local client = vim.tbl_filter(is_roslyn_client, clients)[1]
			if not client or not client.root_dir then
				return
			end

			local root = vim.fs.normalize(client.root_dir)
			queue_workspace_diagnostics(root, vim.api.nvim_buf_get_name(buf), buf)
		end

		vim.api.nvim_create_autocmd("LspRequest", {
			group = diagnostic_group,
			callback = function(event)
				local data = event.data
				local request = data.request
				local client = vim.lsp.get_client_by_id(data.client_id)
				local buf = request.bufnr
				if
					not is_roslyn_client(client)
					or request.method ~= "textDocument/diagnostic"
					or not vim.api.nvim_buf_is_valid(buf)
					or vim.bo[buf].filetype ~= "cs"
				then
					return
				end

				local requests = buffer_diagnostic_requests[data.client_id] or {}
				buffer_diagnostic_requests[data.client_id] = requests
				if request.type == "pending" then
					buffer_diagnostic_ticks[buf] = nil
					requests[data.request_id] = vim.api.nvim_buf_get_changedtick(buf)
					if buf == vim.api.nvim_get_current_buf() then
						refresh_for_buffer(buf)
					end
				elseif request.type == "complete" then
					local tick = requests[data.request_id]
					requests[data.request_id] = nil
					if tick == vim.api.nvim_buf_get_changedtick(buf) then
						buffer_diagnostic_ticks[buf] = tick
						if buf == vim.api.nvim_get_current_buf() then
							refresh_for_buffer(buf)
						end
					end
				elseif request.type == "cancel" then
					requests[data.request_id] = nil
				end
			end,
		})

		vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "TextChangedI", "TextChangedP", "BufWritePost" }, {
			group = diagnostic_group,
			callback = function(event)
				refresh_for_buffer(event.buf)
			end,
		})

		vim.api.nvim_create_autocmd("User", {
			group = diagnostic_group,
			pattern = "AutosaveWritten",
			callback = function(event)
				refresh_for_buffer(event.data and event.data.buf)
			end,
		})
	end,
}
