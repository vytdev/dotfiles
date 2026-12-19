return {
  'saghen/blink.cmp',
  branch = 'main',
  event = { 'InsertEnter', 'CmdlineEnter' },

  dependencies = {
    'saghen/blink.lib',
    'rafamadriz/friendly-snippets',
  },

  build = function()
    require('blink.cmp').build():pwait()
  end,

  opts = {
    keymap = { preset = 'enter' },

    completion = {
      documentation = { auto_show = true },
      -- ghost_text = { enabled = true },

      -- fix weird icon cut-off
      menu = {
        draw = {
          components = {
            kind_icon = {
              text = function(ctx)
                return ctx.kind_icon .. ctx.icon_gap .. ' '
              end
            }
          }
        }
      }

    },

    signature = { enabled = true },

    -- disable cmdline completion when typing shell command
    sources = {
      providers = {
        cmdline = {
          enabled = function()
            return vim.fn.getcmdtype() ~= ':' or
                   not vim.fn.getcmdline():match("^[%%0-9,'<>%-]*!")
          end
        }
      }
    },

    fuzzy = { implementation = 'prefer_rust_with_warning' },
  },
}
