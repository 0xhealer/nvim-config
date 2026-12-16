-- Plugins: one file per plugin in this folder, named after the plugin (blink.lua, oil.lua, kanagawa.lua, ...).
-- Each file lists the plugin it needs at the top (`packinstall.add`, built on the built-in plugin manager, see
-- `:help vim.pack`) and configures it below. To change a plugin, open its file; to add one, copy a small file such as
-- oil.lua and list it here. Update everything with `:lua vim.pack.update()`.
--
-- A library that only serves one plugin (plenary for Telescope, nui for noice, nvim-nio, promise-async, friendly-snippets,
-- the neotest adapters) is declared in the file of the plugin that needs it. Helpers shared by the files: util.lua.
-- Each file is loaded with require('plugins.<name>'); a failing file is reported and skipped.
--
-- Two groups: `core` (always-on basics, loaded early) and `ide` (the IDE layer, loaded later from init.lua).
-- Order matters: files run top to bottom (the theme first, which-key before the plugins that add keys).
local M = {}

M.core = {
  'kanagawa',
  'mini-icons',
  'mini-pairs',
  'oil',
  'blink',
  'noice',
  'snacks',
  'gitsigns',
  'telescope',
  'treesitter',
  'mason',
  'mason-tool-installer',
  'harpoon',
  'undotree',
  'fugitive',
}

M.ide = {
  'lualine',
  'which-key',
  'dap',
  'dap-ui',
  'dap-virtual-text',
  'dap-python',
  'neotest',
  'trouble',
  'tiny-inline-diagnostic',
  'tiny-code-action',
  'fidget',
  'outline',
  'ufo',
  'treesitter-context',
  'treesitter-textobjects',
  'diffview',
  'grug-far',
  'render-markdown',
  'lazydev',
  'conform',
  'zen-mode',
  'smear-cursor',
  'orgmode',
  'org-bullets',
  'telescope-orgmode',
}

function M.load(group)
  for _, name in ipairs(M[group]) do
    local ok, err = pcall(require, 'plugins.' .. name)
    if not ok then
      vim.schedule(function()
        vim.notify(('plugins: %s failed: %s'):format(name, err), vim.log.levels.WARN)
      end)
    end
  end
end

-- Plugins an older version of this config installed and nothing loads any more (:checkhealth vim.pack lists them as
-- "not active"). They are removed once, quietly; anything not named here is never touched.
local STALE = { 'catppuccin', 'rose-pine' }
function M.clean_stale()
  local ok, plugs = pcall(vim.pack.get, nil, { info = false })
  if not ok then
    return
  end
  local gone = {}
  for _, p in ipairs(plugs) do
    if not p.active and vim.tbl_contains(STALE, p.spec.name) then
      table.insert(gone, p.spec.name)
    end
  end
  if #gone > 0 then
    pcall(vim.pack.del, gone)
  end
end

return M
