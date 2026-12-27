#!/bin/bash
set -euxo pipefail

# Backend private IPs provided by Terraform
WEB1_PRIVATE_IP='${backend_private_ips["web-1"]}'
WEB2_PRIVATE_IP='${backend_private_ips["web-2"]}'
WEB3_PRIVATE_IP='${backend_private_ips["web-3"]}'

# Install required packages
dnf update -y
dnf install -y nginx openssl

systemctl enable nginx

# Create required directories
mkdir -p /etc/nginx/ssl
mkdir -p /var/cache/nginx
mkdir -p /usr/share/nginx/html/errors

# Generate self-signed SSL certificate
openssl req -x509 -nodes -days 365 \
  -newkey rsa:2048 \
  -keyout /etc/nginx/ssl/nginx.key \
  -out /etc/nginx/ssl/nginx.crt \
  -subj "/CN=assignment02.local"

chmod 600 /etc/nginx/ssl/nginx.key

# Create Nginx default page
cat > /usr/share/nginx/html/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
    <title>Assignment 02 - Nginx Proxy</title>
</head>
<body>
    <h1>Nginx Reverse Proxy</h1>
    <p>Assignment 02 Web Stack</p>
</body>
</html>
HTML

# Create custom error pages from Terraform-provided content
cat > /usr/share/nginx/html/errors/404.html <<'ERROR404'
${error_404_content}
ERROR404

cat > /usr/share/nginx/html/errors/429.html <<'ERROR429'
${error_429_content}
ERROR429

cat > /usr/share/nginx/html/errors/502.html <<'ERROR502'
${error_502_content}
ERROR502

cat > /usr/share/nginx/html/errors/503.html <<'ERROR503'
${error_503_content}
ERROR503

# Create Nginx configuration from Terraform-provided content
rm -f /etc/nginx/conf.d/default.conf

cat > /etc/nginx/conf.d/assignment02.conf <<'NGINX_CONF'
${nginx_config_content}
NGINX_CONF

# Replace backend IP placeholders
sed -i \
  -e "s/WEB1_PRIVATE_IP/$WEB1_PRIVATE_IP/g" \
  -e "s/WEB2_PRIVATE_IP/$WEB2_PRIVATE_IP/g" \
  -e "s/WEB3_PRIVATE_IP/$WEB3_PRIVATE_IP/g" \
  /etc/nginx/conf.d/assignment02.conf

# Create backend health-check script
cat > /usr/local/bin/backend-health-check.sh <<'CHECK'
#!/bin/bash

for backend in WEB1_PLACEHOLDER WEB2_PLACEHOLDER WEB3_PLACEHOLDER; do
    if curl -fsS --connect-timeout 5 "http://$backend/" >/dev/null; then
        echo "$(date): Backend $backend is healthy"
    else
        echo "$(date): WARNING - Backend $backend is unavailable"
    fi
done
CHECK

# Replace health-check backend addresses
sed -i \
  -e "s/WEB1_PLACEHOLDER/$WEB1_PRIVATE_IP/g" \
  -e "s/WEB2_PLACEHOLDER/$WEB2_PRIVATE_IP/g" \
  -e "s/WEB3_PLACEHOLDER/$WEB3_PRIVATE_IP/g" \
  /usr/local/bin/backend-health-check.sh

chmod +x /usr/local/bin/backend-health-check.sh

# Configure systemd health-check service
cat > /etc/systemd/system/backend-health-check.service <<'SERVICE'
[Unit]
Description=Apache Backend Health Check

[Service]
Type=oneshot
ExecStart=/usr/local/bin/backend-health-check.sh
StandardOutput=append:/var/log/nginx/backend-health-check.log
StandardError=append:/var/log/nginx/backend-health-check.log
SERVICE

# Configure 30-second health-check timer
cat > /etc/systemd/system/backend-health-check.timer <<'TIMER'
[Unit]
Description=Run backend health check every 30 seconds

[Timer]
OnBootSec=30s
OnUnitActiveSec=30s
Unit=backend-health-check.service

[Install]
WantedBy=timers.target
TIMER

# Enable health-check timer
systemctl daemon-reload
systemctl enable --now backend-health-check.timer

# Test and start Nginx
nginx -t
systemctl restart nginx
