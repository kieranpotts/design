# [Project Name] – Design Docs

> [!IMPORTANT]
> The capitalized words REQUIRED, MUST, MUST NOT, RECOMMENDED, SHOULD,
> SHOULD NOT, OPTIONAL, and MAY are to be interpreted as described in
> [IETF RFC 2119](https://www.ietf.org/rfc/rfc2119.txt).

## Project overview

A template for design docs — living, descriptive documentation of a production
system's architecture.

This repository is documentation, not code. There is nothing to build, lint,
or run.

## Project structure

- **`design/`** — Captures the architectural artifacts, organized into eight
  views that are extended from the 4+1 architectural view model, and draw on C4
  and Arc42. Six views form a ladder from the most abstract to most concrete:
  conceptual, logical, development, process, physical, and technical. Two other
  views — scenarios and concepts — cut across all the other views. The
  `glossary.md` file captures architectural and technical terminology that is
  used throughout the design docs.

- **`docs/`** — General guidelines for humans and agents on maintaining the
  design docs.

## Workflow

Design docs have no lifecycle states.

1.  If the change embodies a significant architectural decision, decide it first
    through an RFC.

2.  Branch off `latest/main` as `latest/design/<slug>`.

3.  Edit every affected view in the `design/` directory to the intended final
    state. Link to the RFC rather than restating rationale.

4.  Commit and open a draft PR titled `create: <description>`. Write the
    description in full lowercase. Fill in the top of the PR template.

5.  Open a GitHub discussion and cross-link it with the PR.

6.  Once it is in a reviewable state, mark the PR as "ready".

7.  During implementation of the design changes, reconcile drift by keeping the
    PR up-to-date with reality.

8.  Once live in production, squash-merge as `update: <description>`, delete the
    branch, and close the discussion.

## Tools

- **`make format`** — Format the Markdown files, in place. To format only some
  files, run `./run/format <file>...` directly.

## Rules

- Write in American English.

- `latest/main` is the default branch and MUST reflect production. A PR MUST
  NOT be merged until the changes it describes are live.

- Describe what the architecture is, in the present tense, not how to get
  there. Requirements (SRS) and rationale (RFCs) MUST NOT be recorded here.

- Put each artifact in the view that best answers the reader's likely question,
  and cross-reference from others.

- Every artifact, including diagrams and exports, MUST be referenced from a
  view's `README.md`.

- Diagrams SHOULD be text (Mermaid, PlantUML, Structurizr DSL). The text source
  is authoritative over any binary export.

- The issue tracker is only for maintenance of this repository.

- Agents SHOULD use `tmp/` at the repository root as their scratchpad. Create
  the directory as needed. Git ignores its contents.

## Skills

The `.agents/skills/` directory provides on-demand skills for maintaining
the design docs. See the `README` in that directory for descriptions of the
available skills and their triggers. It is RECOMMENDED to use these skills
to drive the design workflow.

`.claude/skills` is a symlink to `.agents/skills` for auto-discovery by
Claude Code.

## References

The following technical standards (TS) govern this project. Fetch and ingest
the relevant standards as needed for the task.

- [**TS-3: Design Docs**](https://kieranpotts.com/standards/003/AGENTS.md)
- [**TS-4: Modeling**](https://kieranpotts.com/standards/004/AGENTS.md)
- [**TS-9: Version Control**](https://kieranpotts.com/standards/009/AGENTS.md)
- [**TS-25: Technical Documentation**](https://kieranpotts.com/standards/025/AGENTS.md)
- [**TS-26: Technical Writing Style Guide**](https://kieranpotts.com/standards/026/AGENTS.md)
