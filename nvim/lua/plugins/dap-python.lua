-- nvim-dap-python: debugpy adapter for Python (debugpy comes from Mason).

require('packinstall').add {
  'https://github.com/mfussenegger/nvim-dap-python',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try
local is_win = util.is_win

try('dap-python', function()
  local debugpy = vim.fn.stdpath 'data' .. '/mason/packages/debugpy/venv/' .. (is_win and 'Scripts/python.exe' or 'bin/python')
  require('dap-python').setup(vim.fn.executable(debugpy) == 1 and debugpy or (is_win and 'python' or 'python3'))
end)
