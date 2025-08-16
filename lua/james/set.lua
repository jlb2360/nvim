-- Core editor settings
local opt = vim.opt
opt.number = true             -- Show line numbers
opt.relativenumber = true     -- Show relative line numbers
opt.mouse = "a"               -- Enable mouse support
opt.showmode = false          -- Don't show the mode, lualine will do this
opt.clipboard = "unnamedplus" -- Sync with system clipboard
opt.breakindent = true        -- Enable break indent
opt.undofile = true           -- Persist undo history

-- Tab settings
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true          -- Use spaces instead of tabs

-- Search settings
opt.ignorecase = true
opt.smartcase = true

opt.colorcolumn = "80"
