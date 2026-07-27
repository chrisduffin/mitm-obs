provider "aws" {
  region = "eu-central-1"

  assume_role {
    role_arn = var.central_role_arn
  }

  default_tags {
    tags = local.tags
  }
}
