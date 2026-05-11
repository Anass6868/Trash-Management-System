#!/bin/bash

TRASH="$HOME/.my_trash"
LOG="$TRASH/.metadata.log"
FILES="$TRASH/files"

echo "===== TRASH ====="
cat "$LOG"

echo ""
echo "===== SIZE ====="
du -sh "$FILES"
