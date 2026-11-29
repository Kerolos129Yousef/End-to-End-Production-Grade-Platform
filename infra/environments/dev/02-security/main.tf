module "security" {
  source = "../../../modules/security"

  project_name      = var.project_name
  environment       = var.environment
  vpc_id            = data.terraform_remote_state.network.outputs.vpc_id
  allowed_ssh_cidrs = var.allowed_ssh_cidrs
  api_port          = var.api_port
}