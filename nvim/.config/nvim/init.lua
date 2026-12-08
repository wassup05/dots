require("options")
require("keymaps")
require("autocommands")
require("lsp")

vim.cmd("colorscheme catppuccin")

vim.api.nvim_create_user_command('Co', function ()
    vim.cmd('e ~/.config/nvim/init.lua')
end, {})
