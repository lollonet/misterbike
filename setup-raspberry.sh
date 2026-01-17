#!/bin/bash

# MisterBike - Raspberry Docker Setup

set -e

echo "🚀 Starting MisterBike setup on Raspberry..."

# 1. Copy docker-compose to home
echo "📁 Setting up directories..."
mkdir -p ~/mrbike-docker
cp docker-compose.yml ~/mrbike-docker/

cd ~/mrbike-docker

# 2. Start containers
echo "🐳 Starting Docker containers..."
docker-compose up -d

echo "⏳ Waiting for MySQL to be ready..."
sleep 10

echo "⏳ Waiting for WordPress to be ready..."
sleep 20

# 3. Info
echo ""
echo "✅ Setup complete!"
echo ""
echo "📍 WordPress URL: http://mrbike.cldllt.it:8080"
echo "📊 Database: wordpress"
echo "👤 DB User: wordpress"
echo ""
echo "⚠️  First time setup:"
echo "   1. Go to http://mrbike.cldllt.it:8080"
echo "   2. Complete WordPress setup wizard"
echo "   3. Install plugins: Elementor, WPForms, Simply Schedule Appointments, etc."
echo ""
echo "🛑 To stop: docker-compose down"
echo "🔄 To restart: docker-compose restart"
