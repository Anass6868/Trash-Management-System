
#!/bin/bash

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"

while true; do
    echo "===== MENU ====="
    echo "1 Install"
    echo "2 List"
    echo "3 Restore"
    echo "4 Empty"
    echo "5 Dashboard"
    echo "6 Exit"

    read -p "Choisissez une option: " c

    case $c in
        1) bash "$BASE_DIR/scripts/install_trash.sh" ;;
        2) bash "$BASE_DIR/bin/list_trash.sh" ;;
        3) bash "$BASE_DIR/bin/restore.sh" ;;
        4) bash "$BASE_DIR/bin/empty_trash.sh" ;;
        5) bash "$BASE_DIR/scripts/generate_dashboard.sh" ;;
        6) exit ;;
        *) echo "Option invalide" ;;
    esac
done
