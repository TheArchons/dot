-- Treesitter - if you get an error, make sure to install tree-sitter-cli

local treesitter = require('nvim-treesitter')

treesitter.setup {}

treesitter.install(PARSERS)

treesitter.update()

