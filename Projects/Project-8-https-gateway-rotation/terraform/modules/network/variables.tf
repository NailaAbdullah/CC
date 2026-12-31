
variable "project_name" {
  description = "Name of the Project 8 environment"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR range for the VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR range for the public subnet"
  type        = string
}

variable "availability_zone" {
  description = "AWS availability zone for the public subnet"
  type        = string
}
variable "private_subnet_cidr" {
  description = "CIDR range for the private subnet"
  type        = string
}
