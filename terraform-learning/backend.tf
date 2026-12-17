terraform {
  required_version = ">= 1.17.1"

  cloud {
    
    organization = "Manny_FC"

    workspaces {
      name = "hcp-demo"
    }
  }


  # backend "s3" {
  #   bucket       = "manny-codename47-terraform-state-file"
  #   key          = "vaultpay/terraform.tfstate"
  #   region       = "eu-west-2"
  #   encrypt      = true
  #   use_lockfile = true
  #}
}
provider "aws" {
  region = "eu-west-2"
  default_tags {
    tags = {
      Managed_By = "Terraform"
    }
  }
}