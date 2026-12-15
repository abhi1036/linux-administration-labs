#!/usr/bin/env bash
set -u

section() {
  printf '\n%s\n' "$1"
  printf '%s\n' "----------------------------------------"
}

section "Host"
hostnamectl 2>/dev/null || { hostname; uname -a; }

section "CPU"
if command -v lscpu >/dev/null 2>&1; then
  lscpu | grep -E '^(Architecture|CPU\(s\)|Model name):' || true
else
  grep -m1 'model name' /proc/cpuinfo 2>/dev/null || true
fi

section "Memory"
if command -v free >/dev/null 2>&1; then free -h; fi

section "Disk"
df -h

section "Network interfaces"
if command -v ip >/dev/null 2>&1; then
  ip -brief address
else
  echo "'ip' command not found."
fi
