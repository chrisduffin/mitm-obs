output "hub_vpc_id" {
  value = module.hub_vpc.vpc_id
}

output "eu_endpoint_dns" {
  value = module.endpoint_eu.endpoint_dns
}
