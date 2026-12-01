-- Set <space> as the leader key
-- See `:h mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '

-- OPTIONS
--
-- See `:h vim.o`
-- For more options, you can see `:h option-list`
-- To see documentation for an option, you can use `:h 'optionname'`, for example `:h 'number'`
-- (Note the single quotes)

vim.o.number = true -- Show current line number

-- Show line numbers relative to where the cursor is.
-- Affects the 'number' option above, see `:h number_relativenumber`.
vim.o.relativenumber = true

-- Sync clipboard between OS and Neovim. Schedule the setting after `UIEnter` because it can
-- increase startup-time. Remove this option if you want your OS clipboard to remain independent.
-- See `:h 'clipboard'`
vim.api.nvim_create_autocmd('UIEnter', {
  callback = function()
    vim.o.clipboard = 'unnamedplus'
  end,
})


-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.cursorline = true -- Highlight the line where the cursor is on.
vim.o.scrolloff = 10 -- Keep this many screen lines above/below the cursor.

-- use spaces
vim.opt.expandtab = true
vim.opt_local.tabstop     = 4
vim.opt_local.softtabstop = -1
vim.opt_local.shiftwidth  = 4

-- show <tab> and trailing spaces with special characters
vim.o.list = true -- Show <tab> and trailing spaces.
vim.opt.listchars = {
  tab      = "→ ",   -- tab start, then spaces fill the rest of the tab width
  trail    = "·",    -- trailing spaces
  nbsp     = "␣",    -- non-breaking space
  extends  = "›",    -- line continues off the right edge (with nowrap)
  precedes = "‹",    -- line continues off the left edge (with nowrap)
}

-- Make them dim so they can't be mistaken for real characters
vim.api.nvim_set_hl(0, "Whitespace", { fg = "#4a4a4a" })  -- tab, trail, nbsp, space, lead
vim.api.nvim_set_hl(0, "NonText",    { fg = "#4a4a4a" })  -- extends, precedes

-- If performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s). See `:h 'confirm'`
vim.o.confirm = true

-- KEYMAPS
--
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
vim.keymap.set({ 'n', 't' }, '<leader>f', '<cmd>:FzfLua grep_project<cr>')
vim.keymap.set({ 'n', 't' }, '<leader>p', '<cmd>:FzfLua files<cr>')

-- AUTOCOMMANDS (EVENT HANDLERS)
--
-- See `:h lua-guide-autocommands`, `:h autocmd`, `:h nvim_create_autocmd()`

-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd('VimEnter', {
  desc = 'Open neo-tree',
  command = 'Neotree show' -- show does not focus on the buffer, so we start on the actual opened file
})

-- setup treesitter
local PARSERS = {
  'html',
  'css',
  'javascript',
  'typescript',
  'python',
  'haskell',
  'cpp',
  'c',
  'lua',
  'sql',
  'zsh',
  'ssh_config',
  'git_config',
  'nginx',
  'just',
  'gitignore',
  'dockerfile',
  'json',
  'yaml',
  'latex',
  'markdown'
}

vim.api.nvim_create_autocmd('FileType', {
  pattern = PARSERS,
  callback = function()
    vim.treesitter.start()
  end,
})


-- USER COMMANDS: DEFINE CUSTOM COMMANDS
--
-- See `:h nvim_create_user_command()` and `:h user-commands`

-- Create a command `:GitBlameLine` that print the git blame for the current line
vim.api.nvim_create_user_command('GBlame', function()
  local line_number = vim.fn.line('.') -- Get the current line number. See `:h line()`
  local filename = vim.api.nvim_buf_get_name(0)
  print(vim.system({ 'git', 'blame', '-L', line_number .. ',+1', filename }):wait().stdout)
end, { desc = 'Print the git blame for the current line' })

-- PLUGINS
--
-- See `:h :packadd`, `:h vim.pack`

-- Add the "nohlsearch" package to automatically disable search highlighting after
-- 'updatetime' and when going to insert mode.
vim.cmd('packadd! nohlsearch')

-- Install third-party plugins via "vim.pack.add()".
vim.pack.add({
  -- Quickstart configs for LSP
  'https://github.com/neovim/nvim-lspconfig',
  -- Fuzzy picker
  'https://github.com/ibhagwan/fzf-lua',
  -- Autocompletion
  'https://github.com/nvim-mini/mini.completion',
  -- Enhanced quickfix/loclist
  'https://github.com/stevearc/quicker.nvim',
  -- Git integration
  'https://github.com/lewis6991/gitsigns.nvim',
  -- neo-tree
  {
    src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
    version = vim.version.range('3')
  },
  -- dependencies
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/MunifTanjim/nui.nvim",
  -- optional, but recommended
  "https://github.com/nvim-tree/nvim-web-devicons",

  -- vim sleuth
  "https://github.com/tpope/vim-sleuth",

  -- autopairs (close brackets)
  "https://github.com/windwp/nvim-autopairs",

  -- treesitter (syntax highlighting)
  "https://github.com/nvim-treesitter/nvim-treesitter",

  -- kanagawa theme
  "https://github.com/rebelot/kanagawa.nvim",
})

require('fzf-lua').setup { fzf_colors = true }
require('mini.completion').setup {}
require('quicker').setup {}
require('gitsigns').setup {}
require('neo-tree').setup {
  close_if_last_window = true
}
require('nvim-autopairs').setup {}

-- EXTRA CONFIG FOR PLUGINS

-- Treesitter - if you get an error, make sure to install tree-sitter-cli

local treesitter = require('nvim-treesitter')

treesitter.setup {}

treesitter.install(PARSERS)

treesitter.update()

-- kanagawa

require('kanagawa').setup {
  overrides = function(colors)
    return {
      ["@variable"] = { fg = colors.palette.sakuraPink },
      Number = { fg = "#DFAF78" }, -- Number used to be sakuraPink, but now variables use that
    }
  end
}

vim.cmd.colorscheme "kanagawa"

