terraform {
  required_version = ">= 1.17.1"


  backend "s3" {
    bucket       = "manny-codename47-terraform-state-file"
    key          = "vaultpay/terraform.tfstate"
    region       = "eu-west-2"
    encrypt      = true
    use_lockfile = true
  }
}