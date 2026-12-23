#!/usr/bin/env bash
# Symlink every tracked dotfile into $HOME. Existing files are moved to *.bak.
set -eu
R="$(cd "$(dirname "$0")" && pwd)"
cd "$R"

# Theme and framework are separate clones, not tracked here.
[ -d "$HOME/.oh-my-zsh" ] || git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
[ -d "$HOME/powerlevel10k" ] || git clone --depth 1 https://github.com/romkatv/powerlevel10k.git "$HOME/powerlevel10k"

# Ansible output plugin referenced by .ansible.cfg (roots/ansible-output-prettify)
P="$HOME/.ansible/plugins/callback/prettify.py"
[ -f "$P" ] || { mkdir -p "$(dirname "$P")" && curl -fsSL https://raw.githubusercontent.com/roots/ansible-output-prettify/main/files/prettify.py -o "$P"; }

git ls-files | grep -vE '^(README.md|install.sh|\.gitignore)$' | while read -r f; do
  dest="$HOME/$f"
  mkdir -p "$(dirname "$dest")"
  [ "$(readlink -f "$dest" 2>/dev/null)" = "$R/$f" ] && continue
  [ -e "$dest" ] || [ -L "$dest" ] && mv "$dest" "$dest.bak"
  ln -s "$R/$f" "$dest" && echo "linked $f"
done
