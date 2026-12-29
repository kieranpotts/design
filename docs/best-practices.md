# Best practices

Practical guidance for writing and maintaining the design documentation.

## Describe the end state, not a changelog

A design change's edits SHOULD describe the architecture as it will be once the
change has shipped. They SHOULD NOT narrate the migration steps to get there.

The diff against `latest/main` already shows what is changing. The prose SHOULD
read as a description of the destination, so that when the change ships the
documentation is simply true.

How a change is rolled out — sequencing, dual-running, cutover — is an
implementation concern and does not belong here.

## Keep it descriptive

Write in the present tense, stating what the architecture _is_ in production
right now, eg. "the billing service consumes order-placed events from the
message bus," not "we decided to introduce a billing service" or "the billing
service will consume…".

## Keep it decision-free

Do not justify the architecture here. When you feel the urge to write "we use an
event bus because…", that rationale belongs in the
[RFC](https://github.com/kieranpotts/rfc) that recorded the decision. Link to it
instead.

Two copies of a rationale inevitably drift apart. One authoritative copy, in the
RFC archive, with the design artifact pointing to it, keeps both honest.

Routine design details that never warranted an RFC need no link at all — they
are simply described.

## Put each artifact in the right view

Choose one of the eight views based on the question the artifact answers.

- "What is this system, at a glance?" → [conceptual](../design/conceptual/)
- "What is the system made of?" → [logical](../design/logical/)
- "How is the codebase laid out?" → [development](../design/development/)
- "What runs, and how do the pieces talk?" → [process](../design/process/)
- "Where does it run?" → [physical](../design/physical/)
- "What is it built from?" → [technical](../design/technical/)
- "How does a real flow play out end-to-end?" →
  [scenarios](../design/scenarios/)
- "How do components handle shared concerns?" → [concepts](../design/concepts/)

When an artifact could sit in two views, put it where the reader most likely
looks first, and cross-reference from the other. Don't duplicate it.

## Author diagrams as text

Prefer text-based diagram formats — [Mermaid](https://mermaid.js.org/),
[PlantUML](https://plantuml.com/),
[Structurizr DSL](https://docs.structurizr.com/dsl) — over binary image exports.

Text diffs cleanly, reviews like code, and lives in version control next to the
prose it illustrates.

If a binary export is needed (for a slide, say), keep the textual source
alongside it and treat the source as authoritative.

## Choose the level of detail

Document boundaries and interactions that a newcomer would struggle to infer
from the code. A list of every class and method is hard to keep current.

## Check the documentation against production

Before merging, compare the affected views with the deployed system. Update
any details that changed during implementation.

If a change has already shipped without a documentation update, open a
pull request to correct the affected views and apply the `RECONCILE` label.

## Use the discussion thread for debate

Every design change has a discussion thread, and that is where review feedback
and disagreement belong. It keeps the pull request's own history a clean record
of how the artifacts evolved.

Once the change is merged, the thread has served its purpose and can be closed.
