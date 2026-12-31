
variable "project_name" {
  description = "Name of the Project 8 environment"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC for the gateway"
  type        = string
}

variable "admin_cidr" {
  description = "Administrator public IP in CIDR notation for SSH"
  type        = string

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0))
    error_message = "admin_cidr must be a valid IPv4 CIDR range."
  }
}

variable "ami_id" {
  description = "Amazon Linux AMI ID for the gateway"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the gateway"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Public subnet ID for the gateway"
  type        = string
}

variable "key_name" {
  description = "AWS EC2 key pair name"
  type        = string
}
variable "vpc_cidr" {
  description = "VPC CIDR allowed to send forwarded traffic through the NAT gateway"
  type        = string
}
