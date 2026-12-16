-- tiny-code-action: code actions in a Telescope picker with a preview (<leader>ca).

require('packinstall').add {
  'https://github.com/rachartier/tiny-code-action.nvim',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

-- Code actions in a Telescope picker with a preview of the change (replaces the plain vim.ui.select list)
try('tiny-code-action', function()
  require('tiny-code-action').setup {
    picker = {
      'telescope',
      opts = { layout_strategy = 'horizontal', layout_config = { horizontal = { width = 0.8, height = 0.8, preview_width = 0.5 } } },
    },
  }
  map({ 'n', 'x' }, '<leader>ca', function() require('tiny-code-action').code_action() end, 'Code action (preview)')
end)
