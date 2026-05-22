#!/usr/bin/env bash
set -euo pipefail

# Enterprise Log Analysis System

echo "[LOG] Starting log analysis..."

LOG_SOURCE=${LOG_SOURCE:-./logs}

# Kubernetes logs
if command -v kubectl >/dev/null 2>&1; then
  echo "Fetching Kubernetes logs..."
  kubectl logs deployment/app --tail=200 || true
fi

# Docker logs
if command -v docker >/dev/null 2>&1; then
  echo "Fetching Docker logs..."
  docker logs app 2>/dev/null || true
fi

# File-based log analysis
if [ -d "$LOG_SOURCE" ]; then
  echo "Scanning local logs..."
  grep -R "ERROR" "$LOG_SOURCE" || true
  grep -R "FATAL" "$LOG_SOURCE" || true
  grep -R "Exception" "$LOG_SOURCE" || true
fi

# Performance signals
if [ -d "$LOG_SOURCE" ]; then
  echo "Detecting slow requests..."
  grep -R "slow" "$LOG_SOURCE" || true
  grep -R "timeout" "$LOG_SOURCE" || true
fi

echo "[LOG] Analysis completed"
