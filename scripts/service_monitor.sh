
#!/bin/bash

echo "===================================="
echo "        SERVICE MONITORING"
echo "===================================="

echo ""
echo "System Service Status:"

for service in ssh cron; do

    if systemctl is-active --quiet "$service"; then
        echo "$service : RUNNING"
    else
        echo "$service : NOT RUNNING"
    fi

done

echo ""
echo "Failed Services:"
systemctl --failed --no-pager

echo "===================================="
