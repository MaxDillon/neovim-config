-- VSCode profile initializer

require('profiles.vscode.options')
require('profiles.vscode.keymaps')
require('profiles.vscode.autocmds')

local specs = require('profiles.vscode.plugins')
require('lazy').setup(specs, {
  lockfile = vim.fn.stdpath('config') .. '/lazy-lock-vscode.json',
})


