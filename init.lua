-- Bootstrap lazy.nvim if not installed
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

require('options')
require('keymaps')
require('autocmds')

require('lazy').setup(require('plugins'))

-- Enable LSP servers (each configured in lsp/<name>.lua)
-- Servers whose binary isn't in PATH are silently skipped
vim.lsp.enable({
  'pyright',
  'ts_ls',
  'cssls',
  'html',
  'gopls',
  'rust_analyzer',
  'zls',
  'marksman',
  'jsonls',
})
