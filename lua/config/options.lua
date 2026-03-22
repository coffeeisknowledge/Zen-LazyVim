-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.snacks_animate = false
vim.opt.title = false
vim.opt.cmdheight = 0
vim.opt.laststatus = 3
-- vim.opt.wrap = true
-- vim.opt.linebreak = true
vim.g.lazyvim_picker = "fzf"
vim.opt.hlsearch = true
vim.opt.showcmd = true

vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.g.autoformat = false

-- Undercurl
vim.cmd([[let &t_Cs = "\e[4:3m"]])
vim.cmd([[let &t_Ce = "\e[4:0m"]])

-- Extras
vim.g.lazyvim_prettier_needs_config = true
vim.g.lazyvim_cmp = "blink.cmp"
vim.g.lazyvim_eslint_auto_format = false

vim.g.lazyvim_python_lsp = "pyright"
vim.g.lazyvim_python_ruff = "ruff"
vim.g.lazyvim_php_lsp = "intelephense"

-- Async
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.writebackup = false

vim.opt.lazyredraw = false
vim.opt.ttyfast = true

-- Rust
vim.g.lazyvim_rust_diagnostics = "bacon-ls"
