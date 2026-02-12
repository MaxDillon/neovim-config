local opts = { noremap = true, silent = true }
local keymap = vim.keymap.set

-- leader
keymap('n', '<Space>', '', opts)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- clipboard
keymap({ 'n', 'v' }, '<leader>y', '"+y', opts)
keymap({ 'n', 'v' }, '<leader>p', '"+p', opts)

-- escape, indent, paste over
keymap('i', 'jk', '<Esc>', opts)
keymap('v', '<', '<gv', opts)
keymap('v', '>', '>gv', opts)
keymap('v', 'P', '"_dP', opts)
keymap('n', '<Esc>', '<Esc>:noh<CR>', opts)

-- ff via Telescope (fallback to Explore)
keymap({ 'n', 'v' }, '<leader>ff', function()
  local ok, builtin = pcall(require, 'telescope.builtin')
  if ok then
    builtin.find_files({ hidden = true })
  else
    vim.cmd('Explore')
  end
end, opts)

-- terminal toggle
local function toggle_terminal()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.api.nvim_buf_get_option(buf, 'buftype') == 'terminal' then
      vim.api.nvim_win_close(win, true)
      return
    end
  end
  vim.cmd('botright split')
  vim.cmd('resize 12')
  vim.cmd('terminal')
  vim.cmd('startinsert')
end
keymap({ 'n', 'v' }, '<leader>t', toggle_terminal, opts)

-- diagnostics
keymap({ 'n', 'v' }, '<leader>sp', function()
  local ok, builtin = pcall(require, 'telescope.builtin')
  if ok then
    builtin.diagnostics()
  else
    vim.diagnostic.setqflist()
    vim.cmd('copen')
  end
end, opts)



