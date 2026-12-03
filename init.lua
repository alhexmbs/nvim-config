-- ============================================================
-- init.lua — Bootstrap de Neovim para Agentic Coding
-- Estructura modular: cada módulo vive en lua/ o lua/plugins/
-- ============================================================

-- ⚠️  <leader> DEBE definirse antes de cargar lazy.nvim
vim.g.mapleader      = " "
vim.g.maplocalleader = " "

-- ─── OPCIONES BÁSICAS ──────────────────────────────────────────────────────────
require("options")

-- ─── GESTOR DE PLUGINS (lazy.nvim) ────────────────────────────────────────────
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Carga todos los plugins desde lua/plugins/*.lua
require("lazy").setup("plugins", {
  change_detection = { notify = false },  -- no notificar al editar la config
  ui = {
    border = "rounded",
    icons  = {
      cmd    = " ",
      config = "",
      event  = "",
      ft     = " ",
      init   = " ",
      plugin = " ",
      source = " ",
      task   = "✔ ",
    },
  },
})

-- ─── ATAJOS DE TECLADO GLOBALES ────────────────────────────────────────────────
-- (se cargan después de lazy para que los plugins ya existan)
require("keymaps")
