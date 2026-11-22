#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
SKILL="$REPO/skills/setup-workflow"
HASH="$SKILL/scripts/marker-hash.sh"
BLOCK="$SKILL/scripts/managed-block.sh"
PROTOCOL_STAMP="$(tr -d '[:space:]' < "$SKILL/PROTOCOL_STAMP")"
TMP_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/setup-workflow-test.XXXXXX")"
trap 'rm -rf "$TMP_ROOT"' EXIT

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

expect_status() {
  local expected="$1"
  shift
  local actual=0
  "$@" >/dev/null 2>&1 || actual=$?
  [ "$actual" -eq "$expected" ] || fail "expected status $expected, got $actual: $*"
}

state_of() {
  bash "$BLOCK" status "$1" | sed -n 's/^block=//p'
}

# Capture first: grep -q closes the pipe early, which would fail the writer under pipefail.
status_has() {
  local out
  out="$(bash "$BLOCK" status "$1")"
  printf '%s\n' "$out" | grep -Fqx "$2"
}

# New repository: the installer appends the block and keeps the project's text.
GREEN="$TMP_ROOT/green"
mkdir -p "$GREEN"
printf '%s\n' '# Project rules' '' '- keep this' > "$GREEN/AGENTS.md"
cp "$GREEN/AGENTS.md" "$TMP_ROOT/green.before"
[ "$(state_of "$GREEN")" = absent ] || fail "fresh repository not reported absent"
bash "$BLOCK" apply "$GREEN" >/dev/null
[ "$(state_of "$GREEN")" = current ] || fail "applied block not reported current"
bash "$HASH" check "$GREEN/AGENTS.md" >/dev/null
head -n 3 "$GREEN/AGENTS.md" | cmp -s - "$TMP_ROOT/green.before" || fail "project text before the block changed"
grep -Fq "<!-- agent-workflow-protocol $PROTOCOL_STAMP start -->" "$GREEN/AGENTS.md" || fail "stamp not rendered"

# Applying again changes nothing.
cp "$GREEN/AGENTS.md" "$TMP_ROOT/green.once"
bash "$BLOCK" apply "$GREEN" >/dev/null
cmp -s "$GREEN/AGENTS.md" "$TMP_ROOT/green.once" || fail "second apply was not idempotent"

# A repository without AGENTS.md gets one that holds only the block.
EMPTY="$TMP_ROOT/empty"
mkdir -p "$EMPTY"
bash "$BLOCK" apply "$EMPTY" >/dev/null
[ "$(state_of "$EMPTY")" = current ] || fail "block not created in a new AGENTS.md"

# An intact older block is replaced; text before and after it survives byte for byte.
STALE="$TMP_ROOT/stale"
mkdir -p "$STALE"
{
  printf '%s\n' '# Rules' '' 'before'
  printf '%s\n' '<!-- agent-workflow-protocol P-0025 start -->' '## Agent Workflow' '' '- an older rule' '<!-- agent-workflow-protocol end -->'
  printf '%s\n' '' 'after the block'
} > "$STALE/AGENTS.md"
bash "$HASH" stamp "$STALE/AGENTS.md" >/dev/null
[ "$(state_of "$STALE")" = stale ] || fail "intact older block not reported stale"
status_has "$STALE" 'installed_stamp=P-0025' || fail "installed stamp not reported"
bash "$BLOCK" apply "$STALE" >/dev/null
[ "$(state_of "$STALE")" = current ] || fail "stale block was not updated"
head -n 3 "$STALE/AGENTS.md" | cmp -s - <(printf '%s\n' '# Rules' '' 'before') || fail "text before the block changed"
tail -n 2 "$STALE/AGENTS.md" | cmp -s - <(printf '%s\n' '' 'after the block') || fail "text after the block changed"
grep -Fq 'an older rule' "$STALE/AGENTS.md" && fail "old block content survived the update"

# A hand-edited block is reported and left alone.
MOD="$TMP_ROOT/modified"
mkdir -p "$MOD"
sed 's/When resuming work/When resuming any work/' "$GREEN/AGENTS.md" > "$MOD/AGENTS.md"
cp "$MOD/AGENTS.md" "$TMP_ROOT/modified.before"
[ "$(state_of "$MOD")" = modified ] || fail "edited block not reported modified"
expect_status 1 bash "$BLOCK" apply "$MOD"
cmp -s "$MOD/AGENTS.md" "$TMP_ROOT/modified.before" || fail "refused apply still wrote the file"

