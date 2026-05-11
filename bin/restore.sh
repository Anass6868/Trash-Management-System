#!/bin/bash

TRASH="$HOME/.my_trash"
LOG="$TRASH/.metadata.log"
FILES="$TRASH/files"

# demander le nom du fichier
echo "File name:"
read name

# chercher les correspondances dans le log
matches=$(grep "$name" "$LOG")

# si rien trouvé
if [ -z "$matches" ]; then
  echo "No file found in trash"
  exit 1
fi

# afficher les résultats numérotés
echo "$matches" | nl

# choisir une version
echo "Choose number:"
read n

# récupérer la ligne choisie
line=$(echo "$matches" | sed -n "${n}p")

# extraire le nom du fichier dans la corbeille
file=$(echo "$line" | awk -F'|' '{print $1}' | xargs)

# extraire le chemin original
orig=$(echo "$line" | cut -d'|' -f2 | xargs)

# vérifier si le chemin existe
if [ -z "$orig" ]; then
  echo "Error: original path not found"
  exit 1
fi

# restaurer le fichier
mv "$FILES/$file" "$orig"

# supprimer l'entrée du log
grep -v "$file" "$LOG" > tmp && mv tmp "$LOG"

echo "Restored successfully"
