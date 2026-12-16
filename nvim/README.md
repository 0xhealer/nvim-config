# nvim: the IDE config

The only Neovim config (the old minimal profile and `fvim` are gone): a lean base plus what makes Neovim feel like VSCode. Run it with plain `nvim`. Neovim 0.13 changes and how this config handles them: [docs/NVIM-0.13.md](../../docs/NVIM-0.13.md). The installer copies it to `~/.config/nvim` (Windows `%LOCALAPPDATA%\nvim`) and bootstraps it.

Added in `lua/plugins/` (IDE layer):
- debugger: nvim-dap, dap-ui, virtual text; codelldb (C, C++, Rust), debugpy (Python), delve (Go), js-debug (JS/TS); adapters come from Mason
- tests: neotest with python, go and rust adapters (Rust needs `cargo-nextest`)
- trouble (problems panel), tiny-inline-diagnostic, fidget (LSP progress), which-key
- from dmmulroy/.dotfiles: outline, ufo folds, diffview, treesitter context and textobjects, render-markdown, lazydev. Unmaintained ones were swapped: spectre for grug-far, cloak for a small autocmd (`:EnvToggle` shows .env values), el.nvim (dead since 2021) was dropped, the statusline stays lualine

Plugin layout: one file per plugin in `lua/plugins/`, named after the plugin (`oil.lua`, `blink.lua`, `kanagawa.lua`, `harpoon.lua`, ...). Each file declares the plugin (and any library only it needs) at the top and configures it below. `lua/plugins/init.lua` lists them in load order (`core`, then `ide`). Adding a plugin = copy a small file such as `oil.lua` and add its name to the list.

Leader map (`Space`; which-key lists the rest):
`d` debug · `t` test · `x` diagnostics · `g` git · `h` hunks · `r` replace · `c` code · `f` find · `b` buffers · `q` quit · `e` explorer · `T` terminal · `w` save · `m` org (notes, agenda).
To make room, delete/change without yanking moved to `<leader>D` / `<leader>C`, substitute-word to `<leader>rs`, chmod +x to `<leader>X`.

## Theme

Kanagawa Wave (rebelot/kanagawa.nvim) with a slightly darker background than stock, transparent by default. Colours come from `~/.config/theme/palette.json`, so `theme wallpaper` recolours Neovim too. `<leader>zt` or `:ThemeTransparency [on|off|toggle]` flips transparency (kept in `~/.config/theme/nvim-transparent`).

## Compared with ThePrimeagen/init.lua

| Prime | Here |
| --- | --- |
| zen mode | adopted: `<leader>zz` (90 cols), `<leader>zZ` (80 cols) |
| strip trailing whitespace on save | adopted (skips markdown, diff, gitcommit, mail) |
| `=ap` reindent paragraph keeping the cursor | adopted |
| kanagawa colourscheme | adopted, black and blue, with the transparency toggle |
| harpoon, undotree, fugitive, telescope, trouble, conform, dap, neotest, treesitter textobjects | already here |
| cloak | `:EnvToggle` instead |
| `J`/`K` visual moves, centred scrolling, void paste/delete | already here |
| `<leader>y`/`Y` clipboard yanks | skipped: `clipboard=unnamedplus` |
| `<leader>ee/ea/ef/el` Go error snippets | skipped: clash with `<leader>e` |
| `<leader>ca` cellular automaton | skipped: clashes with code action |
| `<C-j>`/`<C-k>` quickfix | skipped: diagnostics use them |
| `<leader>vws/vd/vca/vrr/vrn` LSP maps | skipped: built-in `grn`/`gra`/`grr` |
| `guicursor=""`, `updatetime=50`, `colorcolumn=80` | skipped: taste, not needed |
| vim-with-me, vim-be-good, per-filetype colourscheme | skipped |

The comparison is against the repo's `init.lua` only; ThePrimeagen/dev (his machine setup) was read for ideas and nothing from it was copied.
