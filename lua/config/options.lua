-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.g.lazyvim_colorscheme = "tokyonight-night"

vim.opt.shell = "/bin/bash"
vim.opt.hlsearch = true
vim.opt.showmatch = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.scrolloff = 10
vim.opt.wrap = true
vim.opt.ruler = true
vim.opt.directory = "/tmp//"
vim.opt.laststatus = 2
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.visualbell = true
vim.opt.mouse = ""
vim.opt.termguicolors = true

vim.opt.wildignore:append({
  "*/tmp/*",
  "*.so",
  "*.swp",
  "*.zip",
  "*.exe",
  "target",
  "bower_components",
  "dist",
  "node_modules",
  "virtual_env",
})

if vim.fn.executable("ag") == 1 then
  vim.opt.grepprg = "ag --vimgrep"
end

vim.g.task_rc_override = "rc.defaultwidth=0"
