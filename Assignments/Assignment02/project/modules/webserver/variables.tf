variable "env_prefix" {
  description = "Environment prefix for resource names"
  type        = string
}

variable "instance_name" {
  description = "Name of the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for the EC2 instance"
  type        = string
}

variable "subnet_id" {
  description = "ID of the public subnet"
  type        = string
}

variable "security_group_id" {
  description = "ID of the security group"
  type        = string
}

variable "public_key" {
  description = "Path to the SSH public key"
  type        = string
}

variable "script_path" {
  description = "Path to the user data setup script"
  type        = string
}

variable "instance_suffix" {
  description = "Unique suffix for the EC2 key pair"
  type        = string
}

variable "common_tags" {
  description = "Common AWS resource tags"
  type        = map(string)
}
variable "backend_private_ips" {
  description = "Private IP addresses of Apache backend servers"
  type        = map(string)
  default     = {}
}
