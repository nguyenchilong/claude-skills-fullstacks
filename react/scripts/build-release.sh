#!/usr/bin/env bash
set -e

ENV=${1:-production}

echo "Starting release build for environment: $ENV"

./scripts/verify.sh

echo "Installing dependencies..."
npm ci

echo "Building application..."
NODE_ENV=$ENV npm run build

echo "Packaging artifacts..."
tar -czf release-$ENV.tar.gz dist/

echo "Release build completed successfully"
