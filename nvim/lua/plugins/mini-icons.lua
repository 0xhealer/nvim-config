-- mini.icons: icons (also stands in for nvim-web-devicons).

require('packinstall').add {
  'https://github.com/echasnovski/mini.icons',
}

require('mini.icons').setup {
  filetype = { org = { glyph = vim.fn.nr2char(0xf0f6), hl = 'MiniIconsGreen' } }, -- nf-fa-file_text_o
}
MiniIcons.mock_nvim_web_devicons()
