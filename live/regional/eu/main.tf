locals {
  tags = {
    project      = "observability-platform"
    "managed-by" = "terraform"
    region       = "eu"
  }
}

# Spoke VPC.
module "vpc" {
  source = "../../../modules/vpc"

  name       = "protex-eu"
  cidr_block = "10.0.0.0/16"
  azs        = ["eu-west-1a", "eu-west-1b", "eu-west-1c"]
  tags       = local.tags
}

# NLB fronting the existing regional API
resource "aws_lb" "api" {
  name               = "protex-eu-api"
  load_balancer_type = "network"
  internal           = true
  subnets            = module.vpc.app_subnet_ids

  tags = local.tags
}

# PrivateLink service
module "api_service" {
  source = "../../../modules/privatelink_service"

  name               = "eu-api"
  nlb_arn            = aws_lb.api.arn
  allowed_principals = [var.central_account_root]
  tags               = local.tags
}
