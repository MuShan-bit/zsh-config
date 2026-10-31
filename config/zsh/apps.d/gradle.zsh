for _gradle_home in \
  "$HOME/.gradle" \
  "/opt/homebrew/opt/gradle@7" \
  "/usr/local/opt/gradle@7"; do
  if [[ -d "$_gradle_home/bin" ]]; then
    zsh_add_path "$_gradle_home/bin"
    break
  fi
done
unset _gradle_home
