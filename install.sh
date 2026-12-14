#!/usr/bin/env bash
# Symlink every file under ./home into $HOME, mirroring its path.
# Anything already there (that isn't already our symlink) is moved to
# ~/.dotfiles-backup/<timestamp>/ first, so nothing is lost.
#
#   ./install.sh            link everything
#   ./install.sh --dry-run  show what would happen
#   ./install.sh --brew     also install Homebrew + Brewfile + Brewfile.personal
#   ./install.sh --work     work laptop: skip Brewfile.personal
#   ./install.sh --no-mise  skip installing mise and its tools

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$DOTFILES/home"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
DRY=0
BREW=0
MISE=1
WORK=0

for arg in "$@"; do
  case "$arg" in
    --dry-run|-n) DRY=1 ;;
    --brew) BREW=1 ;;
    --no-mise) MISE=0 ;;
    --work) WORK=1 ;;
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

# Git identity: the shared .gitconfig has no email, it includes
# ~/.gitconfig.local, which is per machine and never committed.
if [ ! -f "$HOME/.gitconfig.local" ]; then
  if [ "$WORK" = 1 ]; then hint="your work email"; else hint="e.g. connorcam123@gmail.com"; fi
  if [ "$DRY" = 1 ]; then
    echo
    echo "  would: ask for this machine's git email ($hint) and write ~/.gitconfig.local"
  elif [ -t 0 ]; then
    echo
    read -r -p "Git email for this machine ($hint): " git_email
    if [ -n "$git_email" ]; then
      printf '[user]\n\temail = %s\n' "$git_email" > "$HOME/.gitconfig.local"
      echo "wrote ~/.gitconfig.local"
    fi
  else
    echo "no ~/.gitconfig.local: create it with your [user] email" >&2
  fi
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
  # Keep going if one item fails, so a single blocked app doesn't stop the rest
  bundle() {
    [ -f "$1" ] || return 0
    echo
    echo "brew bundle $(basename "$1")"
    run brew bundle --file="$1" || echo "  some items in $(basename "$1") failed, see above" >&2
  }
  bundle "$DOTFILES/Brewfile"
  if [ "$WORK" = 1 ]; then
    echo
    echo "skipping Brewfile.personal (--work)"
  else
    bundle "$DOTFILES/Brewfile.personal"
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
