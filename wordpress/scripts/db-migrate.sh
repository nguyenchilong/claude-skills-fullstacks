#!/usr/bin/env bash
set -euo pipefail

# ==========================================================
# WordPress Enterprise Database Migration Pipeline
# ==========================================================

ENVIRONMENT=${ENVIRONMENT:-development}
MIGRATION_PATH=${MIGRATION_PATH:-./database/migrations}


echo "=========================================================="
echo " Database Migration Pipeline"
echo " Environment: ${ENVIRONMENT}"
echo "=========================================================="

# ----------------------------------------------------------
# WP-CLI Validation
# ----------------------------------------------------------

if ! command -v wp >/dev/null 2>&1; then
  echo "[ERROR] WP-CLI is not installed"
  exit 1
fi

# ----------------------------------------------------------
# Migration Directory Validation
# ----------------------------------------------------------

if [ ! -d "$MIGRATION_PATH" ]; then
  echo "[WARN] Migration directory not found"
  exit 0
fi

# ----------------------------------------------------------
# Run Migration Files
# ----------------------------------------------------------

find "$MIGRATION_PATH" -name "*.sql" | sort | while read -r file; do
  echo "[MIGRATE] Running: $file"

  wp db query < "$file"
done

# ----------------------------------------------------------
# Flush Cache
# ----------------------------------------------------------


echo "[MIGRATE] Flushing cache"
wp cache flush || true

# ----------------------------------------------------------
# Final Status
# ----------------------------------------------------------


echo "=========================================================="
echo " Database migrations completed"
echo "=========================================================="
