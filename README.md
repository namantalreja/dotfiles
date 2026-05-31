# Dotfiles

Minimal dotfiles for macOS/Linux dev setup.

Includes:

- Ghostty config
- zsh aliases and prompt
- tmux config
- GNU Stow-based installation

No secrets, API keys, SSH keys, or company-specific config should go in this repo.

## Install

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles
brew bundle
./install.sh
```

## Homebrew

`brew bundle` installs or updates the packages listed in `Brewfile`.

This repo currently asks Homebrew for:

- `stow`
- `git`
- `tmux`
- `ripgrep`
- `fd`
- `fzf`
- `jq`
- `tree`
- `bat`
- `eza`
- `zsh-autosuggestions`
- `zsh-syntax-highlighting`

If Homebrew installs are not allowed on a machine, do not run `brew bundle`.
Install `stow` through the approved method for that machine, then link the configs manually:

```bash
cd ~/dotfiles
stow -v -t "$HOME" ghostty zsh tmux
```

To check what is already installed without installing anything:

```bash
brew bundle check
```

To see each Brewfile package marked as installed or missing:

```bash
for pkg in stow git tmux ripgrep fd fzf jq tree bat eza zsh-autosuggestions zsh-syntax-highlighting; do
  if brew list --formula "$pkg" >/dev/null 2>&1; then
    echo "installed: $pkg"
  else
    echo "missing:   $pkg"
  fi
done
```

## Useful commands

```bash
tw        # create/attach tmux work session
tc        # create/attach tmux claude session
tls       # list tmux sessions
gconf     # edit Ghostty config
zshrc     # edit zsh config
sz        # reload zsh
gs        # git status
gd        # git diff
gap       # git add -p
```

## Important

Do not put the following in this repo:

- SSH private keys
- API keys
- `.env` files
- GitHub tokens
- company-specific hostnames/scripts
- HRT code, paths, or internal config
