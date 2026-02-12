-- Built-in LSP setup for Python only
-- Ref: Neovim LSP docs: https://neovim.io/doc/user/lsp.html

local function executable_in_path(cmd)
  return vim.fn.executable(cmd) == 1
end

-- Prefer pyright if available; otherwise try pylsp
local server_name
local server_cmd

if executable_in_path('pyright-langserver') then
  server_name = 'pyright'
  server_cmd = { 'pyright-langserver', '--stdio' }
elseif executable_in_path('pylsp') then
  server_name = 'pylsp'
  server_cmd = { 'pylsp' }
else
  vim.schedule(function()
    vim.notify('No Python LSP found. Install pyright or pylsp', vim.log.levels.WARN)
  end)
  return
end

-- Define config using built-in API
local function find_project_root()
  local start = vim.api.nvim_buf_get_name(0)
  if start == '' then
    start = vim.loop.cwd()
  end
  local markers = { 'pyproject.toml', 'setup.cfg', 'setup.py', 'requirements.txt', '.git' }
  local found = vim.fs.find(markers, { upward = true, path = start })[1]
  if found then
    return vim.fs.dirname(found)
  end
  return vim.loop.cwd()
end

local function detect_python_venv()
  -- 1) If VIRTUAL_ENV is set, use it
  local env_path = vim.env.VIRTUAL_ENV
  if env_path and env_path ~= '' then
    local parent = vim.fs.dirname(env_path)
    local name = vim.fs.basename(env_path)
    return parent, name
  end
  -- 2) Look for .venv or venv in project root
  local root = find_project_root()
  for _, candidate in ipairs({ '.venv', 'venv' }) do
    local candidate_path = root .. '/' .. candidate
    local stat = vim.loop.fs_stat(candidate_path)
    if stat and stat.type == 'directory' then
      return root, candidate
    end
  end
  return nil, nil
end

local python_settings = {
  analysis = {
    typeCheckingMode = 'basic',
  },
}

if server_name == 'pyright' then
  local venv_parent, venv_name = detect_python_venv()
  if venv_parent and venv_name then
    python_settings.venvPath = venv_parent
    python_settings.venv = venv_name
  end
end

vim.lsp.config[server_name] = vim.tbl_deep_extend('force', vim.lsp.config[server_name] or {}, {
  cmd = server_cmd,
  filetypes = { 'python' },
  root_markers = { '.git', 'pyproject.toml', 'setup.cfg', 'setup.py', 'requirements.txt' },
  settings = server_name == 'pyright' and { python = python_settings } or {},
})

-- Enable the server
vim.lsp.enable(server_name)

-- Optional: diagnostics config
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  update_in_insert = false,
})

-- Optional: a few helpful keymaps on attach
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('PythonLspKeymaps', { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local map = function(mode, lhs, rhs)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true })
    end
    map('n', 'gd', vim.lsp.buf.definition)
    map('n', 'gr', vim.lsp.buf.references)
    map('n', 'K', vim.lsp.buf.hover)
    map('n', '<leader>rn', vim.lsp.buf.rename)
    map('n', '<leader>ca', vim.lsp.buf.code_action)
    map('n', '<leader>fm', function()
      vim.lsp.buf.format({ async = true })
    end)
  end,
})


