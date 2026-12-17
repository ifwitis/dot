return {
  "Bekaboo/dropbar.nvim",
  dependencies = {
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
    },
  },
  keys = {
    {
      "<leader>;",
      function() require("dropbar.api").pick() end,
      desc = "Pick breadcrumb",
    },
    {
      "[;",
      function() require("dropbar.api").goto_context_start() end,
      desc = "Go to context start",
    },
    {
      "];",
      function() require("dropbar.api").select_next_context() end,
      desc = "Select next context",
    },
  },
  lazy = false,
  opts = {
    icons = {
      ui = {
        bar = {
          separator = " › ",
        },
      },
    },
    bar = {
      truncate = true,
      padding = { left = 1, right = 1 },
      sources = function(buf)
        local sources = require("dropbar.sources")
        local utils = require("dropbar.utils")
        if vim.bo[buf].ft == "markdown" then
          return { sources.markdown }
        end
        return {
          utils.source.fallback({
            sources.lsp,
            sources.treesitter,
          }),
        }
      end,
    },
    menu = {
      keymaps = {
        ["<CR>"] = function()
          local menu = require("dropbar.utils").menu.get_current()
          if not menu then return end
          local entry = menu.entries[vim.api.nvim_win_get_cursor(menu.win)[1]]
          local component = entry.components[#entry.components]
          if component then
            menu:click_on(component, nil, 1, "l")
          end
        end,
        ["l"] = function()
          local menu = require("dropbar.utils").menu.get_current()
          if not menu then return end
          local entry = menu.entries[vim.api.nvim_win_get_cursor(menu.win)[1]]
          local component = entry.components[1]
          if component then
            menu:click_on(component, nil, 1, "l")
          end
        end,
        [{"q", "h"}] = "<C-w>q",
      }
    }
  },
}
