-- org-bullets.nvim: Nerd Font glyphs instead of * ** *** and [ ] [X] in org files (needs orgmode.lua loaded first).

require('packinstall').add {
  'https://github.com/nvim-orgmode/org-bullets.nvim',
}

local util = require 'plugins.util'

util.try('org-bullets', function()
  local g = function(code) return vim.fn.nr2char(code) end
  require('org-bullets').setup {
    concealcursor = false,
    symbols = {
      list = vim.fn.nr2char(0x2022), -- a plain bullet
      headlines = { g(0xf111), g(0xf192), g(0xf10c), g(0xf005) }, -- nf-fa-circle, dot_circle_o, circle_o, star
      checkboxes = {
        half = { g(0xf147), '@org.checkbox.halfchecked' }, -- nf-fa-minus_square_o
        done = { g(0xf046), '@org.keyword.done' }, -- nf-fa-check_square_o
        todo = { g(0xf096), '@org.keyword.todo' }, -- nf-fa-square_o
      },
    },
  }
end)
