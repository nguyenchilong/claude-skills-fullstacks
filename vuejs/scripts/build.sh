#!/usr/bin/env bash
set -e

echo "Running build pipeline..."

npm run lint
npm run typecheck
npm run test
npm run build

echo "Build completed successfully"
