local spectre = require('spectre')

vim.keymap.set('n', '<leader>rr', function()
    spectre.toggle()
end, { desc = 'Replace: Spectre' })

vim.keymap.set('n', '<leader>rw', function()
    spectre.open_visual({ select_word = true })
end, { desc = 'Replace: Current Word (Project)' })

vim.keymap.set('v', '<leader>rs', function()
    spectre.open_visual()
end, { desc = 'Replace: Selection' })

vim.keymap.set('n', '<leader>rf', function()
    spectre.open_file_search({ select_word = true })
end, { desc = 'Replace: Current File' })
