
resource "aws_key_pair" "server_key" {
  key_name   = "${var.env_prefix}-${var.instance_suffix}-key"
  public_key = file(pathexpand(var.public_key))

  tags = merge(var.common_tags, {
    Name = "${var.env_prefix}-${var.instance_suffix}-key"
  })
}

resource "aws_instance" "server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  availability_zone      = var.availability_zone
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = aws_key_pair.server_key.key_name

  user_data = templatefile("${path.root}/${var.script_path}", {
    server_name         = var.instance_name
    server_role         = var.instance_name == "web-3" ? "Backup" : "Primary"
    backend_private_ips = var.backend_private_ips

    nginx_config_content = file("${path.root}/scripts/nginx.conf")
    error_404_content    = file("${path.root}/scripts/error-pages/404.html")
    error_429_content    = file("${path.root}/scripts/error-pages/429.html")
    error_502_content    = file("${path.root}/scripts/error-pages/502.html")
    error_503_content    = file("${path.root}/scripts/error-pages/503.html")
  })

  user_data_replace_on_change = true

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    encrypted   = true
  }

  tags = merge(var.common_tags, {
    Name = "${var.env_prefix}-${var.instance_name}"
    Role = var.instance_name == "web-3" ? "Backup" : "Primary"
  })
}
