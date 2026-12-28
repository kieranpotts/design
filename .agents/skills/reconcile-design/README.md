# Reconcile design

Compares the design docs on `latest/main` against the real production system,
and drafts a design change to fix any drift it finds.

The documentation's entire value rests on one promise: that `latest/main`
describes production. Drift breaks that promise. This skill restores it, by
walking the eight views against the code, configuration, and infrastructure
that actually run, reporting every discrepancy, and drafting a correction for
the area the user chooses.

Comparing all eight views serially would put the full source material for
each — documentation and reality both — into one context at once. Where no
single view was named, the agent instead fans the comparison out to one
sub-agent per view, each returning only its flat list of discrepancies. The
orchestrating agent's own context holds the eight discrepancy lists, not the
eight views' worth of source material.

## Interactivity

Interactive. The agent may prompt for the sources of truth to compare against —
those live outside this repository and cannot be assumed — and it presents the
list of discrepancies and asks which to correct before drafting anything. It
does not run unattended.

## How to invoke

> Reconcile design

> The design docs are out-of-date

> Reconcile the design docs

> Check the docs against the code

> The architecture has drifted from the docs

> The deployment moved to multi-region last month, but the physical view
> still shows one region.

## Outcomes

You get a full list of the discrepancies, each naming the view, what the docs
say, and what production does. Sections that the agent couldn't check against a
real source are listed as unverified.

For the area you choose, you also get a `latest/design/<slug>` branch with the
corrections, a draft pull request, and a linked discussion thread. The agent
flags significant changes that shipped without an RFC.

## Recommended models

A mid-tier model as a floor, since comparing eight views against a live system
is analysis rather than bookkeeping. Escalate to a stronger reasoning model for
large systems, or where the drift is subtle rather than a plainly renamed or
relocated component.

## Suggested workflows

This skill sits outside the draft-review-complete progression rather than inside
it. That progression documents a change _before_ it ships; reconciliation
catches a change that shipped _without_ being documented. It is a periodic
health check — worth running after a busy delivery quarter, before an
architecture audit, or whenever someone notices the docs no longer read true.

Its output rejoins the normal lifecycle at review: the corrective pull request
it drafts is reviewed and merged like any other design change. The difference
is only that its merge gate — production must be live first — was satisfied
before drafting began.

```mermaid
flowchart LR
  %% Node labels and classes.
  draft["🤖<br/>draft a design change"]:::agentic
  write["🧑<br/>edit design docs"]:::anthropic
  review["🤖<br/>review the change"]:::agentic
  complete["🤖🧑<br/>land the change"]:::interactive
  reconcile["🤖🧑<br/><b>reconcile-design</b>"]:::interactive

  %% Main workflow sequence.
  draft ==> write
  write ==> review
  review ==> complete
  reconcile ==> review
  complete -.-> reconcile

  %% Class definitions.
  classDef agentic fill:#cce5ff,stroke:#004085,color:#004085,stroke-width:2px
  classDef scripted fill:#e2e3e5,stroke:#4b5157,color:#383d41,stroke-width:1px
  classDef interactive fill:#cce5ff,stroke:#004085,color:#004085,stroke-width:2px,stroke-dasharray:6 3
  classDef anthropic fill:#d4edda,stroke:#155724,color:#155724,stroke-width:2px,stroke-dasharray:6 3
```

## Related skills

- [**draft-design**](../draft-design/) — Scaffolds a forward-looking design
  change, for architecture that is about to ship. This skill instead corrects
  documentation for architecture that has already shipped.

- [**review-design**](../review-design/) — Takes the corrective pull request
  this skill drafts out of its draft state, as it would any other design change.

- [**complete-design**](../complete-design/) — Merges the corrective pull
  request into `latest/main`.

## References

- [CONTRIBUTING.md](../../../CONTRIBUTING.md) — The repository's documented
  workflow for introducing a design change, which this skill follows when
  drafting a correction.
