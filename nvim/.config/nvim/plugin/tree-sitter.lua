vim.pack.add({"https://github.com/nvim-treesitter/nvim-treesitter"})

local langs = {
    "c",
    "lua",
    "haskell",
}

require("nvim-treesitter").install(langs)
