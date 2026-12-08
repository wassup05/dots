local k = vim.keymap.set

-- Set <Space> as the leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set('n', '-', '<CMD>Explore<CR>')

k('n', '<Leader>nh', ':nohlsearch<CR>')

k("n", "<C-h>", "<C-w>h")
k("n", "<C-j>", "<C-w>j")
k("n", "<C-k>", "<C-w>k")
k("n", "<C-l>", "<C-w>l")

k("t", "<Esc><Esc>", "<C-\\><C-n>")

k('n', '<Tab>', ':tabNext<CR>')
k('n', '<S-Tab>', ':tabprevious<CR>')
-- k('n', '<leader>tc', ':tabclose<CR>')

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

local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')

k("n", "<C-c>", function ()
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end)
