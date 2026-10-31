autoload -U add-zsh-hook

_load_nvmrc_last=""

load-nvmrc() {
  local nvmrc_path
  nvmrc_path="$(nvm_find_nvmrc 2>/dev/null)"

  if [[ -z "$nvmrc_path" ]]; then
    if [[ -n "$_load_nvmrc_last" ]]; then
      _load_nvmrc_last=""
      nvm use default >/dev/null 2>&1
    fi
    return
  fi

  if [[ "$nvmrc_path" == "$_load_nvmrc_last" ]]; then
    return
  fi

  _load_nvmrc_last="$nvmrc_path"

  local version
  version="$(cat "$nvmrc_path")"

  if [[ "$(nvm version)" != "$(nvm version "$version")" ]]; then
    nvm use "$version"
  fi
}

add-zsh-hook chpwd load-nvmrc
load-nvmrc
