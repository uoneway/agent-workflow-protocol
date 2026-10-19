# New imprint

Inspect relevant candidate documents for unique product intent, boundaries, expensive decisions, external evidence, and competing authorities. Infer reliable answers and ask only about unresolved choices requiring user judgment. Recommend keeping existing documents, moving unique truth to its authority, using a generated view, or considering deletion; the entrypoint's authorization boundaries apply.

Create or designate one `VISION.md`-equivalent only when product purpose, audience, boundaries, or kill conditions need a durable authority outside code. Create [BACKLOG.md](../templates/BACKLOG.md) only when real deferred candidates need preservation and the project has no issue tracker. Neither document is for active status or session notes. Create only agreed documents with substantive content.

Render the bundled [PROTOCOL_STAMP](../PROTOCOL_STAMP) into [agents-block.md](../templates/agents-block.md), append the block once to `AGENTS.md`, and use [marker-hash.sh](../scripts/marker-hash.sh) `stamp` to replace the hash placeholder. Preserve all existing content outside the managed markers.

Do not create `CLAUDE.md`; Claude Code 2.1.277 and later and Codex read `AGENTS.md` directly. If a substantive `CLAUDE.md` already exists, Claude Code will not read `AGENTS.md`, so tell the user and let them choose between replacing it with a thin `@AGENTS.md` pointer and keeping their current layout; never replace an existing file automatically. Offer a pointer only for a tool or version that cannot read `AGENTS.md`. Return to the entrypoint's verification and reporting requirements.
