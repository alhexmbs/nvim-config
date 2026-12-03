-- =====================================================
-- IA: CodeCompanion — Chat, inline edits y agentes
--     Configurado para Claude (Anthropic)
--
-- SETUP:
--   1. Obtén tu API key en: https://console.anthropic.com
--   2. Agrégala a ~/.bashrc o ~/.zshrc:
--      export ANTHROPIC_API_KEY="sk-ant-..."
--   3. Reinicia Neovim
-- =====================================================
return {
  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("codecompanion").setup({

        -- ─── ADAPTADOR (Claude claude-sonnet-4-5 por defecto) ────────────────────────────
        adapters = {
          anthropic = function()
            return require("codecompanion.adapters").extend("anthropic", {
              env = {
                -- Lee la key de la variable de entorno (nunca hardcodear)
                api_key = "ANTHROPIC_API_KEY",
              },
              schema = {
                model = {
                  default = "claude-sonnet-4-5",
                },
              },
            })
          end,
        },

        -- Usar Claude como adaptador principal
        strategies = {
          chat   = { adapter = "anthropic" },
          inline = { adapter = "anthropic" },
          agent  = { adapter = "anthropic" },
        },

        -- ─── CONFIGURACIÓN DE CHAT ────────────────────────────────────────────────
        display = {
          chat = {
            -- Panel lateral derecho para el chat (no ocupa toda la pantalla)
            window = {
              layout  = "vertical",
              width   = 0.35,     -- 35% de la pantalla
              border  = "rounded",
            },
            -- Muestra el modelo activo en el título del chat
            show_header_separator = true,
          },
          diff = {
            -- Vista de diff para las ediciones inline del agente
            provider = "default",
          },
          action_palette = {
            provider = "telescope",   -- usa Telescope para seleccionar acciones
          },
        },

        -- ─── INLINE ASSISTANT ─────────────────────────────────────────────────────
        -- Al escribir /fix, /explain, /tests en el chat o en modo inline
        inline = {
          layout = "vertical",
        },

        -- ─── PROMPTS PERSONALIZADOS ───────────────────────────────────────────────
        prompt_library = {
          -- Explicar el código seleccionado en español
          ["Explicar código"] = {
            strategy = "chat",
            description = "Explica el código seleccionado en español",
            opts = { short_name = "explain" },
            prompts = {
              {
                role = "user",
                content = function(context)
                  return "Explica este código en español de forma clara y concisa:\n\n```"
                    .. context.filetype .. "\n"
                    .. require("codecompanion.helpers.actions").get_code(context.start_line, context.end_line)
                    .. "\n```"
                end,
              },
            },
          },

          -- Generar tests para el código seleccionado
          ["Generar tests"] = {
            strategy = "chat",
            description = "Genera tests unitarios para el código seleccionado",
            opts = { short_name = "tests" },
            prompts = {
              {
                role = "user",
                content = function(context)
                  return "Genera tests unitarios completos para este código en "
                    .. context.filetype .. ":\n\n```"
                    .. context.filetype .. "\n"
                    .. require("codecompanion.helpers.actions").get_code(context.start_line, context.end_line)
                    .. "\n```"
                end,
              },
            },
          },

          -- Revisar código generado por IA
          ["Revisar código IA"] = {
            strategy = "chat",
            description = "Revisa el código como si fuera generado por IA",
            opts = { short_name = "review" },
            prompts = {
              {
                role = "user",
                content = function(context)
                  return "Revisa este código buscando: errores lógicos, edge cases no manejados, "
                    .. "problemas de seguridad y mejoras de rendimiento. Responde en español:\n\n```"
                    .. context.filetype .. "\n"
                    .. require("codecompanion.helpers.actions").get_code(context.start_line, context.end_line)
                    .. "\n```"
                end,
              },
            },
          },
        },
      })

      -- ─── ATAJOS DE CODECOMPANION ──────────────────────────────────────────────
      local map = function(mode, key, cmd, desc)
        vim.keymap.set(mode, key, cmd, { desc = desc, noremap = true, silent = true })
      end

      -- <leader>aa → Abrir chat (panel lateral)
      map("n", "<leader>aa", "<cmd>CodeCompanionChat Toggle<cr>",  "IA: toggle chat")
      -- <leader>an → Nueva conversación de chat
      map("n", "<leader>an", "<cmd>CodeCompanionChat<cr>",          "IA: nuevo chat")
      -- <leader>ai → Inline assistant (en la línea actual)
      map("n", "<leader>ai", "<cmd>CodeCompanion<cr>",              "IA: inline assistant")
      -- <leader>ap → Action palette (menú de acciones IA)
      map("n", "<leader>ap", "<cmd>CodeCompanionActions<cr>",       "IA: paleta de acciones")

      -- En modo visual: enviar selección al chat
      map("v", "<leader>aa", "<cmd>CodeCompanionChat Add<cr>",      "IA: añadir selección al chat")
      -- En modo visual: inline edit de la selección
      map("v", "<leader>ai", "<cmd>CodeCompanion<cr>",              "IA: editar selección")
    end,
  },
}
