local capabilities = LazyVim.has("blink.cmp") and require("blink.cmp").get_lsp_capabilities()
  or LazyVim.has("cmp-nvim-lsp") and require("cmp_nvim_lsp").default_capabilities()
  or nil

return {
  "nvim-flutter/flutter-tools.nvim",
  lazy = true,
  ft = {
    "dart",
    "yaml",
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    -- 'stevearc/dressing.nvim', -- optional for vim.ui.select
  },
  config = function()
    require("flutter-tools").setup({
      decorations = {
        statusline = {
          app_version = true,
          device = true,
        },
      },
      fvm = true,
      lsp = {
        capabilities = capabilities,
      },
      widget_guides = {
        enabled = true,
      },
    })
  end,
}
