zsh_add_path "$HOME/Library/Application Support/JetBrains/Toolbox/scripts"

___MY_VMOPTIONS_SHELL_FILE="${HOME}/.jetbrains.vmoptions.sh"
if [[ -f "$___MY_VMOPTIONS_SHELL_FILE" ]]; then
  source "$___MY_VMOPTIONS_SHELL_FILE"
fi
unset ___MY_VMOPTIONS_SHELL_FILE
