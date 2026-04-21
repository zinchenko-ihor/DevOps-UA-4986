#!/bin/bash

echo "===== OS VERSION ====="
if [ -f /etc/os-release ]; then
    cat /etc/os-release
else
    uname -a
fi

echo ""
echo "===== USERS WITH BASH SHELL ====="
grep '/bin/bash' /etc/passwd | cut -d: -f1

echo ""
echo "===== OPEN PORTS ====="
if command -v ss >/dev/null 2>&1; then
    ss -tuln
else
    netstat -tuln
fi
