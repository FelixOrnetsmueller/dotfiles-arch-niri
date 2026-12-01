return {
    'folke/noice.nvim',
    event = 'VeryLazy',
    dependencies = {
        'MunifTanjim/nui.nvim',
        'rcarriga/nvim-notify',
    },
    config = function()
        require('noice').setup({
            -- 🔕 Notifications ausschalten (wichtig!)
            notify = {
                enabled = false,
            },

            -- optional: Commandline UI behalten
            messages = {
                enabled = true,
            },
        })
    end,
}
