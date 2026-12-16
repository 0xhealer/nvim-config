-- diffview.nvim: diff view and file history (<leader>gd, gD, gh, gH).

require('packinstall').add {
  'https://github.com/sindrets/diffview.nvim',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

try('diffview', function()
  require('diffview').setup {}
  map('n', '<leader>gd', '<cmd>DiffviewOpen<CR>', 'Diff view (working tree)')
  map('n', '<leader>gD', '<cmd>DiffviewClose<CR>', 'Close diff view')
  map('n', '<leader>gh', '<cmd>DiffviewFileHistory %<CR>', 'File history')
  map('n', '<leader>gH', '<cmd>DiffviewFileHistory<CR>', 'Repo history')
end)
