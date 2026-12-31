
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.5.0"
}

provider "aws" {
  region = var.aws_region
}

module "network" {
  source = "./modules/network"

  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = var.availability_zone
}


module "gateway" {
  source = "./modules/gateway"

  project_name  = var.project_name
  vpc_id        = module.network.vpc_id
  vpc_cidr      = var.vpc_cidr
  admin_cidr    = var.admin_cidr
  subnet_id     = module.network.public_subnet_id
  ami_id        = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name
}


module "backends" {
  source                    = "./modules/backends"
  project_name              = var.project_name
  vpc_id                    = module.network.vpc_id
  gateway_security_group_id = module.gateway.gateway_security_group_id
  subnet_id                 = module.network.private_subnet_id
  ami_id                    = var.ami_id
  instance_type             = var.instance_type
  key_name                  = var.key_name
  backend_instances         = var.backend_instances
}
resource "aws_route" "private_internet" {
  route_table_id         = module.network.private_route_table_id
  destination_cidr_block = "0.0.0.0/0"
  network_interface_id   = module.gateway.gateway_network_interface_id
}
