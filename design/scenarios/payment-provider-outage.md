# Scenario: Payment provider outage

> [!NOTE]
> This example describes Acme, a fictional catalog and storefront platform.

This scenario traces a failure-and-recovery path: what happens when Stripe,
the external payment service provider, is unavailable during checkout.

## Trace

```mermaid
sequenceDiagram
  actor Shopper
  participant Web as storefront-web
  participant API as storefront-api
  participant Catalog as catalog-service
  participant Payments as payments-service
  participant Stripe

  Shopper->>Web: Click "Checkout"
  Web->>API: POST /checkout {cartId}
  API->>Catalog: POST /reservations {productId}
  Catalog-->>API: 201 checkout hold created (60s TTL)
  API->>Payments: POST /payments {holdId, idempotencyKey}
  Payments->>Stripe: Authorize card
  Note over Payments,Stripe: Timeout after 5s, no response
  loop Two retries with exponential backoff
    Payments->>Stripe: Authorize card (same key)
    Note over Payments,Stripe: Still unavailable
  end
  Payments-->>API: 503 payment provider unavailable
  API->>Catalog: DELETE /reservations/:id
  Catalog-->>API: 200 hold released
  API-->>Web: 503 checkout failed, please retry
  Web-->>Shopper: "Payment temporarily unavailable, try again"
```

## Views exercised

- **[Process](../process/)** — The payment service retries twice. If Stripe
  remains unavailable, the API releases the hold and tells the shopper
  to try again.
- **[Concepts](../concepts/)** — The retries use the same
  [idempotency key](../concepts/#error-and-failure-handling). If the release
  request fails, the [hold expires](../concepts/#persistence-and-data).
- **[Physical](../physical/)** — Only the payment service contacts
  [Stripe](../physical/deployment-topology.md#external-dependencies).

## Related risk

For an example of how the team assesses risks in the payment flow, see the
[Acme risk register](https://github.com/kieranpotts/risks).
