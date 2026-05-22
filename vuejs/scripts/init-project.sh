#!/usr/bin/env bash
set -e

echo "Initializing Vue 3 AI Skill Project..."

npm create vite@latest my-app -- --template vue-ts
cd my-app

npm install pinia vue-router axios sass
npm install -D vitest playwright eslint prettier

echo "Creating base folders..."
mkdir -p src/{components,composables,services,repositories,stores,views,utils,assets}

echo "Project initialized successfully"
