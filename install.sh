#!/usr/bin/env bash
# Installs these dotfiles on macOS:
#   - links each folder in skills/ into the agent skills directories
#   - sources aliases/aliases.zsh from ~/.zshrc
# Safe to re-run.
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "install.sh targets macOS only (detected $(uname -s))." >&2
  exit 1
fi

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Agent skill directories to link into. Override with SKILL_TARGETS="dir1 dir2".
SKILL_TARGETS="${SKILL_TARGETS:-$HOME/.claude/skills $HOME/.agents/skills}"

log() { printf '\033[1;34m==>\033[0m %s\n' "$1"; }

link() {
  local src="$1" dest="$2"
  if [[ -L "$dest" ]]; then
    rm "$dest"
  elif [[ -e "$dest" ]]; then
    local backup="$dest.backup.$(date +%Y%m%d%H%M%S)"
    echo "    backing up existing $dest -> $backup"
    mv "$dest" "$backup"
  fi
  ln -s "$src" "$dest"
  echo "    $dest -> $src"
}

log "Linking skills"
for target in $SKILL_TARGETS; do
  mkdir -p "$target"
  for skill in "$DOTFILES_DIR"/skills/*/; do
    [[ -d "$skill" ]] || continue  # skills/ is empty
    skill="${skill%/}"
    link "$skill" "$target/$(basename "$skill")"
  done
done

log "Wiring aliases into ~/.zshrc"
ZSHRC="$HOME/.zshrc"
# If ~/.zshrc is a symlink, edit the file it points to so the link survives.
while [[ -L "$ZSHRC" ]]; do
  target="$(readlink "$ZSHRC")"
  [[ "$target" = /* ]] || target="$(dirname "$ZSHRC")/$target"
  ZSHRC="$target"
done
MARK_START="# >>> dotfiles >>>"
MARK_END="# <<< dotfiles <<<"
touch "$ZSHRC"
if grep -qF "$MARK_START" "$ZSHRC"; then
  # Drop the old block so the path stays current if the repo moved.
  sed -i '' "/^$MARK_START\$/,/^$MARK_END\$/d" "$ZSHRC"
fi
cat >> "$ZSHRC" <<EOF
$MARK_START
export DOTFILES_DIR="$DOTFILES_DIR"
[ -f "\$DOTFILES_DIR/aliases/aliases.zsh" ] && source "\$DOTFILES_DIR/aliases/aliases.zsh"
$MARK_END
EOF
echo "    updated $ZSHRC"

log "Done. Open a new shell or run: source ~/.zshrc"
