# Learning path

Move on when a step feels boring, not after a set time. Run `:Tutor` once first if it has been a while; it takes
about 30 minutes and covers movement and basic editing.

## 1. Registers and the clipboard

**Problem.** You yank a word, delete a line, press `p`, and get the deleted line instead of the word. Or you copy in
Neovim and Cmd+V in Slack pastes something old.

**Mental model.** Neovim never copies to "the clipboard". It writes into named slots called *registers*, and only
one of them, `+`, is the macOS clipboard. Every yank, delete and change writes to some register; every put reads
from one. Prefix a command with `"x` to choose register `x`; without a prefix you get `"` (unnamed).

| Register | Filled by | Use it for |
|---|---|---|
| `""` unnamed | the last yank, delete or change | the default for `p` |
| `"0` | the last **yank** only (deletes never touch it) | putting what you yanked after deleting something else |
| `"1`–`"9` | deletes of a line or more, newest in `"1` | getting back something deleted a few steps ago |
| `"-` | deletes within one line | rarely needed by name |
| `"a`–`"z` | only when you name them | keeping text across many edits |
| `"+` | the macOS clipboard (via `pbcopy`/`pbpaste`) | exchanging text with other apps |
| `"_` black hole | nothing; writing to it discards | deleting without losing what you yanked |

`:registers` (or `:reg`) shows every register's content and type. The `c` column means characterwise, `l` linewise.

**Characterwise vs linewise.** A register remembers *how* its text was taken.

- `yiw`, `yw`, `y$`: characterwise. `p` puts it right of the cursor, `P` left of it.
- `yy`, `dd`, `yj`, anything in line-Visual `V`: linewise. `p` puts it on a new line below, `P` above.

So `p`/`P` mean "after/before", and the register's type decides whether that is a character or a line.
`ddp` swaps two lines; `xp` swaps two characters.

**Replacing a selection.** In Visual mode, `p` replaces the selection, and the replaced text goes into `""`. That is why
the second `p` puts the wrong thing. Three native fixes:

- Visual `P` replaces without touching `""` (`:help v_P`), so you can repeat it.
- `"0p` always puts the last yank.
- `"_d` or `"_c` deletes into the black hole before you put.

**Exercise.** In a scratch buffer (`:enew`) type three lines: `apple`, `banana`, `cherry`.
1. `yiw` on `apple`. `:reg 0` shows it.
2. Go to `banana`, `dd`. `:reg` shows `banana` in `""` and `"1`, `apple` still in `"0`.
3. `p` puts `banana`. `u`, then `"0p` puts `apple`.
4. `viw` on `cherry`, `p`: it becomes `apple`. Select another word, `p` again: it becomes `cherry`. Undo, repeat with `P`.

## 2. Neovim and macOS: two ways to move text

These are different mechanisms, and mixing them up causes most of the confusion.

| | Copy | Paste |
|---|---|---|
| **Neovim-level** (registers) | `"+y` (`"+yy` for a line) | `"+p` / `"+P` |
| **Terminal-level** (kitty) | Shift+drag, then Cmd+C | Cmd+V |

**Neovim-level** is exact: no line numbers, no trailing spaces, no wrapped lines broken apart. Prefer it.

**Terminal-level** copies the pixels kitty shows. A plain mouse drag goes to Neovim (`mouse=nvi`) and starts Visual
mode, so Cmd+C then copies nothing; hold **Shift** while dragging to make kitty select instead. Its copy includes the line
numbers. Cmd+V types the clipboard into Neovim as one block using *bracketed paste*, so it does not auto-indent,
and it lands after the cursor in Normal mode. Neovim never reads `"+` for it: kitty just sends the text.

**Why no `clipboard=unnamedplus` here.** That option makes `""` the macOS clipboard, so plain `y` and `p` talk to
other apps. The cost: every `dd`, `x` and `c` also overwrites your macOS clipboard, so the URL you copied in the browser
is gone after a deletion, and you never learn which operation used which register. Your main `nvim`, `vim` and IdeaVim
configs all enable it. Decide whether you want it after step 1 feels natural.

**Exercise.**
1. In Neovim, `"+yy` a line. In Notes, Cmd+V. Exactly the line, no number.
2. In Notes, select a sentence, Cmd+C. In Neovim, Normal mode, `"+p`. Then `:reg +` shows it.
3. Copy a multi-line indented block from a web page. In Insert mode, Cmd+V: indentation is kept as is.
4. Shift+drag over two lines in Neovim, Cmd+C, Cmd+V in Notes: note the line numbers. That is why step 1 exists.

## 3. Operators, motions and text objects

**Mental model.** Commands are sentences: operator + motion. `d` (delete), `c` (change), `y` (yank), `>` (indent),
`gu` (lowercase) combine with any motion: `w`, `e`, `b`, `$`, `0`, `}`, `f,`, `t)`, `/foo<Enter>`. A count goes in front:
`d3w`. Doubling the operator means the whole line: `dd`, `cc`, `yy`, `>>`.

Text objects select *around the cursor* and only work after an operator or in Visual mode: `iw` (inner word),
`aw` (a word plus space), `i"`, `a(`, `it` (inside an HTML tag), `ip` (paragraph). `ci"` changes the string you are in,
wherever the cursor is inside it. The yank flash shows exactly what each one covered.

`.` repeats the last change. Make a change once with a text object, then `n.` `n.` `n.`.

**Exercise.** On `foo("one", "two")`: `ci"` on `one`, type `uno`, `<Esc>`. Move into `"two"`, `.`. Then `yi(`
and `:reg 0`.

## 4. Search and replace

`/word` searches forward, `?word` back, `n`/`N` next/previous, `*` the word under the cursor. `Ctrl-L` clears the
highlight. `:%s/old/new/g` replaces in the file; add `c` to confirm each. The replacement previews live while you type.

The fast native pattern: `*` on a word, `cgn`, type the new word, `<Esc>`, then `.` for each next one (`n` to skip).

## 5. Files, buffers, windows

- `:e path` opens a file (Tab completes). `:e .` lists the folder (netrw, built in).
- `:ls` lists buffers, `:b name` switches (Tab completes), `Ctrl-^` jumps to the previous file.
- `:sp` / `:vs` split; `Ctrl-W` then `h/j/k/l` moves; `Ctrl-W o` keeps only the current window.
- `Ctrl-O` / `Ctrl-I` jump back/forward through where you have been, across files.

## Help

`:help` is the reference, and `:help <topic>` jumps straight to it: `:help registers`, `:help text-objects`,
`:help v_P`, `:help quote_`. `Ctrl-]` follows a link, `Ctrl-O` goes back.
