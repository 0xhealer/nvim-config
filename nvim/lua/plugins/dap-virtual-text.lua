-- nvim-dap-virtual-text: variable values shown inline while debugging.

require('packinstall').add {
  'https://github.com/theHamsta/nvim-dap-virtual-text',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

try('nvim-dap-virtual-text', function()
  require('nvim-dap-virtual-text').setup()
end)
