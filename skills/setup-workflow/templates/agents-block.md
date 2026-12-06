<!-- agent-workflow-protocol {{PROTOCOL_STAMP}} start -->
<!-- agent-workflow-protocol-hash: {{BLOCK_HASH}} -->
## Agent Workflow

- When resuming work, recover intent from the existing agreement and current state from the source that owns it: the relevant worktree, branch, code, tests, pull request, or tracker. The default branch may be behind active work. Keep progress in those sources, not in a hand-written status document.
- A request for advice, a review, or an idea ends with an assessment or a recommendation. A request to carry out work includes the connected changes the agreed outcome needs, such as callers, tests, configuration, and adjacent behaviour. Name adjacent work the outcome does not need instead of quietly doing it or dropping it.
- Reuse decisions and authorization already given. Ask before changing the agreed outcome, weakening an acceptance check (skipping a test, loosening a threshold, regenerating expected output), or acting beyond that authorization, and keep working on whatever does not depend on the answer.
- Do not chase work unrelated to the current goal. When it has clear future value, note it in the tracker or backlog in one line. Put a limit or a reason that belongs to specific code in a comment beside that code, with the condition for revisiting it.
- Keep in documents only what the code, tests, and git history cannot recover, such as product intent and commitments to users. Record a decision in the repository's decision record (start `docs/decisions.md` when there is none) only when, without the record, someone would likely reverse it or reopen a rejected alternative at a real cost, and its reason cannot live in a test, a comment beside the code, or the commit message. Write the decision, its reason, and the alternatives rejected; leave out values the code or configuration holds, implementation steps, and minor UI choices, and rewrite a superseded entry instead of striking it through.
- At a handoff to another session, agent, person, or worktree, record only the intent, boundaries, and acceptance evidence the next executor would otherwise lose. Use the existing issue when it can carry them.

Source: https://github.com/uoneway/agent-workflow-protocol/blob/main/AGENT_WORKFLOW_PROTOCOL.md
<!-- agent-workflow-protocol end -->
