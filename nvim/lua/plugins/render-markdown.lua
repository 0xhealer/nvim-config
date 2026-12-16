-- render-markdown.nvim: rendered headings, tables, code blocks and checkboxes in Markdown buffers.

require('packinstall').add {
  'https://github.com/MeanderingProgrammer/render-markdown.nvim',
}

local util = require 'plugins.util'
local try = util.try

try('render-markdown', function()
  require('render-markdown').setup {
    latex = { enabled = false }, -- no latex2text/utftex installed
    -- Tables: keep the source column layout ('raw') instead of re-padding cells from a concealed-width guess, which pushed the
    -- right border out of line whenever a cell held **bold** or a [link](url); 'normal' drops the extra top/bottom border rows
    -- (a table with an empty header row otherwise shows three blank boxes).
    pipe_table = { cell = 'raw', style = 'normal' },
    win_options = { conceallevel = { default = 0, rendered = 3 }, concealcursor = { default = '', rendered = '' } },
  }
end)
