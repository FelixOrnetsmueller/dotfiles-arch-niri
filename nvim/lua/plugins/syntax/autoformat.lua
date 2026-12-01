return { -- Autoformat
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    cmd = { 'ConformInfo' },
    opts = {
        notify_on_error = false,
        format_on_save = function(bufnr)
            local ft = vim.bo[bufnr].filetype

            local disabled_filetypes = {
                cs = true,
                razor = true,
            }

            if disabled_filetypes[ft] then
                return nil
            end

            local filename = vim.api.nvim_buf_get_name(bufnr)
            local root = vim.fs.root(filename, { '.git', '.hg' })

            local disabled_roots = {}
            if vim.fn.has('win32') ~= 1 and vim.fn.has('win64') ~= 1 then
                disabled_roots['/home/tobias/Github/Schule/Battle-RPG'] = true
            end

            if root and disabled_roots[root] then
                return nil
            end

            return {
                timeout_ms = 500,
                lsp_format = 'fallback',
            }
        end,
        formatters = {
            ['clang-format'] = {
                inherit = true,
                prepend_args = {
                    '--style={BasedOnStyle: LLVM, BreakBeforeBraces: Allman, AllowShortFunctionsOnASingleLine: None, IndentWidth: 4}',
                },
            },
        },
        formatters_by_ft = {
            c = { 'clang-format' },
            cpp = { 'clang-format' },
        },
    },
}
