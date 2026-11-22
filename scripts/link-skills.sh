#!/usr/bin/env bash
set -euo pipefail

# Publish the confirmed skills into the dotfiles config repository.
# This repository is the source of truth; dotfiles/config holds a deployment
# snapshot. Linking the snapshot into each tool is dotfiles' job: run
# `dotfiles apply` afterwards.

REPO="$(cd "$(dirname "$0")/.." && pwd)"
CONFIG_DIR="${DOTFILES_CONFIG_DIR:-$HOME/dotfiles/config}"

usage() {
  cat <<'EOF'
Usage: scripts/link-skills.sh [options]

Options:
  --config-dir PATH  dotfiles config repository (default: ~/dotfiles/config)
  --publish-only     accepted for compatibility; publishing is all this script does
  -h, --help         show this help
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --config-dir)
      [ "$#" -ge 2 ] || { echo "error: --config-dir requires a path" >&2; exit 2; }
      CONFIG_DIR="$2"
      shift 2
      ;;
    --publish-only)
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

command -v rsync >/dev/null 2>&1 || {
  echo "error: rsync is required to publish skills" >&2
  exit 1
}

[ -d "$CONFIG_DIR/ai/skills" ] || {
  echo "error: dotfiles skill directory not found: $CONFIG_DIR/ai/skills" >&2
  echo "run dotfiles setup first, or pass --config-dir PATH" >&2
  exit 1
}

CONFIG_DIR="$(cd "$CONFIG_DIR" && pwd)"
DEST_ROOT="$CONFIG_DIR/ai/skills"
MANIFEST="$DEST_ROOT/.agent-workflow-protocol-managed"
READ_MANIFEST="$MANIFEST"
CHECKER="$DEST_ROOT/skill-writer/scripts/check_skill.py"

# A skill name becomes a directory that this script may delete, so accept only
# the skill-name syntax: lowercase letters, digits, and single hyphens.
is_valid_name() {
  case "$1" in
    ''|-*|*-|*--*|*[!a-z0-9-]*) return 1 ;;
    *) return 0 ;;
  esac
}

is_managed() {
  [ -f "$READ_MANIFEST" ] && grep -Fqx "$1" "$READ_MANIFEST"
}

STAGE="$(mktemp -d "$DEST_ROOT/.agent-workflow-protocol-publish.XXXXXX")"
trap 'rm -rf "$STAGE"' EXIT
NEW_MANIFEST="$STAGE/managed-skills"
: > "$NEW_MANIFEST"

found=0
for skill_md in "$REPO"/skills/*/SKILL.md; do
  [ -f "$skill_md" ] || continue
  src_dir="$(dirname "$skill_md")"
  skill_name="$(basename "$src_dir")"
  is_valid_name "$skill_name" || {
    echo "error: unsupported skill name: $skill_name" >&2
    exit 1
  }
  printf '%s\n' "$skill_name" >> "$NEW_MANIFEST"
  mkdir -p "$STAGE/$skill_name"
  rsync -a --delete "$src_dir/" "$STAGE/$skill_name/"
  found=1
done

[ "$found" -eq 1 ] || {
  echo "error: no confirmed skills found under $REPO/skills" >&2
  exit 1
}

# Check the staged skills with the destination's skill checker before anything
# in the destination changes.
if [ -f "$CHECKER" ] && command -v python3 >/dev/null 2>&1; then
  while IFS= read -r skill_name; do
    python3 "$CHECKER" "$STAGE/$skill_name" >/dev/null || {
      echo "error: skill check failed for $skill_name; nothing was published" >&2
      python3 "$CHECKER" "$STAGE/$skill_name" >&2 || true
      exit 1
    }
  done < "$NEW_MANIFEST"
fi

# Validate every collision and stale managed entry before changing the destination.
while IFS= read -r skill_name; do
  dest_dir="$DEST_ROOT/$skill_name"
  [ -e "$dest_dir" ] || [ -L "$dest_dir" ] || continue
  if [ -L "$dest_dir" ]; then
    echo "error: refusing to replace symlink in dotfiles: $dest_dir" >&2
    exit 1
  fi
  if ! is_managed "$skill_name" && ! diff -qr "$STAGE/$skill_name" "$dest_dir" >/dev/null 2>&1; then
    echo "error: unmanaged dotfiles skill has different content: $dest_dir" >&2
    echo "rename or remove it after confirming which copy should win" >&2
    exit 1
  fi
done < "$NEW_MANIFEST"

if [ -f "$READ_MANIFEST" ]; then
  while IFS= read -r old_name; do
    [ -n "$old_name" ] || continue
    is_valid_name "$old_name" || {
      echo "error: invalid name in managed manifest: $old_name" >&2
      exit 1
    }
    grep -Fqx "$old_name" "$NEW_MANIFEST" && continue
    stale_dir="$DEST_ROOT/$old_name"
    if [ -L "$stale_dir" ]; then
      echo "error: refusing to remove stale symlink from dotfiles: $stale_dir" >&2
      exit 1
    fi
  done < "$READ_MANIFEST"
fi

while IFS= read -r skill_name; do
  dest_dir="$DEST_ROOT/$skill_name"
  if [ -d "$dest_dir" ] && diff -qr "$STAGE/$skill_name" "$dest_dir" >/dev/null 2>&1; then
    echo "unchanged $skill_name"
    continue
  fi
  rm -rf "$dest_dir"
  mv "$STAGE/$skill_name" "$dest_dir"
  echo "published $skill_name -> $dest_dir"
done < "$NEW_MANIFEST"

if [ -f "$READ_MANIFEST" ]; then
  while IFS= read -r old_name; do
    [ -n "$old_name" ] || continue
    grep -Fqx "$old_name" "$NEW_MANIFEST" && continue
    stale_dir="$DEST_ROOT/$old_name"
    [ -e "$stale_dir" ] || continue
    rm -rf "$stale_dir"
    echo "removed retired skill $old_name from $DEST_ROOT"
  done < "$READ_MANIFEST"
fi

mv "$NEW_MANIFEST" "$MANIFEST"
echo "managed skill list -> $MANIFEST"
echo "publish complete; run 'dotfiles apply' to link the snapshot into each tool"
