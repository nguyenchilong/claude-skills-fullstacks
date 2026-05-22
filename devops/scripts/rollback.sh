#!/usr/bin/env bash
set -euo pipefail

# Enterprise Rollback System

ENVIRONMENT=${ENVIRONMENT:-staging}

echo "[ROLLBACK] Environment: $ENVIRONMENT"

# Kubernetes rollback
if command -v kubectl >/dev/null 2>&1; then
  echo "Checking Kubernetes deployments..."
  kubectl rollout status deployment/app || true

  echo "Rolling back deployment..."
  kubectl rollout undo deployment/app || true
fi

# Docker rollback
if command -v docker >/dev/null 2>&1; then
  echo "Listing Docker containers..."
  docker ps || true
fi

# Terraform rollback guidance
if [ -d "infra" ]; then
  echo "Terraform rollback requires manual approval step"
fi

# Database rollback hint
if [ -f "scripts/db_migrate.sh" ]; then
  echo "Hint: run ./scripts/db_migrate.sh down"
fi

echo "[ROLLBACK] Completed"
