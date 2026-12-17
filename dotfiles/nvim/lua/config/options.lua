------------------------------------------------------------
-- General Neovim settings and configuration
-----------------------------------------------------------

-- Default options are not included
-- See: https://neovim.io/doc/user/vim_diff.html
-- [2] Defaults - *nvim-defaults*

local o = vim.o       -- Set options
local opt = vim.opt

-----------------------------------------------------------
-- General
-----------------------------------------------------------
o.mouse = 'a'                       -- Enable mouse support
o.clipboard = 'unnamedplus'         -- Copy/paste to system clipboard
o.cursorline = true                 -- Highlight current line
o.cursorlineopt = "number"          -- Highlight current line number
o.swapfile = true                   -- Swapfile for recovery
o.completeopt = 'menuone,noinsert,noselect'  -- Autocomplete options
opt.path:append("./")               -- Make directories relative

-----------------------------------------------------------
-- Neovim UI
-----------------------------------------------------------
o.number = true           -- Show line numbers
o.relativenumber = true   -- Show relative line numbers
o.showmatch = true        -- Highlight matching parenthesis
o.foldmethod = 'marker'   -- Enable folding (default 'foldmarker')
o.splitright = true       -- Vertical split to the right
o.splitbelow = true       -- Horizontal split to the bottom
o.ignorecase = true       -- Ignore case letters when search
o.smartcase = true        -- Ignore lowercase for the whole pattern
o.wrap = true             -- Enable wrapping
o.linebreak = true        -- Wrap on word boundary
o.breakindent = true      -- Keep indentation on wrapped lines
o.laststatus = 3          -- Set global statusline
o.inccommand = "nosplit"  -- Set Ex command previews
o.termguicolors = true    -- Enable 24-bit RGB colors
o.cmdheight = 1           -- Set cmd height
o.hlsearch = false        -- Disable highlight searching

o.guicursor = "n-v-c:block-Cursor,i-ci-ve:ver25-lCursor,r-cr:hor20,o:hor50" -- Map GUI Cursor to reflect light/dark mode settings

o.fillchars = "vert:┃,horiz:━,horizup:┻,horizdown:┳,vertleft:┫,vertright:┣,verthoriz:╋" -- Bold window borders

-----------------------------------------------------------
-- Tabs, indent
-----------------------------------------------------------
o.expandtab = true        -- Use spaces instead of tabs
o.shiftwidth = 2          -- Shift 2 spaces when tab
o.tabstop = 2             -- Display tab characters as 2 spaces
o.softtabstop = 2         -- Edit tab characters as 2 spaces
o.smartindent = true      -- Autoindent new lines

-----------------------------------------------------------
-- Memory, CPU
-----------------------------------------------------------
o.hidden = true           -- Enable background buffers
o.history = 1000          -- Remember N lines in history
o.undofile = true         -- Store persistent undo file
o.lazyredraw = false      -- Faster scrolling
o.synmaxcol = 240         -- Max column for syntax highlight
o.updatetime = 250        -- ms to wait for trigger an event


