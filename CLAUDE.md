# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Architecture Overview

This is a dual-profile Neovim configuration that supports both standalone Neovim and VSCode Neovim extension. The configuration uses lazy.nvim for plugin management.

### Profile System

The main entry point (`init.lua:18-24`) detects the environment and routes to the appropriate profile:
- **Neovim profile** (`lua/profiles/neovim/`): Full-featured standalone Neovim configuration
- **VSCode profile** (`lua/profiles/vscode/`): Minimal configuration for VSCode Neovim extension

Each profile has its own:
- `init.lua`: Profile initializer that loads other modules
- `options.lua`: Vim options specific to the profile
- `keymaps.lua`: Key mappings (shared base mappings, but different implementations)
- `plugins.lua`: Plugin specifications (returns a table for lazy.nvim)
- `autocmds.lua`: Autocommands (currently empty in both profiles)

The VSCode profile uses a separate lockfile (`lazy-lock-vscode.json`) to maintain independent plugin versions.

### LSP Configuration

The Neovim profile includes built-in LSP support for Python only (`lua/profiles/neovim/lsp.lua`):
- Auto-detects `pyright-langserver` or `pylsp` in PATH
- Automatically finds project root using markers (`.git`, `pyproject.toml`, etc.)
- Detects virtual environments via `VIRTUAL_ENV` or searches for `.venv`/`venv` directories
- Uses Neovim's built-in `vim.lsp.config` and `vim.lsp.enable()` APIs (no external LSP plugin)

### Key Mappings Philosophy

Both profiles share common base mappings:
- Leader key: Space
- `<leader>y/p`: System clipboard operations
- `jk`: Escape in insert mode
- `</>`​: Visual mode indent keeping selection
- `<leader>ff`: File finder
- `<leader>t`: Terminal toggle
- `<leader>sp`: Show problems/diagnostics

The Neovim profile implements these with Telescope (with fallbacks), while the VSCode profile delegates to VSCode actions via `require('vscode').action()`.

## Testing Changes

Since this is a Neovim configuration, testing is primarily manual:

**For Neovim profile changes:**
```bash
nvim  # Launch Neovim to test changes
```

**For VSCode profile changes:**
1. Open VSCode with Neovim extension enabled
2. VSCode will detect `vim.g.vscode` and load the VSCode profile

**Plugin management:**
```vim
:Lazy sync  " Sync plugins with specifications
:Lazy update  " Update all plugins
:Lazy clean  " Remove unused plugins
```

## Modifying Profiles

When adding new functionality, consider which profile needs it:
- UI features (colorschemes, statuslines): Neovim profile only
- Text manipulation/motions: Both profiles (VSCode has its own UI)
- LSP features: Consider if VSCode already provides it natively

When adding plugins:
- Neovim profile: Add to `lua/profiles/neovim/plugins.lua`
- VSCode profile: Add to `lua/profiles/vscode/plugins.lua` (keep minimal)

## Python LSP Specifics

The LSP configuration in `lua/profiles/neovim/lsp.lua` is loaded via `pcall`, so it fails gracefully if no Python LSP is installed. It will show a warning notification if neither pyright nor pylsp is available.

LSP keymaps are only set up on LspAttach:
- `gd`: Go to definition
- `gr`: Find references
- `K`: Hover documentation
- `<leader>rn`: Rename symbol
- `<leader>ca`: Code actions
- `<leader>fm`: Format buffer
