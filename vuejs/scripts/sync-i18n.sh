#!/usr/bin/env bash
set -e

echo "Syncing i18n..."

curl -s "$I18N_API_URL" > i18n.json

node scripts/validate-i18n.js

echo "i18n sync completed"
