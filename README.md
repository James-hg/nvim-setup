# My Neovim setup

My Apple Silicon Mac Neovim configuration, based on [smnatale/dotfiles](https://github.com/smnatale/dotfiles/tree/main/nvim), with personal overrides in `nvim/lua/local_settings.lua`. The config uses the native `vim.pack` plugin manager, not Lazy.nvim.

## Install on macOS

### 1. Prerequisites

- Install [Homebrew](https://brew.sh/) for Apple Silicon (normally under `/opt/homebrew`).
- Use Neovim **0.13 or newer**; see `nvim-version.txt` for the previously recorded build. Install an appropriate [official ARM64 release/nightly](https://github.com/neovim/neovim/releases/tag/nightly) or Homebrew HEAD if you need one.
- Install Xcode Command Line Tools for Clang, Make and the Telescope native sorter. Wait for the macOS installer to finish.

```bash
uname -m                    # arm64
nvim --version | head -n 1
xcode-select --install      # only if not already installed
# brew install --HEAD neovim  # only if a suitable Neovim is not installed
```

### 2. Clone and install

```bash
git clone https://github.com/James-hg/nvim-setup.git
cd nvim-setup
brew bundle --file=Brewfile
bash install.sh
nvim
```

The installer links the checkout's `nvim/` directory to Neovim's active configuration path and backs up any existing config before replacing the link. Keep the checkout in place. It does not replace your shell, Git identity or other apps' configurations.

For an isolated test instead of your default configuration, run `NVIM_APPNAME=nvim_test bash install.sh` followed by `NVIM_APPNAME=nvim_test nvim`.

On first launch, allow `vim.pack` to download missing plugins. The checked-in lockfile preserves previously recorded plugin revisions; new plugins from the latest settings are resolved on first launch. Review and commit the generated lockfile once your setup works.

### 3. Syntax highlighting and Markdown

The configuration registers the Tree-sitter installer separately rather than automatically installing all parsers. In Neovim, install the parsers you use:

```vim
:TSInstall markdown markdown_inline latex lua bash c cpp python java javascript typescript tsx json yaml
```

Tree-sitter needs the CLI and Apple's native Clang, which the prerequisites cover. `render-markdown.nvim` and Glow provide Markdown rendering/preview; use `:ConformInfo` to check formatters.

For Apple Terminal, select **Settings → Profiles → Text → Font → JetBrainsMono Nerd Font Mono → Regular** (PostScript name `JetBrainsMonoNFM-Regular`). A Nerd Font is needed for icons.

### 4. Additional language tooling (as needed)

The Brewfile includes ripgrep, fd, Glow, Lua Language Server, Ruff, Delta, Tree-sitter CLI, Node, StyLua, prettierd and shfmt. Clangd is available with the Xcode toolchain.

Install additional tools for the enabled language servers and formatters you actually use:

```bash
# TypeScript/JavaScript, JSON, YAML and formatting
npm install -g typescript typescript-language-server vscode-langservers-extracted yaml-language-server eslint_d @biomejs/biome sql-formatter

# Go and Just (optional)
brew install go gopls gofumpt just
go install golang.org/x/tools/cmd/goimports@latest
```

Make sure the Go bin directory and npm global executables are on PATH. The `just` LSP also needs its separate language-server executable if you use that filetype. See `nvim/lua/plugins/lsp.lua` and `nvim/lua/plugins/formatting.lua` for the configured servers and formatter choices.

### 5. Optional local AI with Ollama

The custom chat panel and Minuet inline completion use a local Ollama endpoint at `127.0.0.1:11434`. AI is optional, and inline suggestions start disabled.

```bash
brew install ollama
brew services start ollama
ollama pull qwen2.5-coder:3b
ollama pull gemma3:4b
ollama list
```

Open `Space o` in Neovim to select a model or enable AI; `Space af` and `Space as` open the floating/sidebar chat controls. In Insert mode, `Ctrl+g a` accepts an inline suggestion when enabled. `ollama ps` shows loaded models. Stop the service with `brew services stop ollama` when you don't need it.

The AI panel can include opted-in workspace files and project guidance in its local model requests; review its Workspace settings before including project files. Chat presets are saved in Neovim's state directory, not the Git checkout.

## Everyday shortcuts

All keys below are Normal-mode unless specified. Leader = Space.

| Shortcut | Action |
| --- | --- |
| `Space e` / `-` | Toggle NvimTree sidebar / floating Oil explorer |
| `Tab` / `Shift+Tab` | Next / previous buffer (visible buffer bar at top) |
| `Space sb` | Search open buffers |
| `Space sf` / `Space sg` | Find files / search project text |
| `Ctrl+j` / `Ctrl+k` | Move cursor to viewport middle, scroll down / up one line, then re-center |
| `J` / `K` | Centered half-page scroll down / up |
| `H` / `M` / `L` | Top / middle / bottom of viewport |
| `Space h` / `Space l` | Focus left / right split |
| `Space v` / `:VR [width]` | Vertical split / resize it |
| `Space w` / `Space q` | Save / close window |
| `Space gd` / `Space gr` | Definition / references |
| `Space gh` / `Space rn` | Documentation / rename |
| `Space ca` | Code actions |
| `Space gg` / `Space gv` | Neogit / Diffview |
| `Space su` | Git status search |
| `Space j` | Floating terminal |
| `Space ?` / `:Shortcuts` | Search shortcuts |
| `:Dashboard` | Reopen the start page |
| `gO` | Search Markdown headings |
| `za` / `z2` / `z3` | Toggle nearest Markdown heading / collapse level 2 / level 3 |
| `:GlowPager [file]` | Preview Markdown |
| `ysiwb` / `ysiwi` / `ysiwm` | Surround word with bold / italic / inline math |
| `Ctrl+Space` (Insert) | Open completion menu |
| `Tab` (Insert) | Accept completion, or indent Markdown list |
| `Shift+Tab` (Insert, Markdown) | Outdent list |

You can still use `:bn`, `:bp` and `:ls`. In terminals where Ctrl+i and Tab send the same keycode, the Normal-mode Tab mapping may replace Ctrl+i's jump-forward behavior.

## Verify

```vim
:echo $MYVIMRC
:checkhealth
:checkhealth vim.lsp
:ConformInfo
:verbose nmap <Space>e
:verbose nmap <Tab>
:verbose nmap <C-j>
:verbose nmap <C-k>
:set showtabline?
:set number? relativenumber? scrolloff? scrolloffpad?
```

Open two files and confirm the tabline, buffer switching, centered scrolling, Markdown list behavior and sidebar. Open a supported source file to test its language server. If using Ollama, test a short chat and inline completion separately.

## Updating and restoring

Your active config is symlinked to this checkout after running the installer. Back up or stash local changes before pulling updates:

```bash
git status --short
git diff
git pull --ff-only
```

Restart Neovim after updating. If you want to restore an earlier config, use the backup path printed by `install.sh`: move the current config symlink aside (do not delete the checkout) and move the saved `nvim` back into its original config path.

To save personal changes:

```bash
git status --short
git diff
git add nvim/ Brewfile README.md install.sh
git commit -m "Update Neovim config"
git push
```

Keep API keys, tokens, machine-specific private paths and personal state outside tracked config files.
