variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "security_group_ids" {
  type = list(string)
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type        = string
  default     = ""
  description = "Optional EC2 KeyPair name"
}

variable "user_data" {
  type        = string
  default     = ""
  description = "Optional bootstrap script"
}

variable "tags" {
  type    = map(string)
  default = {}
}