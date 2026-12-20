return {
  -- Detect tabstop and shiftwidth automatically
  'tpope/vim-sleuth',

  -- Highlight todo, notes, etc. in comments
  {
    'folke/todo-comments.nvim',
    event = 'VimEnter',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = { signs = false },
  },

  -- Collection of small independent modules
  {
    'nvim-mini/mini.nvim',
    config = function()
      require('mini.ai').setup { n_lines = 500 }

      local statusline = require 'mini.statusline'
      statusline.setup { use_icons = vim.g.have_nerd_font }

      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return '%2l:%-2v'
      end
    end,
  },

  -- Surround selections
  {
    'kylechui/nvim-surround',
    version = '^3.0.0',
    event = 'VeryLazy',
    config = function()
      require('nvim-surround').setup {}
    end,
  },

  -- Run current file
  {
    'adamascencio/executor.nvim',
    config = function()
      vim.keymap.set('n', '<leader>x', function()
        require('executor').run()
      end, { desc = 'Run current file' })
    end,
  },
}
