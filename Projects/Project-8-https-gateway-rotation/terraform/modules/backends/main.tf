
resource "aws_security_group" "backend" {
  name        = "${var.project_name}-backend-sg"
  description = "Security group for private backend servers"
  vpc_id      = var.vpc_id

  ingress {
    description     = "Allow HTTP from gateway"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [var.gateway_security_group_id]
  }

  ingress {
    description     = "Allow SSH through gateway"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [var.gateway_security_group_id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "${var.project_name}-backend-sg"
    Project = var.project_name
  }
}

resource "aws_instance" "backend" {
  for_each = var.backend_instances

  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.backend.id]
  key_name               = var.key_name

  associate_public_ip_address = false

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = {
    Name    = "${var.project_name}-${each.key}"
    Project = var.project_name
    Role    = each.key
  }
}
