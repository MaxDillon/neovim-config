return {
  -- Keep VSCode profile minimal; plenary is commonly useful
  { 'nvim-lua/plenary.nvim' },
  -- bufjump can still be useful inside VSCode
  {
    'kwkarlwang/bufjump.nvim',
    config = function()
      require('bufjump').setup()
    end,
  },
}


