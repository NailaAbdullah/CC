#!/bin/bash
set -euxo pipefail

# Server details provided by Terraform
SERVER_NAME='${server_name}'
SERVER_ROLE='${server_role}'

# Update system and install Apache
dnf update -y
dnf install -y httpd

# Enable and start Apache
systemctl enable httpd
systemctl start httpd

# Get IMDSv2 token
TOKEN=$(curl -fsS -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

# Get EC2 instance metadata
INSTANCE_ID=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)

PRIVATE_IP=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/local-ipv4)

# Create Apache webpage
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>Assignment 02 - $SERVER_NAME</title>
</head>
<body>
    <h1>Apache Backend Server</h1>
    <h2>Server Name: $SERVER_NAME</h2>
    <h2>Server Role: $SERVER_ROLE</h2>
    <p>Instance ID: $INSTANCE_ID</p>
    <p>Private IP: $PRIVATE_IP</p>
</body>
</html>
EOF

systemctl restart httpd
