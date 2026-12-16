-- Picks from ThePrimeagen/init.lua (remaps) on top of this config. The plugins he uses live in plugins/: harpoon.lua, undotree.lua, fugitive.lua.
-- Keys that clash with this setup are left out: <C-j>/<C-k> stay diagnostics, <leader>h* stays gitsigns (hunks).

-- Move selected lines, keep the cursor where it is when joining, centre on half-page jumps and search hits
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move lines down' })
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move lines up' })
vim.keymap.set('n', 'J', 'mzJ`z', { desc = 'Join lines (cursor stays)' })
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Half page down (centred)' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Half page up (centred)' })
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Next match (centred)' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Previous match (centred)' })

vim.keymap.set('x', '<leader>p', [["_dP]], { desc = 'Paste over selection (keep register)' })
vim.keymap.set('n', '=ap', "ma=ap'a", { desc = 'Reindent the paragraph (cursor stays)' })
vim.keymap.set('i', '<C-c>', '<Esc>', { desc = 'Escape' })
-- Q used to replay a macro / enter Ex mode; Nvim 0.13 makes it the multicursor key (Q, CTRL-L clears), so keep it there
if vim.fn.has 'nvim-0.13' == 0 then
  vim.keymap.set('n', 'Q', '<nop>')
end
vim.keymap.set('n', '<leader>k', '<cmd>lnext<CR>zz', { desc = 'Next location' })
vim.keymap.set('n', '<leader>j', '<cmd>lprev<CR>zz', { desc = 'Previous location' })
vim.keymap.set('n', '<leader>rs', [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = 'Substitute word under cursor' })
if vim.fn.has 'unix' == 1 then -- no chmod on Windows
  vim.keymap.set('n', '<leader>X', '<cmd>silent !chmod +x %<CR>', { desc = 'chmod +x this file' })
end

-- Jump to another project in tmux (needs the tmux-sessionizer script from this repo)
if vim.env.TMUX then
  vim.keymap.set('n', '<C-f>', '<cmd>silent !tmux neww tmux-sessionizer<CR>', { desc = 'tmux-sessionizer' })
end

vim.o.hlsearch = false

