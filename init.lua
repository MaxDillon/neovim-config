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

-- Plugin setup
-- Defer plugin setup to profile-specific initializers

-- Route to profile
local is_vscode = vim.g.vscode ~= nil
if is_vscode then
  require("profiles.vscode.init")
else
  require("profiles.neovim.init")
end
