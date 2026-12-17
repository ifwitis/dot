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
        buffer_selected = selected,
        numbers_selected = selected,
        modified_selected = selected,
      },
    })
  end,
}
