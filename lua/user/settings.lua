vim.g.mapleader = " "
vim.g.maplocalleader = " "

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


-- Keybindings
local keymap = vim.keymap
-- File saving
keymap.set("n", "<leader>s", ":w<CR>", { desc = "Save file" })

-- File moving
keymap.set("n", "<leader>pv", ":Ex<CR>", { desc = "open project navigation" })

-- Window navigation
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Telescope (Fuzzy Finder)
keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files" })
keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Live grep" })
keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
