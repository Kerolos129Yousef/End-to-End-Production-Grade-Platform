variable "aws_region" {
  type    = string
  default = "us-east-1"

}
variable "project_name" {
  type = string
}

variable "environment" {
  type    = string
  default = "env"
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