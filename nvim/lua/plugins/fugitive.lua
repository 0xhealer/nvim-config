-- vim-fugitive: Git from inside Neovim.

require('packinstall').add {
  'https://github.com/tpope/vim-fugitive',
}

vim.keymap.set('n', '<leader>gs', vim.cmd.Git, { desc = 'Git status (fugitive)' })
vim.keymap.set('n', '<leader>gP', '<cmd>Git push<CR>', { desc = 'Git push' })
vim.keymap.set('n', '<leader>gp', '<cmd>Git pull --rebase<CR>', { desc = 'Git pull --rebase' })
