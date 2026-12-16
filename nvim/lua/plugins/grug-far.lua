-- grug-far.nvim: project-wide search and replace on top of ripgrep (<leader>rr, rw, rf).

require('packinstall').add {
  'https://github.com/MagicDuck/grug-far.nvim',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

try('grug-far', function()
  local gf = require 'grug-far'
  gf.setup {}
  map('n', '<leader>rr', function() gf.open {} end, 'Replace in project')
  map('n', '<leader>rw', function() gf.open { prefills = { search = vim.fn.expand '<cword>' } } end, 'Replace word in project')
  map('v', '<leader>rw', function() gf.with_visual_selection() end, 'Replace selection in project')
  map('n', '<leader>rf', function() gf.open { prefills = { search = vim.fn.expand '<cword>', paths = vim.fn.expand '%' } } end, 'Replace word in file')
end)
