return {
  "obsidian-nvim/obsidian.nvim",
  version = "3.15.0", -- recommended, use latest release instead of latest commit
  ft = "markdown",
  ---@module 'obsidian'
  ---@type obsidian.config
  opts = {
    legacy_commands = false, -- this will be removed in the next major release
    workspaces = {
      {
        name = "Vault-Aberu",
        path = "/mnt/storage/Documents/Obsidian-Vault/Vault-Aberu",
      },
      -- {
      --   name = "work",
      --   path = "~/vaults/work",
      -- },
    },

    ui = {
      enable = false,
    },

    -- Directorio para notas rápidas
    notes_subdir = "inbox",

    daily_notes = {
      folder = "daily",
      date_format = "%Y-%m-%d",
      template = "daily-note.md",
    },

    completion = {
      nvim_cmp = false, -- Disable nvim-cmp support
      blink = true, -- Enable blink.cmp support
    },

    -- Template para notas de inbox
    note_id_func = function(title)
      -- Crear ID con fecha y hora
      local suffix = ""
      if title ~= nil then
        suffix = title:gsub(" ", "-"):gsub("[^A-Za-z0-9-]", ""):lower()
      else
        suffix = tostring(os.time())
      end
      return tostring(os.date("%Y%m%d%H%M")) .. "-" .. suffix
    end,

    templates = {
      folder = "templates",
      date_format = "%Y-%m-%d",
      time_format = "%H:%M",

      -- Variables personalizadas
      substitutions = {
        -- Fechas relativas
        yesterday = function()
          return os.date("%Y-%m-%d", os.time() - 86400)
        end,
        tomorrow = function()
          return os.date("%Y-%m-%d", os.time() + 86400)
        end,
        next_week = function()
          return os.date("%Y-%m-%d", os.time() + 604800)
        end,

        -- Interactivas (te preguntan)
        materia = function()
          return vim.fn.input("Materia: ")
        end,
        fecha_entrega = function()
          return vim.fn.input("Fecha de entrega (YYYY-MM-DD): ")
        end,
        profesor = function()
          return vim.fn.input("Profesor: ")
        end,
        prioridad = function()
          local opts = { "Alta", "Media", "Baja" }
          return vim.fn.inputlist({
            "Selecciona prioridad:",
            "1. Alta",
            "2. Media",
            "3. Baja",
          }) == 1 and opts[1] or (vim.fn.inputlist({}) == 2 and opts[2] or opts[3])
        end,

        -- Dinámicas sin input
        weekday = function()
          return os.date("%A") -- Lunes, Martes, etc
        end,
        week_number = function()
          return os.date("%W") -- Número de semana del año
        end,
        month = function()
          return os.date("%B") -- Enero, Febrero, etc
        end,
        year = function()
          return os.date("%Y")
        end,

        -- Custom computadas
        semester = function()
          local month = tonumber(os.date("%m"))
          return month >= 8 or month <= 1 and "2do Semestre" or "1er Semestre"
        end,

        status = function()
          local opts = { "En Espera", "En Progreso", "Terminado" }
          return vim.fn.inputlist({
            "Selecciona prioridad:",
            "1. En Espera",
            "2. En Progreso",
            "3. Terminado",
          }) == 1 and opts[1] or (vim.fn.inputlist({}) == 2 and opts[2] or opts[3])
        end,
      },
    },
  },

  config = function(_, opts)
    require("obsidian").setup(opts)

    -- Ruta de tu vault para el autocomando
    local vault_path = "/mnt/storage/Documents/Obsidian%-Vault/Vault%-Aberu"

    -- Función para actualizar fecha de modificación
    local function update_frontmatter_date()
      local filepath = vim.fn.expand("%:p")

      -- Solo ejecutar en archivos de tu vault
      if not filepath:match(vault_path) then
        return
      end

      local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
      local in_frontmatter = false
      local frontmatter_end = 0
      local date = os.date("%Y-%m-%d")
      local time = os.date("%H:%M")
      local modified_found = false

      -- Buscar y actualizar fecha_modificacion en frontmatter
      for i, line in ipairs(lines) do
        if i == 1 and line == "---" then
          in_frontmatter = true
        elseif in_frontmatter and line == "---" then
          frontmatter_end = i
          break
        elseif in_frontmatter and line:match("^fecha_modificacion:") then
          lines[i] = string.format("fecha_modificacion: %s %s", date, time)
          vim.api.nvim_buf_set_lines(0, i - 1, i, false, { lines[i] })
          modified_found = true
          break
        end
      end

      -- Si existe frontmatter pero no fecha_modificacion, agregarla
      if in_frontmatter and frontmatter_end > 0 and not modified_found then
        local new_line = string.format("fecha_modificacion: %s %s", date, time)
        vim.api.nvim_buf_set_lines(0, frontmatter_end - 1, frontmatter_end - 1, false, { new_line })
      end
    end

    -- Autocomando para actualizar timestamp al guardar
    vim.api.nvim_create_autocmd("BufWritePre", {
      pattern = "*.md",
      callback = update_frontmatter_date,
      group = vim.api.nvim_create_augroup("ObsidianAutoTimestamp", { clear = true }),
      desc = "Auto-actualizar fecha de modificación en frontmatter de Obsidian",
    })

    -- Comando manual opcional
    vim.api.nvim_create_user_command("ObsidianUpdateTimestamp", function()
      local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
      local date = os.date("%Y-%m-%d")
      local time = os.date("%H:%M")
      local updated = false

      -- Buscar en frontmatter
      local in_frontmatter = false
      for i, line in ipairs(lines) do
        if i == 1 and line == "---" then
          in_frontmatter = true
        elseif in_frontmatter and line == "---" then
          break
        elseif in_frontmatter and line:match("^fecha_modificacion:") then
          lines[i] = string.format("fecha_modificacion: %s %s", date, time)
          vim.api.nvim_buf_set_lines(0, i - 1, i, false, { lines[i] })
          updated = true
          break
        end
      end

      -- Buscar en footer
      if not updated then
        for i, line in ipairs(lines) do
          if line:match("Última actualización:") then
            lines[i] = string.format("*Última actualización: %s %s*", date, time)
            vim.api.nvim_buf_set_lines(0, i - 1, i, false, { lines[i] })
            updated = true
            break
          end
        end
      end

      if updated then
        vim.notify("✓ Timestamp actualizado", vim.log.levels.INFO)
      else
        vim.notify("⚠ No se encontró campo de timestamp", vim.log.levels.WARN)
      end
    end, { desc = "Actualizar timestamp manualmente" })
  end,
}
