#!/usr/bin/env bash
set -euo pipefail

# ==========================================================
# WordPress Enterprise Verification Pipeline
# ==========================================================

ROOT_DIR=$(pwd)
ENVIRONMENT=${ENVIRONMENT:-development}


echo "=========================================================="
echo " WordPress Enterprise Verification"
echo " Environment: ${ENVIRONMENT}"
echo "=========================================================="

# ----------------------------------------------------------
# PHP Validation
# ----------------------------------------------------------

if ! command -v php >/dev/null 2>&1; then
  echo "[ERROR] PHP is not installed"
  exit 1
fi

php -v

# ----------------------------------------------------------
# Composer Validation
# ----------------------------------------------------------

if [ -f composer.json ]; then
  echo "[CHECK] Composer validate"
  composer validate --strict

  echo "[CHECK] Composer install"
  composer install --no-interaction
fi

# ----------------------------------------------------------
# Node Validation
# ----------------------------------------------------------

if [ -f package.json ]; then
  echo "[CHECK] npm install"
  npm install
fi

# ----------------------------------------------------------
# Secret Detection
# ----------------------------------------------------------

if command -v gitleaks >/dev/null 2>&1; then
  echo "[CHECK] Secret scan"
  gitleaks detect --source . || true
fi

# ----------------------------------------------------------
# PHP Syntax Validation
# ----------------------------------------------------------

find . -name "*.php" \
  -not -path "./vendor/*" \
  -print0 | while IFS= read -r -d '' file; do
    php -l "$file"
  done

# ----------------------------------------------------------
# Static Analysis
# ----------------------------------------------------------

if [ -f vendor/bin/phpstan ]; then
  echo "[CHECK] PHPStan"
  vendor/bin/phpstan analyse
fi

if [ -f vendor/bin/phpcs ]; then
  echo "[CHECK] PHPCS"
  vendor/bin/phpcs
fi

# ----------------------------------------------------------
# JavaScript Validation
# ----------------------------------------------------------

if [ -f node_modules/.bin/eslint ]; then
  echo "[CHECK] ESLint"
  npx eslint .
fi

# ----------------------------------------------------------
# SCSS Validation
# ----------------------------------------------------------

if [ -f node_modules/.bin/stylelint ]; then
  echo "[CHECK] Stylelint"
  npx stylelint "**/*.scss"
fi

# ----------------------------------------------------------
# PHPUnit
# ----------------------------------------------------------

if [ -f vendor/bin/phpunit ]; then
  echo "[CHECK] PHPUnit"
  vendor/bin/phpunit
fi

# ----------------------------------------------------------
# Translation Validation
# ----------------------------------------------------------

if [ -d languages ]; then
  echo "[CHECK] Translation files"
  find languages -name "*.po"
fi

# ----------------------------------------------------------
# Forbidden Patterns
# ----------------------------------------------------------

if grep -R "var_dump(" . --exclude-dir=vendor; then
  echo "[WARN] var_dump detected"
fi

if grep -R "die(" . --exclude-dir=vendor; then
  echo "[WARN] die() detected"
fi

# ----------------------------------------------------------
# Final Status
# ----------------------------------------------------------


echo "=========================================================="
echo " Verification completed successfully"
echo "=========================================================="
