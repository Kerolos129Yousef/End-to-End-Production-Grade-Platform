terraform {

  required_version = ">=1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }


  backend "s3" {
    bucket       = "platform-tfstate-kerolos-2026-dev"
    key          = "dev/01-network/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}



provider "aws" {
  region = var.aws_region

}