local dashboard_header = [[
                             
     ▄▄                       
    ██             █▄         
 ▀▀▄██▄         ▀▀▄██▄▀▀      
 ██ ██▀█▄ █▄ ██▀██ ██ ██ ▄██▀█
 ██ ██ ██▄██▄██ ██ ██ ██ ▀███▄
▄██▄██  ▀██▀██▀▄██▄██▄███▄▄██▀
    ██                        
   ▀▀                         
                                ]]

return {
  'folke/snacks.nvim',
  event = 'VimEnter',
  keys = {
    {
      "<C-`>",
      function() Snacks.terminal.toggle() end,
      mode = { "n", "t" },
      desc = "Toggle terminal",
    }
  },
  config = function()
    require("snacks").setup({
      dashboard = {
        width    = 48,
        pane_gap = 32,
        preset   = {
          header = dashboard_header,
        },
        sections = {
          { section = "header" },
          -- { section = "startup" },
          {
            align = "center",
            padding = 1,
            text = {
              { "v" .. tostring(vim.version()), hl = "SnacksDashboardFooter" },
            },
          },
          { section = "keys",         gap = 1,    padding = 1,            pane = 1 },
          { section = "recent_files", icon = " ", title = "Recent Files", padding = 1, limit = 5 },
        },
      },
      terminal = {
        win = {
          position = "bottom",
          height = 0.25,
          keys = {
            term_normal = false,
          }
        },
      },
      image = {
        enabled = false,
      }
    })
  end,
}
