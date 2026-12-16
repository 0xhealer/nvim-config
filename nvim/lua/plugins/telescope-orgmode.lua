-- telescope-orgmode.nvim: search org headings and tags, refile, insert links (<leader>mh, mT, and in org buffers mr, mL).

require('packinstall').add {
  'https://github.com/nvim-orgmode/telescope-orgmode.nvim',
}

local util = require 'plugins.util'

util.try('telescope-orgmode', function()
  require('telescope').load_extension 'orgmode'
  local ext = require('telescope').extensions.orgmode
  util.map('n', '<leader>mh', ext.search_headings, 'Org: search headings')
  util.map('n', '<leader>mT', ext.search_tags, 'Org: search tags')
  vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('user-org-telescope', { clear = true }),
    pattern = 'org',
    callback = function(ev)
      vim.keymap.set('n', '<leader>mr', ext.refile_heading, { buffer = ev.buf, desc = 'Org: refile to heading' })
      vim.keymap.set('n', '<leader>mL', ext.insert_link, { buffer = ev.buf, desc = 'Org: insert link' })
    end,
  })
end)
