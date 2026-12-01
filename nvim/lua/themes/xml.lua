vim.api.nvim_create_autocmd('FileType', {
    pattern = 'xml',
    callback = function()
        vim.opt_local.tabstop = 4 -- wie breit ein Tab angezeigt wird
        vim.opt_local.shiftwidth = 4 -- Einrückung beim Autoindent
        vim.opt_local.softtabstop = 4 -- Einrückung beim Tippen
        vim.opt_local.expandtab = false -- echte Tabs
    end,
})
