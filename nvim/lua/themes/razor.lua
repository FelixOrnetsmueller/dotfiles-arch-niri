vim.api.nvim_create_autocmd('BufEnter', {
    pattern = '*.razor',
    callback = function()
        -- =========================
        -- 🌅 PALETTE (warm + soft + varied)
        -- =========================
        local fg = '#e5e7eb'
        local muted = '#9ca3af'

        -- warm spectrum (not too red)
        local peach = '#fca5a5'
        local coral = '#fb7185'
        local rose = '#fda4af'
        local salmon = '#fdba74'
        local amber = '#fbbf24'
        local gold = '#f59e0b'
        local sand = '#fde68a'

        local lavender = '#c4b5fd'
        local sky = '#93c5fd'
        local mint = '#6ee7b7'

        -- subtle UI contrast (NOT background override)
        local soft_bg = '#1a1b22'
        local soft_bg2 = '#20222b'

        -- =========================
        -- 🧱 UI (DO NOT TOUCH GLOBAL BG)
        -- =========================

        vim.api.nvim_set_hl(0, 'Visual', { bg = soft_bg2 })

        -- =========================
        -- 🧠 RAZOR CORE (@ syntax)
        -- =========================
        vim.api.nvim_set_hl(0, '@keyword', { fg = lavender, italic = true })
        vim.api.nvim_set_hl(0, '@keyword.cs', { fg = lavender, italic = true })

        vim.api.nvim_set_hl(0, '@operator', { fg = rose })

        vim.api.nvim_set_hl(0, '@string', { fg = sand })
        vim.api.nvim_set_hl(0, '@number', { fg = gold })

        vim.api.nvim_set_hl(0, '@comment', { fg = muted, italic = true })

        vim.api.nvim_set_hl(0, '@variable', { fg = fg })
        vim.api.nvim_set_hl(0, '@property', { fg = sky })

        vim.api.nvim_set_hl(0, '@function', { fg = coral, bold = true })
        vim.api.nvim_set_hl(0, '@method', { fg = coral, bold = true })

        vim.api.nvim_set_hl(0, '@type', { fg = peach, bold = true })

        -- =========================
        -- 🌐 HTML (UI layer)
        -- =========================
        vim.api.nvim_set_hl(0, '@tag', { fg = coral })
        vim.api.nvim_set_hl(0, '@tag.attribute', { fg = sky })
        vim.api.nvim_set_hl(0, '@tag.delimiter', { fg = muted })

        -- =========================
        -- ⚙️ C# (backend layer)
        -- =========================
        vim.api.nvim_set_hl(0, '@type.cs', { fg = '#a78bfa', bold = true }) -- lavender purple
        vim.api.nvim_set_hl(0, '@method.cs', { fg = coral, bold = true })
        vim.api.nvim_set_hl(0, '@variable.cs', { fg = fg })
        vim.api.nvim_set_hl(0, '@property.cs', { fg = sky })

        -- =========================
        -- ⚡ RAZOR SPECIFIC
        -- =========================
        vim.api.nvim_set_hl(0, 'PreProc', { fg = lavender })
        vim.api.nvim_set_hl(0, 'Statement', { fg = peach })
        vim.api.nvim_set_hl(0, 'Conditional', { fg = coral })

        -- =========================
        -- 🪄 UI COMPLETIONS
        -- =========================
        vim.api.nvim_set_hl(0, 'Pmenu', { fg = fg, bg = soft_bg })
        vim.api.nvim_set_hl(0, 'PmenuSel', { fg = '#0b0f1a', bg = amber })

        vim.api.nvim_set_hl(0, 'Search', { fg = '#0b0f1a', bg = gold })
        vim.api.nvim_set_hl(0, 'IncSearch', { fg = '#0b0f1a', bg = coral })
    end,
})
