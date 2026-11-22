# skills

The published skills of the Agent Workflow Protocol. Each directory is the English runtime form of one skill and stands on its own: it holds only what an agent needs while doing the work. The reasons behind each skill are in `docs/decisions.md`, not here.

Published skills: `setup-workflow`, `orient`, `align`, `workflow-research`, `cold-read`. They are not a stage-for-stage implementation of the protocol. `orient` and `align` are entry points a user or the model can call; acting and reporting are ordinary agent behaviour; `workflow-research` is a conditional tool; `cold-read` runs only when the user asks.

## Publishing

This repository is the source of truth. `scripts/link-skills.sh` checks each skill and copies it into `~/dotfiles/config/ai/skills`, recording the names it owns in `.agent-workflow-protocol-managed`; a skill removed or renamed here is removed there on the next run. It refuses to overwrite a skill of the same name that it does not own. Linking the copies into Claude Code and Codex is done by `dotfiles apply`. Use `--config-dir PATH` for another config checkout. Do not edit the published copies.

## Repository-local skills

A skill that only maintains this repository, such as `upstream-scout`, is not published. It lives in `.agents/skills/<name>/` with a `.claude/skills/<name>` symlink and loads only here. Do not give it the name of a published skill.
