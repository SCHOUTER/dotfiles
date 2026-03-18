# ~/.zshrc

# Export basic paths
export PATH=$HOME/bin:/usr/local/bin:/opt/homebrew/bin:$PATH

# Define the path to your dotfiles
export DOTFILES="$HOME/dotfiles"

# Source aliases if the file exists
if [ -f "$DOTFILES/config/zsh/aliases.zsh" ]; then
    source "$DOTFILES/config/zsh/aliases.zsh"
fi
