#!/bin/sh

set -eu

echo "Setting up dotfiles..."

# Create necessary directories
echo "Creating directories..."
mkdir -p "$HOME/.config"
mkdir -p "$HOME/.local/share/applications"
mkdir -p "$HOME/.local/share/wallpapers"
mkdir -p "$HOME/.local/share/themes"
mkdir -p "$HOME/.local/share/icons"
mkdir -p "$HOME/.local/share/fonts"

# Symlink configurations
echo "Symlinking configurations..."
DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

# Link bin folder
echo "Linking bin folder..."
ln -sfn "$DOTFILES_DIR/bin" "$HOME/bin"

# Shell configs
ln -sfn "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
ln -sfn "$DOTFILES_DIR/vimrc" "$HOME/.vimrc"
ln -sfn "$DOTFILES_DIR/gitconfig" "$HOME/.gitconfig"

# Configs for applications
ln -sfn "$DOTFILES_DIR/config/nvim" "$HOME/.config/nvim"
ln -sfn "$DOTFILES_DIR/config/btop" "$HOME/.config/btop"
ln -sfn "$DOTFILES_DIR/config/fastfetch" "$HOME/.config/fastfetch"
ln -sfn "$DOTFILES_DIR/config/starship.toml" "$HOME/.config/starship.toml"

mkdir -p "$HOME/.config/tmux"
#ln -sfn "$DOTFILES_DIR/config/tmux/tmux.conf" "$HOME/.config/tmux/tmux.conf"
ln -sfn "$DOTFILES_DIR/config/ghostty" "$HOME/.config/ghostty"

# Change default shell to zsh
echo "Changing default shell to zsh..."
ZSH_PATH="$(command -v zsh || true)"
if [ -n "$ZSH_PATH" ] && [ "${SHELL:-}" != "$ZSH_PATH" ]; then
    chsh -s "$ZSH_PATH"
fi

# Install vim plugins
if command -v vim >/dev/null 2>&1; then
    echo "Installing Vim plugins..."
    if [ ! -d "$HOME/.vim/bundle/Vundle.vim" ]; then
        git clone https://github.com/VundleVim/Vundle.vim.git "$HOME/.vim/bundle/Vundle.vim"
    fi
    vim +PluginInstall +qall
fi

# Install tmux plugins
echo "Installing tmux plugins..."
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
    git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi
#~/.tmux/plugins/tpm/scripts/install_plugins.sh

echo "Setup complete!"
echo ""
echo "Please log out and log back in to complete the setup."
