#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 2 ]]; then echo "Usage: $0 SOURCE_DIRECTORY BACKUP_DIRECTORY"; exit 1; fi
src="$1"; dest="$2"
if [[ ! -d "$src" ]]; then echo "Source directory not found: $src"; exit 1; fi
mkdir -p "$dest"
stamp=$(date +"%Y%m%d_%H%M%S")
archive="$dest/backup_$stamp.tar.gz"
tar -czf "$archive" -C "$(dirname "$src")" "$(basename "$src")"
echo "Backup created: $archive"
