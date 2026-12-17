#!/usr/bin/env bash
# Checks CPU load, memory and disk usage. Exits 1 if any limit is crossed.
set -euo pipefail

CPU_LIMIT=${CPU_LIMIT:-80}
MEM_LIMIT=${MEM_LIMIT:-80}
DISK_LIMIT=${DISK_LIMIT:-80}
status=0

check() {
  local name=$1 value=$2 limit=$3
  if (( value > limit )); then
    echo "WARNING: $name ${value}% (limit ${limit}%)"
    status=1
  else
    echo "OK: $name ${value}% (limit ${limit}%)"
  fi
}

# 1-minute load average as a percentage of available cores
cpu=$(awk -v cores="$(nproc)" '{printf "%d", $1 * 100 / cores}' /proc/loadavg)
mem=$(awk '/MemTotal/ {t=$2} /MemAvailable/ {a=$2} END {printf "%d", (t-a) * 100 / t}' /proc/meminfo)
disk=$(df -P / | awk 'NR==2 {gsub("%", ""); print $5}')

date '+%F %T'
check CPU "$cpu" "$CPU_LIMIT"
check Memory "$mem" "$MEM_LIMIT"
check Disk "$disk" "$DISK_LIMIT"
exit "$status"
