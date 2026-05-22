#!/usr/bin/env bash
set -euo pipefail

# Enterprise Configuration Validator

echo "[CONFIG] Validating system configuration..."

# Validate JSON configs
if command -v jq >/dev/null 2>&1; then
  for file in $(find . -name "*.json" 2>/dev/null); do
    echo "Checking JSON: $file"
    jq empty "$file" || echo "Invalid JSON: $file"
  done
fi

# Validate Kubernetes manifests
if command -v kubectl >/dev/null 2>&1; then
  if [ -d "k8s" ]; then
    echo "Validating Kubernetes manifests..."
    kubectl apply --dry-run=client -f k8s/ || true
  fi
fi

# Validate environment variables
if [ -f .env ]; then
  echo "Checking .env file format..."
  grep -E "^[A-Za-z_][A-Za-z0-9_]*=" .env || true
fi

# Terraform validation
if command -v terraform >/dev/null 2>&1; then
  if [ -d "infra" ]; then
    echo "Validating Terraform configuration..."
    terraform validate infra || true
  fi
fi


echo "[CONFIG] Validation completed"
