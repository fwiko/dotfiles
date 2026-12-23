#!/usr/bin/env bash
# Symlink every tracked dotfile into $HOME. Existing files are moved to *.bak.
set -eu
R="$(cd "$(dirname "$0")" && pwd)"
cd "$R"
git ls-files | grep -vE '^(README.md|install.sh|\.gitignore)$' | while read -r f; do
  dest="$HOME/$f"
  mkdir -p "$(dirname "$dest")"
  [ "$(readlink -f "$dest" 2>/dev/null)" = "$R/$f" ] && continue
  [ -e "$dest" ] || [ -L "$dest" ] && mv "$dest" "$dest.bak"
  ln -s "$R/$f" "$dest" && echo "linked $f"
done
