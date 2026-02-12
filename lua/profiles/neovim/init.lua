-- Neovim profile initializer

-- Options and leader
require('profiles.neovim.options')
require('profiles.neovim.keymaps')
require('profiles.neovim.autocmds')

-- Plugins
local specs = require('profiles.neovim.plugins')
require('lazy').setup(specs)

-- LSP (Python only)
pcall(require, 'profiles.neovim.lsp')


