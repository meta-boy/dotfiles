#!/usr/bin/env bash
# Copy live config (listed in includes.txt) into files/, honoring excludes.txt.
#   ~/path  -> files/home/path
#   /path   -> files/root/path
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

while IFS= read -r line; do
  line="${line%%#*}"; line="${line%"${line##*[![:space:]]}"}"
  [ -z "$line" ] && continue
  case "$line" in
    "~/"*) src="$HOME/${line#\~/}"; dst="files/home/${line#\~/}" ;;
    /*)    src="$line";             dst="files/root${line}" ;;
    *)     echo "skip: $line" >&2; continue ;;
  esac
  if [ ! -e "$src" ]; then echo "missing: $src" >&2; continue; fi
  mkdir -p "$(dirname "$dst")"
  if [ -d "$src" ]; then
    mkdir -p "$dst"
    rsync -a --delete --delete-excluded --exclude-from=excludes.txt "${src%/}/" "${dst%/}/"
  else
    rsync -a "$src" "$dst"
  fi
done < includes.txt

git status --short
