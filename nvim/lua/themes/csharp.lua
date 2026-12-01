vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client.name == 'roslyn' then
            vim.bo[args.buf].indentexpr = ''
        end
    end,
})
vim.api.nvim_create_autocmd('BufEnter', {
    pattern = '*.cs',
    callback = function()
        -- =========================
        -- BASE
        -- =========================
        local fg = '#d6deeb'

        local keyword = '#c792ea'
        local type_col = '#82aaff' -- CLASS / TYPE / STATIC ACCESS
        local member = '#89ddff' -- object.member highlight (wichtig)
        local func = '#21c7a8'
        local method = '#4fd1c5'
        local string = '#86efac'
        local number = '#f78c6c'
        local comment = '#637777'

        local namespace = '#7fdbca'
        local dim = '#4b5563'

        -- =========================
        -- UI
        -- =========================
        vim.api.nvim_set_hl(0, 'LineNr', { fg = dim })

        vim.api.nvim_set_hl(0, '@lsp.type.controlKeyword.cs', {
            fg = keyword,
            bold = true,
        })
        vim.api.nvim_set_hl(0, '@lsp.type.recordClass.cs', {
            fg = type_col,
            bold = true,
        })
        -- =========================
        -- TYPES (Class / Struct / Interface / static access)
        -- =========================
        vim.api.nvim_set_hl(0, '@type', { fg = type_col })
        vim.api.nvim_set_hl(0, '@type.cs', { fg = type_col, bold = true })
        vim.api.nvim_set_hl(0, '@lsp.type.class', { fg = type_col })
        vim.api.nvim_set_hl(0, '@lsp.type.interface', { fg = type_col, italic = true })
        vim.api.nvim_set_hl(0, '@constructor.cs', { fg = type_col })

        -- =========================
        -- VARIABLES (ALWAYS WHITE)
        -- =========================
        vim.api.nvim_set_hl(0, '@variable', { fg = fg })
        vim.api.nvim_set_hl(0, '@variable.builtin', { fg = fg })

        -- IMPORTANT: variable name stays white
        vim.api.nvim_set_hl(0, '@lsp.type.parameter', { fg = fg })

        -- =========================
        -- MEMBER ACCESS (lobby.players etc.)
        -- =========================
        vim.api.nvim_set_hl(0, '@variable.member', { fg = member })
        vim.api.nvim_set_hl(0, '@property', { fg = member })
        vim.api.nvim_set_hl(0, '@field', { fg = member })
        vim.api.nvim_set_hl(0, '@lsp.type.property', { fg = member })

        -- =========================
        -- FUNCTIONS / METHODS
        -- =========================
        vim.api.nvim_set_hl(0, '@function', { fg = func })
        vim.api.nvim_set_hl(0, '@function.call', { fg = method })
        vim.api.nvim_set_hl(0, '@method', { fg = method })
        vim.api.nvim_set_hl(0, '@lsp.type.function', { fg = func })
        vim.api.nvim_set_hl(0, '@lsp.type.method', { fg = method })

        -- =========================
        -- OTHER SYNTAX
        -- =========================
        vim.api.nvim_set_hl(0, '@keyword', { fg = keyword, italic = true })
        vim.api.nvim_set_hl(0, '@keyword.control', { fg = keyword, bold = true })

        vim.api.nvim_set_hl(0, '@namespace', { fg = namespace, italic = true })
        vim.api.nvim_set_hl(0, '@string', { fg = string })
        vim.api.nvim_set_hl(0, '@number', { fg = number })
        vim.api.nvim_set_hl(0, '@comment', { fg = comment, italic = true })

        -- =========================
        -- STATIC / CLASS ACCESS (Class.Value)
        -- =========================
        vim.api.nvim_set_hl(0, '@lsp.type.namespace', { fg = type_col })
        vim.api.nvim_set_hl(0, '@lsp.type.typeParameter', { fg = type_col })

        -- =========================
        -- UNUSED
        -- =========================
        vim.api.nvim_set_hl(0, '@lsp.mod.unused', {
            fg = dim,
            italic = true,
            strikethrough = true,
        })

        -- =========================
        -- TABS (unchanged)
        -- =========================
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.expandtab = false
        vim.opt_local.autoindent = true
        vim.opt_local.smartindent = false
        vim.opt_local.cindent = true
    end,
})
