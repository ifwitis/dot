-----------------------------------------------------------
-- Autocommand functions
-----------------------------------------------------------

-- Define autocommands with Lua APIs
-- See: :h api-autocmd, :h augroup
-- https://neovim.io/doc/user/autocmd.html

local augroup = vim.api.nvim_create_augroup -- Create/get autocommand group
local autocmd = vim.api.nvim_create_autocmd -- Create autocommand

-----------------------------------------------------------
-- General settings
-----------------------------------------------------------

local gen_settings_group = augroup("GeneralSettings", { clear = true })

-- Highlights text when yanked
autocmd("TextYankPost", {
  group = gen_settings_group,
  callback = function()
    vim.hl.hl_op({
      higroup = "YankHighlight",
      timeout = 200,
    })
  end,
})

-- Restore cursor to file position in previous editing session
autocmd("BufReadPost", {
  group = gen_settings_group,
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      vim.cmd('normal! g`"zz')
    end
  end,
})

-- Show cursorline only on active windows
autocmd({ "InsertLeave", "WinEnter" }, {
  group = gen_settings_group,
  callback = function()
    if vim.w.auto_cursorline then
      vim.wo.cursorline = true
      vim.w.auto_cursorline = false
    end
  end,
})

autocmd({ "InsertEnter", "WinLeave" }, {
  group = gen_settings_group,
  callback = function()
    if vim.wo.cursorline then
      vim.w.auto_cursorline = true
      vim.wo.cursorline = false
    end
  end,
})

-- Unbind Shift+K in floating menus
autocmd("BufWinEnter", {
  group = vim.api.nvim_create_augroup("FloatKeymaps", { clear = true }),
  callback = function(ev)
    if vim.api.nvim_win_get_config(0).relative == "" then
      return
    end

    vim.schedule(function()
      pcall(vim.keymap.del, "n", "K", { buffer = ev.buf })
    end)
  end,
})

-----------------------------------------------------------
-- LSP
-----------------------------------------------------------

local lsp_on_attach_group = augroup("LspMappings", {})
local on_attach = require("utils.lsp").on_attach
autocmd("LspAttach", {
  group = lsp_on_attach_group,
  callback = on_attach,
})


-----------------------------------------------------------
-- Neovim Treesitter
-----------------------------------------------------------

local treesitter_init_group = augroup("TreesitterInitialization", {})
autocmd('FileType', {
  group = treesitter_init_group,
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    local available_langs = require('nvim-treesitter').get_available()
    local is_available = vim.tbl_contains(available_langs, lang)
    if is_available then
      local installed_langs = require('nvim-treesitter').get_installed()
      local installed = vim.tbl_contains(installed_langs, lang)
      if not installed then
        require('nvim-treesitter').install(lang):wait()
      end
      vim.treesitter.start()
      require('nvim-treesitter').indentexpr()
    end
  end,
})


-----------------------------------------------------------
-- Colorscheme
-----------------------------------------------------------

local function apply_highlights()
  local transparent = {
    "Normal",
    "NormalNC",
    "SignColumn",
    "EndOfBuffer",
    "LineNr",
    "WinBar",
    "WinBarNC",
    "FoldColumn",
    "NvimTreeNormal",
    "NvimTreeNormalNC",
  }

  for _, name in ipairs(transparent) do
    local hl = vim.api.nvim_get_hl(0, {
      name = name,
      link = false,
    })

    hl.bg = nil
    hl.ctermbg = nil
    vim.api.nvim_set_hl(0, name, hl)
  end

  vim.api.nvim_set_hl(0, "Cursor", { reverse = true })
  vim.api.nvim_set_hl(0, "lCursor", { reverse = true })
  vim.api.nvim_set_hl(0, "WinSeparator", { link = "Comment" })
  vim.api.nvim_set_hl(0, "YankHighlight", { reverse = true })
end

autocmd("ColorScheme", {
  group = augroup("Colorscheme", { clear = true }),
  callback = apply_highlights,
})

apply_highlights()

-----------------------------------------------------------
-- Mini
-----------------------------------------------------------

local mini_pairs_disable_group = augroup("MiniPairsDisableGroup", { clear = true })
autocmd('FileType', {
  group = mini_pairs_disable_group,
  pattern = { 'help', 'markdown', 'gitcommit', 'text', },
  callback = function(event)
    vim.b[event.buf].minipairs_disable = true
  end
})
autocmd('FileType', {
  group = mini_pairs_disable_group,
  pattern = { 'tex' },
  callback = function(event)
    local disabled_keys = { '"', "'", '`' }
    for _, key in ipairs(disabled_keys) do
      vim.keymap.set('i', key, key, {
        buffer = event.buf, nowait = true
      })
    end
  end
})

local mini_pairs_enable_group = augroup("MiniPairsEnableGroup", { clear = true })
autocmd('FileType', {
  group = mini_pairs_enable_group,
  pattern = { 'html' },
  callback = function(args)
    require('mini.pairs').map_buf(args.buf, 'i', '<', {
      action = 'open',
      pair = '<>',
      neigh_pattern = '[^\\][%s,;>%}%]%}]',
    })
  end,
})
autocmd('FileType', {
  group = mini_pairs_enable_group,
  pattern = { 'tex' },
  callback = function(args)
    require('mini.pairs').map_buf(args.buf, 'i', '$', {
      action = 'closeopen',
      pair = '$$',
      neigh_pattern = '[^\\][%s,%$;>%}%]%}]',
    })
    -- disable VimTex mappings
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(args.buf) then
        pcall(vim.keymap.del, 'i', ']]', {
          buffer = args.buf,
        })
      end
    end)
  end,
})


-----------------------------------------------------------
-- Markview
-----------------------------------------------------------
local mkview_group = augroup("MarkviewGroup", { clear = true })
autocmd("FileType", {
  pattern = { "markdown", "rmd" },
  group = mkview_group,
  callback = function()
    vim.opt_local.wrap = false
  end,
})
