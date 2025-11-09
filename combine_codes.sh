#!/bin/bash

while true; do
    echo "------------------System Maintenance Suite-------------------"
    echo "1. Backup System"
    echo "2. Update & Cleanup"
    echo "3. Monitor Logs"
    echo "4. Exit"
    read -p "Choose an option [1-4]: " choice

    case $choice in
        1) bash System_backups.sh ;;
        2) bash Update_Cleanup.sh ;;
        3) bash Log_Monitoring.sh ;;
        4) echo "Exiting..."; break ;;
        *) echo "Invalid option! Try again." ;;
    esac
    echo ""
done
