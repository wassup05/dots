local k = vim.keymap.set

-- Set <Space> as the leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set('n', '-', '<CMD>Explore<CR>')

k('n', '<Leader>nh', ':set invhlsearch<CR>')

k("n", "<C-h>", "<C-w>h")
k("n", "<C-j>", "<C-w>j")
k("n", "<C-k>", "<C-w>k")
k("n", "<C-l>", "<C-w>l")

k("t", "<Esc><Esc>", "<C-\\><C-n>")

k('n', '<Tab>', ':bn<CR>')
k('n', '<S-Tab>', ':bp<CR>')

k('n', '<leader>tn', ':tabNext<CR>')
k('n', '<leader>tp', ':tabprevious<CR>')
k('n', '<leader>tc', ':tabclose<CR>')

-- I don't wanna have a plugin for this.
k("i", "(", "()<left>")
k("i", "[", "[]<left>")
k("i", "{", "{}<left>")
k("i", '"', '""<left>')
k("i", "'", "''<left>")
k("i", "`", "``<left>")

k("n", "]d", function()
    vim.diagnostic.jump({ count = 1, float = true })
end)
k("n", "[d", function()
    vim.diagnostic.jump({ count = -1, float = true })
end)
