#!/usr/bin/env bash
set -euo pipefail
echo "===== SYSTEM INFORMATION ====="
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Host: $(hostname)"
echo "Kernel: $(uname -r)"
echo "Directory: $(pwd)"
echo
df -h
echo
if command -v free >/dev/null 2>&1; then free -h; else echo "'free' is unavailable"; fi
