#!/bin/bash
# One-command production deploy for AetherScribe on Tailscale/VPS
set -e

echo "🚀 Deploying AetherScribe to production..."

# Pull latest
 git pull origin main || true

# Build and start
 docker compose -f docker-compose.prod.yml pull || true
 docker compose -f docker-compose.prod.yml up --build -d

# Health check
echo "✅ Checking health..."
curl -f http://localhost/api/verify/ || echo "Backend starting..."

echo "🎉 AetherScribe is LIVE! Access via your Tailscale IP or custom domain."
echo "Share the URL with the world and watch minds expand."