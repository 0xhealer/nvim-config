-- tiny-inline-diagnostic: diagnostics drawn inline on the cursor line. <leader>xv toggles every-line virtual text.

require('packinstall').add {
  'https://github.com/rachartier/tiny-inline-diagnostic.nvim',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

try('tiny-inline-diagnostic', function()
  vim.diagnostic.config { virtual_text = false }
  require('tiny-inline-diagnostic').setup {
    preset = 'modern',
    options = { use_icons_from_diagnostic = true, multilines = { enabled = true } },
  }
  -- <leader>xv: switch between tiny-inline (cursor line only, default) and plain virtual text on every line
  local all_lines = false
  map('n', '<leader>xv', function()
    all_lines = not all_lines
    if all_lines then
      require('tiny-inline-diagnostic').disable()
      vim.diagnostic.config { virtual_text = { spacing = 2, prefix = '●' } }
    else
      vim.diagnostic.config { virtual_text = false }
      require('tiny-inline-diagnostic').enable()
    end
    vim.notify('diagnostics: ' .. (all_lines and 'every line' or 'cursor line (tiny-inline)'))
  end, 'Toggle inline diagnostics style')
end)

