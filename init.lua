-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

require("render-markdown").setup({
  completions = { blink = { enabled = true } },
})

-- require("hologram").setup({
--   auto_display = true, -- WIP automatic markdown image display, may be prone to breaking
-- })
