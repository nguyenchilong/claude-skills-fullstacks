#!/usr/bin/env bash
set -euo pipefail

# ==========================================================
# WordPress Enterprise Formatting Pipeline
# ==========================================================


echo "[FORMAT] Formatting PHP"

if [ -f vendor/bin/phpcbf ]; then
  vendor/bin/phpcbf
fi


echo "[FORMAT] Formatting JavaScript"

if [ -f package.json ]; then
  npx prettier --write .
fi


echo "[FORMAT] Formatting SCSS"

if [ -f package.json ]; then
  npx stylelint "**/*.scss" --fix
fi


echo "[FORMAT] Completed"
