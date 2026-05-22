
#!/usr/bin/env bash

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

readonly ROOT_DIR
readonly NODE_BIN="node"
readonly NPM_BIN="npm"
readonly NPX_BIN="npx"
readonly DOCKER_BIN="docker"
readonly DOCKER_COMPOSE_BIN="docker compose"

cd "$ROOT_DIR"

print_header() {
  printf "\n========================================\n"
  printf "%s\n" "$1"
  printf "========================================\n"
}

run_step() {
  local description="$1"
  shift

  printf "\n→ %s\n" "$description"

  "$@"
}

failure_handler() {
  printf "\n❌ Verification pipeline failed.\n"
}

trap failure_handler ERR

print_header "Nest Enterprise Verification"

run_step "Validate Node.js version" \
  $NODE_BIN --version

run_step "Install dependencies" \
  $NPM_BIN ci

run_step "Validate environment file" \
  test -f .env

run_step "Generate Prisma client" \
  $NPX_BIN prisma generate

run_step "Validate Prisma schema" \
  $NPX_BIN prisma validate

run_step "Check Prisma migration status" \
  $NPX_BIN prisma migrate status

run_step "Run ESLint" \
  $NPM_BIN run lint

run_step "Run TypeScript type check" \
  $NPM_BIN run typecheck

run_step "Run unit tests" \
  $NPM_BIN run test

run_step "Run e2e tests" \
  $NPM_BIN run test:e2e

run_step "Run coverage tests" \
  $NPM_BIN run test:cov

run_step "Build application" \
  $NPM_BIN run build

run_step "Generate Swagger/OpenAPI specification" \
  $NPM_BIN run swagger:generate

run_step "Run GraphQL schema validation" \
  $NPM_BIN run graphql:validate

run_step "Validate Docker Compose configuration" \
  $DOCKER_COMPOSE_BIN config

run_step "Run npm audit" \
  $NPM_BIN audit --audit-level=high

run_step "Check formatting" \
  $NPM_BIN run format:check

run_step "Run application diagnostics" \
  $NPM_BIN run start:dev -- --help

print_header "Verification Completed Successfully"
