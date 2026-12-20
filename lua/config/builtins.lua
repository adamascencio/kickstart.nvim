-- Neovim 0.12/0.13 built-in features and bundled optional packages

-- New messages & cmdline UI (no "Press ENTER" prompts, live cmdline highlighting, scrollable pager)
-- See `:help ui2`
require('vim._core.ui2').enable {}

-- Bundled optional packages (`$VIMRUNTIME/pack/dist/opt/`)
vim.cmd.packadd 'nvim.undotree' -- :Undotree visual undo history
vim.cmd.packadd 'nvim.difftool' -- :DiffTool directory & file diff
vim.cmd.packadd 'cfilter' -- :Cfilter / :Lfilter for quickfix & loclist
vim.cmd.packadd 'nohlsearch' -- Auto-clear search highlight on CursorHold / InsertEnter
