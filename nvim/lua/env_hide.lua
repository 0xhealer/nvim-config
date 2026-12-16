-- Hide the values in .env files (a small autocmd instead of the unmaintained cloak.nvim).

-- conceal everything after the "="; :EnvToggle shows it
vim.api.nvim_create_autocmd('BufWinEnter', {
  group = vim.api.nvim_create_augroup('user-env-hide', { clear = true }),
  pattern = { '.env', '.env.*', '*.env' },
  callback = function()
    if vim.w.env_hidden then
      return
    end
    vim.w.env_hidden = true
    vim.wo.conceallevel = 2
    vim.wo.concealcursor = 'nvic'
    vim.fn.matchadd('Conceal', [[\v^[^#=]+\=\zs.+$]], 10, -1, { conceal = '*' })
  end,
})
vim.api.nvim_create_user_command('EnvToggle', function()
  vim.wo.conceallevel = vim.wo.conceallevel == 0 and 2 or 0
end, { desc = 'Show or hide the values in a .env file' })
