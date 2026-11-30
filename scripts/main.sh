
#!/bin/bash

# Linux Administration Toolkit

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

while true
do
    clear

    echo "======================================"
    echo "     LINUX ADMINISTRATION TOOLKIT"
    echo "======================================"
    echo "1. System Information"
    echo "2. CPU Monitoring"
    echo "3. Memory Monitoring"
    echo "4. Disk Monitoring"
    echo "5. Process Monitoring"
    echo "6. Service Monitoring"
    echo "7. Log Monitoring"
    echo "8. Backup Management"
    echo "9. Network Monitoring"
    echo "10. Generate Monitoring Report"
    echo "0. Exit"
    echo "======================================"

    read -p "Enter your choice: " choice

    case $choice in

        1) bash "$SCRIPT_DIR/system_info.sh" ;;
        2) bash "$SCRIPT_DIR/cpu_monitor.sh" ;;
        3) bash "$SCRIPT_DIR/memory_monitor.sh" ;;
        4) bash "$SCRIPT_DIR/disk_monitor.sh" ;;
        5) bash "$SCRIPT_DIR/process_monitor.sh" ;;
        6) bash "$SCRIPT_DIR/service_monitor.sh" ;;
        7) bash "$SCRIPT_DIR/log_monitor.sh" ;;
        8) bash "$SCRIPT_DIR/backup.sh" ;;
        9) bash "$SCRIPT_DIR/network_monitor.sh" ;;
        10) bash "$SCRIPT_DIR/report.sh" ;;
        0)
            echo "Thank you for using Linux Toolkit!"
            exit 0
            ;;
        *)
            echo "Invalid Choice! Try Again."
            ;;
    esac

    echo ""
    read -p "Press Enter to continue..."
done
