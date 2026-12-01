vim.filetype.add({
    extension = {
        razor = 'html',
    },
})

vim.filetype.add({
    extension = {
        razor = 'razor',
    },
    pattern = {
        ['.*%.razor'] = 'razor',
    },
})
