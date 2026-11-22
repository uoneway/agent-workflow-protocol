---
name: align
description: "Settle an open choice about the outcome, scope, or approach of a change before committing to it. Use when asked to align, plan, shape a change, or choose between approaches (방향 잡자, 어떻게 할지 정하자)."
---

# Align

Start from the outcome, boundaries, and delegation the current request and earlier agreement already establish, and settle only what is still open and would change the next action. The agreement is the alignment; a document is optional.

Send each unknown to the source that can answer it:

- facts about the code, history, configuration, or live state: find out yourself before asking;
- goals and preferences: ask the user, unless they delegated the choice;
- irreversible external effects, spending, or access only the user can grant: act only within authorization already given, and ask when new authority or a wider scope is needed;
- outside facts: research them, after narrowing the question with what the repository shows;
- questions that need to be seen or tried: build a prototype.

When the reason for the outcome is unclear and knowing it would change a choice you have to make, find it out. With the reason you can make the unstated choices the way the user would. A fully specified request needs no such question.

When the direction is open, show the materially different approaches with their trade-offs and recommend one. Ask about the decisions that could change the outcome or its boundaries, together when seeing them side by side helps the user compare, each with your recommendation and worded so that agreeing takes one word. Say when an answer depends on something still unsettled.

If you are about to recommend a different direction from the one the user holds, test your own premise first: whether the problem can be avoided, whether the approach departs from common practice, whether others tried it and dropped it. The user's direction is the default; name the context it misses and what being wrong would cost.

Alignment is enough when these are shared, counting what the request already made clear:

1. the observable outcome and why it is wanted, stated as a result and not a feature list;
2. the example or evidence that will show success;
3. the boundaries to keep;
4. the decisions left to the agent;
5. the findings that would bring the work back for alignment.

The list tells you when to stop asking. Do not turn it into sections of your reply, and leave out the items the open question would change.

Do not work through every design branch. Reversible implementation choices and questions that doing the work will answer stay with the agent.

If the user asked for the work to be carried out and nothing material is open, carry it out through its checks. If they asked to discuss or review, finish with the recommendation. An open decision blocks only the work that depends on it; work the user defers goes in the project's tracker or backlog, or is named in the reply when the project has neither.

Keep the agreement in the conversation when the same context will act on it. At a handoff, add to the existing issue only the intent, boundaries, and acceptance evidence the next executor would otherwise lack, with the commit the agreement was written at; create a separate short document only when no issue can carry them. Leave out file lists, progress, commands, and anything git or the code already shows. The user can call `cold-read` for an independent audit of a handoff.
