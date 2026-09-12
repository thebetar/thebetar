DOT_FILES="$PWD/dotfiles"

if command -v apt >/dev/null 2>&1; then
  PKG_MGR="apt"
elif command -v dnf >/dev/null 2>&1; then
  PKG_MGR="dnf"
else
  echo "[Error] Neither apt nor dnf is installed. Cannot continue."
  exit 1
fi

install_packages() {
  sudo "$PKG_MGR" install -y "$@"
}

# Setup VIM configuration
echo "[Status] Setting up VIM configuration"
cp -r "$DOT_FILES/vim/.vim/." ~/.vim                 # Add VIM plugins
cp "$DOT_FILES/vim/.vimrc" ~/.vimrc                # Overwrite Vim configuration

# Install base deps
echo "[Status] Installing base dependencies with $PKG_MGR"
install_packages tmux zsh curl git vim

## Copy over standard zsh config
echo "[Status] Copying over zsh config"
cp "$DOT_FILES/.zshrc" ~/.zshrc

## Copy over standard tmux config
echo "[Status] Copying over tmux config"
cp "$DOT_FILES/.tmux.conf" ~/.tmux.conf
tmux source-file ~/.tmux.conf

# OH MY ZSH CONFIG
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "[Status] Installing oh-my-zsh"

  ## Install zsh-autosuggestions
  install_packages zsh-autosuggestions zsh-syntax-highlighting fzf

  ## Install oh-my-zsh
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
  echo "[Status] oh-my-zsh already installed"
fi

# Set zsh as default shell
chsh -s $(which zsh)

# Final remarks
echo "[Status] Setup complete"
echo "[Status] Please restart your terminal"
