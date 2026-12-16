-- nvim-dap-ui: debugger panels; opens when a session starts, closes when it ends. <leader>du toggles, <leader>de evaluates.

require('packinstall').add {
  'https://github.com/nvim-neotest/nvim-nio',
  'https://github.com/rcarriga/nvim-dap-ui',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

try('dapui', function()
  local dap, dapui = require 'dap', require 'dapui'
  dapui.setup()
  dap.listeners.after.event_initialized['dapui'] = function() dapui.open() end
  dap.listeners.before.event_terminated['dapui'] = function() dapui.close() end
  dap.listeners.before.event_exited['dapui'] = function() dapui.close() end
  map('n', '<leader>du', dapui.toggle, 'Debug UI')
  map({ 'n', 'v' }, '<leader>de', dapui.eval, 'Evaluate')
end)
