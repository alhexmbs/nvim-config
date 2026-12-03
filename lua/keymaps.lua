-- ===========================
-- ATAJOS DE TECLADO GLOBALES
-- ===========================
-- NOTA: <leader> se define en init.lua ANTES de cargar lazy
-- para que los plugins lo hereden correctamente.

-- ─── EXPLORADOR DE ARCHIVOS (oil.nvim) ────────────────────────────────────────
-- <leader>e → abre el directorio del archivo actual en ventana flotante
vim.keymap.set('n', '<leader>e', function() require('oil').open_float() end,
  { desc = "Explorador (oil) flotante", noremap = true, silent = true })
-- - → sube al directorio padre (navegación rápida)
vim.keymap.set('n', '-', function() require('oil').open() end,
  { desc = "Subir al directorio padre", noremap = true, silent = true })

-- ─── TELESCOPE ────────────────────────────────────────────────────────────────
vim.keymap.set('n', '<leader>f', function() require('telescope.builtin').find_files() end,
  { desc = "Buscar archivos" })
vim.keymap.set('n', '<leader>g', function() require('telescope.builtin').live_grep() end,
  { desc = "Buscar texto (grep)" })
vim.keymap.set('n', '<leader>b', function() require('telescope.builtin').buffers() end,
  { desc = "Listar buffers" })
vim.keymap.set('n', '<leader>/', function() require('telescope.builtin').current_buffer_fuzzy_find() end,
  { desc = "Buscar en buffer actual" })

-- ─── RUTAS DE ARCHIVO (Agentic Coding) ───────────────────────────────────────
-- Copiar ruta absoluta del archivo actual → útil para darle contexto al agente
vim.keymap.set('n', '<leader>cp', function()
  local path = vim.fn.expand('%:p')
  vim.fn.setreg('+', path)
  vim.notify('📋 Copiado: ' .. path, vim.log.levels.INFO, { title = "Ruta del archivo" })
end, { desc = "Copiar ruta absoluta" })

-- Copiar ruta relativa (más compacta para mencionar al agente)
vim.keymap.set('n', '<leader>cr', function()
  local path = vim.fn.expand('%')
  vim.fn.setreg('+', path)
  vim.notify('📋 Copiado: ' .. path, vim.log.levels.INFO, { title = "Ruta relativa" })
end, { desc = "Copiar ruta relativa" })

-- Copiar nombre del archivo solamente (sin ruta)
vim.keymap.set('n', '<leader>cn', function()
  local name = vim.fn.expand('%:t')
  vim.fn.setreg('+', name)
  vim.notify('📋 Copiado: ' .. name, vim.log.levels.INFO, { title = "Nombre de archivo" })
end, { desc = "Copiar nombre de archivo" })

-- Copiar línea actual con ruta (útil para indicar al agente exactamente dónde)
vim.keymap.set('n', '<leader>cl', function()
  local path = vim.fn.expand('%:p')
  local line = vim.fn.line('.')
  local ref  = path .. ':' .. line
  vim.fn.setreg('+', ref)
  vim.notify('📋 Copiado: ' .. ref, vim.log.levels.INFO, { title = "Referencia de línea" })
end, { desc = "Copiar ruta:línea" })

-- ─── GIT (Lazygit con toggleterm) ─────────────────────────────────────────────
vim.keymap.set('n', '<leader>lg', function()
  local ok, tt = pcall(require, 'toggleterm.terminal')
  if not ok then
    vim.notify('toggleterm.nvim no encontrado', vim.log.levels.WARN)
    return
  end
  local lazygit = tt.Terminal:new({
    cmd       = "lazygit",
    hidden    = true,
    direction = "float",
    float_opts = { border = "rounded" },
  })
  lazygit:toggle()
end, { desc = "Lazygit" })

-- ─── COMPILAR C (mantener el atajo original) ──────────────────────────────────
vim.keymap.set('n', '<leader>rc', function()
  local file   = vim.fn.expand('%')
  local output = vim.fn.expand('%:p:r')
  vim.cmd('w')
  vim.cmd('!gcc -Wall -Wextra -fsanitize=address -g ' .. file .. ' -o ' .. output)
  vim.cmd('!' .. output)
end, { desc = "Compilar y ejecutar C", silent = true })

-- ─── INDENTACIÓN TypeScript/JavaScript ───────────────────────────────────────
vim.api.nvim_create_autocmd("FileType", {
  pattern  = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
  callback = function()
    vim.opt_local.indentexpr = ""
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop    = 2
    vim.opt_local.expandtab  = true
    vim.opt_local.smartindent = false
  end,
})
