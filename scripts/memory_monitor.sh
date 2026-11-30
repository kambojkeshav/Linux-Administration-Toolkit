
#!/bin/bash

echo "=================================="
echo "        MEMORY MONITOR"
echo "=================================="

echo "Memory Usage:"
free -h

echo ""
echo "Memory Details:"
awk '/MemTotal|MemAvailable/ {
    print $1, $2/1024/1024 " GB"
}' /proc/meminfo

echo "=================================="
