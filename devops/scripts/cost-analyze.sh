#!/usr/bin/env bash
set -euo pipefail

# Enterprise FinOps Cost Analysis

echo "[COST] Starting cost analysis..."

# AWS cost analysis
if command -v aws >/dev/null 2>&1; then
  echo "Fetching AWS cost report..."
  aws ce get-cost-and-usage \
    --time-period Start=$(date -d '-7 days' +%F),End=$(date +%F) \
    --granularity DAILY \
    --metrics "UnblendedCost" || true
fi

# Kubernetes resource usage
if command -v kubectl >/dev/null 2>&1; then
  echo "Kubernetes resource usage..."
  kubectl top nodes || true
  kubectl top pods -A || true
fi

# Docker usage
if command -v docker >/dev/null 2>&1; then
  echo "Docker resource usage..."
  docker stats --no-stream || true
fi

# Disk usage

echo "System disk usage..."
df -h || true

echo "[COST] Analysis completed"
