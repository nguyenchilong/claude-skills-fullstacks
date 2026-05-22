#!/usr/bin/env bash
set -e

echo "Formatting codebase..."

npx prettier --write .

echo "Formatting completed"
