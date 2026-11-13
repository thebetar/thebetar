#!/bin/bash
# Desktop setup: runs the base (server) setup from install.sh, then installs
# my desktop dev tooling: herdr, Claude Code, LazyVim and lazygit.

# Base setup (tmux, zsh, vim, oh-my-zsh, default shell, package manager detection)
source "$PWD/install.sh"

DOT_FILES="$PWD/dotfiles"
DESKTOP_DOT_FILES="$DOT_FILES/desktop"
LOCAL_BIN="$HOME/.local/bin"

mkdir -p "$LOCAL_BIN"
export PATH="$LOCAL_BIN:$PATH"

case "$(uname -m)" in
  x86_64)        ARCH_NVIM="x86_64"; ARCH_LAZYGIT="x86_64" ;;
  aarch64|arm64) ARCH_NVIM="arm64";  ARCH_LAZYGIT="arm64" ;;
  *) echo "[Error] Unsupported architecture: $(uname -m)"; exit 1 ;;
esac

# Desktop dependencies (also needed by LazyVim: ripgrep, fd, fzf, a C compiler for treesitter)
echo "[Status] Installing desktop dependencies with $PKG_MGR"
if [ "$PKG_MGR" = "apt" ]; then
  install_packages ripgrep fd-find fzf build-essential unzip tar curl git
else
  install_packages ripgrep fd-find fzf gcc make unzip tar curl git
fi

# ZSH config (desktop version, overrides the one copied by install.sh)
echo "[Status] Copying over desktop zsh config"
cp "$DESKTOP_DOT_FILES/.zshrc" ~/.zshrc

# NodeJS through nvm (used by the zsh config and by LazyVim/Mason language servers)
if [ ! -d "$HOME/.nvm" ]; then
  echo "[Status] Installing nvm and NodeJS LTS"
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | PROFILE=/dev/null bash
  export NVM_DIR="$HOME/.nvm"
  . "$NVM_DIR/nvm.sh"
  nvm install --lts
else
  echo "[Status] nvm already installed"
fi

# Lazygit
echo "[Status] Installing lazygit"
if ! command -v lazygit >/dev/null 2>&1; then
  if ! install_packages lazygit; then
    echo "[Status] lazygit not available through $PKG_MGR, installing latest release from GitHub"
    LAZYGIT_VERSION=$(curl -fsSL https://api.github.com/repos/jesseduffield/lazygit/releases/latest | grep -Po '"tag_name": *"v\K[^"]*')
    TMP_DIR=$(mktemp -d)
    curl -fsSL -o "$TMP_DIR/lazygit.tar.gz" \
      "https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_Linux_${ARCH_LAZYGIT}.tar.gz"
    tar -xzf "$TMP_DIR/lazygit.tar.gz" -C "$TMP_DIR" lazygit
    install "$TMP_DIR/lazygit" "$LOCAL_BIN/lazygit"
    rm -rf "$TMP_DIR"
  fi
else
  echo "[Status] lazygit already installed"
fi

# Neovim (latest stable release, required by LazyVim)
echo "[Status] Installing Neovim for LazyVim"
NVIM_DIR="$HOME/.local/opt/nvim-linux-$ARCH_NVIM"
TMP_DIR=$(mktemp -d)
curl -fsSL -o "$TMP_DIR/nvim.tar.gz" \
  "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-$ARCH_NVIM.tar.gz"
rm -rf "$NVIM_DIR"
mkdir -p "$HOME/.local/opt"
tar -xzf "$TMP_DIR/nvim.tar.gz" -C "$HOME/.local/opt"
rm -rf "$TMP_DIR"
ln -sf "$NVIM_DIR/bin/nvim" "$LOCAL_BIN/nvim"

# LazyVim config
echo "[Status] Setting up LazyVim configuration"
if [ -d ~/.config/nvim ] && [ ! -f ~/.config/nvim/lazyvim.json ]; then
  BACKUP=~/.config/nvim.bak.$(date +%Y%m%d%H%M%S)
  echo "[Status] Backing up existing Neovim config to $BACKUP"
  mv ~/.config/nvim "$BACKUP"
fi
mkdir -p ~/.config/nvim
cp -r "$DESKTOP_DOT_FILES/nvim/." ~/.config/nvim
echo "[Status] Installing LazyVim plugins"
nvim --headless "+Lazy! restore" +qa

# Lazygit config
mkdir -p ~/.config/lazygit
touch ~/.config/lazygit/config.yml

# Herdr
if ! command -v herdr >/dev/null 2>&1; then
  echo "[Status] Installing herdr"
  curl -fsSL https://herdr.dev/install.sh | sh
else
  echo "[Status] herdr already installed"
fi
## Copying herdr config
mkdir -p ~/.config/herdr
cp "$DESKTOP_DOT_FILES/herdr/config.toml" ~/.config/herdr/config.toml

# Claude Code
if ! command -v claude >/dev/null 2>&1; then
  echo "[Status] Installing Claude Code"
  curl -fsSL https://claude.ai/install.sh | bash
else
  echo "[Status] Claude Code already installed"
fi

# Final remarks
echo "[Status] Desktop setup complete"
echo "[Status] Please restart your terminal and run 'claude' once to log in"
