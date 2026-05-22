#!/usr/bin/env bash
set -euo pipefail

# ==========================================================
# WordPress Enterprise Release Pipeline
# ==========================================================

VERSION=${VERSION:-1.0.0}
RELEASE_DIR=${RELEASE_DIR:-release}


echo "=========================================================="
echo " Creating Release"
echo " Version: ${VERSION}"
echo "=========================================================="

# ----------------------------------------------------------
# Clean Previous Releases
# ----------------------------------------------------------

rm -rf "$RELEASE_DIR"
mkdir -p "$RELEASE_DIR"

# ----------------------------------------------------------
# Run Verification
# ----------------------------------------------------------

if [ -f scripts/verify.sh ]; then
  echo "[RELEASE] Running verification"
  bash scripts/verify.sh
fi

# ----------------------------------------------------------
# Build Assets
# ----------------------------------------------------------

if [ -f scripts/build.sh ]; then
  echo "[RELEASE] Building assets"
  bash scripts/build.sh
fi

# ----------------------------------------------------------
# Copy Files
# ----------------------------------------------------------


echo "[RELEASE] Copying release files"

rsync -av \
  --exclude='.git' \
  --exclude='node_modules' \
  --exclude='vendor/bin' \
  --exclude='tests' \
  --exclude='.github' \
  ./ "$RELEASE_DIR"

# ----------------------------------------------------------
# Generate Release Archive
# ----------------------------------------------------------

ARCHIVE_NAME="wordpress-release-${VERSION}.tar.gz"


echo "[RELEASE] Creating archive: ${ARCHIVE_NAME}"

tar -czf "$ARCHIVE_NAME" "$RELEASE_DIR"

# ----------------------------------------------------------
# Checksum
# ----------------------------------------------------------

if command -v sha256sum >/dev/null 2>&1; then
  sha256sum "$ARCHIVE_NAME" > "${ARCHIVE_NAME}.sha256"
fi

# ----------------------------------------------------------
# Final Status
# ----------------------------------------------------------


echo "=========================================================="
echo " Release completed successfully"
echo "=========================================================="
