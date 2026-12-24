# Physical view

This view maps [runtime processes](../process/) to infrastructure. It shows
where each process runs and how hosts, networks, and data stores connect
in each environment.

It includes:

- **Deployment topology.** The hosts, containers, clusters, or serverless
  platforms the software runs on, and which runtime units are placed where.
  Deployment diagrams (in text) are used for this modeling.

- **Environments.** The distinct environments (production, staging, etc.) and
  the significant ways their topologies differ.

- **Networks and boundaries.** Network segmentation, ingress and egress points,
  load balancers, gateways, and trust boundaries.

- **Data stores and infrastructure services.** Databases, caches, queues, object
  stores, and managed infrastructure services, and where they sit in the
  topology.

- **External dependencies.** Third-party and external systems the deployment
  integrates with, at the infrastructure level.

- **Scaling and availability topology.** Replication, redundancy, regions, and
  availability zones, as they are actually deployed.

## Example: Acme Catalog & Storefront platform

> [!NOTE]
> This example describes Acme, a fictional catalog and storefront platform.

The platform runs on AWS, on Amazon EKS (Kubernetes), in the `eu-west-1`
region. The full deployment topology, including the diagram and per-service
placement, is documented in
[`deployment-topology.md`](./deployment-topology.md).

CloudFront serves `storefront-web` from the cluster. The Application Load
Balancer routes API traffic to `storefront-api`, which calls the catalog
and payment services. The notification worker consumes Kafka events.

Each back-end service runs as a Kubernetes `Deployment` in its own namespace.
Managed services outside the cluster provide PostgreSQL databases (Amazon
RDS), a shared Redis cache (Amazon ElastiCache), and Kafka (Amazon MSK).
