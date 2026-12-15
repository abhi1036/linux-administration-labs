#!/usr/bin/env bash
set -u

echo "Linux System Information"
echo "========================"
printf "User: %s\n" "${USER:-unknown}"
printf "Hostname: %s\n" "$(hostname)"
printf "Date: %s\n" "$(date '+%Y-%m-%d %H:%M:%S')"
printf "Kernel: %s\n" "$(uname -r)"
printf "Architecture: %s\n" "$(uname -m)"

if [[ -r /etc/os-release ]]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  printf "Distribution: %s\n" "${PRETTY_NAME:-unknown}"
fi

echo
echo "Uptime:"
uptime

echo
echo "Filesystem usage:"
df -h -x tmpfs -x devtmpfs 2>/dev/null || df -h

echo
echo "Memory:"
if command -v free >/dev/null 2>&1; then
  free -h
else
  echo "The 'free' command is not installed."
fi
