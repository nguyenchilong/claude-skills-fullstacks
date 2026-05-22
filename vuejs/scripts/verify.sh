#!/usr/bin/env bash
set -e

echo "Running verification pipeline..."

npm run lint
npm run typecheck
npm run test
npm audit --production

echo "All checks passed"
