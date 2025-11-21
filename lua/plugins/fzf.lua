return {
  {
    "junegunn/fzf.vim",
    dependencies = { "junegunn/fzf" },
    config = function()
      vim.g.fzf_layout = {
        window = {
          width = 1.0,
          height = 1.0,
        },
      }
    end,
  },
}
