#!/usr/bin/env bash
set -e

echo "Fetching latest i18n keys from API..."
curl -s "$I18N_API_URL/keys" > i18n.remote.json

echo "Extracting local keys..."
grep -rho "t('[^']*')" src/ | sed "s/t('//;s/')//" > i18n.local.txt

echo "Comparing keys..."
node scripts/compare-i18n.js

echo "i18n sync completed"
