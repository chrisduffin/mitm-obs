# This block only exists to declare the provider aliases the caller passes in.
# No version pin here; that's set at the roots (live/**) and the lock file.
terraform {
  required_providers {
    aws = {
      source                = "hashicorp/aws"
      configuration_aliases = [aws.requester, aws.accepter]
    }
  }
}
