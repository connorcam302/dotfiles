#!/usr/bin/env bash
# Symlink every file under ./home into $HOME, mirroring its path.
# Anything already there (that isn't already our symlink) is moved to
# ~/.dotfiles-backup/<timestamp>/ first, so nothing is lost.
#
#   ./install.sh            link everything
#   ./install.sh --dry-run  show what would happen
#   ./install.sh --brew     also run `brew bundle` on the Brewfile
#   ./install.sh --no-mise  skip installing mise and its tools

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$DOTFILES/home"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
DRY=0
BREW=0
MISE=1

for arg in "$@"; do
  case "$arg" in
    --dry-run|-n) DRY=1 ;;
    --brew) BREW=1 ;;
    --no-mise) MISE=0 ;;
    *) echo "unknown option: $arg" >&2; exit 1 ;;
  esac
done

run() { if [ "$DRY" = 1 ]; then echo "  would: $*"; else "$@"; fi; }

cd "$SRC"
find . -type f ! -name '.DS_Store' | sed 's|^\./||' | sort | while read -r rel; do
  src="$SRC/$rel"
  dest="$HOME/$rel"

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "ok      $rel"
    continue
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    echo "backup  $rel"
    run mkdir -p "$(dirname "$BACKUP/$rel")"
    run mv "$dest" "$BACKUP/$rel"
  else
    echo "link    $rel"
  fi

  run mkdir -p "$(dirname "$dest")"
  run ln -s "$src" "$dest"
done

if [ -d "$BACKUP" ]; then
  echo
  echo "Replaced files were moved to $BACKUP"
fi

# mise: install it if missing (same way as originally, to ~/.local/bin),
# then install the tools pinned in ~/.config/mise/config.toml
if [ "$MISE" = 1 ]; then
  MISE_BIN="$(command -v mise || echo "$HOME/.local/bin/mise")"
  if [ ! -x "$MISE_BIN" ]; then
    echo
    echo "installing mise"
    run sh -c 'curl -fsSL https://mise.run | sh'
  fi
  echo
  echo "mise install"
  run "$MISE_BIN" install
fi

if [ "$BREW" = 1 ] && [ -f "$DOTFILES/Brewfile" ]; then
  if command -v brew >/dev/null 2>&1; then
    run brew bundle --file="$DOTFILES/Brewfile"
  else
    echo "Homebrew not installed: https://brew.sh" >&2
  fi
fi
