
variable "aws_region" {
  description = "AWS region for Project 8"
  type        = string
}

variable "project_name" {
  description = "Project name used for AWS resource tags"
  type        = string
  default     = "project8"
}

variable "vpc_cidr" {
  description = "CIDR range for the project VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR range for the public subnet"
  type        = string
  default     = "10.20.1.0/24"
}

variable "availability_zone" {
  description = "AWS availability zone"
  type        = string
}

variable "admin_cidr" {
  description = "Administrator public IP range for SSH"
  type        = string

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0))
    error_message = "Enter a valid IPv4 CIDR range."
  }
}

variable "ami_id" {
  description = "Amazon Linux AMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name"
  type        = string
}

variable "backend_instances" {
  description = "Three backend application roles"
  type        = map(string)

  default = {
    static = "Static Nginx application"
    apache = "Apache application"
    php    = "PHP-FPM application"
  }
}
variable "private_subnet_cidr" {
  description = "CIDR range for the private backend subnet"
  type        = string
  default     = "10.20.2.0/24"
}
