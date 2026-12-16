-- outline.nvim: symbols outline (<leader>cs).

require('packinstall').add {
  'https://github.com/hedyhli/outline.nvim',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

try('outline', function()
  require('outline').setup {}
  map('n', '<leader>cs', '<cmd>Outline<CR>', 'Symbols outline')
end)
