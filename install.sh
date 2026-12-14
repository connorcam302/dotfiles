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

# Homebrew: a fresh install isn't on PATH until a new login shell reads
# .zprofile, so find it at its standard location and load it for this run.
load_brew() {
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$b" ]; then eval "$("$b" shellenv)"; return 0; fi
  done
  return 1
}

if [ "$BREW" = 1 ]; then
  if ! command -v brew >/dev/null 2>&1 && ! load_brew; then
    echo
    echo "installing Homebrew"
    if [ "$DRY" = 1 ]; then
      echo "  would: run the Homebrew installer from brew.sh"
    else
      /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
      load_brew || { echo "Homebrew install failed" >&2; exit 1; }
    fi
  fi
  if [ -f "$DOTFILES/Brewfile" ]; then
    echo
    echo "brew bundle"
    run brew bundle --file="$DOTFILES/Brewfile"
  fi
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

echo
echo "Done. Open a new terminal (or run: exec zsh -l) to pick up the new shell config."
