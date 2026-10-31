#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MODE="link"
DRY_RUN=0
BACKUP=1

usage() {
  cat <<'USAGE'
Usage: ./install.sh [options]

Options:
  --link        Link ~/.zshrc and ~/.config/zsh to this checkout (default)
  --copy        Copy files instead of creating symlinks
  --dry-run     Show actions without changing files
  --no-backup   Do not move existing targets into a timestamped backup
  -h, --help    Show this help
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --link) MODE="link" ;;
    --copy) MODE="copy" ;;
    --dry-run) DRY_RUN=1 ;;
    --no-backup) BACKUP=0 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

OS_NAME="$(uname -s 2>/dev/null || printf unknown)"
case "$OS_NAME" in
  Darwin*) PLATFORM="macOS" ;;
  Linux*)
    if grep -qi microsoft /proc/version 2>/dev/null; then PLATFORM="WSL"; else PLATFORM="Linux"; fi
    ;;
  *) PLATFORM="$OS_NAME" ;;
esac

BACKUP_ROOT="$HOME/.config/zsh-backups/$(date +%Y%m%d-%H%M%S)"

log() { printf '[zsh-config] %s\n' "$*"; }
run() {
  if (( DRY_RUN )); then
    printf '+ '; printf '%q ' "$@"; printf '\n'
  else
    "$@"
  fi
}

backup_target() {
  local target="$1" relative="$2" destination
  [[ -e "$target" || -L "$target" ]] || return 0

  destination="$BACKUP_ROOT/$relative"
  log "Backup: $target -> $destination"
  run mkdir -p "$(dirname "$destination")"
  run mv "$target" "$destination"
}

install_target() {
  local source="$1" target="$2" relative="$3"
  if [[ "$MODE" == link && -L "$target" && "$(readlink "$target")" == "$source" ]]; then
    log "Already linked: $target"
    return 0
  fi

  if (( BACKUP )); then
    backup_target "$target" "$relative"
  elif [[ -e "$target" || -L "$target" ]]; then
    echo "Refusing to overwrite existing target without backup: $target" >&2
    exit 1
  fi

  run mkdir -p "$(dirname "$target")"
  if [[ "$MODE" == link ]]; then
    log "Link: $target -> $source"
    run ln -s "$source" "$target"
  else
    log "Copy: $source -> $target"
    run mkdir -p "$target"
    run cp -R "$source/." "$target/"
  fi
}

log "Platform: $PLATFORM"
log "Mode: $MODE"
if (( BACKUP )); then
  log "Backups: $BACKUP_ROOT"
fi

install_target "$ROOT_DIR/.zshrc" "$HOME/.zshrc" ".zshrc"
install_target "$ROOT_DIR/config/zsh" "$HOME/.config/zsh" "config-zsh"

log "Installed. Start a new Zsh session to load the configuration."
log "Optional commands: zsh=$(command -v zsh || true), fzf=$(command -v fzf || true), zoxide=$(command -v zoxide || true), rg=$(command -v rg || true), eza=$(command -v eza || true)"
