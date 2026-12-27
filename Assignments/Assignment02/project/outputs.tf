output "aws_region" {
  description = "AWS deployment region"
  value       = var.aws_region
}

output "vpc_id" {
  description = "ID of the application VPC"
  value       = aws_vpc.myapp_vpc.id
}

output "subnet_id" {
  description = "ID of the public subnet"
  value       = module.networking.subnet_id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = module.networking.igw_id
}

output "route_table_id" {
  description = "ID of the public route table"
  value       = module.networking.route_table_id
}

output "nginx_instance_id" {
  description = "ID of the Nginx instance"
  value       = module.nginx_server.instance_id
}

output "nginx_public_ip" {
  description = "Public IP address of Nginx"
  value       = module.nginx_server.public_ip
}

output "nginx_private_ip" {
  description = "Private IP address of Nginx"
  value       = module.nginx_server.private_ip
}

output "backend_instances" {
  description = "Details of all Apache backend instances"

  value = {
    for name, server in module.backend_servers : name => {
      instance_id = server.instance_id
      public_ip   = server.public_ip
      private_ip  = server.private_ip
    }
  }
}
