# Zsh configuration

Modular Zsh configuration for macOS and Linux. The repository keeps the interactive shell entry point small and loads configuration in phases:

- `config/zsh/core.d/`: environment, PATH helpers, Starship, and Oh My Zsh
- `config/zsh/apps.d/`: application integrations such as NVM, Conda, fzf, Yazi, and zoxide
- `config/zsh/aliases.d/`: aliases
- `config/zsh/local.d/`: machine-specific settings; `*.local.zsh` files are ignored
- `config/zsh/hooks/`: optional hooks, not loaded unless explicitly sourced

## Install

Clone the private repository, then run:

```sh
git clone git@github.com:MuShan-bit/zsh-config.git
cd zsh-config
./install.sh --link
```

The installer backs up an existing `~/.zshrc` and `~/.config/zsh` before linking the repository files. Use `--copy` if you prefer copied files instead of symlinks, or `--dry-run` to inspect actions first.

```sh
./install.sh --copy
./install.sh --dry-run
```

The script detects macOS, Linux, WSL, and other Unix-like environments. Optional tools are enabled only when their commands or common installation paths exist; it does not install packages automatically.

## Optional tools

The configuration works best with `zsh`, Oh My Zsh, Starship, `fzf`, `ripgrep`, `eza`, `zoxide`, NVM, and Conda. Missing optional tools are skipped instead of aborting shell startup.

## Local settings

Put private machine-specific overrides in `config/zsh/local.d/*.local.zsh`. Do not commit API keys or tokens.
