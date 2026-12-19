return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    vim.opt.showcmd = true
    vim.opt.showcmdloc = 'statusline'
    vim.opt.showmode = false
    local function modified()
      return vim.bo.modified and "●" or ""
    end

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
        lualine_b = { 'branch', 'diff', },
        lualine_c = {
          {
            modified,
            color = "DiagnosticWarn",
            padding = 1,
          }
        },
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
