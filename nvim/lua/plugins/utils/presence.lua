return {
    "andweeb/presence.nvim",
    config = function()
        require("presence").setup({
            editing_text = "Editing",
            reading_text = "Reading",
            file_explorer_text = "Browsing files",
            workspace_text = "Using Neovim",
            enable_line_number = false,
            buttons = false,
            show_time = true,
        })
    end,
}
