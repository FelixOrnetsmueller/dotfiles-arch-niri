-- 1. Lazy.nvim Pfad
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)

-- 2. Nur den Plugin-Folder laden
local plugins = require("plugins")

-- 3. Lazy.nvim Setup
require("lazy").setup(plugins)
