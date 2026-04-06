#!/bin/bash
# AgentZone VPS Deployment Script

set -e

echo "🚀 Deploying AgentZone to VPS..."

# Configure firewall
echo "🔒 Configuring firewall..."
ufw default deny incoming
ufw default allow outgoing
ufw allow 22/tcp
ufw allow 3000/tcp
ufw allow 3001/tcp
ufw allow 3002/tcp
yes | ufw enable

# Build and start containers
echo "🐳 Building Docker containers..."
docker-compose build

echo "🚀 Starting services..."
docker-compose up -d

# Verify deployment
echo "✅ Checking service status..."
docker-compose ps

echo ""
echo "🎉 Deployment Complete!"
echo "Dashboard: http://YOUR_VPS_IP:3001"
echo "API: http://YOUR_VPS_IP:3000"
echo "Monitoring: http://YOUR_VPS_IP:3002"
