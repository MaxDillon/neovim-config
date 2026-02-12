-- Basic options for Neovim profile

-- leader is set in keymaps file to ensure order; keep minimal options here
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.updatetime = 250
vim.opt.signcolumn = 'yes'

-- Diagnostics
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  update_in_insert = false,
})


