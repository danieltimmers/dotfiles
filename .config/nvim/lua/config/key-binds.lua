-- save by pressing Escape
vim.keymap.set('n', '<Esc>', ':w<CR>', { desc = 'Save' })
-- hotkey/whichkey-reminder to clear search highlighting
vim.keymap.set('n', '<leader>/', '<cmd>nohlsearch<CR>', { desc = ':nohlsearch' })


-- Like 'o' but keep your cursor still+normal
vim.keymap.set('n', '<leader>o', function()
    local count = vim.v.count1
    vim.cmd('normal! ' .. 'm`' .. count .. 'o')
    vim.cmd('normal!' .. '``')
end, { desc = "[count] blank line(s) ↧" })

-- Like 'O'(uppercase) but keep your cursor still+normal
vim.keymap.set('n', '<leader>O', function()
    local count = vim.v.count1
    vim.cmd('normal! ' .. 'm`' .. count .. 'O')
    vim.cmd('normal!' .. '``')
end, { desc = "[count] blank line(s) ↥" })
