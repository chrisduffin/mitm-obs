# Protex Multi-Region Networking

Terraform for the networking layer of a central, multi-region observability
platform. There's one central hub account and four regional stacks (EU, US, CA,
APAC), each with its own account, VPC and Aurora database. The hub lets internal
teams review and rate events across all of them without any regional data leaving
its region.

## Layout

```
modules/
  vpc/                  reusable VPC: subnets, NAT, route tables, flow logs
  vpc_peering/          cross-account/region peering (what the brief asked for)
  privatelink_service/  provider side: NLB-backed endpoint service, in the spoke
  privatelink_endpoint/ consumer side: interface endpoint, in a hub region
  monitoring/           connectivity monitoring skeleton (SNS, canary, alarm)
live/
  central/
    hub-eu-west-1/      primary hub: hub VPC + endpoints/peering to the spokes
    hub-eu-central-1/   second hub, active/active, shares the spoke services
  regional/
    eu/                 example spoke: VPC + NLB + published endpoint service
    us/ ca/ apac/       same shape as eu, not built out
docs/
  decisions.md          the ADRs
```

## Deploy

Each root keeps its own state in S3 with native lockfile locking, one bucket/key
per account and region. Do the spokes first, since the hub reads their outputs
via `terraform_remote_state`.

```bash
# 1. spokes first — this publishes the VPC, NLB and endpoint service
cd live/regional/eu
terraform init && terraform apply

# 2. each hub reads the spoke outputs and stands up its own interface endpoint
cd ../../central/hub-eu-west-1
terraform init && terraform apply
cd ../hub-eu-central-1
terraform init && terraform apply
```

To add the other spokes, copy `live/regional/eu`, change the region, CIDR and
role, then add a matching `privatelink_endpoint` block in each hub root.
