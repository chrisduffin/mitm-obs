locals {
  tags = {
    project      = "observability-platform"
    "managed-by" = "terraform"
    hub          = "eu-central-1"
  }
}


module "hub_vpc" {
  source = "../../../modules/vpc"

  name       = "protex-hub-fra"
  cidr_block = "10.11.0.0/16"
  azs        = ["eu-central-1a", "eu-central-1b", "eu-central-1c"]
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

module "endpoint_eu" {
  source = "../../../modules/privatelink_endpoint"

  name                = "hub-fra-to-eu"
  service_name        = data.terraform_remote_state.eu.outputs.api_service_name
  consumer_vpc_id     = module.hub_vpc.vpc_id
  consumer_subnet_ids = module.hub_vpc.app_subnet_ids
  consumer_cidr       = module.hub_vpc.vpc_cidr
  tags                = local.tags
}
