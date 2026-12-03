-- =====================================================
-- TELESCOPE: Buscador de archivos con fzf nativo
-- =====================================================
return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- fzf nativo compilado en C: ordenes de magnitud más rápido
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          -- Layout más cómodo para pantallas grandes
          layout_strategy = "horizontal",
          layout_config   = { preview_width = 0.55 },
          -- Ignorar carpetas que no queremos indexar
          file_ignore_patterns = {
            "node_modules", ".git/", "__pycache__", ".venv",
            "dist/", "build/", "%.lock",
          },
          mappings = {
            i = {
              ["<C-j>"] = "move_selection_next",
              ["<C-k>"] = "move_selection_previous",
              ["<Esc>"] = "close",
            },
          },
        },
        pickers = {
          find_files = { hidden = true },  -- incluye dotfiles
        },
      })
      -- Activar extensión fzf (el orden importa: primero setup(), luego load)
      telescope.load_extension("fzf")
    end,
  },
}
