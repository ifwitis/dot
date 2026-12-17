return {
  -- Theme Installation
  { "folke/tokyonight.nvim",        lazy = false,        priority = 1000 },
  { "catppuccin/nvim",              name = 'catppuccin', lazy = false,   priority = 1000 },
  { "EdenEast/nightfox.nvim",       lazy = false,        priority = 1000 },
  -- { "everviolet/nvim",              name = 'evergarden', lazy = false,   priority = 1000 },
  -- { "sainnhe/everforest",           lazy = false,        priority = 1000 },
  -- { "zenbones-theme/zenbones.nvim", lazy = false,        priority = 1000 },
  -- { "stevedylandev/compline-nvim",  lazy = false,        priority = 1000 },

  -- Theme Manager
  {
    "zaldih/themery.nvim",
    lazy = false,
    priority = 1000,
    keys = {
      { "<leader>th", "<cmd>Themery<CR>", desc = "Choose a theme" },
    },
    config = function()
      require("themery").setup({
        themes = {
          -- Dark
          {
            name = "Default Dark",
            colorscheme = "default",
            before = [[vim.o.background = "dark"]]
          },
          { name = "Tokyo Moon",       colorscheme = "tokyonight-moon" },
          { name = "Tokyo Storm",      colorscheme = "tokyonight-storm" },
          { name = "Catppuccin Mocha", colorscheme = "catppuccin-mocha" },
          { name = "Carbonfox",        colorscheme = "carbonfox" },
          { name = "Nightfox",         colorscheme = "nightfox" },

          -- Light
          {
            name = "Default Light",
            colorscheme = "default",
            before = [[vim.o.background = "light"]]
          },
          { name = "Tokyo Day",        colorscheme = "tokyonight-day" },
          { name = "Dayfox",           colorscheme = "dayfox" },
          { name = "Dawnfox",          colorscheme = "dawnfox" },
          { name = "Catppuccin Latte", colorscheme = "catppuccin-latte" },
        },
        livePreview = true,
      })
    end,
  },
}
