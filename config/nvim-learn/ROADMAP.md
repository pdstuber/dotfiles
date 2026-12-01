# Roadmap

Add something only when you hit the problem in its row. Each stage starts when the previous one feels automatic.
Your main profile (`~/dotfiles/config/nvim/init.lua`) already holds working versions of most of this; copy from it.

## Stage 1: learning the editor (now)

Native only. Done when you reach for registers, text objects and `.` without thinking, and `:reg` holds no surprises.

## Stage 2: everyday editing

| Problem you hit | Add | Notes |
|---|---|---|
| `:e` + Tab is too slow in a big project | `:find` with `set path+=**`, then fzf-lua if still slow | fzf-lua adds keymaps; native first |
| Need to search the whole project | `:grep` (uses `rg` when present: `:help grepprg`) + quickfix (`:copen`, `]q`) | built in |
| Want go-to-definition, errors inline | `vim.lsp.enable()` + nvim-lspconfig for server configs | 0.12 ships default LSP keymaps (`:help lsp-defaults`): `grn`, `gra`, `grr`, `K` |
| Want completion | `vim.lsp.completion.enable()` | built in, no engine plugin |
| Want format on save | the language server's formatter via `vim.lsp.buf.format()` | |
| Want the Modus colors and live light/dark switching | `modus-themes.nvim` + the `FocusGained` re-query from the main profile | one plugin, no keymaps |
| Missing highlighting for a language | that language's treesitter parser (nvim-treesitter) | only for that language |

Plugins go in with `vim.pack.add()` (built in since 0.12); remove one by deleting its line and
`~/.local/share/nvim-learn/site/pack/core/opt/<name>`.

## Stage 3: development environment

Git (`:!git`, then gitsigns or fugitive), running tests (`:make` + quickfix, or `:terminal`), debugging (nvim-dap), refactoring through LSP code actions.

## Stage 4: personal

Your own mappings once you notice repeating a sequence many times a day. Macros (`qa`…`q`, `@a`) belong in stage 1
already; this stage is about saving them. AI assistance, performance tuning.

## Keep for the trainer

Native keys plus no plugins mean editor state is fully visible through `getreg()`, `getregtype()`, `mode()` and
`TextYankPost`. Registers persist between sessions through ShaDa (`:help shada`); a trainer can start with
`-i NONE` for a clean slate.
