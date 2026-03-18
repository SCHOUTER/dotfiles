#!/bin/bash
# Quickly transfer files or folders to the internet

if [ $# -eq 0 ]; then
    echo "Usage: transfer [file|directory]"
    exit 1
fi

file="$1"
if [ ! -e "$file" ]; then
    echo "Error: File or directory '$file' not found."
    exit 1
fi

if [ -d "$file" ]; then
    zip_file="${file%/}.zip"
    zip -r "$zip_file" "$file" > /dev/null
    echo "Uploading $zip_file..."
    curl --upload-file "$zip_file" "https://transfer.sh/$(basename "$zip_file")"
    echo ""
    rm "$zip_file"
else
    echo "Uploading $file..."
    curl --upload-file "$file" "https://transfer.sh/$(basename "$file")"
    echo ""
fi
