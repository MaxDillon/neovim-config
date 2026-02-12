local function find_project_root()
  local start = vim.api.nvim_buf_get_name(0)
  if start == '' then
    start = vim.uv.cwd()
  end
  local markers = { 'pyproject.toml', 'setup.cfg', 'setup.py', 'requirements.txt', '.git' }
  local found = vim.fs.find(markers, { upward = true, path = start })[1]
  if found then
    return vim.fs.dirname(found)
  end
  return vim.uv.cwd()
end

local function detect_python_venv()
  local env_path = vim.env.VIRTUAL_ENV
  if env_path and env_path ~= '' then
    local parent = vim.fs.dirname(env_path)
    local name = vim.fs.basename(env_path)
    return parent, name
  end
  local root = find_project_root()
  for _, candidate in ipairs({ '.venv', 'venv' }) do
    local candidate_path = root .. '/' .. candidate
    local stat = vim.uv.fs_stat(candidate_path)
    if stat and stat.type == 'directory' then
      return root, candidate
    end
  end
  return nil, nil
end

local settings = {
  python = {
    analysis = {
      typeCheckingMode = 'basic',
    },
  },
}

local venv_parent, venv_name = detect_python_venv()
if venv_parent and venv_name then
  settings.python.venvPath = venv_parent
  settings.python.venv = venv_name
end

return {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.cfg', 'setup.py', 'requirements.txt', '.git' },
  settings = settings,
}
