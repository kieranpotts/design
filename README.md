# 📐 Design Docs

<!-- Agents MUST read `./AGENTS.md`. This document is primarily for humans. -->

**A template for maintaining a system's architectural artifacts**
via version control.

The design docs describe the production architecture of [Project Name].
Use the eight [architectural views](./design/) to explore how the system is
organized, how it runs, and where it is deployed.

The [requirements specification](https://github.com/kieranpotts/specs)
describes what the system must do. The
[Requests for Comments archive](https://github.com/kieranpotts/rfc) records
why the team chose a particular design.

Keep `latest/main` in sync with production. Review documentation changes
alongside the implementation and merge them once the corresponding code
and configuration are live.

> [!NOTE]
> See also [TS-3](https://kieranpotts.com/standards/003),
> a technical standard covering design docs, RFCs, and architecture audits.
> This repository is its reference implementation for design docs.

## Contents

- [**Design**](./design/) — The architectural artifacts, organized into views.

- [**Contributing**](./CONTRIBUTING.md) — Step-by-step instructions for keeping
  the design documentation synchronized with the production system.

- [**Agents**](./AGENTS.md) and [**Skills**](./.agents/skills/) — Guidance and
  reusable workflows for coding agents.

- [**Documentation**](./docs/) — General guidance on how to get the most out of
  architectural documentation – what to record, how to keep it honest, and how
  it relates to the SRS and RFC processes.

## Ecosystem

Use these eight repositories to answer different questions about the same
system.

- [**💡 Product Ideas**](https://github.com/kieranpotts/ideas) — What should we
  build next, and why?

- [**📋 Software Requirements Specification (SRS)**](https://github.com/kieranpotts/specs)
  — What does the system do today? What changes have been proposed?

- [**📐 Design Docs**](https://github.com/kieranpotts/design) (this repository)
  — How is the production system structured, and how do its parts interact?

- [**🗺️ Delivery Plans**](https://github.com/kieranpotts/plans) —
  Which tasks depend on each other, and what will ship next?

- [**🔬 Research Reports**](https://github.com/kieranpotts/research) —
  What does the outside evidence say, and how sure are we?

- [**💬 Requests for Comments (RFCs)**](https://github.com/kieranpotts/rfc) —
  Which technical options did the team consider, and why did it choose one?

- [**🔍 Architecture Audits**](https://github.com/kieranpotts/audits) —
  What structural problems did reviewers find in the code and data?

- [**⚠️ Risk Register**](https://github.com/kieranpotts/risks) —
  Which security and privacy risks remain, and how are they being managed?

The [**✨ Agent Skills**](https://github.com/kieranpotts/skills) collection
helps automate workflows across these repositories.

Separate repositories are useful when several teams or codebases share the
same documentation. For a standalone project, such as a small library, you
can keep the documentation alongside the code.

-----

Copyright © 2020-present Kieran Potts, [CC0 license](./LICENSE.txt)
