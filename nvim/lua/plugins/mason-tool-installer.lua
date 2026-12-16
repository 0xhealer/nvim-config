-- mason-tool-installer: installs the language servers, formatters and debug adapters Mason offers (needs mason.nvim first).

require('packinstall').add {
  'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim',
}

local tools = {
  'rust-analyzer',
  'clangd',
  'gopls',
  'ruff',
  'basedpyright',
  'vtsls',
  'html-lsp',
  'css-lsp',
  'lua-language-server',
  'bash-language-server',
  'shellcheck',
  'shfmt',
  'json-lsp',
  'yaml-language-server',
  'taplo',
  'marksman',
  'dockerfile-language-server',
  'docker-compose-language-service',
  'emmet-language-server',
  'neocmakelsp',
  -- debug adapters (used by lua/plugins/dap.lua)
  'codelldb',
  'debugpy',
  'delve',
  'js-debug-adapter',
  'gotestsum', -- Go test runner for neotest
  'stylua',
  'prettier',
}
if vim.g.dots_has_pwsh or vim.fn.executable 'pwsh' == 1 or vim.fn.executable 'powershell' == 1 then
  table.insert(tools, 'powershell-editor-services')
end
require('mason-tool-installer').setup {
  ensure_installed = tools,
  auto_update = false,
  run_on_start = true,
}
