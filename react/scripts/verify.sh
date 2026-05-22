#!/usr/bin/env bash
set -e

echo "Running Type Check..."
npm run typecheck

echo "Running Lint..."
npm run lint

echo "Running Tests..."
npm run test

echo "Building Project..."
npm run build

echo "Security Scan..."
npm audit --production

echo "All checks passed successfully."
