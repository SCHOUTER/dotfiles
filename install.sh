#!/usr/bin/env bash

# Define the source directory (your dotfiles folder)
DOTFILES_DIR="$HOME/dotfiles/config"

# Define the target directory (your home folder)
TARGET_DIR="$HOME"

# Define the files to symlink (relative to the config directory)
# Format: "source_folder/file_name"
FILES_TO_SYMLINK=(
    "zsh/.zshrc"
    "git/.gitconfig"
    "zsh/aliases.zsh"
)

echo "Starting symlink process..."

for file in "${FILES_TO_SYMLINK[@]}"; do
    # Extract the base filename (e.g., .zshrc)
    filename=$(basename "$file")
    
    source_path="$DOTFILES_DIR/$file"
    target_path="$TARGET_DIR/$filename"

    # Check if the file already exists in the home directory
    if [ -e "$target_path" ] || [ -h "$target_path" ]; then
        echo "Found existing $filename. Backing up to $target_path.backup"
        mv "$target_path" "$target_path.backup"
    fi

    # Create the symlink
    echo "Creating symlink for $filename..."
    ln -s "$source_path" "$target_path"
done

echo "Symlinking complete."
