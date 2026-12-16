-- trouble.nvim: problems panel (<leader>x...).

require('packinstall').add {
  'https://github.com/folke/trouble.nvim',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

-- ---------------------------------------------------------------- problems panel
try('trouble', function()
  require('trouble').setup {}
  map('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<CR>', 'Workspace diagnostics')
  map('n', '<leader>xb', '<cmd>Trouble diagnostics toggle filter.buf=0<CR>', 'Buffer diagnostics')
  map('n', '<leader>xq', '<cmd>Trouble qflist toggle<CR>', 'Quickfix list')
  map('n', '<leader>xL', '<cmd>Trouble loclist toggle<CR>', 'Location list (panel)')
  map('n', '<leader>xr', '<cmd>Trouble lsp_references toggle<CR>', 'References (panel)')
end)

