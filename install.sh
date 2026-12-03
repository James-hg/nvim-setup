#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")" && pwd -P)"
if ! command -v nvim >/dev/null || ! nvim --headless -u NONE -i NONE -n \
  '+lua if vim.fn.has("nvim-0.13") ~= 1 then vim.cmd("cquit") end' +qa; then
  printf '%s\n' 'Install Neovim 0.13 or newer and put it on PATH first.' >&2
  exit 1
fi
if [[ ! -f "$root/nvim/init.lua" && ! -f "$root/nvim/init.vim" ]]; then
  printf '%s\n' 'The repository is missing its Neovim init file.' >&2
  exit 1
fi

target="$(nvim --headless -u NONE -i NONE -n '+lua io.write(vim.fn.stdpath("config"))' +qa)"
if [[ "$target" -ef "$root/nvim" ]]; then
  printf 'Already using %s\n' "$target"
  exit 0
fi

mkdir -p "$(dirname "$target")"
backup=""
if [[ -e "$target" || -L "$target" ]]; then
  backup="$(mktemp -d "${target}.backup.XXXXXX")"
  mv "$target" "$backup/nvim"
  printf 'Previous config saved at %s\n' "$backup/nvim"
fi
if ! ln -s "$root/nvim" "$target"; then
  if [[ -n "$backup" ]]; then mv "$backup/nvim" "$target"; fi
  exit 1
fi
printf 'Active config: %s -> %s\n' "$target" "$root/nvim"
