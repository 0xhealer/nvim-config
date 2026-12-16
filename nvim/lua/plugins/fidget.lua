-- fidget: LSP progress in the corner.

require('packinstall').add {
  'https://github.com/j-hui/fidget.nvim',
}

local util = require 'plugins.util'
local try = util.try

try('fidget', function()
  require('fidget').setup {}
end)
