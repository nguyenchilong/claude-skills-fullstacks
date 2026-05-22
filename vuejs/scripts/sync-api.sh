#!/usr/bin/env bash
set -e

echo "Syncing API schema..."

curl -s "$API_SCHEMA_URL" > schema.json

npx openapi-typescript schema.json -o src/types/api.d.ts

echo "API sync completed"
