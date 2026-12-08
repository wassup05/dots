vim.o.number = true
vim.o.relativenumber = true

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.autoindent = true

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = true
vim.o.incsearch = true

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.clipboard = "unnamedplus"

-- Clean up the UI
vim.g.netrw_banner = 0         -- Hide the giant top help banner (toggle with 'I')
vim.g.netrw_liststyle = 3      -- Tree view (0 = thin, 1 = long, 3 = tree)
vim.g.netrw_browse_split = 0   -- Open files in the current window (like oil.nvim)
vim.g.netrw_altv = 1           -- Open vertical splits ('v') to the right
vim.g.netrw_winsize = 25       -- Set split width to 25% when using :Lex
