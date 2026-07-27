locals {
  tags = {
    project      = "observability-platform"
    "managed-by" = "terraform"
    hub          = "eu-west-1"
  }
}

module "hub_vpc" {
  source = "../../../modules/vpc"

  name       = "protex-hub-ew1"
  cidr_block = "10.10.0.0/16"
  azs        = ["eu-west-1a", "eu-west-1b", "eu-west-1c"]
  tags       = local.tags
}

data "terraform_remote_state" "eu" {
  backend = "s3"
  config = {
    bucket = "protex-tfstate-eu"
    key    = "networking/regional/eu/terraform.tfstate"
    region = "eu-west-1"
  }
}

# --- Connectivity: Private Link
module "endpoint_eu" {
  source = "../../../modules/privatelink_endpoint"

  name                = "hub-ew1-to-eu"
  service_name        = data.terraform_remote_state.eu.outputs.api_service_name
  consumer_vpc_id     = module.hub_vpc.vpc_id
  consumer_subnet_ids = module.hub_vpc.app_subnet_ids
  consumer_cidr       = module.hub_vpc.vpc_cidr
  tags                = local.tags
}

# --- Connectivity: VPC peering
module "peering_eu" {
  source = "../../../modules/vpc_peering"
  providers = {
    aws.requester = aws
    aws.accepter  = aws.eu
  }

  name = "hub-ew1-to-eu"

  requester_vpc_id          = module.hub_vpc.vpc_id
  requester_vpc_cidr        = module.hub_vpc.vpc_cidr
  requester_route_table_ids = module.hub_vpc.route_table_ids

  accepter_vpc_id          = data.terraform_remote_state.eu.outputs.vpc_id
  accepter_vpc_cidr        = data.terraform_remote_state.eu.outputs.vpc_cidr
  accepter_account_id      = var.eu_account_id
  accepter_region          = "eu-west-1"
  accepter_route_table_ids = data.terraform_remote_state.eu.outputs.route_table_ids

  tags = local.tags
}
