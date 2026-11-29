module "compute" {
  source = "../../../modules/compute"

  project_name       = var.project_name
  environment        = var.environment
  subnet_id          = data.terraform_remote_state.network.outputs.public_subnet_ids[0]
  security_group_ids = [data.terraform_remote_state.security.outputs.app_security_group_id]
  instance_type      = var.instance_type
  key_name           = var.key_name


}