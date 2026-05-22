#!/usr/bin/env bash
set -e

MODULE=$1

if [ -z "$MODULE" ]; then
  echo "Module name required"
  exit 1
fi

echo "Generating module: $MODULE"

mkdir -p src/modules/$MODULE/{components,composables,services,repositories,stores,views}

echo "export default {}" > src/modules/$MODULE/store.ts

echo "Module created successfully"
