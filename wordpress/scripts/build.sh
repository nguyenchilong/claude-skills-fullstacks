#!/usr/bin/env bash
set -euo pipefail

# ==========================================================
# WordPress Enterprise Build Pipeline
# ==========================================================


echo "[BUILD] Installing dependencies"

composer install --no-dev --optimize-autoloader
npm install


echo "[BUILD] Building frontend assets"

if [ -f package.json ]; then
  npm run build
fi


echo "[BUILD] Optimizing autoload"
composer dump-autoload -o


echo "[BUILD] Completed"
