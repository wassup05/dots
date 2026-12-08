vim.pack.add(
    {
        "https://github.com/neogitorg/neogit",
        "https://github.com/lewis6991/gitsigns.nvim"
    }
)

require("neogit").setup()
require("gitsigns").setup()

vim.keymap.set("n", "<leader>gs", ":Gitsigns<CR>")
vim.keymap.set("n", "<leader>gg", ":Neogit<CR>")
