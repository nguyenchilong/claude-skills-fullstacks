#!/usr/bin/env bash
set -euo pipefail

# Enterprise Security Scan Pipeline

echo "[SECURITY] Starting full security scan..."

# Dependency scanning
if [ -f package.json ]; then
  echo "Scanning Node.js dependencies..."
  npm audit --audit-level=high || true
fi

if [ -f requirements.txt ]; then
  echo "Scanning Python dependencies..."
  pip-audit || true
fi

if [ -f go.mod ]; then
  echo "Scanning Go dependencies..."
  go list -json -m all | nancy sleuth || true
fi

# Container scanning
if command -v trivy >/dev/null 2>&1; then
  echo "Scanning container images..."
  trivy fs . || true
fi

# IaC scanning
if command -v checkov >/dev/null 2>&1; then
  echo "Scanning infrastructure code..."
  checkov -d . || true
fi

# Static analysis
if command -v semgrep >/dev/null 2>&1; then
  echo "Running static analysis..."
  semgrep --config=auto || true
fi

echo "[SECURITY] Scan completed"
