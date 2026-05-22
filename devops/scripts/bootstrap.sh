#!/usr/bin/env bash
set -euo pipefail

# Bootstrap Enterprise AI System

echo "[BOOTSTRAP] Starting environment setup..."

# Load environment file
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

# Install dependencies (multi-stack support)

if [ -f package.json ]; then
  echo "Installing Node.js dependencies..."
  npm install
fi

if [ -f requirements.txt ]; then
  echo "Installing Python dependencies..."
  pip install -r requirements.txt
fi

if [ -f go.mod ]; then
  echo "Installing Go dependencies..."
  go mod tidy
fi

# Initialize local infra

echo "Starting local infrastructure..."

docker compose up -d

# Health check

echo "Checking system health..."

sleep 5

curl -f http://localhost:8080/health || echo "Warning: service not ready yet"

echo "[BOOTSTRAP] Completed"
