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

-- We do short plugin configs here
require('fzf-lua').setup { fzf_colors = true }
require('mini.completion').setup {}
require('quicker').setup {}
require('gitsigns').setup {}
require('neo-tree').setup {
  close_if_last_window = true,
  filesystem = {
    filtered_items = {
      visible = true
    }
  },
  event_handlers = {
    {
      event = "neo_tree_buffer_enter", -- show line numbers
      handler = function()
        vim.opt_local_number = true
        vim.opt_local.relativenumber = true
      end
    }
  }
}
require('nvim-autopairs').setup {}

-- Longer configs are in a separate file
--
require('plugins.treesitter')
require('plugins.kanagawa')

