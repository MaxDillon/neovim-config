-- Treesitter-based indentation with fallback
local function ts_indentexpr()
  local buf = vim.api.nvim_get_current_buf()
  local ft = vim.bo[buf].filetype
  local lang = vim.treesitter.language.get_lang(ft)
  if lang and pcall(vim.treesitter.query.get, lang, 'indents') and vim.treesitter.query.get(lang, 'indents') then
    return require('nvim-treesitter').indentexpr()
  end
  return -1
end

_G._ts_indentexpr = ts_indentexpr

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('TreesitterIndent', { clear = true }),
  callback = function()
    vim.bo.indentexpr = "v:lua._ts_indentexpr()"
  end,
})

-- LSP keymaps on attach (supplements Neovim 0.11 built-in defaults)
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('LspKeymaps', { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
    end
    map('n', 'gd', vim.lsp.buf.definition, 'Go to definition')
    map('n', '<leader>fm', function() vim.lsp.buf.format({ async = true }) end, 'Format buffer')
  end,
})
