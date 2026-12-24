# Overview

Design documentation is a living description of what a system's architecture
looks like today — its structures, its runtime behavior, and its deployment
topology, expressed through a coherent set of architectural views.

## Living documentation

Review the [design documents](../design/) alongside the code and
configuration they describe. Keep proposed changes on a branch until the
implementation is live. That way, a reader checking `latest/main` sees the
architecture currently in production.

Replace outdated descriptions when the system changes. Use Git history
to see how the architecture looked at an earlier revision.

## Descriptive

The documentation describes what the architecture _is_. It deliberately does not
record _why_ it is that way.

That separation of concerns helps to keep the design docs lightweight. The
rationale for a significant choice — the alternatives weighed, the trade-offs
accepted — belongs in the [RFC](https://github.com/kieranpotts/rfc) that records
the decision. The design artifacts state what exists and link to the RFCs for
the why.
