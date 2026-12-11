variable "project_name" {
  type        = string
  description = "prefix name is being put before the resources"
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "allowed_ssh_cidrs" {
  type        = list(string)
  default     = []
  description = "CIDR blocks allowed to SSH (keep empty or restricted to your IP)"
}

variable "api_port" {
  type    = number
  default = 8000
}

variable "tags" {
  type    = map(string)
  default = {}
}