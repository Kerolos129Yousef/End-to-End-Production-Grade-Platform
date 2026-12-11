variable "aws_region" {
  description = "The selected aws region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefix used for naming network resources"
  type        = string

}

variable "environment" {
  description = "Deployment environment (e.g., dev, prod)"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "cidr block for vpc"
  type        = string
}


variable "public_subnet_cidrs" {
  description = "cidr blocks for public subnet"
  type        = list(string)

}

variable "azs" {
  description = "availiability zones to span subnets across "
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]

}

variable "private_subnet_cidrs" {
  description = "cidr blocks for private subnets"
  type        = list(string)

}

variable "enable_nat_gateway" {
  description = "whether to provision a nat gateway for a private subnet"
  type        = bool
  default     = false
}
variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
  default     = {}

}

