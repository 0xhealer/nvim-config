-- Org mode: nvim-orgmode/orgmode (outlines, TODO, agenda, capture, tables, links) and its language server (completion).
-- Companions, one file each: org-bullets.lua (bullets, checkboxes) and telescope-orgmode.lua (headings, tags, refile, links).
-- Notes live in ~/workspace/orgmode, configured for Neovim's orgmode plugin.
--   <leader>m  org prefix (agenda <leader>ma, capture <leader>mc, TODO cit, fold <Tab>); `g?` in an org buffer lists every key
--   <leader>mh search headings   <leader>mT search tags   (org buffer) <leader>mr refile   <leader>mL insert link
-- Snippets (type the word, then <C-j>): lua/snippets.lua, the `org` table (src, todo, tbl, prop, hdr, ...).
-- Cheat sheet for the syntax and keys: docs/ORG.md in the dotfiles repo.

require('packinstall').add {
  'https://github.com/nvim-orgmode/orgmode',
}

local util = require 'plugins.util'

util.try('orgmode', function()
  if vim.fn.has 'win32' == 1 then
    vim.o.shellslash = true -- orgmode builds file links with forward slashes (:checkhealth orgmode)
  end
  local dir = vim.fn.expand '~/workspace/orgmode'
  vim.fn.mkdir(dir, 'p')
  require('orgmode').setup {
    org_agenda_files = { dir .. '/**/*' },
    org_default_notes_file = dir .. '/refile.org',
    org_todo_keywords = { 'TODO(t)', 'NEXT(n)', 'WAITING(w)', '|', 'DONE(d)', 'CANCELLED(c)' },
    org_startup_indented = true,
    org_hide_emphasis_markers = true,
    org_log_done = 'time',
    org_ellipsis = ' ' .. vim.fn.nr2char(0xf078), -- nf-fa-chevron_down after a folded heading
    mappings = { prefix = '<leader>m' },
    org_capture_templates = {
      t = { description = 'Task', template = '* TODO %?\n  %u', target = dir .. '/refile.org' },
      n = { description = 'Note', template = '* %?\n  %u', target = dir .. '/refile.org' },
      j = { description = 'Journal', template = '* %<%H:%M> %?', target = dir .. '/journal.org', datetree = true },
    },
  }
  -- orgmode's own language server: completion for keywords, tags, links and more (blink.cmp shows it through its lsp source)
  vim.lsp.enable 'org'

  vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('user-org', { clear = true }),
    pattern = 'org',
    callback = function()
      vim.wo.conceallevel = 2
      vim.wo.concealcursor = 'nc'
      vim.wo.wrap = true
      vim.wo.linebreak = true
    end,
  })
end)
