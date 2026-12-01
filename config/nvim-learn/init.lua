-- Learning profile, launched with `nvl` (see README.md).
-- No plugins, keymaps or 'clipboard': every key does what :help says.

vim.o.number = true
vim.o.relativenumber = true -- the count for 5j or d3k is on screen
vim.o.cursorline = true
vim.o.cursorlineopt = 'number' -- marks the cursor's line without a band across the text
vim.o.scrolloff = 5
vim.o.splitright = true
vim.o.splitbelow = true

-- Fallback only: filetype plugins and .editorconfig win per file.
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4

vim.o.ignorecase = true
vim.o.smartcase = true -- an uppercase letter makes the search case-sensitive

vim.o.undofile = true

-- Shows exactly what a motion or text object covered.
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function() vim.hl.on_yank() end,
})
