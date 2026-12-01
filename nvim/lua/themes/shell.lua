vim.api.nvim_create_autocmd('BufEnter', {
    pattern = { '*.sh', '*.zsh', '*.bash' },
    callback = function()
        -- =========================
        -- 🌌 PALETTE (cool blue / purple minimal)
        -- =========================
        local fg = '#e5e7eb'
        local muted = '#94a3b8'

        -- core spectrum (blue → violet)
        local blue = '#60a5fa'
        local sky = '#38bdf8'
        local cyan = '#22d3ee'

        local violet = '#a78bfa'
        local lavender = '#c4b5fd'
        local purple = '#8b5cf6'

        local indigo = '#6366f1'

        -- accents (soft, not loud)
        local green = '#34d399'
        local yellow = '#fbbf24'
        local red = '#fb7185'

        -- subtle UI contrast
        local soft_bg = '#141621'
        local soft_bg2 = '#1b1e2b'

        -- =========================
        -- 🧱 UI (minimal interference)
        -- =========================
        vim.api.nvim_set_hl(0, 'Visual', { bg = soft_bg2 })

        -- =========================
        -- 🧠 CORE SHELL SYNTAX (tree-sitter)
        -- =========================
        vim.api.nvim_set_hl(0, '@keyword', { fg = violet, italic = true })
        vim.api.nvim_set_hl(0, '@keyword.function', { fg = purple, italic = true })

        vim.api.nvim_set_hl(0, '@string', { fg = green })
        vim.api.nvim_set_hl(0, '@string.escape', { fg = cyan })

        vim.api.nvim_set_hl(0, '@number', { fg = yellow })

        vim.api.nvim_set_hl(0, '@comment', { fg = muted, italic = true })

        vim.api.nvim_set_hl(0, '@variable', { fg = fg })
        vim.api.nvim_set_hl(0, '@variable.builtin', { fg = lavender })

        vim.api.nvim_set_hl(0, '@operator', { fg = sky })

        vim.api.nvim_set_hl(0, '@punctuation.delimiter', { fg = muted })
        vim.api.nvim_set_hl(0, '@punctuation.bracket', { fg = muted })

        -- functions / commands
        vim.api.nvim_set_hl(0, '@function', { fg = blue, bold = true })
        vim.api.nvim_set_hl(0, '@function.call', { fg = sky })

        vim.api.nvim_set_hl(0, '@builtin', { fg = indigo, bold = true })

        -- paths / env
        vim.api.nvim_set_hl(0, '@string.special.path', { fg = cyan })
        vim.api.nvim_set_hl(0, '@string.special.symbol', { fg = lavender })

        -- =========================
        -- ⚙️ SHELL STRUCTURE
        -- =========================
        vim.api.nvim_set_hl(0, 'Conditional', { fg = violet })
        vim.api.nvim_set_hl(0, 'Repeat', { fg = purple })

        vim.api.nvim_set_hl(0, 'Statement', { fg = blue })
        vim.api.nvim_set_hl(0, 'PreProc', { fg = lavender })

        -- =========================
        -- 🪄 UI (menus / search)
        -- =========================
        vim.api.nvim_set_hl(0, 'Pmenu', { fg = fg, bg = soft_bg })
        vim.api.nvim_set_hl(0, 'PmenuSel', { fg = '#0b0f1a', bg = violet })

        vim.api.nvim_set_hl(0, 'Search', { fg = '#0b0f1a', bg = blue })
        vim.api.nvim_set_hl(0, 'IncSearch', { fg = '#0b0f1a', bg = sky })
    end,
})
