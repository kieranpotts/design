# Crosscutting concepts

This view describes how the system handles concerns shared by several
components, such as persistence, security, and error handling. This is a
cross-cutting view rather than a abstraction level. Describe each approach
once and link to it from the [scenarios](../scenarios/) that illustrate it.

It includes:

- **Domain model.** The shared entities and relationships the architecture is
  built around, and the language used to describe them. This describes the
  model as the system realizes it. The authoritative domain model lives in the
  system's [requirements specification](https://github.com/kieranpotts/specs),
  which this view cross-references.

- **Persistence and data.** How state is stored and represented as a consistent
  concept across the system — data ownership, the shape of the stores, and the
  conventions components follow when reading and writing.

- **Security.** The system-wide approach to authentication, authorization,
  secrets, and trust boundaries — the concerns every component inherits rather
  than solves for itself.

- **Error and failure handling.** The consistent approach to errors, retries,
  timeouts, and recovery — how failures surface and propagate across components.

- **Observability.** The logging, metrics, and tracing conventions the whole
  system adheres to, so behavior is legible in production.

- **Other system-wide concerns.** Where they materially shape the architecture,
  concepts such as internationalization, session and state handling, build and
  release, or API conventions each earn a place here.

Keep each concept descriptive and decision-free. Where a concept is the result
of a significant decision, link to the [RFC](https://github.com/kieranpotts/rfc)
that records it rather than restating the reasoning. Cross-reference the views
that realize each concept, and the [scenarios](../scenarios/) that exercise it.

## Example: Acme Catalog & Storefront platform

> [!NOTE]
> This example describes Acme, a fictional catalog and storefront platform.

### Domain model

The architecture realizes the domain model defined in the [Acme Catalog API
SRS](https://github.com/kieranpotts/specs). The core entities, as the
architecture represents them:

```mermaid
erDiagram
  PRODUCT ||--o{ RESERVATION : "held by"
  PRODUCT {
    string id
    string sku
    string status
    decimal price
  }
  RESERVATION {
    string id
    string productId
    string status
    datetime expiresAt
  }
  ORDER |o--|| RESERVATION : "confirms checkout hold"
  ORDER ||--|| PAYMENT : "paid by"
  ORDER {
    string id
    string holdId
    string status
  }
  PAYMENT {
    string id
    string orderId
    string status
    string idempotencyKey
  }
```

`Product` and `Reservation` are owned by `catalog-service` — a `Reservation`
record backs both a Partner's business hold and the short-lived checkout hold
(see [persistence](#persistence-and-data)). `Order` and `Payment` are owned by
`payments-service`. An `Order` references the checkout hold it confirms by ID
rather than sharing a database — see [persistence](#persistence-and-data) below.

### Persistence and data

Each domain service owns its own PostgreSQL database exclusively; no service
reads another service's tables directly. Cross-service references (e.g. an
`Order` pointing at a `Reservation`) are held as opaque IDs, resolved by
calling the owning service's API, never by a cross-database join.

`catalog-service` distinguishes two kinds of hold on a product, both bounded by
a time-to-live so a product is never stranded as unavailable:

- A **Partner reservation** — a business hold placed via the SRS reservation
  capability while a sale is arranged out-of-band. Its hold window is a
  configuration value (hours to days), and an expired hold is swept back to
  `available` by a scheduled job.

- A **checkout hold** — a short-lived hold `catalog-service` takes for the
  duration of a single synchronous `storefront-api` checkout, carrying a
  60-second time-to-live. It bounds how long a stalled or failed checkout can
  hold a product unavailable: if the checkout does not confirm within the
  window, the hold lapses (or is released explicitly on failure) and the product
  returns to `available` — see the [payment provider outage
  scenario](../scenarios/payment-provider-outage.md).

### Security

All inbound requests to `storefront-api` carry a bearer token issued by Auth0;
`storefront-api` validates the token on every request and forwards a verified,
signed internal service-identity header to `catalog-service` and
`payments-service`, so those services trust `storefront-api` within the
cluster network boundary rather than re-validating the end-user token
themselves. Secrets (database credentials, the Stripe API key, SES
credentials) are stored in AWS Secrets Manager and injected into pods at
startup; they are never committed to a repository or baked into an image.

### Error and failure handling

Synchronous calls between services use a bounded timeout (5 seconds) and a
capped retry with exponential backoff (2 retries) for idempotent operations
only; payment authorization is treated as idempotent via a client-supplied
idempotency key so a retried request cannot double-charge. A failure that
survives retries is surfaced to the caller as an explicit error, not masked —
demonstrated in the [payment provider outage
scenario](../scenarios/payment-provider-outage.md). Event consumption in
`notification-worker` is at-least-once; consumers are written to tolerate
duplicate delivery rather than relying on exactly-once guarantees.

### Observability

Every backend service emits structured JSON logs to stdout, collected by the
cluster's logging pipeline, and exposes Prometheus-format metrics on
`/metrics`. A correlation ID generated at `storefront-api` is propagated on
every downstream HTTP call and every published event, so a single checkout
request can be traced across `catalog-service`, `payments-service`, and
`notification-worker` in the shared trace backend.

### API conventions

Services exchange JSON over HTTPS. The URL path includes the API version,
eg. `/v1/reservations`. The sequence diagrams omit the version for brevity.

The [shared package](../development/) `acme/domain-kit` defines the error
response format. For example, a payment provider outage could produce
`{"error": {"code": "unavailable", "message": "Payment temporarily unavailable"}}`.
