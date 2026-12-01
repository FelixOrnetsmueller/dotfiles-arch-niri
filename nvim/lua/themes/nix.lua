vim.api.nvim_create_autocmd('BufEnter', {
    pattern = { '*.nix' },
    callback = function()

        -- =========================
        -- ❄️ NIX PALETTE
        -- =========================
        local white       = '#f8fafc'
        local fg          = '#e5e7eb'
        local muted       = '#94a3b8'
        local gray        = '#64748b'

        local dark_blue   = '#2563eb'
        local nix_blue    = '#5277c3'

        local cyan        = '#22d3ee'

        local violet      = '#c084fc'
        local purple      = '#9333ea'
        local magenta     = '#d946ef'

        local green       = '#4ade80'
        local yellow      = '#facc15'
        local orange      = '#fb923c'
        local red         = '#fb7185'

        local soft_bg     = '#141621'
        local soft_bg2    = '#1b1e2b'


        -- =========================
        -- 🧱 UI
        -- =========================
        vim.api.nvim_set_hl(0, 'Visual', {
            bg = soft_bg2
        })


        -- =========================
        -- ❄️ NIX TREE-SITTER
        -- =========================

        -- variables
        vim.api.nvim_set_hl(0, '@variable', {
            fg = white
        })

        vim.api.nvim_set_hl(0, '@variable.builtin', {
            fg = violet,
            bold = true
        })

        vim.api.nvim_set_hl(0, '@variable.parameter', {
            fg = muted
        })


        -- attributes
        vim.api.nvim_set_hl(0, '@field', {
            fg = cyan
        })

        vim.api.nvim_set_hl(0, '@property', {
            fg = cyan
        })


        -- constants
        vim.api.nvim_set_hl(0, '@constant', {
            fg = yellow
        })

        vim.api.nvim_set_hl(0, '@constant.builtin', {
            fg = orange,
            bold = true
        })


        -- types / modules
        vim.api.nvim_set_hl(0, '@type', {
            fg = purple
        })

        vim.api.nvim_set_hl(0, '@type.builtin', {
            fg = violet
        })

        vim.api.nvim_set_hl(0, '@namespace', {
            fg = dark_blue,
            bold = true
        })


        -- functions
        vim.api.nvim_set_hl(0, '@function', {
            fg = magenta,
            bold = true
        })

        vim.api.nvim_set_hl(0, '@function.call', {
            fg = violet
        })

        vim.api.nvim_set_hl(0, '@constructor', {
            fg = purple
        })


        -- keywords
        vim.api.nvim_set_hl(0, '@keyword', {
            fg = purple,
            italic = true
        })

        vim.api.nvim_set_hl(0, '@keyword.operator', {
            fg = cyan
        })


        -- strings
        vim.api.nvim_set_hl(0, '@string', {
            fg = green
        })

        vim.api.nvim_set_hl(0, '@string.special', {
            fg = cyan
        })


        -- numbers
        vim.api.nvim_set_hl(0, '@number', {
            fg = yellow
        })

        vim.api.nvim_set_hl(0, '@boolean', {
            fg = orange,
            bold = true
        })


        -- comments
        vim.api.nvim_set_hl(0, '@comment', {
            fg = gray,
            italic = true
        })


        -- operators
        vim.api.nvim_set_hl(0, '@operator', {
            fg = violet
        })


        -- punctuation
        vim.api.nvim_set_hl(0, '@punctuation.bracket', {
            fg = muted
        })

        vim.api.nvim_set_hl(0, '@punctuation.delimiter', {
            fg = gray
        })


        -- labels
        vim.api.nvim_set_hl(0, '@label', {
            fg = cyan
        })


        -- text
        vim.api.nvim_set_hl(0, '@text', {
            fg = fg
        })

        vim.api.nvim_set_hl(0, '@text.literal', {
            fg = green
        })


        -- =========================
        -- 📐 INDENTATION
        -- =========================

        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.expandtab = false

    end,
})
