local opts = { noremap = true, silent = true }
local keymap = vim.keymap.set

-- leader
keymap('n', '<Space>', '', opts)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- clipboard
keymap({ 'n', 'v' }, '<leader>y', '"+y', opts)
keymap({ 'n', 'v' }, '<leader>p', '"+p', opts)

-- basics
keymap('i', 'jk', '<Esc>', opts)
keymap('v', '<', '<gv', opts)
keymap('v', '>', '>gv', opts)
keymap('v', 'P', '"_dP', opts)
keymap('n', '<Esc>', '<Esc>:noh<CR>', opts)

-- VSCode actions
keymap({ 'n', 'v' }, '<leader>ff', function()
  require('vscode').action('workbench.action.quickOpen')
end, opts)

keymap({ 'n', 'v' }, '<leader>t', function()
  require('vscode').action('workbench.action.terminal.toggleTerminal')
end, opts)

keymap({ 'n', 'v' }, '<leader>sp', function()
  require('vscode').action('workbench.actions.view.problems')
end, opts)


