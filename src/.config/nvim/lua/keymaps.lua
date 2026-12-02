-- See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes`

-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- Window navigation
vim.keymap.set({ 't' }, '<leader>h', '<C-\\><C-n><C-w>h')
vim.keymap.set({ 't' }, '<leader>j', '<C-\\><C-n><C-w>j')
vim.keymap.set({ 't' }, '<leader>k', '<C-\\><C-n><C-w>k')
vim.keymap.set({ 't' }, '<leader>l', '<C-\\><C-n><C-w>l')
vim.keymap.set({ 'n' }, '<leader>h', '<C-w>h')
vim.keymap.set({ 'n' }, '<leader>j', '<C-w>j')
vim.keymap.set({ 'n' }, '<leader>k', '<C-w>k')
vim.keymap.set({ 'n' }, '<leader>l', '<C-w>l')

-- use option left/right in insert mode as w and b
vim.keymap.set({ 'i' }, '<M-Right>', '<C-o>w')
vim.keymap.set({ 'i' }, '<M-Left>', '<C-o>b')

-- use cmd left/right in insert mode as 0 and $
vim.keymap.set({ 'i' }, '<D-Right>', '<C-o>$')
vim.keymap.set({ 'i' }, '<D-Left>', '<C-o>0')

-- use option backspace in insert mode to delete a word
vim.keymap.set({ 'i' }, '<M-BS>', '<C-w>')

-- FzfLua hotkeys
vim.keymap.set({ 'n', 't' }, '<leader>F', '<cmd>:FzfLua grep_project<cr>')
vim.keymap.set({ 'n', 't' }, '<leader>f', '<cmd>:FzfLua files<cr>')

-- use <leader>y/p to yank/paste from system clipboard
vim.keymap.set({ 'n', 'x' }, '<leader>y', '"+y')
vim.keymap.set({ 'n', 'x' }, '<leader>p', '"+p')

