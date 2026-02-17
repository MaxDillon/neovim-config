return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,
    opts = { flavour = 'mocha' },
    init = function()
      vim.cmd.colorscheme('catppuccin-mocha')
    end,
  },
  {
    'kwkarlwang/bufjump.nvim',
    opts = {},
  },
  {
    'nvim-telescope/telescope.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = {},
  },
  {
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = { 'nvim-lua/plenary.nvim' },
    keys = {
      { "<leader>ea", function() require("harpoon"):list():add() end },
      { "<leader>ee", function() require("harpoon").ui:toggle_quick_menu(require("harpoon"):list()) end },
      { "<leader>1", function() require("harpoon"):list():select(1) end },
      { "<leader>2", function() require("harpoon"):list():select(2) end },
      { "<leader>3", function() require("harpoon"):list():select(3) end },
      { "<leader>4", function() require("harpoon"):list():select(4) end },
      { "<leader>5", function() require("harpoon"):list():select(5) end },
      { "<leader>6", function() require("harpoon"):list():select(6) end },
      { "<leader>7", function() require("harpoon"):list():select(7) end },
      { "<leader>8", function() require("harpoon"):list():select(8) end },
      { "<leader>9", function() require("harpoon"):list():select(9) end },
    },
  },
  {
    "stevearc/oil.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      columns = { "icon" },
      win_options = {
        signcolumn = "yes:2",
      },
    }
  },

  {
    "refractalize/oil-git-status.nvim",
    dependencies = {
      "stevearc/oil.nvim",
    },

    config = true,
  },
  {
    'lewis6991/gitsigns.nvim',
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(bufnr)
        local gitsigns = require('gitsigns')

        local function map(mode, l, r, opts)
          opts = opts or {}
          opts.buffer = bufnr
          vim.keymap.set(mode, l, r, opts)
        end

        -- Navigation
        map('n', ']c', function()
          if vim.wo.diff then
            vim.cmd.normal({ ']c', bang = true })
          else
            gitsigns.nav_hunk('next')
          end
        end)

        map('n', '[c', function()
          if vim.wo.diff then
            vim.cmd.normal({ '[c', bang = true })
          else
            gitsigns.nav_hunk('prev')
          end
        end)

        -- Actions
        map('n', '<leader>hs', gitsigns.stage_hunk, { desc = 'Stage hunk' })
        map('n', '<leader>hr', gitsigns.reset_hunk, { desc = 'Reset hunk' })

        map('v', '<leader>hs', function()
          gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end, { desc = 'Stage hunk' })

        map('v', '<leader>hr', function()
          gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end, { desc = 'Reset hunk' })

        map('n', '<leader>hS', gitsigns.stage_buffer, { desc = 'Stage buffer' })
        map('n', '<leader>hR', gitsigns.reset_buffer, { desc = 'Reset buffer' })
        map('n', '<leader>hp', gitsigns.preview_hunk, { desc = 'Preview hunk' })
        map('n', '<leader>hi', gitsigns.preview_hunk_inline, { desc = 'Preview hunk inline' })

        map('n', '<leader>hb', function()
          gitsigns.blame_line({ full = true })
        end, { desc = 'Blame line' })

        map('n', '<leader>hd', gitsigns.diffthis, { desc = 'Diff this' })

        map('n', '<leader>hD', function()
          gitsigns.diffthis('~')
        end, { desc = 'Diff this ~' })

        map('n', '<leader>hQ', function() gitsigns.setqflist('all') end, { desc = 'Quickfix all hunks' })
        map('n', '<leader>hq', gitsigns.setqflist, { desc = 'Quickfix hunks' })

        -- Toggles
        map('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = 'Toggle line blame' })
        map('n', '<leader>tw', gitsigns.toggle_word_diff, { desc = 'Toggle word diff' })

        -- Text object
        map({ 'o', 'x' }, 'ih', gitsigns.select_hunk, { desc = 'Select hunk' })
      end,
    }
  },
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').install({
        'python', 'javascript', 'typescript', 'tsx', 'css', 'html',
        'go', 'rust', 'zig', 'markdown', 'markdown_inline',
        'lua', 'vim', 'vimdoc', 'json', 'yaml', 'toml',
      })
    end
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
    'folke/which-key.nvim',
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = 'VeryLazy',
    opts = {
      spec = {
        { '<leader>h', group = 'git hunks' },
        { '<leader>e', group = 'harpoon', icon = {icon = '󱡅', color = 'cyan'}},
        { '<leader>a', group = 'claude' },
        { '<leader>f', group = 'find' },
        { '<leader>t', group = 'toggle' },
        { '<leader>s', group = 'search/show' },
        { '<leader>n', desc = 'navigate current' },
        { '<leader>N', desc = 'navigate project' },
        { ']', group = 'next' },
        { '[', group = 'prev' },

        -- Hide harpoon number keys from top-level menu
        { '<leader>1', hidden = true },
        { '<leader>2', hidden = true },
        { '<leader>3', hidden = true },
        { '<leader>4', hidden = true },
        { '<leader>5', hidden = true },
        { '<leader>6', hidden = true },
        { '<leader>7', hidden = true },
        { '<leader>8', hidden = true },
        { '<leader>9', hidden = true },

        -- Hide copy and paste shortcuts
        { '<leader>y', hidden = true },
        { '<leader>p', hidden = true },

        -- Gitsigns keymaps (shown before plugin loads)
        { '<leader>hs', desc = 'Stage hunk' },
        { '<leader>hr', desc = 'Reset hunk' },
        { '<leader>hS', desc = 'Stage buffer' },
        { '<leader>hR', desc = 'Reset buffer' },
        { '<leader>hp', desc = 'Preview hunk' },
        { '<leader>hi', desc = 'Preview hunk inline' },
        { '<leader>hb', desc = 'Blame line' },
        { '<leader>hd', desc = 'Diff this' },
        { '<leader>hD', desc = 'Diff this ~' },
        { '<leader>hQ', desc = 'Quickfix all hunks' },
        { '<leader>hq', desc = 'Quickfix hunks' },
        { '<leader>tb', desc = 'Toggle line blame' },
        { '<leader>tw', desc = 'Toggle word diff' },
      },
    },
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


