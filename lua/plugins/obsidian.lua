-- =====================================================
-- OBSIDIAN: Puente entre Neovim y el vault de Obsidian
-- Vault detectado en: ~/Documentos
-- =====================================================
return {
  {
    "epwalsh/obsidian.nvim",
    version      = "*",
    lazy         = true,
    -- Se activa al abrir archivos markdown dentro del vault
    event        = {
      "BufReadPre " .. vim.fn.expand("~") .. "/Documentos/**.md",
      "BufNewFile "  .. vim.fn.expand("~") .. "/Documentos/**.md",
    },
    dependencies = { "nvim-lua/plenary.nvim" },
    -- Carga el plugin también al usar cualquiera de estos atajos (incluso desde el dashboard)
    keys = {
      { "<leader>on", "<cmd>ObsidianNew<cr>",         desc = "Obsidian: nueva nota" },
      { "<leader>oo", "<cmd>ObsidianQuickSwitch<cr>", desc = "Obsidian: abrir nota" },
      { "<leader>os", "<cmd>ObsidianSearch<cr>",      desc = "Obsidian: buscar en vault" },
      { "<leader>ol", "<cmd>ObsidianLinks<cr>",       desc = "Obsidian: links de esta nota" },
      { "<leader>ob", "<cmd>ObsidianBacklinks<cr>",   desc = "Obsidian: backlinks" },
      { "<leader>ot", "<cmd>ObsidianToday<cr>",       desc = "Obsidian: nota de hoy" },
      { "<leader>op", "<cmd>ObsidianYesterday<cr>",   desc = "Obsidian: nota de ayer" },
      { "<leader>od", "<cmd>ObsidianDailies<cr>",     desc = "Obsidian: notas diarias" },
      { "<leader>oi", "<cmd>ObsidianTemplate<cr>",    desc = "Obsidian: insertar template" },
      { "<leader>on", ":ObsidianLinkNew<cr>", mode = "v", desc = "Obsidian: nueva nota desde selección" },
    },
    opts = {
      workspaces = {
        { name = "documentos", path = "~/Documentos" },
      },

      -- Formato de las notas nuevas: YYYY-MM-DD-titulo
      note_id_func = function(title)
        local date = os.date("%Y-%m-%d")
        if title ~= nil then
          return date .. "-" .. title:gsub(" ", "-"):lower()
        else
          return date .. "-" .. tostring(os.time())
        end
      end,

      -- Autocompletado de [[wiki-links]] con blink.cmp / nvim-cmp
      completion = {
        nvim_cmp   = false,  -- usar con blink.cmp
        min_chars  = 2,
      },

      -- Abre el vault desde cualquier directorio
      open_app_foreground = false,

      -- Previsualización de imágenes y links en el buffer
      ui = {
        enable        = true,
        checkboxes    = {
          [" "] = { char = "󰄱", hl_group = "ObsidianTodo" },
          ["x"] = { char = "", hl_group = "ObsidianDone" },
          [">"] = { char = "", hl_group = "ObsidianRightArrow" },
          ["~"] = { char = "󰰱", hl_group = "ObsidianTilde" },
        },
        external_link_icon = { char = "", hl_group = "ObsidianExtLinkIcon" },
      },

      -- Seguir links con 'gf'
      follow_url_func = function(url)
        vim.fn.jobstart({ "xdg-open", url })
      end,
    },
  },
}
