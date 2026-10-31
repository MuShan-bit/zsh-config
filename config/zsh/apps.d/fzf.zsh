if [[ -r "$HOME/.fzf.zsh" ]]; then
  source "$HOME/.fzf.zsh"
fi

export FZF_CTRL_T_COMMAND="rg --files"
export FZF_DEFAULT_COMMAND="$FZF_CTRL_T_COMMAND"
