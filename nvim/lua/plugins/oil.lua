-- Oil: minimal file explorer.

require('packinstall').add {
  'https://github.com/stevearc/oil.nvim',
}

-- Minimal file explorer. See `:help oil`
require('oil').setup { columns = { 'icon' }, view_options = { show_hidden = true } }
vim.keymap.set('n', '-', '<cmd>Oil<CR>', { desc = 'Open parent directory' })
vim.keymap.set('n', 'sf', function()
  require('oil').open_float(nil, { preview = {} })
end, { desc = 'Oil float with preview' })

vim.keymap.set('n', '<leader>e', '<cmd>Oil<CR>', { desc = 'Explorer (parent directory)' })
vim.keymap.set('n', '<leader>E', function() require('oil').open_float(nil, { preview = {} }) end, { desc = 'Explorer (float)' })
