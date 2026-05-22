#!/usr/bin/env bash
set -euo pipefail

# ==========================================================
# WordPress Enterprise Lint Pipeline
# ==========================================================


echo "[LINT] Running PHPCS"

if [ -f vendor/bin/phpcs ]; then
  vendor/bin/phpcs
fi


echo "[LINT] Running PHPStan"

if [ -f vendor/bin/phpstan ]; then
  vendor/bin/phpstan analyse
fi


echo "[LINT] Running ESLint"

if [ -f package.json ]; then
  npx eslint .
fi


echo "[LINT] Running Stylelint"

if [ -f package.json ]; then
  npx stylelint "**/*.scss"
fi


echo "[LINT] Completed"


# ==========================================================
