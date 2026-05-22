#!/usr/bin/env bash
set -e

echo "Starting release process..."

./scripts/verify.sh

npm run version
npm run build

VERSION=$(node -p "require('./package.json').version")

echo "Creating release package v$VERSION"

tar -czf release-$VERSION.tar.gz dist/

echo "Release completed"
