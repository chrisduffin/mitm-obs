terraform {
  backend "s3" {
    bucket       = "protex-tfstate-central"
    key          = "networking/central/hub-eu-central-1/terraform.tfstate"
    region       = "eu-west-1"
    use_lockfile = true
    encrypt      = true
  }
}
