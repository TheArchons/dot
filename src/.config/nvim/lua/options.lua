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

