
output "backend_security_group_id" {
  description = "Security Group ID for backend servers"
  value       = aws_security_group.backend.id
}

output "backend_private_ips" {
  description = "Private IP addresses of backend servers"
  value = {
    for role, instance in aws_instance.backend :
    role => instance.private_ip
  }
}

output "backend_instance_ids" {
  description = "EC2 instance IDs of backend servers"
  value = {
    for role, instance in aws_instance.backend :
    role => instance.id
  }
}
