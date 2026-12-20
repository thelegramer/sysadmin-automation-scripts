#!/usr/bin/env bash
# Lightweight Linux Server Health Check
# Reports CPU load, memory usage, disk usage > 80%, and critical services.

set -euo pipefail

DISK_THRESHOLD=80
SERVICES=("ssh" "cron")

echo "=== System Health Report: $(hostname) ($(date -u '+%Y-%m-%d %H:%M:%S UTC')) ==="

# 1. Uptime & Load Average
echo -e "\n[1] Uptime & Load:"
uptime

# 2. Memory Usage
echo -e "\n[2] Memory Usage:"
free -h | awk 'NR==1 || NR==2 {print}'

# 3. Disk Usage Warning
echo -e "\n[3] Disk Usage (Alert >= ${DISK_THRESHOLD}%):"
df -h -x tmpfs -x devtmpfs | awk -v th="$DISK_THRESHOLD" '
  NR==1 {print; next}
  {
    usage=$5; sub(/%/, "", usage);
    if (usage+0 >= th) print $0 "  <-- WARNING"
    else print $0
  }
'

# 4. Critical Services
echo -e "\n[4] Critical Services Status:"
for svc in "${SERVICES[@]}"; do
  if systemctl is-active --quiet "$svc"; then
    echo "  [OK] $svc is running"
  else
    echo "  [ALERT] $svc is NOT running"
  fi
done

echo -e "\n=== End of Report ==="
