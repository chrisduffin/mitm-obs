# One state per account/region. Native S3 lockfile locking (Terraform 1.10+).
terraform {
  backend "s3" {
    bucket       = "protex-tfstate-eu"
    key          = "networking/regional/eu/terraform.tfstate"
    region       = "eu-west-1"
    use_lockfile = true
    encrypt      = true
  }
}
