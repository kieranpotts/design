# Scenarios

Trace a significant flow from start to finish. For example, follow a
checkout request from the storefront to the payment provider and back.
Compare the components, processes, and hosts at each step with the other
views. A missing service or an unexpected call can reveal an inconsistency.

Scenarios include:

- **A handful of significant flows — not all of them.** Choose flows that are
  architecturally illuminating: the primary request path, a critical
  asynchronous workflow, a failure-and-recovery path, a cross-cutting concern
  exercised end-to-end (auth, an audit trail). A scenario earns its place by
  showing how the views interact, not by covering a feature. A scenario MAY
  reference an [SRS](https://github.com/kieranpotts/specs) journey or feature as
  the behavior it traces, but it describes the _architecture's realization_ of
  it, not the requirement.

- **End-to-end traces.** For each, follow the flow across the views: which
  [logical](../logical/) components are involved, which [runtime
  units](../process/) execute, across which [deployment](../physical/) topology.
  Sequence diagrams (in text) are the natural format for this model.

- **Cross-references.** Link each step to the artifact in the relevant view that
  defines the component, process, or host involved, rather than redescribing it
  here.

## Example: Acme Catalog & Storefront platform

> [!NOTE]
> This example describes Acme, a fictional catalog and storefront platform.

Two scenarios are documented for the fictional Acme platform:

- [**Checkout**](./checkout.md) — the primary request path: a shopper reserves
  a product and completes payment. Traces the
  [`checkout-and-payments`](https://github.com/kieranpotts/specs) journey
  through every view.

- [**Payment provider outage**](./payment-provider-outage.md) — a
  failure-and-recovery path, showing how the architecture behaves when the
  Stripe payment service provider is unavailable.
