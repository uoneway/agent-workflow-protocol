---
name: setup-workflow
description: Install or update the managed Agent Workflow Protocol block in a repository's AGENTS.md when the user asks to adopt, set up, or migrate the protocol.
---

# Setup Workflow

Leave the repository with one managed block in `AGENTS.md` and nothing else. The block holds the choices a project makes by adopting the protocol; skills and machine-wide instructions are installed by whatever manages the machine, not by this skill.

`<skill-dir>` is the directory that contains this SKILL.md; run the scripts by that path from the user's working directory.

## Check, then apply

Run `bash <skill-dir>/scripts/managed-block.sh status <repo-root>` and act on `block=`:

- `absent`: run `bash <skill-dir>/scripts/managed-block.sh apply <repo-root>`. It appends the block and creates `AGENTS.md` if there is none.
- `current`: nothing to do. Say so.
- `stale`: an older block that nobody edited. Before applying, read the entries in the protocol repository's `docs/decisions.md` between `installed_stamp` and `bundled_stamp` (a local checkout if there is one, otherwise `docs/decisions.md` in the repository the block's source link points to) and tell the user what changes for this repository. Then run `apply`. If the history cannot be read, say the migration impact is unverified and apply only when the user already accepted that or agrees now.
- `modified` or `malformed`: someone edited the block, or its markers are duplicated or broken. Show the difference between the installed block and the bundled one and ask which content to keep. `apply` refuses to write in these states. If the user chooses the bundled block, remove the old region from its start marker through its end marker, keeping any of their edits they want as ordinary text outside it, and run `apply`. If they keep their version, leave the file as it is and say the block will stay unmanaged. Continue only with work that does not depend on the answer.

A request to set up or update the protocol authorizes writing the managed block. It does not authorize moving, rewriting, or deleting the repository's other documents; do that only when the user asks for a migration and names what it covers. Treat leftovers from earlier protocol versions (`PROJECT_STATE`, kickoff or promote notes) as candidates to mention, not as files to delete.

## CLAUDE.md

Claude Code and Codex read `AGENTS.md` directly, so do not create `CLAUDE.md`. When `claude_md=exists`, the repository has a `CLAUDE.md` with its own content and Claude Code will not read `AGENTS.md`: tell the user, and let them choose between replacing it with a one-line `@AGENTS.md` pointer and keeping their layout. Never replace it yourself. `claude_md=pointer` needs nothing.

## Report

Say what state the block was in, what was written, the stamp now installed, and what the script printed. Mention migration candidates you left untouched.
