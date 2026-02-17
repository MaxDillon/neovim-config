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

-- find files
keymap({ 'n', 'v' }, '<leader>ff', function() require('telescope.builtin').find_files() end, opts)
keymap({ 'n', 'v' }, '<leader>fF', function() require('telescope.builtin').find_files({ hidden = true }) end, opts)

-- Move to next function with a single key (e.g., Enter or a specific leader)
keymap("n", "<Enter>", "]m", { remap = true, desc = "Jump to next function" })
keymap("n", "<BS>", "[m", { remap = true, desc = "Jump to prev function" })

-- find directories
keymap('n', '<leader>fd', function()
  require('telescope.builtin').find_files({
    find_command = { 'fd', '--type', 'd', '--hidden', '--follow', '--exclude', '.git', '--max-depth', '4', '-X', 'eza', '-d', '-1', '--absolute' },
    prompt_title = 'Find Directories',
  })
end, opts)

-- file explorer
keymap('n', '<leader>n', function()
  local dir = vim.fn.expand('%:p:h')
  if dir == '' or vim.fn.isdirectory(dir) == 0 then
    dir = '.'
  end
  vim.cmd('edit ' .. vim.fn.fnameescape(dir))
end, opts)
keymap('n', '<leader>N', '<cmd>e .<CR>', opts)

-- terminal toggle (C-t from any mode; session persists until manually :q)
local _term_buf = nil
local function toggle_terminal()
  -- If a terminal window is visible, hide it
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].buftype == 'terminal' then
      vim.api.nvim_win_hide(win)
      return
    end
  end
  -- Reuse existing terminal buffer if it's still alive
  if _term_buf and vim.api.nvim_buf_is_valid(_term_buf) then
    vim.cmd('botright split')
    vim.cmd('resize 16')
    vim.api.nvim_win_set_buf(0, _term_buf)
    vim.cmd('startinsert')
  else
    vim.cmd('botright split')
    vim.cmd('resize 16')
    vim.cmd('terminal')
    _term_buf = vim.api.nvim_get_current_buf()
    vim.cmd('startinsert')
  end
end
keymap({ 'n', 'v', 't' }, '<C-`>', toggle_terminal, opts)

-- diagnostics
keymap({ 'n', 'v' }, '<leader>sp', function() require('telescope.builtin').diagnostics() end, opts)
