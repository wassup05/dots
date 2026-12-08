vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-telescope/telescope-ui-select.nvim"
})

require("telescope").setup({
  extensions = {
    ["ui-select"] = {
      require("telescope.themes").get_dropdown {
        -- even more opts
      }

      -- pseudo code / specification for writing custom displays, like the one
      -- for "codeactions"
      -- specific_opts = {
      --   [kind] = {
      --     make_indexed = function(items) -> indexed_items, width,
      --     make_displayer = function(widths) -> displayer
      --     make_display = function(displayer) -> function(e)
      --     make_ordinal = function(e) -> string
      --   },
      --   -- for example to disable the custom builtin "codeactions" display
      --      do the following
      --   codeactions = false,
      -- }
    }
  }
})

-- To get ui-select loaded and working with telescope, you need to call
-- load_extension, somewhere after setup function:
require("telescope").load_extension("ui-select")

vim.keymap.set("n", "<leader>t", ":Telescope<CR>")

vim.keymap.set("n", "<leader>ff", ":Telescope find_files hidden=true<CR>")
-- vim.keymap.set("n", "<leader>fa", ":Telescope find_files hidden=true<CR>")

vim.keymap.set("n", "<leader>bf", ":Telescope buffers<CR>")
vim.keymap.set("n", "<leader>fb", ":Telescope current_buffer_fuzzy_find<CR>")

vim.keymap.set("n", "<leader>fs", ":Telescope live_grep hidden=true<CR>")

vim.keymap.set("n", "<leader>fc", ":Telescope colorscheme enable_preview=true<CR>")

vim.keymap.set("n", "<leader>fm", ":Telescope man_pages<CR>")
vim.keymap.set("n", "<leader>fvo", ":Telescope vim_options<CR>")

vim.keymap.set("n", "<leader>fd", ":Telescope diagnostics<CR>")
vim.keymap.set("n", "gd", ":Telescope lsp_definitions<CR>")
