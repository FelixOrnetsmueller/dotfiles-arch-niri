vim.api.nvim_create_autocmd('BufEnter', {
    pattern = '*.py',
    callback = function()
        ----------------------------
        -- BASE
        ----------------------------
        local fg = '#d4d4d4'

        local keyword = '#C586C0'
        local class_col = '#4EC9B0'
        local function_col = '#DCDCAA'
        local builtin = '#4FC1FF'
        local string = '#CE9178'
        local number = '#B5CEA8'
        local comment = '#6A9955'
        local property = '#9CDCFE'
        local decorator = '#DCDCAA'
        local dim = '#858585'

        ----------------------------
        -- UI
        ----------------------------
        vim.api.nvim_set_hl(0, 'LineNr', { fg = dim })

        ----------------------------
        -- VARIABLES
        ----------------------------
        vim.api.nvim_set_hl(0, '@variable', { fg = fg })
        vim.api.nvim_set_hl(0, '@variable.python', { fg = fg })
        vim.api.nvim_set_hl(0, '@variable.parameter', { fg = fg })
        vim.api.nvim_set_hl(0, '@lsp.type.parameter', { fg = fg })

        ----------------------------
        -- BUILTINS
        ----------------------------
        vim.api.nvim_set_hl(0, '@variable.builtin', { fg = builtin })
        vim.api.nvim_set_hl(0, '@function.builtin', { fg = builtin })

        ----------------------------
        -- FUNCTIONS
        ----------------------------
        vim.api.nvim_set_hl(0, '@function', { fg = function_col })
        vim.api.nvim_set_hl(0, '@function.call', { fg = function_col })
        vim.api.nvim_set_hl(0, '@method', { fg = function_col })
        vim.api.nvim_set_hl(0, '@method.call', { fg = function_col })

        vim.api.nvim_set_hl(0, '@lsp.type.function', { fg = function_col })
        vim.api.nvim_set_hl(0, '@lsp.type.method', { fg = function_col })

        ----------------------------
        -- CLASS
        ----------------------------
        vim.api.nvim_set_hl(0, '@type', { fg = class_col })
        vim.api.nvim_set_hl(0, '@type.python', { fg = class_col, bold = true })
        vim.api.nvim_set_hl(0, '@constructor', { fg = class_col })

        vim.api.nvim_set_hl(0, '@lsp.type.class', {
            fg = class_col,
            bold = true,
        })

        ----------------------------
        -- MEMBERS
        ----------------------------
        vim.api.nvim_set_hl(0, '@property', { fg = property })
        vim.api.nvim_set_hl(0, '@field', { fg = property })
        vim.api.nvim_set_hl(0, '@variable.member', { fg = property })
        vim.api.nvim_set_hl(0, '@lsp.type.property', { fg = property })

        ----------------------------
        -- KEYWORDS
        ----------------------------
        vim.api.nvim_set_hl(0, '@keyword', {
            fg = keyword,
            italic = true,
        })

        vim.api.nvim_set_hl(0, '@keyword.function', {
            fg = keyword,
            bold = true,
        })

        vim.api.nvim_set_hl(0, '@keyword.return', {
            fg = keyword,
            bold = true,
        })

        vim.api.nvim_set_hl(0, '@keyword.conditional', {
            fg = keyword,
        })

        vim.api.nvim_set_hl(0, '@keyword.repeat', {
            fg = keyword,
        })

        vim.api.nvim_set_hl(0, '@keyword.import', {
            fg = keyword,
        })

        ----------------------------
        -- DECORATORS
        ----------------------------
        vim.api.nvim_set_hl(0, '@attribute', {
            fg = decorator,
        })

        ----------------------------
        -- STRINGS / NUMBERS
        ----------------------------
        vim.api.nvim_set_hl(0, '@string', { fg = string })
        vim.api.nvim_set_hl(0, '@string.escape', { fg = number })
        vim.api.nvim_set_hl(0, '@number', { fg = number })
        vim.api.nvim_set_hl(0, '@float', { fg = number })
        vim.api.nvim_set_hl(0, '@boolean', { fg = number })

        ----------------------------
        -- COMMENTS
        ----------------------------
        vim.api.nvim_set_hl(0, '@comment', {
            fg = comment,
            italic = true,
        })

        ----------------------------
        -- OPERATORS
        ----------------------------
        vim.api.nvim_set_hl(0, '@operator', { fg = fg })
        vim.api.nvim_set_hl(0, '@punctuation', { fg = fg })

        ----------------------------
        -- UNUSED
        ----------------------------
        vim.api.nvim_set_hl(0, '@lsp.mod.unused', {
            fg = dim,
            italic = true,
            strikethrough = true,
        })

        ----------------------------
        -- INDENTATION
        ----------------------------
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.expandtab = true
        vim.opt_local.autoindent = true
        vim.opt_local.smartindent = true
    end,
})
