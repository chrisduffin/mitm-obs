# Decision records

Short notes on the networking decisions: the context, the call I made, and what
it costs. Kept brief on purpose.

## ADR-0001 — PrivateLink primary, VPC peering as coded backup

Four regions, each its own account and VPC, all talking to one hub. The brief
asked for VPC peering and I've coded that, but I'm making PrivateLink the primary
path. Peering routes the hub into the spoke's whole network, which is more than
we need, and it means coordinating CIDRs across accounts so nothing overlaps.
PrivateLink only exposes the one regional API service, it goes one way (hub to
region), and there's no addressing to coordinate. It's also easier to audit. The
cost is that you need an NLB in front of the service and it only works in that one
direction, which is fine because the hub always initiates. Peering stays in the
repo as the fallback the brief wanted to see.

## ADR-0002 — Talk to the regional API, not the database

The regional API already handles auth and RBAC and decides what's allowed to
leave the region, so if the hub goes through it, that API is effectively the
residency boundary. So the hub calls each region's API over PrivateLink and never
touches Aurora directly. Connecting straight to the database would throw away
least privilege and put the residency guarantee on the network instead of the
app. A cross-region read replica is worse: it copies the data out of its region,
which is the one thing this whole design is trying to avoid.


## ADR-0003 — CloudWatch as the source, streamed into AMP/Grafana

Telemetry has to reach a central view without opening inbound access into each
region. CloudWatch is the per-region system of record. OAM cross-account
observability handles the account boundary, but it's per-region: the source link
and the sink have to be in the same Region, so on its own it doesn't merge
regions. It's handy for the native CloudWatch console. The actual cross-region
aggregation is the pipeline. We run metric streams from the regions
into Firehose, and write to a single Amazon Managed Prometheus
workspace with Grafana on top. That's where the regions collapse into one pane.
It's push rather than poll, so Grafana and the alerts never hammer the billed
CloudWatch API, and none of it rides the PrivateLink or peering links. Canaries
give the outside-in signal, which matters because peering has no health metric of
its own.

## ADR-0004 — Two tiers of alerting

The alerts you can't afford to be slow on (an endpoint or path going down, a TLS
failure) fire straight from CloudWatch high-resolution alarms to SNS and
PagerDuty, so they don't depend on the Prometheus stack being up. The slower,
analytical stuff (SLO burn rate, composite and trend alerts) runs in
Grafana/Alertmanager. Both land in the same PagerDuty. Rule of thumb: page on
symptoms, and don't page on anything derived from flow logs because those lag.
