# Cheatsheet

Only what pays off daily. Everything else: `:help`.

## Modes

| Key | Goes to |
|---|---|
| `i` `a` / `I` `A` | Insert before/after cursor / at line start/end |
| `o` `O` | Insert on a new line below/above |
| `v` `V` `Ctrl-V` | Visual: characters, lines, block |
| `<Esc>` | Normal |

## Move

| Key | Moves |
|---|---|
| `w` `b` `e` | next word start, back, word end |
| `0` `^` `$` | line start, first non-blank, line end |
| `f{c}` `t{c}` `;` `,` | to / just before char `c` on the line, repeat, repeat back |
| `gg` `G` `{n}G` | file start, end, line n |
| `{` `}` | previous/next blank line |
| `%` | matching bracket |
| `Ctrl-D` `Ctrl-U` | half a page down/up |
| `Ctrl-O` `Ctrl-I` | jump back/forward |

## Edit: operator + motion

| Operator | | Text object | |
|---|---|---|---|
| `d` | delete | `iw` `aw` | word |
| `c` | change | `i"` `a"` | quoted string |
| `y` | yank | `i(` `a(` | parentheses (also `[ { <`) |
| `>` `<` | indent | `it` `at` | tag |
| `gu` `gU` | lower/upper case | `ip` `ap` | paragraph |

`dd` `cc` `yy`: whole line. `D` `C`: to line end. `x`: one character. `.`: repeat. `u` / `Ctrl-R`: undo/redo.

## Registers

| Keys | Does |
|---|---|
| `p` / `P` | put after/below / before/above |
| `"0p` | put the last yank, even after deletes |
| `"+y` `"+p` | yank to / put from the macOS clipboard |
| `"_d` | delete without touching any register |
| Visual `P` | replace selection, keep `""` |
| `"ay` `"ap` | yank to / put from register `a` |
| `:reg` | show all registers |
| Insert `Ctrl-R {reg}` | insert a register's content while typing |

## Search

`/text` `?text` `n` `N` `*` · `Ctrl-L` clear highlight · `:%s/old/new/gc` · `cgn` then `.`

## Files and windows

`:e file` `:w` `:q` `:wq` `:q!` · `:ls` `:b name` `Ctrl-^` · `:sp` `:vs` `Ctrl-W hjkl` `Ctrl-W o`
