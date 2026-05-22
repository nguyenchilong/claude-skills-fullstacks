#!/usr/bin/env bash
set -euo pipefail

# ==========================================================
# WordPress Enterprise Docker Startup
# ==========================================================

COMPOSE_FILE=${COMPOSE_FILE:-docker-compose.yml}
ENVIRONMENT=${ENVIRONMENT:-development}


echo "=========================================================="
echo " Starting WordPress Docker Environment"
echo " Environment: ${ENVIRONMENT}"
echo "=========================================================="

# ----------------------------------------------------------
# Docker Validation
# ----------------------------------------------------------

if ! command -v docker >/dev/null 2>&1; then
  echo "[ERROR] Docker is not installed"
  exit 1
fi

if ! command -v docker compose >/dev/null 2>&1; then
  echo "[ERROR] Docker Compose is not available"
  exit 1
fi

# ----------------------------------------------------------
# Environment Validation
# ----------------------------------------------------------

if [ ! -f .env ]; then
  echo "[WARN] Missing .env file"
fi

# ----------------------------------------------------------
# Build Containers
# ----------------------------------------------------------


echo "[DOCKER] Building containers"
docker compose -f "$COMPOSE_FILE" build

# ----------------------------------------------------------
# Start Services
# ----------------------------------------------------------


echo "[DOCKER] Starting services"
docker compose -f "$COMPOSE_FILE" up -d

# ----------------------------------------------------------
# Container Status
# ----------------------------------------------------------


echo "[DOCKER] Container status"
docker compose -f "$COMPOSE_FILE" ps

# ----------------------------------------------------------
# WordPress Status
# ----------------------------------------------------------

if command -v curl >/dev/null 2>&1; then
  echo "[DOCKER] Checking WordPress availability"
  curl -I http://localhost || true
fi

# ----------------------------------------------------------
# Final Status
# ----------------------------------------------------------


echo "=========================================================="
echo " Docker environment started successfully"
echo "=========================================================="
