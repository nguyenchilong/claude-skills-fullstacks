#!/usr/bin/env bash
set -e

MODULE_NAME=$1

if [ -z "$MODULE_NAME" ]; then
  echo "Module name is required"
  exit 1
fi

echo "Generating module: $MODULE_NAME"

mkdir -p src/modules/$MODULE_NAME

touch src/modules/$MODULE_NAME/component.tsx

touch src/modules/$MODULE_NAME/screen.tsx

touch src/modules/$MODULE_NAME/service.ts

touch src/modules/$MODULE_NAME/repository.ts

touch src/modules/$MODULE_NAME/store.ts

echo "Module $MODULE_NAME generated successfully"
