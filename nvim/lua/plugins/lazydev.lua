-- lazydev.nvim: Lua language server knows the Neovim API when editing this config.

require('packinstall').add {
  'https://github.com/folke/lazydev.nvim',
}

local util = require 'plugins.util'
local try = util.try

try('lazydev', function()
  require('lazydev').setup {}
end)
