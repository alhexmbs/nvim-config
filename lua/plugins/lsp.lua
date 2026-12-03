-- =====================================================
-- LSP: Mason + mason-lspconfig + nvim-lspconfig
--      + Treesitter + conform.nvim (format-on-save)
-- =====================================================
return {
  -- Instala y gestiona LSPs, linters y formateadores
  { "williamboman/mason.nvim", config = true },
  { "williamboman/mason-lspconfig.nvim", config = true },

  -- ─── AUTO-FORMATEO ───────────────────────────────────────────────────────────
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python     = { "ruff_format", "ruff_organize_imports" },
        typescript = { "prettier" },
        javascript = { "prettier" },
        html       = { "prettier" },
        json       = { "prettier" },
        vue        = { "prettier" },
        astro      = { "prettier" },
        go         = { "gofumpt" },
        java       = { "google-java-format" },
        cs         = { "csharpier" },
      },
      format_on_save = { timeout_ms = 500, lsp_fallback = true },
    },
  },

  -- ─── SYNTAX HIGHLIGHTING ─────────────────────────────────────────────────────
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require('nvim-treesitter').setup {
        ensure_installed = {
          "python", "typescript", "go", "lua", "c", "cpp",
          "vim", "bash", "html", "json", "vue", "java",
          "css", "astro", "c_sharp", "markdown", "markdown_inline",
        },
        highlight = { enable = true },
        indent    = { enable = true, disable = { "python" } },
      }
    end,
  },

  -- ─── SERVIDORES LSP ──────────────────────────────────────────────────────────
  {
    "neovim/nvim-lspconfig",
    dependencies = { "williamboman/mason-lspconfig.nvim" },
    config = function()
      local capabilities = require('blink.cmp').get_lsp_capabilities()

      local servers = {
        "ts_ls", "pyright", "gopls", "html", "cssls", "astro",
        "jsonls", "yamlls", "bashls", "vue_ls", "angularls",
        "clangd", "csharp_ls",
      }

      for _, server_name in ipairs(servers) do
        if server_name == "pyright" then
          vim.lsp.enable("pyright", {
            capabilities = capabilities,
            settings = {
              python = {
                analysis = {
                  typeCheckingMode    = "off",   -- reduce ruido en código generado por IA
                  autoSearchPaths     = true,
                  useLibraryCodeForTypes = true,
                },
              },
            },
          })
        else
          vim.lsp.enable(server_name, { capabilities = capabilities })
        end
      end

      -- Atajos LSP (se activan solo cuando el LSP se conecta al buffer)
      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(args)
          local opts = { buffer = args.buf }
          vim.keymap.set('n', 'gd',          vim.lsp.buf.definition,  opts)
          vim.keymap.set('n', 'gr',          vim.lsp.buf.references,  opts)
          vim.keymap.set('n', 'K',           vim.lsp.buf.hover,       opts)
          vim.keymap.set('n', '<leader>rn',  vim.lsp.buf.rename,      opts)   -- Rename
          vim.keymap.set('n', '<leader>ca',  vim.lsp.buf.code_action, opts)   -- Code action
          vim.keymap.set('n', '<leader>di',  vim.diagnostic.open_float, opts) -- Diagnóstico
        end,
      })

      vim.diagnostic.config({
        virtual_text   = true,
        signs          = true,
        underline      = true,
        update_in_insert = false,
      })
    end,
  },

  -- ─── AUTOCOMPLETADO (motor en Rust, sin dependencias extra) ──────────────────
  {
    "saghen/blink.cmp",
    version = "1.*",
    opts = {
      keymap     = { preset = "default" },
      appearance = {
        use_nvim_cmp_as_default = false,
        nerd_font_variant       = "mono",
      },
      sources = {
        default = { "lsp", "snippets", "buffer", "path" },
      },
      snippets  = { preset = "default" },
      completion = {
        accept        = { auto_brackets = { enabled = true } },
        documentation = { auto_show = true, auto_show_delay_ms = 200 },
      },
    },
  },
}
