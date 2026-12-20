-- Basic autocommands
-- See `:help lua-guide-autocommands`

-- Highlight when yanking or putting text
-- See `:help vim.hl.hl_op()`
vim.api.nvim_create_autocmd({ 'TextYankPost', 'TextPutPost' }, {
  desc = 'Highlight when yanking or putting text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})
