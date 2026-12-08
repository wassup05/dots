vim.pack.add({
    'https://github.com/saghen/blink.lib',
    'https://github.com/saghen/blink.cmp',
    'https://github.com/rafamadriz/friendly-snippets',
})

local cmp = require('blink.cmp')

cmp.build():pwait()

cmp.setup({
    keymap = {
        -- preset = "default",
        ['<CR>'] = { 'select_and_accept', 'fallback' },
    },
    signature = {
        enabled = true,
        window = {
            show_documentation = true,
        },
    },
    completion = { documentation = { auto_show = true } },
    sources = {
        default = { "lsp", "path", "snippets", "buffer" },
    },
})
