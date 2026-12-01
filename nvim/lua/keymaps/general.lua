-- Neo-tree öffnen/schließen

vim.keymap.set("x", "p", [["_dP]])
-- Zwischen Neo-tree und Editor wechseln
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

vim.keymap.set("n", "<leader>bp", ":buffer #<CR>", { desc = "Last visited buffer" })
--vim.keymap.set('n', '<leader>bn', ':bnext<CR>', { desc = 'Next buffer' })

local function current_file_path()
	local path = vim.api.nvim_buf_get_name(0)
	if path == "" then
		vim.notify("Current buffer has no file path", vim.log.levels.WARN)
		return nil
	end
	return vim.fs.normalize(path)
end

local function project_root()
	return vim.fs.root(0, ".git") or vim.fn.getcwd()
end

local function project_relative_path(path)
	local root = vim.fs.normalize(project_root())
	local normalized = vim.fs.normalize(path)
	local root_prefix = root:sub(-1) == "/" and root or (root .. "/")
	local comparable_path = normalized
	local comparable_prefix = root_prefix
	if vim.fn.has("win32") == 1 then
		comparable_path = comparable_path:lower()
		comparable_prefix = comparable_prefix:lower()
	end
	if comparable_path:sub(1, #comparable_prefix) == comparable_prefix then
		return normalized:sub(#root_prefix + 1)
	end
	return normalized
end

local function copy_to_clipboard(value)
	vim.fn.setreg("+", value)
end

vim.keymap.set("n", "<leader>yp", function()
	local path = current_file_path()
	if path then
		copy_to_clipboard(path)
	end
end, { desc = "Copy current file path" })

vim.keymap.set("n", "<leader>yn", function()
	local path = current_file_path()
	if path then
		copy_to_clipboard(vim.fn.fnamemodify(path, ":t"))
	end
end, { desc = "Copy filename with extension" })

vim.keymap.set("n", "<leader>yr", function()
	local path = current_file_path()
	if path then
		copy_to_clipboard(project_relative_path(path))
	end
end, { desc = "Copy project-relative file path" })

vim.keymap.set("n", "<leader>yc", function()
	local position = vim.api.nvim_win_get_cursor(0)
	copy_to_clipboard(string.format("%d:%d", position[1], position[2] + 1))
end, { desc = "Copy line and column" })

vim.keymap.set("n", "<leader>ye", function()
	local path = current_file_path()
	if path then
		copy_to_clipboard(string.format("%s:%d", path, vim.api.nvim_win_get_cursor(0)[1]))
	end
end, { desc = "Copy file path and line" })

vim.keymap.set("n", "<leader>ym", function()
	local path = current_file_path()
	if path then
		local relative_path = project_relative_path(path)
		local filename = vim.fn.fnamemodify(path, ":t")
		copy_to_clipboard(string.format("[%s](<%s>)", filename, relative_path))
	end
end, { desc = "Copy Markdown link to file" })

vim.keymap.set("n", "<C-n>", "g;", { desc = "Previous change" })
vim.keymap.set("n", "<C-p>", "g,", { desc = "Next change" })
vim.api.nvim_set_keymap("i", "jj", "<Esc>", { noremap = true, silent = true })

vim.keymap.set("n", "<leader>s", function()
	vim.diagnostic.open_float(nil, {
		focus = true,
		border = "rounded",
	})
end, { desc = "Show diagnostics in float" })

vim.keymap.set("n", "<Esc>", function()
	vim.cmd("nohlsearch")
	return "<Esc>"
end, { expr = true })

vim.keymap.set("n", "<leader>tn", function()
	vim.cmd("Neotree toggle")
end, { desc = "Toggle Neo-tree" })
vim.keymap.set("n", "<leader>th", function()
	local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
	vim.lsp.inlay_hint.enable(not enabled, { bufnr = 0 })
end, { desc = "Toggle Inlay Hints" })

local lsp_enabled = true
local enabled_lsp_configs = {}
vim.g.suggestions_enabled = true
vim.g.treesitter_enabled = true

vim.keymap.set("n", "<leader>tl", function()
	lsp_enabled = not lsp_enabled
	if lsp_enabled then
		if #enabled_lsp_configs > 0 then
			vim.lsp.enable(enabled_lsp_configs, true)
		end
	else
		enabled_lsp_configs = vim.tbl_keys(vim.lsp._enabled_configs or {})
		if #enabled_lsp_configs == 0 then
			for _, client in ipairs(vim.lsp.get_clients()) do
				table.insert(enabled_lsp_configs, client.name)
			end
		end
		if #enabled_lsp_configs > 0 then
			vim.lsp.enable(enabled_lsp_configs, false)
		end
	end

	vim.g.suggestions_enabled = not (vim.g.suggestions_enabled ~= false)
	vim.g.treesitter_enabled = lsp_enabled
	local cmp = package.loaded.cmp
	if cmp and cmp.close then
		cmp.close()
	end
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.api.nvim_buf_is_loaded(buf) then
			if vim.g.treesitter_enabled then
				pcall(vim.treesitter.start, buf)
			else
				pcall(vim.treesitter.stop, buf)
			end
		end
	end

end, { desc = "Toggle LSPs, suggestions, and Tree-sitter" })
