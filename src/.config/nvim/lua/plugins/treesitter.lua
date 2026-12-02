-- Treesitter - if you get an error, make sure to install tree-sitter-cli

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

-- start syntax highlighting on file enter
vim.api.nvim_create_autocmd('FileType', {
  pattern = PARSERS,
  callback = function()
    vim.treesitter.start()
  end,
})

local treesitter = require('nvim-treesitter')

treesitter.setup {}

treesitter.install(PARSERS)

treesitter.update()

