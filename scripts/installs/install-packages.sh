#!/usr/bin/env bash

echo "Starting package installation..."

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "Homebrew not found. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "Homebrew is already installed."
fi

# Make sure we're using the latest Homebrew
brew update

# Run Homebrew Bundle
echo "Installing dependencies from Brewfile..."
brew bundle --file="$HOME/dotfiles/scripts/installs/Brewfile"

# Cleanup outdated versions
brew cleanup

echo "Package installation complete."