# Duplicate markers are malformed and left alone.
DUP="$TMP_ROOT/duplicate"
mkdir -p "$DUP"
cat "$GREEN/AGENTS.md" "$GREEN/AGENTS.md" > "$DUP/AGENTS.md"
[ "$(state_of "$DUP")" = malformed ] || fail "duplicate markers not reported malformed"
expect_status 1 bash "$BLOCK" apply "$DUP"

# A symlinked AGENTS.md stays a symlink; the real file receives the block.
LINKED="$TMP_ROOT/linked"
mkdir -p "$LINKED/real"
printf '%s\n' '# Shared rules' > "$LINKED/real/AGENTS.md"
ln -s real/AGENTS.md "$LINKED/AGENTS.md"
bash "$BLOCK" apply "$LINKED" >/dev/null
[ -L "$LINKED/AGENTS.md" ] || fail "apply replaced a symlinked AGENTS.md"
bash "$HASH" check "$LINKED/real/AGENTS.md" >/dev/null || fail "block missing from the symlink target"

# CLAUDE.md is classified so the skill can warn about a competing instruction file.
status_has "$GREEN" 'claude_md=missing' || fail "missing CLAUDE.md not reported"
printf '%s\n' '@AGENTS.md' > "$GREEN/CLAUDE.md"
status_has "$GREEN" 'claude_md=pointer' || fail "pointer CLAUDE.md not reported"
printf '%s\n' '# Other rules' 'do things' > "$GREEN/CLAUDE.md"
status_has "$GREEN" 'claude_md=exists' || fail "substantive CLAUDE.md not reported"

# The bundled stamp names a decision that exists in the decision record.
grep -Eq "^#+ $PROTOCOL_STAMP( |$)" "$REPO/docs/decisions.md" \
  || fail "bundled stamp $PROTOCOL_STAMP has no entry in docs/decisions.md"

# This repository's own AGENTS.md carries the current block.
[ "$(state_of "$REPO")" = current ] || fail "this repository's AGENTS.md block is not current"

# Publishing copies every confirmed skill with its resources and nothing else.
PUBLISH_CONFIG="$TMP_ROOT/publish/config"
mkdir -p "$PUBLISH_CONFIG/ai/skills"
bash "$REPO/scripts/link-skills.sh" --config-dir "$PUBLISH_CONFIG" >/dev/null
EXPECTED="$(for f in "$REPO"/skills/*/SKILL.md; do basename "$(dirname "$f")"; done | sort)"
[ "$(sort "$PUBLISH_CONFIG/ai/skills/.agent-workflow-protocol-managed")" = "$EXPECTED" ] \
  || fail "managed manifest does not list exactly the confirmed skills"
for name in $EXPECTED; do
  diff -qr "$REPO/skills/$name" "$PUBLISH_CONFIG/ai/skills/$name" >/dev/null || fail "published $name differs from source"
done
[ ! -e "$PUBLISH_CONFIG/ai/skills/upstream-scout" ] || fail "repository-local skill was published"

# A retired managed skill is removed; an unmanaged skill with the same name is not overwritten.
mkdir -p "$PUBLISH_CONFIG/ai/skills/retired-skill"
echo old > "$PUBLISH_CONFIG/ai/skills/retired-skill/SKILL.md"
echo retired-skill >> "$PUBLISH_CONFIG/ai/skills/.agent-workflow-protocol-managed"
bash "$REPO/scripts/link-skills.sh" --config-dir "$PUBLISH_CONFIG" >/dev/null
[ ! -e "$PUBLISH_CONFIG/ai/skills/retired-skill" ] || fail "retired managed skill was kept"
CLASH="$TMP_ROOT/clash/config"
mkdir -p "$CLASH/ai/skills/align"
echo mine > "$CLASH/ai/skills/align/SKILL.md"
expect_status 1 bash "$REPO/scripts/link-skills.sh" --config-dir "$CLASH"
grep -Fqx mine "$CLASH/ai/skills/align/SKILL.md" || fail "unmanaged skill was overwritten"

echo "setup-workflow tests: PASS"
