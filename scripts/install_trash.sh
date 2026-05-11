#!/bin/bash

TRASH="$HOME/.my_trash"
mkdir -p "$TRASH/files"
touch "$TRASH/.metadata.log"

mkdir -p "$HOME/.local/bin"

cp ../bin/* "$HOME/.local/bin/"
chmod +x "$HOME/.local/bin/"*

echo 'export PATH=$HOME/.local/bin:$PATH' >> ~/.bashrc

echo "Installed successfully!"
