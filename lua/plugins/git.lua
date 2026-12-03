-- =====================================================
-- GIT: gitsigns + toggleterm (para Lazygit flotante)
-- =====================================================
return {
  -- ─── SIGNOS EN EL MARGEN + BLAME INLINE ──────────────────────────────────────
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
      },
      current_line_blame = true,
      current_line_blame_opts = {
        delay        = 600,
        virt_text_pos = "eol",
      },
      on_attach = function(buf)
        local gs  = require("gitsigns")
        local map = function(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = buf, desc = desc })
        end
        map("n", "]h",          gs.next_hunk,    "Git: siguiente cambio")
        map("n", "[h",          gs.prev_hunk,    "Git: cambio anterior")
        map("n", "<leader>hp",  gs.preview_hunk, "Git: previsualizar hunk")
        map("n", "<leader>hr",  gs.reset_hunk,   "Git: revertir hunk")
        map("n", "<leader>hs",  gs.stage_hunk,   "Git: stage hunk")
        map("n", "<leader>hb",  function() gs.blame_line({ full = true }) end, "Git: blame completo")
      end,
    },
  },

  -- ─── TERMINAL FLOTANTE (para Lazygit y otros) ────────────────────────────────
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    opts = {
      size      = 20,
      direction = "float",
      float_opts = { border = "rounded" },
      -- <C-\> abre/cierra el terminal flotante en cualquier momento
      open_mapping = [[<C-\>]],
    },
  },
}
