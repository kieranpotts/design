# Contributing

<!-- Agents MUST read `./AGENTS.md`. This document is primarily for humans. -->

Anyone with write access can propose a design change. The technical teams
maintain the documentation as the production architecture changes. See the
[design guide](./docs/) for help choosing a view and documenting the change.

See also [TS-3](https://kieranpotts.com/standards/003)
for the technical standard that underpins this process.

> [!IMPORTANT]
> The terms REQUIRED, MUST, MUST NOT, RECOMMENDED, SHOULD, SHOULD NOT,
> OPTIONAL, and MAY have the meanings defined in
> [IETF RFC 2119](https://www.ietf.org/rfc/rfc2119.txt).

## Workflow

> [!TIP]
> [Agent skills](./.agents/skills/) are available to help automate some steps in
> this workflow.

1.  If the proposed design change embodies an architecturally significant
    decision, make that decision first, through the
    [RFC process](https://github.com/kieranpotts/rfc).

2.  Branch off `latest/main` using the convention `latest/design/<slug>`, where
    `<slug>` is a short, hyphen-delimited description of the change, eg.
    `latest/design/extract-billing-service`.

3.  Edit the artifacts in the [`design/`](./design/) directory. Modify all
    appropriate architectural views to describe the architecture as it will be
    once the change has shipped.

4.  Where a significant decision drove the change, link the relevant artifact to
    its RFC, rather than restating the rationale.

5.  Ensure every artifact is referenced from its view's `README.md`.

6.  Commit your changes and open a draft pull request (PR). Use
    `create: <description>` with a short lowercase description, eg.
    `create: extract the billing service`. Fill in the top of the PR
    template. Apply `RECONCILE` if you are correcting a discrepancy
    between the documentation and production.

7.  Open a
    [discussion thread](https://github.com/kieranpotts/design/discussions) and
    link the discussion and the pull request to each other.

8.  Mark the PR ready for review when all affected views are complete.

9.  As implementation proceeds, update the proposed documentation to
    reflect any changes to the design.

10.  Confirm the corresponding code and configuration are live in production.
     Squash-merge the pull request, with a message of the form
     `update: <description>`. Delete the branch.

11.  Close the discussion thread.

## Rules

- All artifacts MUST be written in American English.

- The `latest/main` trunk MUST be treated as the default branch. The artifacts
  in [`design/`](./design/) on `latest/main` are the authoritative record of the
  production architecture as it exists right now.

- The documentation MUST be descriptive and decision-free. State what the
  architecture _is_, in the present tense. Requirements MUST NOT be recorded
  here (they live in the
  [requirements specification](https://github.com/kieranpotts/specs)) and
  rationale MUST NOT be recorded here either (it lives in the
  [RFCs](https://github.com/kieranpotts/rfc) archive). Link out to an RFC for
  any significant decision behind a change.

- A change's pull request MUST NOT be merged until the corresponding code and
  configuration are live in production, so `latest/main` stays current with
  production.

- The edits in a PR MUST describe the intended final state of the architecture,
  NOT a changelog of how to get there.

- The discussion thread MUST be closed when the PR is merged.

- Keep each artifact in the view where it belongs. A structural decomposition
  is logical; a deployment topology is physical; an end-to-end flow is a
  scenario; etc. When an artifact could plausibly sit in two views, prefer the
  one that answers the reader's most likely question, and cross-reference from
  the other.

- Every supporting artifact (diagram, schema, export) MUST be referenced
  from a view's `README.md`. If it is not referenced there, it is not part of
  the design documentation.

- Diagrams SHOULD be authored as text where practical (eg. Mermaid, PlantUML,
  Structurizr DSL) so they diff cleanly and live in version control alongside
  the prose. Binary exports MAY accompany a textual source, but the source is
  authoritative.

- The GitHub issue tracker MUST be used only for maintenance work on this
  repository itself.

## Tools

### Pre-commit hooks

The [pre-commit](https://pre-commit.com) framework is RECOMMENDED for
local validation. Install it once for your user account.

```bash
pipx install pre-commit
```

Run the following command in each repository where you want to enable checks.

```bash
pre-commit install
```

This installs the `pre-commit` and `commit-msg` hooks. To change which checks
run, edit [the pre-commit configuration](./.pre-commit-config.yaml).

## Contributor license agreement

<!-- Delete this for closed source projects. -->

By opening a pull request to this repository, you accept and agree to the
following terms and conditions:

- You agree that your contribution may be distributed under the terms of the
  [CC0 1.0 Universal license](./LICENSE.txt), effectively releasing it to the
  public domain.

- You certify that your contribution is either created in whole by you and you
  have the right to distribute it under the designated license, or is based on a
  previous work with a compatible license that permits distribution and
  modification under the designated license.

- You understand and agree that your contribution is public and that a record of
  it, including all personal information you submit with it, is maintained
  indefinitely and may be redistributed consistent with the designated license.
