# Lazy-load Conda when the command is first used.
CONDA_BASE="${CONDA_BASE:-}"
if [[ -z "$CONDA_BASE" ]]; then
  for _conda_candidate in \
    "$HOME/miniconda3" \
    "$HOME/anaconda3" \
    "/opt/homebrew/Caskroom/miniconda/base" \
    "/usr/local/Caskroom/miniconda/base"; do
    if [[ -x "$_conda_candidate/bin/conda" ]]; then
      CONDA_BASE="$_conda_candidate"
      break
    fi
  done
fi

if [[ -n "$CONDA_BASE" ]]; then
  conda() {
    unfunction conda
    __conda_setup="$("$CONDA_BASE/bin/conda" shell.zsh hook 2> /dev/null)"
    if [[ $? -eq 0 ]]; then
      eval "$__conda_setup"
    elif [[ -r "$CONDA_BASE/etc/profile.d/conda.sh" ]]; then
      source "$CONDA_BASE/etc/profile.d/conda.sh"
    else
      zsh_add_path "$CONDA_BASE/bin"
    fi
    unset __conda_setup
    conda "$@"
  }
fi

unset _conda_candidate
