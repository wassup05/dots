vim.api.nvim_create_user_command('Co', function ()
    vim.cmd('e ~/.config/nvim/init.lua')
end, {})

vim.cmd("colorscheme habamax")
vim.o.guicursor = "a:block"
vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE" })

-- Options
vim.o.number = true
vim.o.relativenumber = true

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.autoindent = true
vim.o.smartindent = true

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

vim.o.pumblend = 0
vim.o.winblend = 0

vim.o.wildmenu = true
vim.o.wildmode = "noselect:full"
vim.o.wildoptions = "pum,fuzzy"

vim.api.nvim_create_autocmd({ "CmdlineChanged" }, {
    pattern = { ":" },
    callback = function()
        vim.fn.wildtrigger()
    end,
})

vim.o.completeopt = "menu,noinsert,fuzzy"

local k = vim.keymap.set

-- Set <Space> as the leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

k('n', '<C-,>', '<CMD>Lexplore<CR>')

k('n', '<Leader>nh', ':nohlsearch<CR>')

k("n", "<C-h>", "<C-w>h")
k("n", "<C-j>", "<C-w>j")
k("n", "<C-k>", "<C-w>k")
k("n", "<C-l>", "<C-w>l")

k("n", "<C-d>", "<C-d>zz")
k("n", "<C-u>", "<C-u>zz")

k("t", "<Esc><Esc>", "<C-\\><C-n>")

k('n', '<C-t>n', ':tabnew<CR>')
k('n', '<C-t><Tab>', ':tabNext<CR>')
k('n', '<C-t><S-Tab>', ':tabprevious<CR>')
k('n', '<C-t><C-c>', ':tabclose<CR>')

-- I don't wanna have a plugin for this.
k("i", "(", "()<left>")
k("i", "[", "[]<left>")
k("i", "{", "{}<left>")
k("i", '"', '""<left>')
k("i", "'", "''<left>")
k("i", "`", "``<left>")

k("i", "<C-Space>", "<C-x><C-o>")

vim.opt.path:append("**")

if vim.fn.executable("fd") then
    vim.o.findfunc = function(arg, completion)
        if arg ~= ""then
            if completion then
                local cmd = "fd --hidden --follow --max-results 30 "
                return vim.fn.systemlist(cmd .. vim.fs.basename(arg))
            else
                if vim.fn.exists(arg) then
                    return {arg}
                else
                    return {}
                end
            end
        else
            return {}
        end
    end
end

k("n", "<leader>f", ":sfind! ")

if vim.fn.executable("rg") then
    vim.o.grepprg = "rg --hidden --smart-case --vimgrep"
end

k("n", "<leader>q", ":cwindow<CR>")
k("n", "<leader>/", ":silent grep! ")

vim.api.nvim_create_autocmd("QuickFixCmdPost", {
  pattern = "grep",
  command = "cwindow",
})

-- vim.o.previewpopup = "height:15,width:80"

vim.api.nvim_create_autocmd("FileType", {
    pattern = "qf",
    callback = function(ev)
        vim.keymap.set("n", "<Tab>", function()
            local idx = vim.fn.line(".")
            local item = vim.fn.getqflist()[idx]

            if not item or item.bufnr == 0 then return end

            vim.fn.setqflist({}, "a", { idx = idx })
            vim.cmd("pedit +" .. item.lnum .. " " .. vim.fn.fnameescape(vim.api.nvim_buf_get_name(item.bufnr)))
            vim.cmd("wincmd P")

            vim.bo.buflisted = false

            vim.keymap.set("n", "<Esc>", "<Cmd>pclose<CR><Cmd>copen<CR>", { buffer = true, silent = true })
            vim.keymap.set("n", "<Tab>", "<Cmd>pclose<CR><Cmd>copen<CR>", { buffer = true, silent = true })
        end, { buffer = ev.buf, silent = true })
    end,
})

local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')

k("n", "<C-c>", function ()
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end)

vim.diagnostic.config({
    virtual_text = true
})

local function jump_diagnostic(count)
    vim.diagnostic.jump({
        count = count,
        on_jump = function()
            vim.diagnostic.open_float({
                focusable = true,
            })
        end,
    })
end

k("n", "]d", function() jump_diagnostic(1) end)
k("n", "[d", function() jump_diagnostic(-1) end)

local servers = {"lua_ls", "clang"}
vim.lsp.enable(servers)
