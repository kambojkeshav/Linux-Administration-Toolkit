
#!/bin/bash

echo "===================================="
echo "       PROCESS MONITORING"
echo "===================================="

echo ""
echo "All Running Processes:"
ps aux | head -10

echo ""
echo "Top 5 CPU Consuming Processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -6

echo ""
echo "Top 5 Memory Consuming Processes:"
ps -eo pid,comm,%mem --sort=-%mem | head -6

echo "===================================="
