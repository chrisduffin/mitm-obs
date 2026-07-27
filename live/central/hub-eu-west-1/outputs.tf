output "hub_vpc_id" {
  value = module.hub_vpc.vpc_id
}

output "eu_endpoint_dns" {
  value = module.endpoint_eu.endpoint_dns
}

output "eu_peering_id" {
  value = module.peering_eu.peering_connection_id
}
