#!/bin/bash
set -euo pipefail

# 1. Install required packages
apt-get update -y
apt-get install -y docker.io cron curl unzip

# Install AWS CLI version 2
curl -fsSL "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "/tmp/awscliv2.zip"
unzip -q /tmp/awscliv2.zip -d /tmp
/tmp/aws/install
aws --version

# 2. Start Docker and Cron
systemctl enable docker
systemctl start docker
systemctl enable cron
systemctl start cron

# 3. Create Docker network
docker network create ai-network || true

# 4. Retrieve application secrets from SSM
JWT_SECRET=$(aws ssm get-parameter \
  --name "/ai-knowledge-os/JWT_SECRET" \
  --with-decryption \
  --query "Parameter.Value" \
  --output text \
  --region "${aws_region}")

MONGO_URI=$(aws ssm get-parameter \
  --name "/ai-knowledge-os/MONGO_URI" \
  --with-decryption \
  --query "Parameter.Value" \
  --output text \
  --region "${aws_region}")

# 5. Create backend environment file
mkdir -p /opt/ai-knowledge-os

cat > /opt/ai-knowledge-os/backend.env <<EOF
JWT_SECRET=$${JWT_SECRET}
MONGO_URI=$${MONGO_URI}
EOF

chmod 600 /opt/ai-knowledge-os/backend.env

# 6. Configure memory monitoring script
cat > /usr/local/bin/memory-monitor.sh <<'MEMORY_SCRIPT'
${memory_monitor_script}
MEMORY_SCRIPT

# Remove any leading blank line before the shebang
sed -i '1{/^$/d;}' /usr/local/bin/memory-monitor.sh

chmod +x /usr/local/bin/memory-monitor.sh

# 7. Schedule memory monitoring every minute
cat > /etc/cron.d/ai-memory-monitor <<'CRON'
* * * * * root /usr/local/bin/memory-monitor.sh >> /var/log/memory-monitor.log 2>&1
CRON

chmod 644 /etc/cron.d/ai-memory-monitor

# 8. Login to Amazon ECR
aws ecr get-login-password \
  --region "${aws_region}" | docker login \
  --username AWS \
  --password-stdin \
  "${aws_account_id}.dkr.ecr.${aws_region}.amazonaws.com"

# 9. Pull application images
docker pull "${backend_image}"
docker pull "${frontend_image}"

# 10. Deploy backend
docker run -d \
  --name ai-backend \
  --restart unless-stopped \
  --network ai-network \
  --env-file /opt/ai-knowledge-os/backend.env \
  -p ${backend_port}:8000 \
  "${backend_image}"

# 11. Deploy frontend
docker run -d \
  --name ai-frontend \
  --restart unless-stopped \
  --network ai-network \
  -p ${frontend_port}:80 \
  "${frontend_image}"

# 12. Check running containers
docker ps
