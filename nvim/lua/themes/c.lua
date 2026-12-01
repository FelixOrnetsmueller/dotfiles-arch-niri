vim.api.nvim_create_autocmd('BufEnter', {
    pattern = { '*.c', '*.h' },
    callback = function()
        -- =========================
        -- BASE (VS Code Dark+ inspired)
        -- =========================
        local fg = '#d4d4d4'

        local keyword = '#569cd6'
        local type_col = '#4ec9b0'
        local builtin = '#4fc1ff'
        local func = '#dcdcaa'
        local member = '#9cdcfe'
        local string = '#ce9178'
        local number = '#b5cea8'
        local constant = '#4fc1ff'
        local preproc = '#c586c0'
        local comment = '#6a9955'
        local dim = '#5c6370'

        -- =========================
        -- UI
        -- =========================
        vim.api.nvim_set_hl(0, 'LineNr', { fg = dim })
        vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = '#75beff', bold = true })
        vim.api.nvim_set_hl(0, 'Visual', { bg = '#264f78' })
        vim.api.nvim_set_hl(0, 'Search', { fg = bg, bg = '#75beff', bold = true })
        vim.api.nvim_set_hl(0, 'IncSearch', { fg = bg, bg = '#dcdcaa', bold = true })
        vim.api.nvim_set_hl(0, 'StatusLine', { fg = fg, bg = '#181818' })

        -- =========================
        -- TYPES (structs, enums, typedefs, built-in C types)
        -- =========================
        vim.api.nvim_set_hl(0, '@type', { fg = type_col })
        vim.api.nvim_set_hl(0, '@type.c', { fg = type_col, bold = true })
        vim.api.nvim_set_hl(0, '@type.builtin', { fg = builtin, bold = true })
        vim.api.nvim_set_hl(0, '@lsp.type.type', { fg = type_col })
        vim.api.nvim_set_hl(0, '@lsp.type.struct', { fg = type_col, bold = true })
        vim.api.nvim_set_hl(0, '@lsp.type.enum', { fg = type_col, bold = true })
        vim.api.nvim_set_hl(0, '@constructor', { fg = type_col })

        -- =========================
        -- VARIABLES AND MEMBER ACCESS
        -- =========================
        vim.api.nvim_set_hl(0, '@variable', { fg = fg })
        vim.api.nvim_set_hl(0, '@variable.c', { fg = fg })
        vim.api.nvim_set_hl(0, '@variable.builtin', { fg = builtin })
        vim.api.nvim_set_hl(0, '@variable.parameter', { fg = fg })
        vim.api.nvim_set_hl(0, '@lsp.type.parameter', { fg = fg })
        vim.api.nvim_set_hl(0, '@lsp.type.variable', { fg = fg })
        vim.api.nvim_set_hl(0, '@variable.member', { fg = member })
        vim.api.nvim_set_hl(0, '@property', { fg = member })
        vim.api.nvim_set_hl(0, '@field', { fg = member })
        vim.api.nvim_set_hl(0, '@lsp.type.property', { fg = member })

        -- =========================
        -- FUNCTIONS
        -- =========================
        vim.api.nvim_set_hl(0, '@function', { fg = func })
        vim.api.nvim_set_hl(0, '@function.c', { fg = func, bold = true })
        vim.api.nvim_set_hl(0, '@function.call', { fg = builtin })
        vim.api.nvim_set_hl(0, '@function.builtin', { fg = builtin, bold = true })
        vim.api.nvim_set_hl(0, '@method', { fg = builtin })
        vim.api.nvim_set_hl(0, '@method.call', { fg = builtin })
        vim.api.nvim_set_hl(0, '@lsp.type.function', { fg = func })
        vim.api.nvim_set_hl(0, '@lsp.type.method', { fg = builtin })

        -- =========================
        -- KEYWORDS AND CONSTANTS
        -- =========================
        vim.api.nvim_set_hl(0, '@keyword', { fg = keyword, italic = true })
        vim.api.nvim_set_hl(0, '@keyword.control', { fg = keyword, bold = true })
        vim.api.nvim_set_hl(0, '@keyword.return', { fg = keyword, bold = true })
        vim.api.nvim_set_hl(0, '@keyword.operator', { fg = keyword })
        vim.api.nvim_set_hl(0, '@conditional', { fg = keyword, bold = true })
        vim.api.nvim_set_hl(0, '@repeat', { fg = keyword, bold = true })
        vim.api.nvim_set_hl(0, '@constant', { fg = constant })
        vim.api.nvim_set_hl(0, '@constant.builtin', { fg = constant, bold = true })
        vim.api.nvim_set_hl(0, '@boolean', { fg = constant, bold = true })
        vim.api.nvim_set_hl(0, '@label', { fg = member })

        -- =========================
        -- PREPROCESSOR (#include, #define, #ifdef ...)
        -- =========================
        vim.api.nvim_set_hl(0, '@preproc', { fg = preproc, italic = true })
        vim.api.nvim_set_hl(0, '@define', { fg = preproc })
        vim.api.nvim_set_hl(0, '@include', { fg = preproc, italic = true })
        vim.api.nvim_set_hl(0, '@constant.macro', { fg = preproc })
        vim.api.nvim_set_hl(0, 'PreProc', { fg = preproc, italic = true })
        vim.api.nvim_set_hl(0, 'Define', { fg = preproc })
        vim.api.nvim_set_hl(0, 'Include', { fg = preproc, italic = true })
        vim.api.nvim_set_hl(0, 'Macro', { fg = preproc })

        -- =========================
        -- STRINGS, CHARACTERS, NUMBERS, COMMENTS
        -- =========================
        vim.api.nvim_set_hl(0, '@string', { fg = string })
        vim.api.nvim_set_hl(0, '@string.escape', { fg = number })
        vim.api.nvim_set_hl(0, '@character', { fg = string })
        vim.api.nvim_set_hl(0, '@number', { fg = number })
        vim.api.nvim_set_hl(0, '@float', { fg = number })
        vim.api.nvim_set_hl(0, '@comment', { fg = comment, italic = true })

        -- =========================
        -- OPERATORS AND PUNCTUATION
        -- =========================
        vim.api.nvim_set_hl(0, '@operator', { fg = '#d4d4d4' })
        vim.api.nvim_set_hl(0, '@punctuation', { fg = fg })
        vim.api.nvim_set_hl(0, '@punctuation.bracket', { fg = '#d4d4d4' })
        vim.api.nvim_set_hl(0, '@punctuation.delimiter', { fg = '#d4d4d4' })

        -- =========================
        -- DIAGNOSTICS / UNUSED SYMBOLS
        -- =========================
        vim.api.nvim_set_hl(0, 'DiagnosticError', { fg = '#f44747' })
        vim.api.nvim_set_hl(0, 'DiagnosticWarn', { fg = '#cca700' })
        vim.api.nvim_set_hl(0, 'DiagnosticInfo', { fg = '#75beff' })
        vim.api.nvim_set_hl(0, 'DiagnosticHint', { fg = '#6a9955' })
        vim.api.nvim_set_hl(0, '@lsp.mod.unused', {
            fg = dim,
            italic = true,
            strikethrough = true,
        })

        -- =========================
        -- INDENTATION (K&R-style C)
        -- =========================
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.expandtab = true
        vim.opt_local.autoindent = true
        vim.opt_local.smartindent = true
        vim.opt_local.cindent = true
    end,
})
