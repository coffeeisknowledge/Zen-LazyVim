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
          -- floats = "transparent",
          -- sidebars = "transparent",
          variables = {},
        },
        sidebars = {"qf", "help", "vista_kind", "terminal"},
        lualine_bold = true,
        on_colors = function (colors)
          colors.bg_statusline = "#1f1f24"
          colors.base03 = "#1f1f24"
          colors.bg = "#151517"
        end
      }
    end,
  },
}
