-- nvim-treesitter-context: keeps the current function/class header visible at the top.

require('packinstall').add {
  'https://github.com/nvim-treesitter/nvim-treesitter-context',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

try('treesitter-context', function()
  require('treesitter-context').setup { max_lines = 3 }
end)
