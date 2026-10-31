#!/usr/bin/env zsh

# Load modular Zsh configuration in deterministic phases.
typeset -g ZSH_CONFIG_DIR="${ZSH_CONFIG_DIR:-$HOME/.config/zsh}"

_zsh_source_dir() {
  local dir="$1"
  local file

  [[ -d "$dir" ]] || return 0

  for file in "$dir"/*.zsh(N); do
    [[ -r "$file" ]] && source "$file"
  done
}

_zsh_source_dir "$ZSH_CONFIG_DIR/core.d"
_zsh_source_dir "$ZSH_CONFIG_DIR/apps.d"
_zsh_source_dir "$ZSH_CONFIG_DIR/aliases.d"
_zsh_source_dir "$ZSH_CONFIG_DIR/local.d"

unfunction _zsh_source_dir
