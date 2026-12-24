# Glossary

Define technical terms as they apply to this system. List them alphabetically
and keep each definition to one or two sentences. For business terms, link
to the [requirements specification](https://github.com/kieranpotts/specs).
You MAY include a brief reminder of a term's meaning here.

> [!NOTE]
> These examples describe Acme, a fictional catalog and storefront platform.

## Terms

### catalog-service

The [component](./logical/) that manages products, listings, and reservations.

### domain-kit

A [shared package](./development/) containing domain event schemas, HTTP
client libraries, and conventions for logging and tracing.

### notification-worker

A [Kafka consumer](./process/) that sends transactional email in response to
order and reservation events.

### reservation

A temporary hold on a product that prevents another shopper from buying it.
See the [requirements specification](https://github.com/kieranpotts/specs)
for the business definition.

### storefront-api

The [API gateway](./process/) between `storefront-web` and the catalog and
payment services. It holds no persistent state of its own.
