-- nvim-dap: the debugger core, adapters for C/C++/Rust (codelldb), Go (delve) and JS/TS, and the <leader>d keys.
-- Extras: dap-ui.lua (panels, <leader>du/de), dap-virtual-text.lua, dap-python.lua. Adapters come from Mason.

require('packinstall').add {
  'https://github.com/mfussenegger/nvim-dap',
}

local util = require 'plugins.util'
local map = util.map
local try = util.try
local is_win = util.is_win

-- ---------------------------------------------------------------- debugger (nvim-dap)
try('dap', function()
  local dap = require 'dap'

  local sign = function(name, glyph, hl)
    vim.fn.sign_define(name, { text = vim.fn.nr2char(glyph), texthl = hl, linehl = '', numhl = '' })
  end
  sign('DapBreakpoint', 0xf111, 'DiagnosticError') --
  sign('DapBreakpointCondition', 0xf059, 'DiagnosticWarn') --
  sign('DapLogPoint', 0xf075, 'DiagnosticInfo') --
  sign('DapBreakpointRejected', 0xf057, 'DiagnosticError') --
  sign('DapStopped', 0xf061, 'DiagnosticOk') --

  -- C, C++, Rust: codelldb (Mason installs it; its bin dir is on PATH)
  dap.adapters.codelldb = {
    type = 'server',
    port = '${port}',
    executable = { command = 'codelldb', args = { '--port', '${port}' }, detached = not is_win },
  }
  local function ask_exe(default)
    return function()
      return vim.fn.input('Executable: ', default or (vim.fn.getcwd() .. '/'), 'file')
    end
  end
  dap.configurations.c = {
    { name = 'Launch executable', type = 'codelldb', request = 'launch', program = ask_exe(), cwd = '${workspaceFolder}', stopOnEntry = false },
  }
  dap.configurations.cpp = dap.configurations.c
  dap.configurations.rust = {
    {
      name = 'Launch (cargo build first)',
      type = 'codelldb',
      request = 'launch',
      cwd = '${workspaceFolder}',
      stopOnEntry = false,
      program = function()
        vim.notify 'cargo build ...'
        local r = vim.system({ 'cargo', 'build' }, { text = true }):wait()
        if r.code ~= 0 then
          vim.notify(r.stderr or 'cargo build failed', vim.log.levels.ERROR)
          return dap.ABORT
        end
        local exe = vim.fn.getcwd() .. '/target/debug/' .. vim.fn.fnamemodify(vim.fn.getcwd(), ':t') .. (is_win and '.exe' or '')
        return vim.fn.input('Executable: ', exe, 'file')
      end,
    },
  }

  -- Go: delve
  dap.adapters.delve = {
    type = 'server',
    port = '${port}',
    executable = { command = 'dlv', args = { 'dap', '-l', '127.0.0.1:${port}' }, detached = not is_win },
  }
  dap.configurations.go = {
    { type = 'delve', name = 'Debug file', request = 'launch', program = '${file}' },
    { type = 'delve', name = 'Debug package', request = 'launch', program = '${fileDirname}' },
    { type = 'delve', name = 'Debug test (file)', request = 'launch', mode = 'test', program = '${file}' },
  }

  -- JavaScript / TypeScript: js-debug-adapter (Node)
  dap.adapters['pwa-node'] = {
    type = 'server',
    host = 'localhost',
    port = '${port}',
    executable = { command = 'js-debug-adapter', args = { '${port}' } },
  }
  for _, ft in ipairs { 'javascript', 'typescript' } do
    dap.configurations[ft] = {
      { type = 'pwa-node', request = 'launch', name = 'Launch file', program = '${file}', cwd = '${workspaceFolder}' },
      { type = 'pwa-node', request = 'attach', name = 'Attach to process', processId = require('dap.utils').pick_process, cwd = '${workspaceFolder}' },
    }
  end

  -- keys: <Space>d plus the VSCode function keys
  map('n', '<leader>db', dap.toggle_breakpoint, 'Toggle breakpoint')
  map('n', '<leader>dB', function()
    dap.set_breakpoint(vim.fn.input 'Condition: ')
  end, 'Conditional breakpoint')
  map('n', '<leader>dl', function()
    dap.set_breakpoint(nil, nil, vim.fn.input 'Log message: ')
  end, 'Log point')
  map('n', '<leader>dX', dap.clear_breakpoints, 'Clear all breakpoints')
  map('n', '<leader>dc', dap.continue, 'Start / continue')
  map('n', '<leader>dC', dap.run_to_cursor, 'Run to cursor')
  map('n', '<leader>di', dap.step_into, 'Step into')
  map('n', '<leader>do', dap.step_over, 'Step over')
  map('n', '<leader>dO', dap.step_out, 'Step out')
  map('n', '<leader>dp', dap.pause, 'Pause')
  map('n', '<leader>dj', dap.down, 'Stack frame down')
  map('n', '<leader>dk', dap.up, 'Stack frame up')
  map('n', '<leader>dr', dap.repl.toggle, 'REPL')
  map('n', '<leader>dR', dap.restart, 'Restart')
  map('n', '<leader>dL', dap.run_last, 'Run last')
  map('n', '<leader>dt', dap.terminate, 'Terminate')
  map('n', '<F5>', dap.continue, 'Debug: start / continue')
  map('n', '<S-F5>', dap.terminate, 'Debug: terminate')
  map('n', '<F9>', dap.toggle_breakpoint, 'Debug: toggle breakpoint')
  map('n', '<F10>', dap.step_over, 'Debug: step over')
  map('n', '<F11>', dap.step_into, 'Debug: step into')
  map('n', '<S-F11>', dap.step_out, 'Debug: step out')
end)
