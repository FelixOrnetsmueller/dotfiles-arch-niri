local html_highlights = vim.api.nvim_create_namespace('html_industry_colors')

-- A familiar editor palette: blue tags, light-blue attributes, orange values,
-- and green comments. Keep these overrides local to windows showing HTML.
local html_colors = {
    ['@tag'] = { fg = '#569CD6' },
    ['@tag.builtin'] = { fg = '#4EC9B0' },
    ['@tag.attribute'] = { fg = '#9CDCFE' },
    ['@tag.delimiter'] = { fg = '#D4D4D4' },
    ['@string'] = { fg = '#CE9178' },
    ['@comment'] = { fg = '#6A9955', italic = true },
    ['@constant'] = { fg = '#C586C0' },
    ['@boolean'] = { fg = '#569CD6' },

    -- Built-in Vim syntax groups, for setups without Tree-sitter HTML captures.
    htmlTag = { fg = '#D4D4D4' },
    htmlTagName = { fg = '#569CD6' },
    htmlSpecialTagName = { fg = '#4EC9B0' },
    htmlArg = { fg = '#9CDCFE' },
    htmlString = { fg = '#CE9178' },
    htmlValue = { fg = '#CE9178' },
    htmlComment = { fg = '#6A9955', italic = true },
    htmlDoctype = { fg = '#C586C0' },
}

for group, style in pairs(html_colors) do
    vim.api.nvim_set_hl(html_highlights, group, style)
end

local function apply_html_highlights()
    local win = vim.api.nvim_get_current_win()
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].filetype == 'html' then
        vim.api.nvim_win_set_hl_ns(win, html_highlights)
    else
        vim.api.nvim_win_set_hl_ns(win, 0)
    end
end

vim.api.nvim_create_autocmd({ 'FileType', 'WinEnter', 'BufWinEnter' }, {
    callback = apply_html_highlights,
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = 'html',
    callback = function()
        -- Use Neovim's HTML-aware indentation so opening and closing tags
        -- adjust indentation when starting a new line.
        vim.cmd('runtime! indent/html.vim')

        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.expandtab = true
        vim.opt_local.autoindent = true
        vim.opt_local.smartindent = false
        vim.opt_local.cindent = false
    end,
})
