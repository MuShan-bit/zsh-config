# Shared interactive environment and Oh My Zsh settings.
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
export ZSH="$HOME/.oh-my-zsh"
export NVM_DIR="$HOME/.nvm"
export EDITOR="nvim"

plugins=(
  git
  zsh-syntax-highlighting
  zsh-autosuggestions
  command-not-found
  extract
)
