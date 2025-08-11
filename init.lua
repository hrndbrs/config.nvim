-- Install lazy.nvim if it's not already installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)
vim.opt.fillchars:append({ eob = " " })
vim.opt.clipboard = "unnamedplus"

-- Set global leader key
vim.g.mapleader = " "

-- Load core options
require("core.options")

-- Setup lazy.nvim and load plugins
require("plugins")

-- Load keymaps (requires plugins to be loaded for some mappings like which-key)
require("core.keymaps")

-- Setup LSP
require("lsp")

-- Set colorscheme
-- vim.cmd.colorscheme("solarized-osaka")
-- vim.cmd.colorscheme("nordfox")
vim.cmd.colorscheme("carbonfox")
