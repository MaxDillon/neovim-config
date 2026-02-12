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
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    opts = {
      ensure_installed = {
        'python', 'javascript', 'typescript', 'tsx', 'css', 'html',
        'go', 'rust', 'zig', 'markdown', 'markdown_inline',
        'lua', 'vim', 'vimdoc', 'json', 'yaml', 'toml',
      },
    },
  },
  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = function()
      require('nvim-treesitter-textobjects').setup({
        select = { lookahead = true },
        move = { set_jumps = true },
      })

      local select_textobject = function(query)
        return function()
          require('nvim-treesitter-textobjects.select').select_textobject(query, 'textobjects')
        end
      end

      local goto_next = function(query)
        return function()
          require('nvim-treesitter-textobjects.move').goto_next_start(query, 'textobjects')
        end
      end

      local goto_prev = function(query)
        return function()
          require('nvim-treesitter-textobjects.move').goto_previous_start(query, 'textobjects')
        end
      end

      -- Select textobjects
      vim.keymap.set({ 'x', 'o' }, 'af', select_textobject('@function.outer'))
      vim.keymap.set({ 'x', 'o' }, 'if', select_textobject('@function.inner'))
      vim.keymap.set({ 'x', 'o' }, 'ac', select_textobject('@class.outer'))
      vim.keymap.set({ 'x', 'o' }, 'ic', select_textobject('@class.inner'))
      vim.keymap.set({ 'x', 'o' }, 'aa', select_textobject('@parameter.outer'))
      vim.keymap.set({ 'x', 'o' }, 'ia', select_textobject('@parameter.inner'))

      -- Move between textobjects
      vim.keymap.set({ 'n', 'x', 'o' }, ']m', goto_next('@function.outer'))
      vim.keymap.set({ 'n', 'x', 'o' }, ']]', goto_next('@class.outer'))
      vim.keymap.set({ 'n', 'x', 'o' }, '[m', goto_prev('@function.outer'))
      vim.keymap.set({ 'n', 'x', 'o' }, '[[', goto_prev('@class.outer'))
    end,
  },
  {
    'saghen/blink.cmp',
    version = '1.*',
    dependencies = { 'rafamadriz/friendly-snippets' },
    opts = {
      keymap = { preset = 'default' },
      completion = { documentation = { auto_show = true } },
      sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
      },
    },
  },
}


