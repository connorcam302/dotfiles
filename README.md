# dotfiles

Connor's macOS config. Everything under `home/` mirrors its location in `~`,
and `install.sh` symlinks each file into place.

## What's here

| File | Goes to |
|---|---|
| zsh | `~/.zshrc`, `~/.zprofile`, `~/.oh-my-zsh/custom/themes/rex.zsh-theme` |
| tmux | `~/.tmux.conf` |
| git | `~/.gitconfig`, `~/.config/git/ignore` |
| Neovim | `~/.config/nvim/` (lazy.nvim, plugins pinned by `lazy-lock.json`) |
| Ghostty | `~/.config/ghostty/config` |
| mise | `~/.config/mise/config.toml` (Go, Node) |
| Homebrew | `Brewfile` |

## New machine

```sh
# 1. Homebrew, then clone
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
git clone https://github.com/connorcam302/dotfiles.git ~/dotfiles

# 2. oh-my-zsh and its plugins
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting

# 3. Link everything and install packages
cd ~/dotfiles
./install.sh --dry-run   # check first
./install.sh --brew
```

The script also installs [mise](https://mise.jdx.dev) to `~/.local/bin` if it's
missing and runs `mise install`, so Go and Node from `~/.config/mise/config.toml`
come back too (skip with `--no-mise`). `.zshrc` needs this line for mise to work:

```sh
eval "$(~/.local/bin/mise activate zsh)"
```

Anything already in `~` gets moved to `~/.dotfiles-backup/<timestamp>/`
before it's replaced, so running the script is safe.

## Secrets

Nothing secret lives in this repo. Put API keys, tokens and machine-specific
settings in `~/.zshrc.local`, which `.zshrc` sources if it exists and git ignores.

## Adding a new file

Move it into `home/` at the same relative path, then run `./install.sh`:

```sh
mkdir -p ~/dotfiles/home/.config/foo
mv ~/.config/foo/config ~/dotfiles/home/.config/foo/config
~/dotfiles/install.sh
```
