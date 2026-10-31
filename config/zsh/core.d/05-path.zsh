# Keep PATH entries unique and add only existing directories.
typeset -U path PATH

zsh_add_path() {
  local item
  for item in "$@"; do
    [[ -d "$item" ]] && path=("$item" $path)
  done
}
