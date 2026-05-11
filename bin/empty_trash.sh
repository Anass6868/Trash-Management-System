#!/bin/bash

TRASH="$HOME/.my_trash"
FILES="$TRASH/files"
LOG="$TRASH/.metadata.log"

if [ "$1" == "--all" ]; then
  rm -rf "$FILES"/*
  > "$LOG"
  echo "Trash emptied"
else
  find "$FILES" -type f -mtime +14 -exec rm {} \;
  echo "Old files removed"
fi
