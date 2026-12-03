-- =====================================================
-- UI: Tema · Iconos · Statusline · Oil · Which-key
-- =====================================================
return {
  -- ─── ICONOS (dependencia para otros plugins) ──────────────────────────────────
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- ─── TEMA (Cyberdream) ────────────────────────────────────────────────────────
  {
    "scottmckendry/cyberdream.nvim",
    lazy     = false,
    priority = 1000,
    config   = function()
      require("cyberdream").setup({
        transparent          = true,
        italic_comments      = true,
        hide_fillchars       = true,
        borderless_telescope = true,
      })
      vim.cmd([[colorscheme cyberdream]])
    end,
  },

  -- ─── BARRA DE ESTADO ─────────────────────────────────────────────────────────
  {
    "nvim-lualine/lualine.nvim",
    event        = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme               = "auto",
        component_separators = '|',
        section_separators  = '',
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } }, -- ruta relativa visible siempre
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- ─── EXPLORADOR DE ARCHIVOS ───────────────────────────────────────────────────
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    opts = {
      columns = {
        "icon",
        { "permissions", highlight = "OilPermissions" },
        { "size",        highlight = "OilSize" },
        { "mtime",       highlight = "OilMtime" },
      },
      view_options = { show_hidden = true },
      float = {
        padding    = 2,
        max_width  = 90,
        max_height = 30,
        border     = "rounded",
      },
    },
  },

  -- ─── WHICH-KEY (popup de atajos al presionar <leader>) ───────────────────────
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts  = {
      preset = "modern",
      spec   = {
        { "<leader>c",  group = "📋 Copiar rutas" },
        { "<leader>r",  group = "⚡ Run/Rename/HTTP" },
        { "<leader>h",  group = "🌿 Git hunks" },
        { "<leader>a",  group = "🤖 IA (CodeCompanion)" },
        { "<leader>o",  group = "📝 Obsidian" },
      },
    },
  },

  -- ─── NOTIFICACIONES (snacks.nvim — reemplaza vim.notify) ─────────────────────
  {
    "folke/snacks.nvim",
    priority = 900,
    lazy     = false,
    opts = {
      notifier = {
        enabled = true,
        style   = "fancy",
        timeout = 3000,
      },
      -- Dashboard minimalista al abrir Neovim sin archivo
      dashboard = {
        enabled = true,
        sections = {
          { section = "header" },
          { section = "keys",   gap = 1 },
          { section = "recent_files" },
          { section = "startup" },
        },
      },
      -- Scroll suave
      scroll = { enabled = true },
    },
  },
}
