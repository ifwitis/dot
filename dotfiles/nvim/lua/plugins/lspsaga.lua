return {
  "glepnir/lspsaga.nvim",
  event = "LspAttach",
  lazy = false,
  config = function()
    require("lspsaga").setup({
      ui = {
        border = "single",
        devicon = true,
        title = true,
        expand = "◂",
        collapse = "▾",
      },
      symbol_in_winbar = {
        enable = false,
      },
      lightbulb = {
        sign = false,
      },
      -- Navigation within lspsaga window
      finder = {
        keys = {
          shuttle = "<Tab>",
        },
      },
      callhierarchy = {
        keys = {
          shuttle = "<Tab>",
        },
      },
      -- Use enter to open file with definition preview
      definition = {
        keys = {
          edit = "<CR>",
        },
      },
    })
  end,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "nvim-treesitter/nvim-treesitter",
  },
}
