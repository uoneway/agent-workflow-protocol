---
name: cold-read
description: Audit whether a fresh executor can safely start from a handoff and the sources it points to, before a plan or agreement goes to another session, agent, or person. Runs only when the user asks for it.
disable-model-invocation: true
---

# Cold Read

Give a fresh-context agent the handoff and every source it sends the real executor to. A source the handoff points to that does not exist or cannot be opened is itself a finding. Do not give it the conversation that produced the handoff: the test is whether the document carries enough on its own. If no fresh-context agent is available, say that the independent audit was not performed; a self-check may still be useful but is not that audit.

Ask the reader for two things:

- its own statement of the goal, the boundaries, and the first action it would take. Compare that with what was intended. If you do not know the intent, because the audit was requested in a session that did not write the handoff, say that the comparison could not be made and list the readings the user has to confirm. A confident misreading produces no question, so this is how it gets caught.
- the questions it could not answer from what it was given, leaving out anything the provided sources answer, and for each one whether it must be answered before the first change.

A question blocks starting when the executor cannot make the first change safely within the agreement without the answer. Reading the code and running the existing checks is almost always safe, so judge by the first change, not by the first step. A fact the executor can find out while working is not a reason to hold the handoff.

When the request is to audit, report the findings. When it is to fix the handoff, resolve each one by adding the missing intent or boundary, by recording the unknown with a fallback and the first observation that will settle it, or by rejecting the question with a reason. Do not copy code structure, progress, commands, or other live facts into the handoff to satisfy the audit; point to the source that owns them.

The handoff passes when the reader's statement matches the intent and no question blocks starting. The comparison carries the most weight: a mismatch fails the handoff even when the reader asked nothing about it. Questions that need the user's agreement go back to the user. After changes, audit again with a reader that has not seen the earlier version only when the remaining risk is worth another round.

This audit finds missing context, not false statements. The executor still checks the handoff's claims against their sources.
