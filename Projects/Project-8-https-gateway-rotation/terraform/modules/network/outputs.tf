
output "vpc_id" {
  description = "ID of the Project 8 VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public.id
}
output "private_subnet_id" {
  description = "ID of the private backend subnet"
  value       = aws_subnet.private.id
}
output "private_route_table_id" {
  description = "ID of the private subnet route table"
  value       = aws_route_table.private.id
}
