-- General Neovim settings
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Basic options
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.wrap = false
vim.opt.breakindent = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.signcolumn = "yes"

-- Undotree settings
vim.opt.undofile = true
vim.opt.undolevels = 10000

-- System clipboard
vim.opt.clipboard = "unnamedplus"

-- Better completion experience
vim.opt.completeopt = "menuone,noselect"

-- Font settings
vim.opt.guifont = "JetBrainsMono Nerd Font:h13"
vim.opt.linespace = 2

-- Enable font features
vim.g.neovide_font_features = {
	"liga", -- Enable ligatures
	"calt", -- Enable contextual alternates
	"ss01", -- Enable stylistic set 1
	"zero", -- Enable slashed zero
}

-- Color modifications
vim.cmd([[
  hi Normal guibg=#2b2b2b
  hi LineNr guifg=#606366
  hi CursorLine guibg=#323232
  hi Visual guibg=#214283
]])
