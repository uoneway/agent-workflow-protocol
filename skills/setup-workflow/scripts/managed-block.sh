#!/usr/bin/env bash
# Report on, install, or update the managed Agent Workflow Protocol block in a
# repository's AGENTS.md. Everything outside the markers belongs to the
# repository and is preserved byte for byte.
#
# Usage:
#   managed-block.sh status [repo-root]   # print key=value facts, change nothing
#   managed-block.sh apply  [repo-root]   # append the block, or replace an intact older one
#
# status prints:
#   agents_md=missing|exists
#   block=absent|current|stale|modified|malformed
#   installed_stamp=P-NNNN        (when a block is present)
#   bundled_stamp=P-NNNN
#   claude_md=missing|pointer|exists
#
# apply exit status: 0 written or already current, 1 refused because the block
# is modified or malformed (nothing is written), 64 usage.
#
# "current" means the installed block is byte-identical to the bundled block.
# "stale" means it carries a valid hash for its own content, so nobody edited
# it, but it differs from the bundled block. "modified" means its content no
# longer matches its recorded hash. Portable to bash 3.2 (macOS).

set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
SKILL="$(cd "$HERE/.." && pwd)"
HASH="$HERE/marker-hash.sh"
TEMPLATE="$SKILL/templates/agents-block.md"
MARKER="agent-workflow-protocol"

CMD="${1:-}"
ROOT="${2:-}"
case "$CMD" in status|apply) ;; *) sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'; exit 64 ;; esac
if [ -z "$ROOT" ]; then
  ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
fi
[ -d "$ROOT" ] || { echo "managed-block: no such directory: $ROOT" >&2; exit 66; }

BUNDLED_STAMP="$(tr -d '[:space:]' < "$SKILL/PROTOCOL_STAMP")"
FILE="$ROOT/AGENTS.md"
# Write to the real file when AGENTS.md is a symlink, so the link survives.
TARGET="$FILE"
if [ -L "$FILE" ]; then
  TARGET="$(cd "$(dirname "$FILE")" && cd "$(dirname "$(readlink "$FILE")")" && pwd)/$(basename "$(readlink "$FILE")")"
fi

WORK="$(mktemp -d "${TMPDIR:-/tmp}/managed-block.XXXXXX")" || exit 1
trap 'rm -rf "$WORK"' EXIT

# The bundled block, rendered and hashed, without a trailing blank line.
sed "s/{{PROTOCOL_STAMP}}/$BUNDLED_STAMP/g" "$TEMPLATE" > "$WORK/block.md"
bash "$HASH" stamp "$WORK/block.md" "$MARKER" >/dev/null

block_state() {
  [ -f "$TARGET" ] || { echo absent; return; }
  local rc=0
  bash "$HASH" check "$TARGET" "$MARKER" >/dev/null 2>&1 || rc=$?
  case "$rc" in
    2) echo absent; return ;;
    3) echo malformed; return ;;
    1) echo modified; return ;;
  esac
  local s e
  s="$(grep -n "^<!-- $MARKER P-[0-9]\{4\} start -->$" "$TARGET" | cut -d: -f1)"
  e="$(grep -nFx "<!-- $MARKER end -->" "$TARGET" | cut -d: -f1)"
  sed -n "${s},${e}p" "$TARGET" > "$WORK/installed.md"
  if cmp -s "$WORK/installed.md" "$WORK/block.md"; then echo current; else echo stale; fi
}

claude_md_state() {
  local f="$ROOT/CLAUDE.md" substantive
  [ -f "$f" ] || { echo missing; return; }
  substantive="$(sed -e '/^[[:space:]]*$/d' -e '/^[[:space:]]*<!--/d' "$f" | wc -l | tr -d ' ')"
  if [ "$substantive" = "1" ] && grep -q '^[[:space:]]*@AGENTS\.md[[:space:]]*$' "$f"; then
    echo pointer
  else
    echo exists
  fi
}

STATE="$(block_state)"

if [ "$CMD" = status ]; then
  if [ -f "$TARGET" ]; then echo "agents_md=exists"; else echo "agents_md=missing"; fi
  echo "block=$STATE"
  if [ "$STATE" != absent ] && [ "$STATE" != malformed ]; then
    echo "installed_stamp=$(sed -n "s/^<!-- $MARKER \(P-[0-9]\{4\}\) start -->$/\1/p" "$TARGET" | head -1)"
  fi
  echo "bundled_stamp=$BUNDLED_STAMP"
  echo "claude_md=$(claude_md_state)"
  exit 0
fi

case "$STATE" in
  current)
    echo "managed-block: already current ($BUNDLED_STAMP)"
    exit 0 ;;
  modified|malformed)
    echo "managed-block: refused, the block is $STATE; nothing was written" >&2
    exit 1 ;;
  absent)
    if [ -f "$TARGET" ] && [ -s "$TARGET" ]; then
      cat "$TARGET" > "$WORK/new.md"
      # Separate the block from existing text with one blank line.
      [ -z "$(tail -c 1 "$TARGET")" ] || printf '\n' >> "$WORK/new.md"
      printf '\n' >> "$WORK/new.md"
      cat "$WORK/block.md" >> "$WORK/new.md"
    else
      cat "$WORK/block.md" > "$WORK/new.md"
    fi ;;
  stale)
    s="$(grep -n "^<!-- $MARKER P-[0-9]\{4\} start -->$" "$TARGET" | cut -d: -f1)"
    e="$(grep -nFx "<!-- $MARKER end -->" "$TARGET" | cut -d: -f1)"
    { [ "$s" -le 1 ] || sed -n "1,$((s - 1))p" "$TARGET"
      cat "$WORK/block.md"
      sed -n "$((e + 1)),\$p" "$TARGET"
    } > "$WORK/new.md" ;;
esac

# Replace through a sibling temporary file so a failed write leaves the original.
SIBLING="$(mktemp "$(dirname "$TARGET")/.AGENTS.md.XXXXXX")" || exit 1
cat "$WORK/new.md" > "$SIBLING"
mv "$SIBLING" "$TARGET"
bash "$HASH" check "$TARGET" "$MARKER" >/dev/null
echo "managed-block: wrote $BUNDLED_STAMP block to $TARGET (was: $STATE)"
