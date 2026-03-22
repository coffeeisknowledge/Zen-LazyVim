-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- local discipline = require("aberu.discipline")

-- discipline.cowboy()

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("i", "kj", "<ESC>")

-- map("n", "<leader>tn", "<cmd>tabnew<CR>", { noremap = true, silent = true })
-- map("n", "<A-a>", "<cmd>tabprevious<CR>", { noremap = true, silent = true })
-- map("n", "<A-f>", "<cmd>tabnext<CR>", { noremap = true, silent = true })
-- map("n", "<leader>te", "<cmd>tabclose<CR>", { noremap = true, silent = true })

-- terminal mode
map("t", "<ESC>", "<C-\\><C-n>", { noremap = true, silent = true })

-- Ir al inicio de la línea
vim.keymap.set("n", "<A-h>", "^", { desc = "Inicio de la línea" })

-- Ir al final de la línea
vim.keymap.set("n", "<A-l>", "$", { desc = "Final de la línea" })

-- Comment
map("n", "?", "gcc", { desc = "toggle comment", remap = true })
map("v", "?", "gc", { desc = "toggle comment", remap = true })

-- formatting
map({ "n", "v" }, "<leader>fm", function()
  LazyVim.format({ force = true })
end, { desc = "Format" })

-- Select all
map("n", "<C-a>", "gg<S-v>G")

-- Zen Mode
map("n", "<leader>z", "<cmd>ZenMode<CR>", { desc = "Zen Mode" })

-- View error
map("n", "<A-e>", vim.diagnostic.open_float, { desc = "Show line diagnostic" })

-- save file
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>noautocmd w<CR>", { desc = "Save File", noremap = true, silent = true })
map(
  { "i", "x", "n", "s" },
  "<C-S>",
  "<cmd>noautocmd wa<CR>",
  { desc = "Save All Files", noremap = true, silent = true }
)

-- Scratch buffers
map("n", "<M-C-n>", "<cmd>Scratch<cr>", { desc = "Crear nuevo Scratch buffer", noremap = true, silent = true })
map("n", "<M-C-o>", "<cmd>ScratchOpen<cr>", { desc = "Abrir Scratch buffer existente", noremap = true, silent = true })
