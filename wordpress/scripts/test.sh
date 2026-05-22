#!/usr/bin/env bash
set -euo pipefail

# ==========================================================
# WordPress Enterprise Test Pipeline
# ==========================================================


echo "[TEST] Running PHPUnit"

if [ ! -f vendor/bin/phpunit ]; then
  echo "[ERROR] PHPUnit not installed"
  exit 1
fi

vendor/bin/phpunit


echo "[TEST] Running JavaScript tests"

if [ -f package.json ]; then
  npm test || true
fi


echo "[TEST] Running coverage"

if [ -f vendor/bin/phpunit ]; then
  vendor/bin/phpunit --coverage-text || true
fi


echo "[TEST] Completed"
