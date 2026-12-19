return {
  "akinsho/bufferline.nvim",
  dependencies = 'nvim-tree/nvim-web-devicons',
  lazy = false,
  priority = 500,
  config = function()
    local selected = {
      fg = { highlight = "Normal", attribute = "fg" },
      bg = { highlight = "Visual", attribute = "bg" },
      bold = false,
      italic = false,
    }
    require("bufferline").setup({
      options = {
        numbers = "ordinal",
        indicator = { style = "none" },
        separator_style = { "", "" },
        show_buffer_icons = false,
        show_buffer_close_icons = false,
        show_close_icon = false,
        modified_icon = "●",
        diagnostics = false,
      },
      highlights = {
        fill = { bg = "NONE" },
        background = { bg = "NONE" },
        buffer_selected = { bg = "NONE" },
        buffer_visible = { bg = "NONE" },
        separator = { bg = "NONE" },
        separator_selected = { bg = "NONE" },
        separator_visible = { bg = "NONE" },
      },
    })
  end,
}
