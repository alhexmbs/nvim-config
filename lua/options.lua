-- ================
-- OPCIONES BÁSICAS
-- ================
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.smartindent = false
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"   -- Portapapeles compartido con el sistema
vim.opt.cursorline = true
vim.opt.mouse = 'a'
vim.opt.autoindent = true
vim.opt.breakindent = true
vim.opt.signcolumn = "yes"          -- Evita que el texto salte al aparecer signos LSP
vim.opt.scrolloff = 8               -- Mantiene 8 líneas de margen al scrollear
vim.opt.updatetime = 250            -- Respuesta más rápida del LSP (default: 4000ms)
vim.opt.splitright = true           -- Paneles nuevos se abren a la derecha
vim.opt.splitbelow = true           -- Paneles nuevos se abren abajo

-- Indentación específica para Python (evita comportamientos raros)
vim.g.python_indent = {
  open_paren = 4,
  nested_paren = 4,
  continue = 4,
  closed_paren_align_last_line = false,
}

-- Necesario para que obsidian.nvim renderice checkboxes y links en Markdown
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.conceallevel = 2
  end,
})
