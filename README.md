# My Neovim setup

This repository contains a snapshot of my Mac's Neovim configuration, based on [smnatale/dotfiles](https://github.com/smnatale/dotfiles/tree/main/nvim). The configuration lives under nvim/. The plugin lockfile stays with the configuration, and nvim-version.txt records the Neovim build used when the snapshot was taken.

## Set up on a Mac

1. Install [Homebrew](https://brew.sh/) and Git if needed. Use the same Neovim build listed in nvim-version.txt where possible. This setup uses Neovim 0.13 features. If your current build is older, install an appropriate [official Neovim release or nightly](https://github.com/neovim/neovim/releases/tag/nightly). The Homebrew HEAD build is another option.

       nvim --version | head -n 1
       brew install --HEAD neovim   # Only if you need the newer build

2. Install the Xcode Command Line Tools if clang or make is unavailable. Finish the macOS installer before proceeding. Telescope's native sorter needs a compiler and build tools.

       xcode-select --install

3. Clone this repository and install the command-line tools and font. Replace OWNER with your GitHub username and authenticate first if the repository is private.

       git clone https://github.com/OWNER/nvim-setup.git
       cd nvim-setup
       brew bundle --file=Brewfile
       bash install.sh
       nvim

   The installer links the repository to Neovim's config path and backs up any config already there. Keep the checkout in place while using it. Let Neovim finish installing plugins on its first launch. The Brewfile includes the Tree-sitter CLI only when the captured config enables the external parser installer.

4. In Apple Terminal, go to **Settings → Profiles → your active profile → Text → Font**. Choose **JetBrainsMono Nerd Font Mono → Regular**. This is the patched font with PostScript name JetBrainsMonoNFM-Regular. Open a new tab with the profile and check the glyphs.

       printf '\uF460 \uF47C \uE5FF \uE5FE \uF4ED \uE691\n'

## Verify the setup

In Neovim, run these one at a time:

    :echo $MYVIMRC
    :verbose nmap <Space>e
    :verbose nmap <Space>sb
    :set number? relativenumber? scrolloff? scrolloffpad?
    :set wrap? linebreak?

Try Space e for the sidebar, Space s b for Telescope buffers, and the mode badge after switching between splits. To check language servers, open a source file and run :checkhealth vim.lsp. Clangd comes from your Xcode toolchain if installed, and the Brewfile supplies Ruff and Lua Language Server. Project-specific formatters remain listed in lua/plugins/formatting.lua inside the config.

## Keep the repository up to date

Once the config is linked, Neovim config edits are edits to the checkout. Review the diff before committing.

    git status --short
    git diff
    git add nvim/
    git commit -m "Update Neovim config"
    git push

Keep API keys and other secrets outside tracked config files.
