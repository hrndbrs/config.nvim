-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Core Neovim options
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.autoindent = true
vim.opt.encoding = "UTF-8"
vim.opt.shiftwidth = 2
vim.opt.textwidth = 0
vim.opt.expandtab = true
vim.opt.breakindent = true

-- General options
vim.opt.syntax = "on"
vim.opt.mouse = "a"
vim.opt.termguicolors = true
vim.opt.hidden = true
vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.cmdheight = 1
vim.opt.updatetime = 300
vim.opt.signcolumn = "yes"
