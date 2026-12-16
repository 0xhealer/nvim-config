-- Zen mode (from ThePrimeagen/init.lua): a centred, distraction-free window.
--   <leader>zz  zen, 90 columns, line numbers kept     <leader>zZ  zen, 80 columns, no numbers or colour column
-- The transparent background is kept (see plugins/kanagawa.lua).

require('packinstall').add {
  'https://github.com/folke/zen-mode.nvim',
}

local util = require 'plugins.util'
local try = util.try

local function zen(width, numbers)
  require('zen-mode').setup { window = { width = width, options = {} } }
  require('zen-mode').toggle()
  vim.wo.wrap = false
  vim.wo.number = numbers
  vim.wo.relativenumber = numbers
  if not numbers then
    vim.wo.colorcolumn = '0'
  end
  load_theme()
end

try('zen-mode', function()
  util.map('n', '<leader>zz', function() zen(90, true) end, 'Zen mode')
  util.map('n', '<leader>zZ', function() zen(80, false) end, 'Zen mode (no numbers)')
end)
