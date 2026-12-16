-- Colorscheme: Kanagawa Wave (rebelot/kanagawa.nvim) with a slightly darker background than stock, or the wallpaper's colours.
--
-- `theme kanagawa | wallpaper` (scripts/theme-extras) writes the colours Neovim should use to ~/.config/theme/palette.json;
-- they are fed to Kanagawa as a palette override, so the same plugin draws both modes. Without that file (a fresh machine,
-- Windows) the built-in Kanagawa Wave roles below are used. It is re-read on FocusGained (agentic.lua).
--
-- Transparency: the background is left to the terminal (so kitty/ghostty/niri opacity shows through) when it is on.
-- Toggle with <leader>zt or :ThemeTransparency [on|off|toggle]; the choice is remembered in ~/.config/theme/nvim-transparent.
require('packinstall').add {
  'https://github.com/rebelot/kanagawa.nvim',
}

local theme_dir = vim.fn.expand '~/.config/theme'
local palette_file = theme_dir .. '/palette.json'
local transparency_file = theme_dir .. '/nvim-transparent'

-- The roles `theme` writes in Kanagawa mode (palette.json), also the defaults without it. Only wallpaper mode uses them to recolour
-- Kanagawa; Wave mode keeps the real palette. Keep in sync with KANAGAWA in scripts/theme-render.
local KANAGAWA_ROLES = {
  primary = '#7E9CD8', secondary = '#7FB4CA', tertiary = '#957FB8', error = '#E46876', inverse_primary = '#E6C384',
  surface = '#181820', on_surface = '#DCD7BA', on_surface_variant = '#C8C093', outline = '#727169',
  surface_container_lowest = '#14141A', surface_container_low = '#1A1A22', surface_container = '#1F1F28',
  surface_container_high = '#2A2A37', surface_container_highest = '#363646',
  rose = '#D27E99',
}

-- blend two #RRGGBB colours (t = 0 gives a, t = 1 gives b)
local function mix(a, b, t)
  local out = '#'
  for i = 2, 6, 2 do
    local ca, cb = tonumber(a:sub(i, i + 1), 16), tonumber(b:sub(i, i + 1), 16)
    out = out .. ('%02X'):format(math.floor(ca * (1 - t) + cb * t + 0.5))
  end
  return out
end

-- returns the colour roles written by `theme` and whether the wallpaper mode is on
local function read_roles()
  local roles = vim.deepcopy(KANAGAWA_ROLES)
  local f = io.open(palette_file, 'r')
  if not f then
    return roles, false
  end
  local text = f:read '*a'
  f:close()
  local ok, data = pcall(vim.json.decode, text)
  local wallpaper = ok and type(data) == 'table' and data.mode == 'wallpaper'
  if ok and type(data) == 'table' and type(data.roles) == 'table' and wallpaper then
    roles.rose = nil -- not a Material role: blend it from the wallpaper's red and yellow
    for k, v in pairs(data.roles) do
      if type(v) == 'string' and v:match '^#%x%x%x%x%x%x$' then
        roles[k] = v
      end
    end
  end
  roles.rose = roles.rose or mix(roles.error, roles.inverse_primary, 0.5)
  return roles, wallpaper
end

-- Kanagawa Wave mode: the real Kanagawa palette, only the backgrounds (sumiInk0-3) are one step darker than stock.
-- Wallpaper mode: the roles from the wallpaper replace the matching Kanagawa colours (names from kanagawa.nvim:
-- sumiInk0-6 backgrounds, waveBlue selections, fujiWhite text, crystalBlue / springBlue / oniViolet / waveRed / carpYellow accents).
local function palette()
  local r, wallpaper = read_roles()
  if not wallpaper then
    return { sumiInk0 = '#101016', sumiInk1 = '#14141A', sumiInk2 = '#16161D', sumiInk3 = '#181820' }
  end
  return {
    sumiInk0 = r.surface_container_lowest, sumiInk1 = r.surface_container_lowest, sumiInk2 = mix(r.surface_container_lowest, r.surface, 0.5),
    sumiInk3 = r.surface, sumiInk4 = r.surface_container, sumiInk5 = r.surface_container_high, sumiInk6 = r.surface_container_highest,
    waveBlue1 = mix(r.surface, r.primary, 0.25), waveBlue2 = mix(r.surface, r.primary, 0.4),
    fujiWhite = r.on_surface, oldWhite = r.on_surface_variant, fujiGray = r.outline,
    crystalBlue = r.primary, springBlue = r.secondary, oniViolet = r.tertiary,
    waveRed = r.error, carpYellow = r.inverse_primary, sakuraPink = r.rose,
  }
end

local function read_transparency()
  local f = io.open(transparency_file, 'r')
  if not f then
    return true
  end
  local v = f:read '*l'
  f:close()
  return v ~= 'off'
end

vim.g.theme_transparent = read_transparency()

function _G.load_theme()
  local ok, kanagawa = pcall(require, 'kanagawa')
  if not ok then
    pcall(vim.cmd.colorscheme, 'habamax')
    return
  end
  kanagawa.setup {
    compile = false,
    undercurl = true,
    commentStyle = { italic = false },
    keywordStyle = { italic = false },
    statementStyle = { bold = true },
    transparent = vim.g.theme_transparent,
    dimInactive = false,
    terminalColors = true,
    colors = {
      palette = palette(),
      theme = { all = { ui = { bg_gutter = 'none' } } },
    },
    theme = 'wave',
    background = { dark = 'wave', light = 'lotus' },
  }
  if not pcall(vim.cmd.colorscheme, 'kanagawa-wave') then
    pcall(vim.cmd.colorscheme, 'habamax')
  end
end

local function set_transparency(on)
  vim.g.theme_transparent = on
  vim.fn.mkdir(theme_dir, 'p')
  local f = io.open(transparency_file, 'w')
  if f then
    f:write(on and 'on\n' or 'off\n')
    f:close()
  end
  load_theme()
  vim.notify('Transparent background: ' .. (on and 'on' or 'off'))
end

vim.api.nvim_create_user_command('ThemeTransparency', function(opts)
  local arg = opts.args
  if arg == 'on' then
    set_transparency(true)
  elseif arg == 'off' then
    set_transparency(false)
  else
    set_transparency(not vim.g.theme_transparent)
  end
end, {
  nargs = '?',
  complete = function()
    return { 'on', 'off', 'toggle' }
  end,
  desc = 'Transparent background on, off or toggle',
})
vim.keymap.set('n', '<leader>zt', '<cmd>ThemeTransparency toggle<CR>', { desc = 'Toggle transparent background' })

load_theme()
