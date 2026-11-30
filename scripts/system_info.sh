
#!/bin/bash

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo "Hostname       : $(hostname)"
echo "Operating System: $(. /etc/os-release && echo "$PRETTY_NAME")"
echo "Kernel Version : $(uname -r)"
echo "Architecture   : $(uname -m)"
echo "Current User   : $(whoami)"
echo "Current Date   : $(date)"

echo "=================================="
