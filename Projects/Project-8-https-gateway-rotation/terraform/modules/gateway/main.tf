
resource "aws_security_group" "gateway" {
  name        = "${var.project_name}-gateway-sg"
  description = "Security group for the HTTPS gateway"
  vpc_id      = var.vpc_id

  ingress {
    description = "Allow HTTP traffic"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTPS traffic"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow SSH from administrator"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }
  ingress {
    description = "Allow HTTP from private subnet for NAT"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["10.20.2.0/24"]
  }

  ingress {
    description = "Allow HTTPS from private subnet for NAT"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.20.2.0/24"]
  }
  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "${var.project_name}-gateway-sg"
    Project = var.project_name
  }
}

resource "aws_instance" "gateway" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.gateway.id]
  key_name                    = var.key_name
  associate_public_ip_address = true
  source_dest_check           = false
  user_data                   = <<-EOF
    #!/bin/bash
    set -eux

    dnf install -y iptables-nft

    sysctl -w net.ipv4.ip_forward=1
    echo "net.ipv4.ip_forward = 1" > /etc/sysctl.d/99-nat.conf

    cat > /usr/local/sbin/configure-nat.sh <<'SCRIPT'
    #!/bin/bash
    set -e

    IFACE=$(ip -4 route show default | awk 'NR==1 {print $5}')

    iptables -t nat -C POSTROUTING -s ${var.vpc_cidr} -o "$IFACE" -j MASQUERADE 2>/dev/null || iptables -t nat -A POSTROUTING -s ${var.vpc_cidr} -o "$IFACE" -j MASQUERADE

    iptables -C FORWARD -s ${var.vpc_cidr} -o "$IFACE" -j ACCEPT 2>/dev/null || iptables -A FORWARD -s ${var.vpc_cidr} -o "$IFACE" -j ACCEPT

    iptables -C FORWARD -d ${var.vpc_cidr} -i "$IFACE" -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT 2>/dev/null || iptables -A FORWARD -d ${var.vpc_cidr} -i "$IFACE" -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
    SCRIPT

    chmod +x /usr/local/sbin/configure-nat.sh

    cat > /etc/systemd/system/nat-rules.service <<'SERVICE'
    [Unit]
    Description=Configure NAT forwarding
    After=network-online.target
    Wants=network-online.target

    [Service]
    Type=oneshot
    ExecStart=/usr/local/sbin/configure-nat.sh
    RemainAfterExit=yes

    [Install]
    WantedBy=multi-user.target
    SERVICE

    systemctl daemon-reload
    systemctl enable nat-rules.service
    /usr/local/sbin/configure-nat.sh
  EOF
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    encrypted = true
  }

  tags = {
    Name    = "${var.project_name}-gateway"
    Project = var.project_name
    Role    = "gateway"
  }
}
