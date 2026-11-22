---
name: workflow-research
description: Investigate an outside fact (documentation, upstream code, a specification, a first-party API) that could change a concrete project decision, and report what the primary sources support. Use when a choice in the project turns on something the repository cannot answer.
---

# Workflow Research

Start from the decision in the project, the question that bears on it, and the finding that would change the current direction. Narrow the question first with what the environment and the code already show.

Go to the source that owns each fact: official documentation, source code, a specification, a first-party API. Keep what a source says apart from what you conclude from it, and look for evidence against the current direction as well as for it. Run independent lines of inquiry in parallel when there are several and the calling work can continue meanwhile.

Stop when the decision can be made, or when further sources no longer change the answer.

Return the finding, its source, and what it changes for the decision. Save a report when the user asked for one or the repository keeps research notes for this kind of work; a lookup that only answers a question in passing needs no file. When the decision is adopted, the finding and its source belong in the repository's decision record if the reason would otherwise be lost.

A saved report lets a later reader retrace the evidence and read it differently:

- the question, its scope, the date observed, and the decision it affects;
- observed facts apart from interpretation, with counter-evidence and limits;
- each source with title and owner, exact URL or path, date accessed, known publication date, version, or commit, and the claim it supports.

Update the existing report for the same question instead of starting a parallel one. Add later findings with their date, or say which earlier interpretation they replace and why; do not silently overwrite what was concluded before.

When the decision rests on material that would be costly or impossible to get again, such as exact wording, a schema, measurements, or a page likely to change, read [evidence preservation](references/evidence-preservation.md).

Do not copy upstream prose into the project. Put the adopted fact in the document that owns it instead of linking to raw evidence.
