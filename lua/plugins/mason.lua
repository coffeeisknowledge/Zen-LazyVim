return {
  {
    "mason-org/mason.nvim",
    build = ":MasonUpdate",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "tree-sitter-cli",
        "stylua",
        "selene",
        "luacheck",
        "shellcheck",
        "shfmt",
        "java-debug-adapter",
        "java-test",
        "bacon",
        "bacon-ls",
        "rust-analyzer",
      })
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
        "ts_ls",
        "tailwindcss",
        "cssls",
        "cssmodules_ls",
      },
    },
  },
}
