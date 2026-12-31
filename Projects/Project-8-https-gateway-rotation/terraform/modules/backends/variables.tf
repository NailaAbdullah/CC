
variable "project_name" {
  description = "Name of the Project 8 environment"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "gateway_security_group_id" {
  description = "Security Group ID of the gateway"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for backend instances"
  type        = string
}

variable "ami_id" {
  description = "Amazon Machine Image ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of the AWS EC2 key pair"
  type        = string
}

variable "backend_instances" {
  description = "Map of backend application roles"
  type        = map(string)

  validation {
    condition = (
      length(var.backend_instances) == 3 &&
      alltrue([
        for role in ["static", "apache", "php"] :
        contains(keys(var.backend_instances), role)
      ])
    )
    error_message = "backend_instances must contain exactly static, apache, and php."
  }
}
