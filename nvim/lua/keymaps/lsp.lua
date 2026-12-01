vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        local bufnr = args.buf
        local opts = { buffer = bufnr, silent = true }

        vim.keymap.set(
            'n',
            '<leader>gd',
            vim.lsp.buf.definition,
            vim.tbl_extend('force', opts, { desc = 'Go to definition' })
        )

        vim.keymap.set(
            'n',
            '<leader>gi',
            vim.lsp.buf.implementation,
            vim.tbl_extend('force', opts, { desc = 'Go to implementation' })
        )

        vim.keymap.set(
            'n',
            '<leader>gt',
            vim.lsp.buf.type_definition,
            vim.tbl_extend('force', opts, { desc = 'Go to type definition' })
        )

        vim.keymap.set('n', '<leader>k', vim.lsp.buf.hover, vim.tbl_extend('force', opts, { desc = 'Hover info' }))

        vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, vim.tbl_extend('force', opts, { desc = 'Rename symbol' }))

        vim.keymap.set(
            { 'n', 'v' },
            '<leader>ca',
            vim.lsp.buf.code_action,
            vim.tbl_extend('force', opts, { desc = 'Code actions' })
        )
    end,
})

vim.keymap.set('n', '<leader>gr', function()
    require('telescope.builtin').lsp_references({
        trim_text = true,
        include_declaration = false,
    })
end, opts)

vim.keymap.set('n', '<leader>F', function()
    require('conform').format({
        async = true,
        lsp_format = 'fallback',
    })
end, { desc = 'Format buffer' })
