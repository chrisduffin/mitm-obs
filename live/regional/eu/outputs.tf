output "vpc_id" {
  value = module.vpc.vpc_id
}

output "vpc_cidr" {
  value = module.vpc.vpc_cidr
}

output "route_table_ids" {
  value = module.vpc.route_table_ids
}

output "api_service_name" {
  value = module.api_service.service_name
}
