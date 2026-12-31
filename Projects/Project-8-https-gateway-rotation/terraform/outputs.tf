
output "vpc_id" {
  description = "Project 8 VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "Project 8 public subnet ID"
  value       = module.network.public_subnet_id
}

output "gateway_security_group_id" {
  description = "Gateway security group ID"
  value       = module.gateway.gateway_security_group_id
}

output "backend_private_ips" {
  description = "Private IPs of backend servers"
  value       = module.backends.backend_private_ips
}

output "backend_instance_ids" {
  description = "EC2 instance IDs of backend servers"
  value       = module.backends.backend_instance_ids
}

output "gateway_instance_id" {
  description = "EC2 instance ID of the HTTPS gateway"
  value       = module.gateway.gateway_instance_id
}

output "gateway_public_ip" {
  description = "Public IP address of the HTTPS gateway"
  value       = module.gateway.gateway_public_ip
}
