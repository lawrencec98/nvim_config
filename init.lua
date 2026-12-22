vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set softtabstop=4")

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.autoindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true

vim.g.mapleader = " "
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

vim.o.winborder = "rounded"
vim.lsp.enable("clangd")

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

local opts = {}

require("lazy").setup({
  spec = {
    { import = "plugins" },  -- loads every file in lua/plugins/
  },
})

vim.diagnostic.config({
  virtual_text = true,      -- error message at the end of the line
  signs = true,             -- icons in the left column
  underline = true,         -- squiggly/underlined code
  severity_sort = true,     -- errors above warnings
  float = { border = "rounded" },
})

require("config.keymaps")

vim.cmd.colorscheme "gruvbox"
