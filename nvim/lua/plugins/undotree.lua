-- undotree: browse the undo history as a tree.

require('packinstall').add {
  'https://github.com/mbbill/undotree',
}

vim.keymap.set('n', '<leader>u', vim.cmd.UndotreeToggle, { desc = 'Undo tree' })
