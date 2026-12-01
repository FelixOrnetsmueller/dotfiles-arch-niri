vim.api.nvim_create_autocmd('BufEnter', {
    pattern = { '*.css', '*.scss', '*.razor.scss' },
    callback = function()
        -- =========================
        -- BASE (dark blue like C# theme)
        -- =========================
        local fg = '#d6deeb'

        -- =========================
        -- SYNTAX COLORS
        -- =========================
        local selector = '#f78c6c' -- classes / ids
        local property = '#ffd166' -- css properties
        local value = '#c3e88d' -- values (strings, numbers, constants)
        local keyword = '#f07178' -- @media etc
        local comment = '#637777'

        local function_col = '#82aaff'
        local dim_accent = '#858585'

        -- =========================
        -- UI
        -- =========================
        -- =========================
        -- SELECTORS
        -- =========================
        vim.api.nvim_set_hl(0, '@selector', { fg = selector })
        vim.api.nvim_set_hl(0, '@tag', { fg = selector })
        vim.api.nvim_set_hl(0, '@variable', { fg = selector })
        vim.api.nvim_set_hl(0, '@variable.member', { fg = selector })
        vim.api.nvim_set_hl(0, '@punctuation.special', { fg = selector })

        vim.api.nvim_set_hl(0, '@lsp.type.class', { fg = selector })

        -- =========================
        -- PROPERTIES
        -- =========================
        vim.api.nvim_set_hl(0, '@property', { fg = property })
        vim.api.nvim_set_hl(0, '@field', { fg = property })
        vim.api.nvim_set_hl(0, '@lsp.type.property', { fg = property })

        -- =========================
        -- VALUES (strings + numbers unified)
        -- =========================
        vim.api.nvim_set_hl(0, '@string', { fg = value })
        vim.api.nvim_set_hl(0, '@number', { fg = value }) -- 🔥 numbers = values
        vim.api.nvim_set_hl(0, '@constant', { fg = value })
        vim.api.nvim_set_hl(0, '@boolean', { fg = value })

        -- =========================
        -- FUNCTIONS (SCSS)
        -- =========================
        vim.api.nvim_set_hl(0, '@function', { fg = function_col })
        vim.api.nvim_set_hl(0, '@function.call', { fg = function_col })

        -- =========================
        -- KEYWORDS (@media, @import)
        -- =========================
        vim.api.nvim_set_hl(0, '@keyword', { fg = keyword, italic = true })
        vim.api.nvim_set_hl(0, '@keyword.at-rule', { fg = keyword, bold = true })

        -- =========================
        -- COMMENTS
        -- =========================
        vim.api.nvim_set_hl(0, '@comment', { fg = comment, italic = true })

        -- =========================
        -- UNUSED
        -- =========================
        vim.api.nvim_set_hl(0, '@lsp.mod.unused', {
            fg = dim_accent,
            italic = true,
            strikethrough = true,
        })

        -- =========================
        -- INDENT SETTINGS
        -- =========================
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.expandtab = true
        vim.opt_local.autoindent = true
        vim.opt_local.smartindent = true
    end,
})
