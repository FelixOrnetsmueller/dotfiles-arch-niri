vim.api.nvim_create_autocmd({ "InsertLeave", "TextChanged" }, {
	pattern = "*",
	callback = function(event)
		local buf = event.buf
		if vim.bo[buf].modifiable and vim.bo[buf].filetype ~= "gitcommit" and vim.bo[buf].modified then
			vim.api.nvim_buf_call(buf, function()
				vim.cmd("silent! write")
			end)
			if not vim.bo[buf].modified then
				vim.api.nvim_exec_autocmds("User", {
					pattern = "AutosaveWritten",
					data = { buf = buf },
				})
			end
		end
	end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank({ timeout = 200 })
	end,
})

vim.api.nvim_create_user_command("TSActive", function()
	local active = vim.treesitter.highlighter.active
	if vim.tbl_isempty(active) then
		print("Kein Buffer hat aktiv TS-Highlighting.")
		return
	end
	for bufnr, _ in pairs(active) do
		local name = vim.api.nvim_buf_get_name(bufnr)
		local ok, lang = pcall(vim.treesitter.language.get_lang, vim.bo[bufnr].filetype)
		print(
			string.format(
				"buf %d | %s | lang: %s",
				bufnr,
				name ~= "" and name or "[No Name]",
				(ok and lang) or vim.bo[bufnr].filetype
			)
		)
	end
end, {})
vim.api.nvim_create_user_command("LspActive", function()
    for _, c in pairs(vim.lsp.get_clients()) do
        print(c.name)
    end
end, {})

vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.softtabstop = 4
vim.opt_local.expandtab = false
vim.opt_local.autoindent = true
vim.opt_local.smartindent = false
vim.opt_local.cindent = true
