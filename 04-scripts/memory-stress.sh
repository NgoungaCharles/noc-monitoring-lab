# File: 04-scripts/memory-stress.sh
#!/bin/bash
# Memory pressure simulator — triggers Zabbix low-memory alert
# Requires: sudo apt install stress
# Usage: ./memory-stress.sh [duration_seconds]
DURATION=${1:-300}
command -v stress &>/dev/null || sudo apt install -y stress
echo "Consuming RAM for ${DURATION}s"
echo "Watch Zabbix for: Available memory < 20%"
stress --vm 2 --vm-bytes 400M --timeout ${DURATION}s
