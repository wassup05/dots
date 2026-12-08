vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Hightlight selection on yank',
  callback = function()
    vim.hl.on_yank()
  end,
})
