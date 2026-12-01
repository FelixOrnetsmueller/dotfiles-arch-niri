vim.api.nvim_create_autocmd('BufEnter', {
    pattern = '*.ino',
    callback = function()
        -- =========================
        -- BASE (Arduino IDE Dark)
        -- =========================
        local fg = '#d4d7dd' -- default text (off-white)
        local keyword = '#e08080' -- keywords: if, for, while, return → reddish
        local type_col = '#d4a843' -- types: int, void, bool, uint8_t → orange/yellow
        local builtin = '#00979c' -- Arduino builtins: pinMode, digitalWrite → teal (IDE color)
        local func = '#d4a843' -- function definitions → same amber as types
        local method = '#00979c' -- function calls / methods → Arduino teal
        local string = '#a3c95e' -- strings → green
        local number = '#e08080' -- numbers → same as keyword (IDE style)
        local comment = '#5a6a7a' -- comments → muted blue-grey
        local preproc = '#b07fbf' -- #include, #define → purple
        local constant = '#d4a843' -- constants: HIGH, LOW, INPUT → amber
        local dim = '#858585' -- line numbers, unused
        local member = '#00bcd4' -- obj.member → lighter teal

        -- =========================
        -- UI
        -- =========================
        -- =========================
        -- TYPES (int, void, bool, byte, char ...)
        -- =========================
        vim.api.nvim_set_hl(0, '@type', { fg = type_col })
        vim.api.nvim_set_hl(0, '@type.cpp', { fg = type_col, bold = true })
        vim.api.nvim_set_hl(0, '@type.builtin', { fg = type_col, bold = true })
        vim.api.nvim_set_hl(0, '@lsp.type.class', { fg = type_col })
        vim.api.nvim_set_hl(0, '@lsp.type.struct', { fg = type_col })
        vim.api.nvim_set_hl(0, '@constructor', { fg = type_col })

        -- =========================
        -- VARIABLES (white/default)
        -- =========================
        vim.api.nvim_set_hl(0, '@variable', { fg = fg })
        vim.api.nvim_set_hl(0, '@variable.builtin', { fg = fg })
        vim.api.nvim_set_hl(0, '@lsp.type.parameter', { fg = fg })
        vim.api.nvim_set_hl(0, '@lsp.type.variable', { fg = fg })

        -- =========================
        -- MEMBER ACCESS (obj.property)
        -- =========================
        vim.api.nvim_set_hl(0, '@variable.member', { fg = member })
        vim.api.nvim_set_hl(0, '@property', { fg = member })
        vim.api.nvim_set_hl(0, '@field', { fg = member })
        vim.api.nvim_set_hl(0, '@lsp.type.property', { fg = member })

        -- =========================
        -- FUNCTIONS / METHODS
        -- Arduino IDE: setup(), loop() and builtins in teal
        -- user-defined functions in amber
        -- =========================
        vim.api.nvim_set_hl(0, '@function', { fg = func })
        vim.api.nvim_set_hl(0, '@function.call', { fg = method })
        vim.api.nvim_set_hl(0, '@function.builtin', { fg = builtin, bold = true })
        vim.api.nvim_set_hl(0, '@method', { fg = method })
        vim.api.nvim_set_hl(0, '@method.call', { fg = method })
        vim.api.nvim_set_hl(0, '@lsp.type.function', { fg = func })
        vim.api.nvim_set_hl(0, '@lsp.type.method', { fg = method })

        -- =========================
        -- KEYWORDS (if, else, for, while, return, class ...)
        -- =========================
        vim.api.nvim_set_hl(0, '@keyword', { fg = keyword, italic = true })
        vim.api.nvim_set_hl(0, '@keyword.control', { fg = keyword, bold = true })
        vim.api.nvim_set_hl(0, '@keyword.return', { fg = keyword, bold = true })
        vim.api.nvim_set_hl(0, '@keyword.operator', { fg = keyword })
        vim.api.nvim_set_hl(0, '@conditional', { fg = keyword, bold = true })
        vim.api.nvim_set_hl(0, '@repeat', { fg = keyword, bold = true })
        vim.api.nvim_set_hl(0, '@exception', { fg = keyword, italic = true })

        -- =========================
        -- CONSTANTS (HIGH, LOW, INPUT, OUTPUT, LED_BUILTIN ...)
        -- =========================
        vim.api.nvim_set_hl(0, '@constant', { fg = constant })
        vim.api.nvim_set_hl(0, '@constant.builtin', { fg = builtin, bold = true })
        vim.api.nvim_set_hl(0, '@constant.macro', { fg = preproc })
        vim.api.nvim_set_hl(0, '@lsp.type.enumMember', { fg = constant })

        -- =========================
        -- PREPROCESSOR (#include, #define, #pragma)
        -- =========================
        vim.api.nvim_set_hl(0, '@preproc', { fg = preproc, italic = true })
        vim.api.nvim_set_hl(0, '@define', { fg = preproc })
        vim.api.nvim_set_hl(0, '@include', { fg = preproc, italic = true })
        vim.api.nvim_set_hl(0, 'PreProc', { fg = preproc, italic = true })
        vim.api.nvim_set_hl(0, 'Define', { fg = preproc })
        vim.api.nvim_set_hl(0, 'Macro', { fg = preproc })
        vim.api.nvim_set_hl(0, 'Include', { fg = preproc, italic = true })

        -- =========================
        -- STRINGS, NUMBERS, COMMENTS
        -- =========================
        vim.api.nvim_set_hl(0, '@string', { fg = string })
        vim.api.nvim_set_hl(0, '@string.escape', { fg = '#e08080' })
        vim.api.nvim_set_hl(0, '@character', { fg = string })
        vim.api.nvim_set_hl(0, '@number', { fg = number })
        vim.api.nvim_set_hl(0, '@float', { fg = number })
        vim.api.nvim_set_hl(0, '@boolean', { fg = constant, bold = true })
        vim.api.nvim_set_hl(0, '@comment', { fg = comment, italic = true })

        -- =========================
        -- OPERATORS & PUNCTUATION
        -- =========================
        vim.api.nvim_set_hl(0, '@operator', { fg = '#c9d1d9' })
        vim.api.nvim_set_hl(0, '@punctuation', { fg = fg })
        vim.api.nvim_set_hl(0, '@punctuation.bracket', { fg = '#c9d1d9' })
        vim.api.nvim_set_hl(0, '@punctuation.delimiter', { fg = '#c9d1d9' })

        -- =========================
        -- NAMESPACE / CLASS ACCESS
        -- =========================
        vim.api.nvim_set_hl(0, '@namespace', { fg = type_col, italic = true })
        vim.api.nvim_set_hl(0, '@lsp.type.namespace', { fg = type_col })

        -- =========================
        -- DIAGNOSTICS
        -- =========================
        vim.api.nvim_set_hl(0, 'DiagnosticError', { fg = '#e05252' })
        vim.api.nvim_set_hl(0, 'DiagnosticWarn', { fg = '#d4a843' })
        vim.api.nvim_set_hl(0, 'DiagnosticInfo', { fg = '#00979c' })
        vim.api.nvim_set_hl(0, 'DiagnosticHint', { fg = '#5a6a7a' })

        -- =========================
        -- UNUSED
        -- =========================
        vim.api.nvim_set_hl(0, '@lsp.mod.unused', {
            fg = dim,
            italic = true,
            strikethrough = true,
        })

        -- =========================
        -- TABS (Arduino default: 2 spaces)
        -- =========================
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.expandtab = true
        vim.opt_local.autoindent = true
        vim.opt_local.smartindent = true
        vim.opt_local.cindent = true
    end,
})
