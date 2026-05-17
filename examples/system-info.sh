#!/bin/bash

# System Administration Examples
# Demonstrates system commands and monitoring

echo "=== System Administration Examples ==="
echo

# 1. System Information
echo "1. SYSTEM INFORMATION:"
echo "   Hostname: $(hostname)"
echo "   Kernel: $(uname -r)"
echo "   OS: $(uname -s)"
echo

# 2. User Information
echo "2. USER INFORMATION:"
echo "   Current User: $(whoami)"
echo "   User ID: $(id -u)"
echo

# 3. Disk Usage
echo "3. DISK USAGE:"
df -h | head -3
echo

# 4. Memory Usage
echo "4. MEMORY USAGE:"
free -h | head -2
echo

# 5. Uptime
echo "5. SYSTEM UPTIME:"
uptime
echo

# 6. Process Count
echo "6. PROCESS INFORMATION:"
echo "   Total Processes: $(ps aux | wc -l)"
echo "   Running Processes:"
ps aux | head -3
echo

# 7. Network Information
echo "7. NETWORK INFORMATION:"
echo "   Network Interfaces:"
ip link show 2>/dev/null | grep "^[0-9]" | awk '{print $2}' | tr -d ':' || echo "   (Use 'ifconfig' if ip command not available)"
echo

# 8. System Load
echo "8. SYSTEM LOAD:"
uptime | awk -F'load average:' '{print $2}'
echo

# 9. Current Date/Time
echo "9. DATE AND TIME:"
date
echo

echo "=== Examples Complete ==="
