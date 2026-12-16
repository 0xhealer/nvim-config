-- Mason: downloads language servers, debug adapters and tools (servers are configured in lsp/*.lua;
-- the list of tools to install is in mason-tool-installer.lua).

require('packinstall').add {
  'https://github.com/mason-org/mason.nvim',
}

require('mason').setup()
