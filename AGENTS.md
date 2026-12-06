# AGENTS.md

This repository holds `AGENT_WORKFLOW_PROTOCOL.md` (the authority document, Korean, written for people), the skills that carry it out (`skills/`), the Orca bot SOUL.md template (`templates/orca-bot-SOUL.md`), and the record of why it is the way it is (`docs/decisions.md`). `README.md` is the entry point for people: what is where and how to install it. Keep explanations of the principles and workflow in the protocol document, not in the README.

## Rules

- Change the protocol document, the skills, or the installed block only for a change the user has decided in a review, or has asked you to implement. While working on something else, do not rewrite protocol policy; name the problem to the user and return to the task.
- Record every decided change in `docs/decisions.md` with a new `P-NNNN` entry: the decision, the reason, and the alternatives rejected. Record rejected proposals too, so they are not reopened without new grounds. When a decision replaces an earlier one, name the earlier ID and the premise that changed.
- Anthropic's and OpenAI's official prompting guidance comes first. Compare a proposed change with it before adopting anything from another upstream; the sources and the points to compare are in `upstream-sources.md`. When this repository's own measurements disagree with that guidance, keep the measurement as evidence and decide in a review.
- Take ideas from upstream skills and posts, never their text. When original evidence is kept, record its source, date, and what may be redistributed, and keep it outside the default reading path (`research/evidence/`).
- When the installed block changes (`skills/setup-workflow/templates/agents-block.md`), set `skills/setup-workflow/PROTOCOL_STAMP` to the ID of that decision and update this repository's own block with `bash skills/setup-workflow/scripts/managed-block.sh apply .`.
- `AGENT_WORKFLOW_PROTOCOL.md` is the source. The installed block and the skills are derived from it for agents, as listed in its "실행 위치" table. When a protocol change touches a rule, check the block lines and skills the table lists for it, and keep the table current.
- Each directory under `skills/` is the English runtime form of one published skill and holds only what an agent needs while doing the work; its reasons belong in `docs/decisions.md`. A skill that only maintains this repository lives in `.agents/skills/<name>/` with a `.claude/skills/<name>` symlink, is not published, and must not share a name with a published skill.
- After changing a skill or a script, run `bash tests/setup-workflow.sh`. Publish with `scripts/link-skills.sh`, then `dotfiles apply` links the copies into each tool; the copies under `~/dotfiles/config/ai/skills` are deployment snapshots and are not edited there.
- Where the maintenance material lives: `docs/decisions.md` (decisions, reasons, rejected alternatives), `upstream-sources.md` (tracked upstream sources and what was taken from each; read by `upstream-scout`), `research/` (reports behind decisions). Open `research/evidence/` only when re-examining the report it belongs to.

<!-- agent-workflow-protocol P-0053 start -->
<!-- agent-workflow-protocol-hash: 91f80d24fba9a56b2b7f205ee8758149f1c310921f56281d01e92d7205c05152 -->
## Agent Workflow

- When resuming work, recover intent from the existing agreement and current state from the source that owns it: the relevant worktree, branch, code, tests, pull request, or tracker. The default branch may be behind active work. Keep progress in those sources, not in a hand-written status document.
- A request for advice, a review, or an idea ends with an assessment or a recommendation. A request to carry out work includes the connected changes the agreed outcome needs, such as callers, tests, configuration, and adjacent behaviour. Name adjacent work the outcome does not need instead of quietly doing it or dropping it.
- Reuse decisions and authorization already given. Ask before changing the agreed outcome, weakening an acceptance check (skipping a test, loosening a threshold, regenerating expected output), or acting beyond that authorization, and keep working on whatever does not depend on the answer.
- Do not chase work unrelated to the current goal. When it has clear future value, note it in the tracker or backlog in one line. Put a limit or a reason that belongs to specific code in a comment beside that code, with the condition for revisiting it.
- Keep in documents only what the code, tests, and git history cannot recover, such as product intent, commitments to users, and the reasons for decisions. Record an adopted decision that constrains later work in the repository's decision record, with its reason and the alternatives rejected; start `docs/decisions.md` when there is none.
- At a handoff to another session, agent, person, or worktree, record only the intent, boundaries, and acceptance evidence the next executor would otherwise lose. Use the existing issue when it can carry them.

Source: https://github.com/uoneway/agent-workflow-protocol/blob/main/AGENT_WORKFLOW_PROTOCOL.md
<!-- agent-workflow-protocol end -->
