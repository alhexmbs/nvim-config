-- =====================================================
-- HTTP: Kulala.nvim — cliente REST dentro de Neovim
-- =====================================================
-- CONFLICTO CORREGIDO: <leader>rk para scratchpad
-- (antes era <leader>rn que chocaba con LSP rename)
-- =====================================================
return {
  {
    "mistweaverco/kulala.nvim",
    ft = { "http", "rest" },   -- carga solo cuando abres un .http o .rest
    config = function()
      require("kulala").setup({
        default_view = "body",
        default_env  = "dev",
        debug        = false,
        formatters   = {
          json = { "jq", "." },
          xml  = { "xmllint", "--format", "-" },
          html = { "xmllint", "--format", "--html", "-" },
        },
        icons = {
          inlay  = { loading = "⏳", done = "✅", error = "❌" },
          lualine = "🐼",
        },
      })

      local map = function(key, fn, desc)
        vim.keymap.set('n', key, fn, { desc = desc, noremap = true, silent = true })
      end

      map('<leader>rr', function() require('kulala').run() end,         "HTTP: ejecutar petición")
      map('<leader>ri', function() require('kulala').inspect() end,     "HTTP: inspeccionar cURL")
      map('<leader>rv', function() require('kulala').toggle_view() end, "HTTP: alternar body/headers")
      -- CORREGIDO: era <leader>rn, ahora <leader>rk (k = kulala scratchpad)
      map('<leader>rk', function() require('kulala').scratchpad() end,  "HTTP: abrir scratchpad")
    end,
  },
}
