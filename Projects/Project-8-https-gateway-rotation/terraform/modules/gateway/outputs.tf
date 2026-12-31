
output "gateway_security_group_id" {
  description = "Security Group ID of the HTTPS gateway"
  value       = aws_security_group.gateway.id
}

output "gateway_instance_id" {
  description = "EC2 instance ID of the gateway"
  value       = aws_instance.gateway.id
}

output "gateway_public_ip" {
  description = "Public IP address of the gateway"
  value       = aws_instance.gateway.public_ip
}
output "gateway_private_ip" {
  description = "Private IP address of the gateway NAT instance"
  value       = aws_instance.gateway.private_ip
}

output "gateway_network_interface_id" {
  description = "Primary network interface ID of the gateway NAT instance"
  value       = aws_instance.gateway.primary_network_interface_id
}
