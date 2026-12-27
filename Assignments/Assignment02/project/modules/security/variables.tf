variable "vpc_id" {
  description = "ID of the application VPC"
  type        = string
}

variable "env_prefix" {
  description = "Prefix for security group names"
  type        = string
}

variable "common_tags" {
  description = "Common tags for AWS resources"
  type        = map(string)
}

variable "my_ip" {
  description = "Public IP address allowed for SSH access"
  type        = string
}
