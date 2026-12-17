#!/usr/bin/env bash
# High limits must pass; impossible limits must warn.
set -euo pipefail

CPU_LIMIT=100000 MEM_LIMIT=100 DISK_LIMIT=100 ./monitor.sh

if out=$(MEM_LIMIT=-1 ./monitor.sh); then
  echo "FAIL: expected a non-zero exit code"
  exit 1
fi
grep -q "WARNING: Memory" <<< "$out"
echo "All tests passed"
