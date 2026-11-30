
#!/bin/bash

echo "=================================="
echo "          CPU MONITOR"
echo "=================================="

echo "CPU Information:"
lscpu | grep -E "Model name|CPU\(s\)|Architecture"

echo ""
echo "CPU Load Average:"
uptime

echo ""
echo "Top 5 CPU Processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -6

echo "=================================="
