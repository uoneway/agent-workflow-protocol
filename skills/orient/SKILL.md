---
name: orient
description: "Recover where work stands and recommend the next step. Use when the user returns to interrupted work, switches session or worktree, or asks where things stand or what to do next (상황 파악, 어디까지 했지, 다음에 뭐 하지)."
---

# Orient

Take intent and delegation from the conversation and any work agreement. Take current state from the sources that own it, and check each claim about state there.

Read the applicable `AGENTS.md`. Consult the product direction (`VISION.md` or its equivalent) when it affects the next choice, and decision records when their boundaries matter. Then inspect whichever live sources could change that choice: code, recent changes, git status and history, branches, worktrees, issues, pull requests, sessions, verification results, and whether finished work has reached where it runs (pushed to the remote others pull from, published, deployed). These are places to look, not a list to work through.

The default branch often lags active work, so look at other branches and worktrees before concluding where things stand. When an agreement or handoff records the commit it was written at, read what changed since that commit instead of guessing.

Stop when you can recommend the next action and name what remains uncertain. Resuming a narrow task does not call for reconstructing the whole project.

Tell the user what the work is for, what the sources show has happened, what changed since the last settled choice, and what you recommend next and why. Scale the depth to how long the user was away and to the decision in front of them. Keep this in the conversation; do not save it as a status document.
