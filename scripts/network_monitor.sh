
#!/bin/bash

echo "=================================="
echo "        NETWORK MONITOR"
echo "=================================="

echo ""
echo "IP Address:"
hostname -I

echo ""
echo "Network Interfaces:"
ip -brief address

echo ""
echo "Internet Connectivity:"

if ping -c 2 -W 3 8.8.8.8 >/dev/null 2>&1; then
    echo "Internet Connection: CONNECTED"
else
    echo "Internet Connection: NOT CONNECTED"
fi

echo "=================================="
