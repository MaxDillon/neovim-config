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

-- Treesitter highlighting (main branch requires manual vim.treesitter.start())
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('TreesitterHighlight', { clear = true }),
  callback = function()
    local buf = vim.api.nvim_get_current_buf()
    local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
    if lang and pcall(vim.treesitter.language.inspect, lang) then
      vim.treesitter.start(buf, lang)
    end
  end,
})

-- :LspRestart command for built-in LSP (no lspconfig)
vim.api.nvim_create_user_command('LspRestart', function()
  local clients = vim.lsp.get_clients({ bufnr = 0 })
  if #clients == 0 then
    vim.notify('No LSP clients attached to this buffer', vim.log.levels.WARN)
    return
  end
  for _, client in ipairs(clients) do
    local name = client.name
    vim.lsp.stop_client(client.id)
    vim.notify('Restarting ' .. name .. '...')
  end
  vim.defer_fn(function() vim.cmd('edit') end, 500)
end, { desc = 'Restart LSP clients attached to the current buffer' })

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
