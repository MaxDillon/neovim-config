return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,
    config = function()
      require('catppuccin').setup({
        flavour = 'mocha',
      })
      vim.cmd.colorscheme('catppuccin-mocha')
    end,
  },
  {
    'kwkarlwang/bufjump.nvim',
    config = function()
      require('bufjump').setup()
    end,
  },
  {
    'nvim-telescope/telescope.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      require('telescope').setup({})
    end,
  },
  {
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      local harpoon = require('harpoon')
      harpoon:setup()

      local keymap = vim.keymap.set
      keymap('n', '<leader>ea', function() harpoon:list():add() end)
      keymap('n', '<leader>ee', function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

      for i = 1, 9 do
        keymap('n', '<leader>' .. i, function() harpoon:list():select(i) end)
      end
    end,
  },
  {
    'stevearc/oil.nvim',
    config = function()
      require('oil').setup()
    end,
  },
  {
    'lewis6991/gitsigns.nvim',
    config = function()
      require('gitsigns').setup()
    end,
  },
  {
    'coder/claudecode.nvim',
    dependencies = { 'folke/snacks.nvim' },
    config = true,
    keys = {
      { '<leader>ac', '<cmd>ClaudeCode<cr>', desc = 'Toggle Claude' },
      { '<leader>af', '<cmd>ClaudeCodeFocus<cr>', desc = 'Focus Claude' },
      { '<leader>as', '<cmd>ClaudeCodeSend<cr>', mode = 'v', desc = 'Send to Claude' },
    },
  },
}


