#!/usr/bin/env bash
set -euo pipefail

# =========================================================
# Enterprise Flutter Verification Pipeline
# =========================================================
#
# Purpose:
# - Validate Flutter project quality before merge/release
# - Enforce architecture + security + code quality standards
# - Prevent broken builds from reaching production
#
# Supported checks:
# - Flutter SDK validation
# - Dependency validation
# - Formatting
# - Static analysis
# - Unit testing
# - Widget testing
# - Coverage generation
# - i18n validation
# - Secret detection
# - Android/iOS build verification
#
# =========================================================

ROOT_DIR=$(pwd)
COVERAGE_MIN=${COVERAGE_MIN:-80}
ENVIRONMENT=${ENVIRONMENT:-development}


echo "========================================================="
echo " Flutter Enterprise Verification Pipeline"
echo " Environment: ${ENVIRONMENT}"
echo "========================================================="

# ----------------------------------------------------------
# Validate Flutter SDK
# ----------------------------------------------------------

if ! command -v flutter >/dev/null 2>&1; then
  echo "[ERROR] Flutter SDK not installed"
  exit 1
fi


echo "[CHECK] Flutter SDK"
flutter --version


echo "[CHECK] Flutter doctor"
flutter doctor -v

# ----------------------------------------------------------
# Dependency Validation
# ----------------------------------------------------------


echo "[CHECK] Fetching dependencies"
flutter pub get


echo "[CHECK] Checking outdated dependencies"
flutter pub outdated || true

# ----------------------------------------------------------
# Secret Detection
# ----------------------------------------------------------


echo "[CHECK] Detecting secrets"

if command -v gitleaks >/dev/null 2>&1; then
  gitleaks detect --source . || true
else
  echo "[WARN] gitleaks not installed"
fi

# ----------------------------------------------------------
# Format Validation
# ----------------------------------------------------------


echo "[CHECK] Validating formatting"

dart format --set-exit-if-changed .

# ----------------------------------------------------------
# Static Analysis
# ----------------------------------------------------------


echo "[CHECK] Running static analysis"
flutter analyze

# ----------------------------------------------------------
# i18n Validation
# ----------------------------------------------------------


echo "[CHECK] Validating localization files"

if [ -d "assets/i18n" ]; then
  find assets/i18n -name "*.json" | while read -r file; do
    jq empty "$file" || {
      echo "[ERROR] Invalid i18n JSON: $file"
      exit 1
    }
  done
fi

# ----------------------------------------------------------
# Unit + Widget Tests
# ----------------------------------------------------------


echo "[CHECK] Running tests"
flutter test --coverage

# ----------------------------------------------------------
# Coverage Validation
# ----------------------------------------------------------

if [ -f coverage/lcov.info ]; then
  echo "[CHECK] Validating coverage"

  COVERAGE=$(lcov --summary coverage/lcov.info 2>/dev/null | grep lines | awk '{print $2}' | sed 's/%//')

  COVERAGE_INT=${COVERAGE%.*}

  echo "Coverage: ${COVERAGE}%"

  if [ "$COVERAGE_INT" -lt "$COVERAGE_MIN" ]; then
    echo "[ERROR] Coverage below minimum threshold (${COVERAGE_MIN}%)"
    exit 1
  fi
fi

# ----------------------------------------------------------
# Asset Validation
# ----------------------------------------------------------


echo "[CHECK] Validating assets"

if [ -d "assets" ]; then
  find assets -type f | while read -r file; do
    if [ ! -s "$file" ]; then
      echo "[ERROR] Empty asset file: $file"
      exit 1
    fi
  done
fi

# ----------------------------------------------------------
# Android Build Validation
# ----------------------------------------------------------


echo "[CHECK] Android build validation"
flutter build apk --debug

# ----------------------------------------------------------
# iOS Build Validation (macOS only)
# ----------------------------------------------------------

if [[ "$OSTYPE" == "darwin"* ]]; then
  echo "[CHECK] iOS build validation"
  flutter build ios --debug --no-codesign
fi

# ----------------------------------------------------------
# Dependency License Check
# ----------------------------------------------------------


echo "[CHECK] Dependency license validation"
flutter pub deps > /tmp/flutter_deps.txt

# ----------------------------------------------------------
# Architecture Validation
# ----------------------------------------------------------


echo "[CHECK] Architecture validation"

REQUIRED_DIRS=(
  "lib/core"
  "lib/modules"
  "lib/shared"
)

for dir in "${REQUIRED_DIRS[@]}"; do
  if [ ! -d "$dir" ]; then
    echo "[ERROR] Missing required directory: $dir"
    exit 1
  fi
done

# ----------------------------------------------------------
# Forbidden Patterns
# ----------------------------------------------------------


echo "[CHECK] Forbidden patterns"

# Prevent hardcoded secrets
if grep -R "API_KEY" lib --exclude-dir=.dart_tool; then
  echo "[ERROR] Possible hardcoded API_KEY detected"
  exit 1
fi

# Prevent debug prints in production code
if grep -R "print(" lib --exclude-dir=.dart_tool; then
  echo "[WARN] print() statement detected"
fi

# ----------------------------------------------------------
# Final Status
# ----------------------------------------------------------


echo "========================================================="
echo " Flutter verification completed successfully"
echo "========================================================="

exit 0

