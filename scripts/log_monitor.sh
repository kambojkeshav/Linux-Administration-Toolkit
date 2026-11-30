
#!/bin/bash

echo "===================================="
echo "          LOG MONITORING"
echo "===================================="

echo ""
echo "Recent System Logs:"

if command -v journalctl >/dev/null 2>&1; then
    journalctl -n 10 --no-pager
else
    echo "journalctl is not available"
fi

echo ""
echo "Log Monitoring Completed."

echo "===================================="
