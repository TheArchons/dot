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

