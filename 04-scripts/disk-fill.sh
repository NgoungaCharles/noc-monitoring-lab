# File: 04-scripts/disk-fill.sh
#!/bin/bash
# Disk exhaustion simulator — triggers Zabbix disk alert
# Usage: ./disk-fill.sh [size_in_MB]
SIZE_MB=${1:-5000}
TARGET="/tmp/diskfill.img"
echo "Creating ${SIZE_MB}MB file at ${TARGET}"
echo "Watch Zabbix for: Disk space > 85%"
dd if=/dev/zero of=$TARGET bs=1M count=$SIZE_MB status=progress
echo "To resolve: rm $TARGET"
