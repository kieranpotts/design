# Design

Use the views below to explore the production architecture. The
[requirements specification](https://github.com/kieranpotts/specs) describes
what the system must do. [RFCs](https://github.com/kieranpotts/rfc) explain
the decisions behind the design.

[Submit a design change](../CONTRIBUTING.md) when the architecture changes.
Merge it into `latest/main` once the change is live in production.

## Architectural views

Choose a view based on the question you need to answer.

The architectural views used in these design docs are extended from the [4+1
architectural view
model](https://en.wikipedia.org/wiki/4%2B1_architectural_view_model), and draw
on other well-established documentation models: [C4](https://c4model.com/) for
the diagram notation, and [arc42](https://arc42.org/) – in particular its
treatment of crosscutting concepts and a shared glossary.

The first six views move from a system overview to implementation details.
Scenarios and concepts connect information across those views.

| View | Question it answers |
| ---- | ------------------- |
| [Conceptual](./conceptual/) | What are the major parts of the system and who uses them? |
| [Logical](./logical/) | What does each component do and how do components relate? |
| [Development](./development/) | Where is the code and how is it packaged? |
| [Process](./process/) | Which processes run and how do they communicate? |
| [Physical](./physical/) | Where do those processes run and how are they connected? |
| [Technical](./technical/) | Which languages, runtimes, and system software are in use? |
| [Scenarios](./scenarios/) | How do the parts work together during a request or a failure? |
| [Concepts](./concepts/) | How does the system handle shared concerns such as persistence and security? |

See the [glossary](./glossary.md) for technical terms used across views.
