return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    vim.opt.showcmd = true
    vim.opt.showcmdloc = 'statusline'
    vim.opt.showmode = false

    require('lualine').setup({
      options = {
        theme = 'auto',
        icons_enabled = true,
        globalstatus = true,
        component_separators = '',
        section_separators = { left = '', right = '' },
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff', 'diagnostics' },
        lualine_c = {},
        lualine_x = {
          {
            function()
              local reg = vim.fn.reg_recording()
              return reg ~= '' and 'REC @' .. reg or ''
            end,
            color = "DiagnosticError",
          },
          '%S',
          'encoding',
        },
        lualine_y = {
          { 'filetype', icons_enabled = false },
        },
        lualine_z = {
          'location',
        },
      },
    })
  end
}
