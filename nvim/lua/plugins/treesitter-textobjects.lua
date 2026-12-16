-- nvim-treesitter-textobjects: af/if, ac/ic, aa/ia selections and ]f [f ]k [k motions.

require('packinstall').add {
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter-textobjects', version = 'main' },
}

local util = require 'plugins.util'
local map = util.map
local try = util.try

try('textobjects', function()
  require('nvim-treesitter-textobjects').setup { select = { lookahead = true } }
  local sel = require 'nvim-treesitter-textobjects.select'
  local mv = require 'nvim-treesitter-textobjects.move'
  for lhs, q in pairs { af = '@function.outer', ['if'] = '@function.inner', ac = '@class.outer', ic = '@class.inner', aa = '@parameter.outer', ia = '@parameter.inner' } do
    map({ 'x', 'o' }, lhs, function() sel.select_textobject(q, 'textobjects') end, q)
  end
  map({ 'n', 'x', 'o' }, ']f', function() mv.goto_next_start('@function.outer', 'textobjects') end, 'Next function')
  map({ 'n', 'x', 'o' }, '[f', function() mv.goto_previous_start('@function.outer', 'textobjects') end, 'Previous function')
  map({ 'n', 'x', 'o' }, ']k', function() mv.goto_next_start('@class.outer', 'textobjects') end, 'Next class')
  map({ 'n', 'x', 'o' }, '[k', function() mv.goto_previous_start('@class.outer', 'textobjects') end, 'Previous class')
end)
