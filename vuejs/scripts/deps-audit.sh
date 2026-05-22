#!/usr/bin/env bash
set -e

echo "Running dependency audit..."

npm audit
npm outdated || true

echo "Audit completed"
