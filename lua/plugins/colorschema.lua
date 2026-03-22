return {
  {
    "craftzdog/solarized-osaka.nvim",
    lazy = false,
    priority = 1000,
    opts = function()
      return {
        transparent = true,
        terminal_colors = true,
        hide_inactive_statusline = true,
        styles = {
          comments = { italic = true },
          keywords = { italic = true },
          functions = { italic = true },
          floats = "transparent",
          sidebars = "transparent",
          variables = {},
        },
      }
    end,
  },
}
