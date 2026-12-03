-- save by pressing Escape
vim.keymap.set('n', '<Esc>', ':w<CR>', { desc = 'Save' })
-- hotkey/whichkey-reminder to clear search highlighting
vim.keymap.set('n', '<leader>/', '<cmd>nohlsearch<CR>', { desc = ':nohlsearch' })

-- comment
