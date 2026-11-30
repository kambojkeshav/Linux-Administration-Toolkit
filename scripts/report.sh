
#!/bin/bash

REPORT="reports/monitoring_report.txt"

mkdir -p reports

{
    echo "=================================="
    echo " LINUX ADMINISTRATION REPORT"
    echo "=================================="

    echo ""
    echo "Date: $(date)"

    echo ""
    echo "SYSTEM INFORMATION"
    hostname
    uname -a

    echo ""
    echo "CPU LOAD"
    uptime

    echo ""
    echo "MEMORY USAGE"
    free -h

    echo ""
    echo "DISK USAGE"
    df -h

    echo ""
    echo "NETWORK INFORMATION"
    hostname -I

    echo ""
    echo "=================================="
    echo "REPORT GENERATED SUCCESSFULLY"
    echo "=================================="

} > "$REPORT"

echo "Report generated successfully!"
echo "Location: $REPORT"

