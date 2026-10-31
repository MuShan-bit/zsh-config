export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"

# Lazy-load NVM only when the command is first used.
NVM_SCRIPT="${NVM_SCRIPT:-$NVM_DIR/nvm.sh}"
if [[ ! -r "$NVM_SCRIPT" ]]; then
  for _nvm_candidate in \
    "$HOME/.nvm/nvm.sh" \
    "/opt/homebrew/opt/nvm/nvm.sh" \
    "/usr/local/opt/nvm/nvm.sh"; do
    if [[ -r "$_nvm_candidate" ]]; then
      NVM_SCRIPT="$_nvm_candidate"
      break
    fi
  done
fi

nvm() {
  unfunction nvm
  if [[ ! -r "$NVM_SCRIPT" ]]; then
    print -u2 "nvm: nvm.sh was not found; set NVM_SCRIPT in local.d"
    return 1
  fi
  source "$NVM_SCRIPT"
  nvm "$@"
}

# Keep the default Node installation available before NVM is loaded.
if [[ -r "$NVM_DIR/alias/default" ]]; then
  NVM_VERSION_DEFAULT="$(< "$NVM_DIR/alias/default")"
  zsh_add_path "$NVM_DIR/versions/node/v$NVM_VERSION_DEFAULT/bin"
fi

unset _nvm_candidate NVM_VERSION_DEFAULT
