#!/bin/bash

set -euo pipefail

dnf install -y httpd

TOKEN=$(curl -fsS -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

AZ=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  "http://169.254.169.254/latest/meta-data/placement/availability-zone")

HOSTNAME=$(hostname)

cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>AWS Portfolio</title>
</head>
<body>
    <h1>High Availability Infrastructure</h1>
    <p>Project: AWS Cloud Engineering Portfolio</p>
    <p>Engineer: Rod Hunsaker</p>
    <p>Hostname: $HOSTNAME</p>
    <p>Availability Zone: $AZ</p>
    <p>Deployment Version: 1.0</p>
</body>
</html>
EOF

echo "OK" > /var/www/html/health

systemctl enable --now httpd