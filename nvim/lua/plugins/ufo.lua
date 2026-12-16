-- nvim-ufo: better folds (treesitter, then indent). zR / zM open / close all, zp peeks a fold.

require('packinstall').add {
  'https://github.com/kevinhwang91/promise-async',
  'https://github.com/kevinhwang91/nvim-ufo',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

try('ufo', function()
  vim.o.foldcolumn = '0'
  vim.o.foldlevel = 99
  vim.o.foldlevelstart = 99
  vim.o.foldenable = true
  local ufo = require 'ufo'
  ufo.setup { provider_selector = function() return { 'treesitter', 'indent' } end }
  map('n', 'zR', ufo.openAllFolds, 'Open all folds')
  map('n', 'zM', ufo.closeAllFolds, 'Close all folds')
  map('n', 'zp', function()
    if not ufo.peekFoldedLinesUnderCursor() then vim.lsp.buf.hover() end
  end, 'Peek fold')
end)
