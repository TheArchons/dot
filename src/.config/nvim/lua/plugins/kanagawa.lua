require('kanagawa').setup {
  overrides = function(colors)
    return {
      ["@variable"] = { fg = colors.palette.sakuraPink },
      Number = { fg = "#DFAF78" }, -- Number used to be sakuraPink, but now variables use that
    }
  end
}

vim.cmd.colorscheme "kanagawa"

