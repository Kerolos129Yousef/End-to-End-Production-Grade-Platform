data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "platform-tfstate-kerolos-2026-dev"
    key    = "dev/01-network/terraform.tfstate"
    region = var.aws_region
  }
}