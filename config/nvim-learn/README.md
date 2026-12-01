# nvim-learn

A Neovim profile for learning native Vim behavior. It has no plugins, no keymaps and no clipboard option, so
everything in `:help`, `:Tutor` and any Vim book works exactly as written here.

## Launch

```fish
nvl            # alias for: NVIM_APPNAME=nvim-learn nvim
nvl notes.md
```

`NVIM_APPNAME` makes Neovim use its own config, data, state and cache folders. Your main `nvim` profile is untouched.

| What | Where |
|---|---|
| Config (this folder) | `~/.config/nvim-learn` → `~/dotfiles/config/nvim-learn` |
| Undo history, registers, marks (ShaDa) | `~/.local/state/nvim-learn` |
| Plugins, if any are ever added | `~/.local/share/nvim-learn` |

To remove the profile: delete the `nvl` alias in `config/fish/config.fish`, the `nvim-learn` line in `links.txt`,
this folder, and `~/.local/state/nvim-learn`.

## What `init.lua` changes

Neovim's defaults already cover syntax highlighting, search highlighting (`hlsearch`, `incsearch`), the mouse
(`mouse=nvi`), the status line, `showmode`, `showcmd` and a cursor shape per mode (`:help nvim-defaults`).
`init.lua` adds only:

- Absolute plus relative line numbers, with the current line number highlighted.
- 5 lines of context when scrolling; new splits open right and below.
- 4-space indentation as a fallback (filetype plugins and `.editorconfig` override it; Go keeps tabs).
- Case-insensitive search unless the pattern has an uppercase letter.
- Persistent undo.
- A brief highlight of the text you just yanked.

## Appearance

The built-in `default` colorscheme: muted greys, few colors, moderate contrast. Neovim asks kitty for its background
at startup and picks the light or dark variant to match. A macOS appearance switch while `nvl` is open shows after a
restart.

## Files

- `LEARNING.md`: the learning path, starting with registers and the clipboard.
- `CHEATSHEET.md`: the commands worth knowing first.
- `ROADMAP.md`: what to add later, and the problem that would justify each addition.
