vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })
-- clear search highlights
vim.keymap.set('n', '<leader>nh', ':nohl<CR>')
-- delete single character without copying into register
vim.keymap.set('n', 'x', '"_x')
-- window management
vim.keymap.set('n', '<leader>sv', '<C-w>v')        -- split window vertically
vim.keymap.set('n', '<leader>sh', '<C-w>s')        -- split window horizontally
vim.keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
vim.keymap.set('n', '<leader>sx', ':close<CR>')    -- close current split window
vim.keymap.set('n', '<leader>b', '<cmd>b#<CR>', { silent = true, noremap = true })            -- go to previous buffer
vim.keymap.set('n', '<leader>sb', '<cmd>vertical sb#<CR>', { silent = true, noremap = true }) -- split and go to previous buffer
vim.keymap.set('n', '<leader>to', ':tabnew<CR>')   -- open new tab
vim.keymap.set('n', '<leader>tx', ':tabclose<CR>') -- close current tab
vim.keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
vim.keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
vim.keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab
-- vertical motion
vim.keymap.set('n', '<C-d>', '<C-d>zz', { noremap = true })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { noremap = true })

-- [[ Highlight on yank ]]
-- See `:help vim.highlight.on_yank()`
local highlight_group = vim.api.nvim_create_augroup('YankHighlight', { clear = true })
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.highlight.on_yank()
  end,
  group = highlight_group,
  pattern = '*',
})

