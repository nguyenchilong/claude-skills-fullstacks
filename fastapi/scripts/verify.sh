#!/usr/bin/env bash

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "${ROOT_DIR}"

readonly PYTHON_BIN="${PYTHON_BIN:-python}"
readonly POETRY_BIN="${POETRY_BIN:-poetry}"
readonly UV_BIN="${UV_BIN:-uv}"
readonly DOCKER_BIN="${DOCKER_BIN:-docker}"
readonly COMPOSE_BIN="${COMPOSE_BIN:-docker compose}"

print_header() {
  echo
  echo '=================================================================='
  echo "$1"
  echo '=================================================================='
}

run_step() {
  local label="$1"
  shift

  echo
  echo ">>> ${label}"

  "$@"
}

validate_environment() {
  print_header 'Validate Environment'

  command -v ${PYTHON_BIN} >/dev/null 2>&1
  command -v ${POETRY_BIN} >/dev/null 2>&1

  echo 'Environment validation passed'
}

validate_dependencies() {
  print_header 'Validate Dependencies'

  ${POETRY_BIN} check

  echo 'Dependency validation passed'
}

validate_formatting() {
  print_header 'Validate Formatting'

  run_step 'Ruff format check' \
    ${POETRY_BIN} run ruff format --check .

  run_step 'Ruff lint check' \
    ${POETRY_BIN} run ruff check .

  run_step 'Black formatting check' \
    ${POETRY_BIN} run black --check .
}

validate_typing() {
  print_header 'Validate Typing'

  run_step 'Mypy type checking' \
    ${POETRY_BIN} run mypy app
}

validate_security() {
  print_header 'Validate Security'

  run_step 'Bandit security scan' \
    ${POETRY_BIN} run bandit -r app

  run_step 'Safety dependency scan' \
    ${POETRY_BIN} run safety check
}

validate_tests() {
  print_header 'Run Tests'

  run_step 'Pytest unit/integration tests' \
    ${POETRY_BIN} run pytest -vv
}

validate_openapi() {
  print_header 'Validate OpenAPI'

  run_step 'OpenAPI generation' \
    ${POETRY_BIN} run python scripts/export_openapi.py
}

validate_migrations() {
  print_header 'Validate Database Migrations'

  run_step 'Migration validation' \
    ./scripts/db_migrate.sh validate
}

validate_docker() {
  print_header 'Validate Docker Stack'

  run_step 'Docker Compose validation' \
    ${COMPOSE_BIN} config >/dev/null
}

validate_i18n() {
  print_header 'Validate Localization Files'

  run_step 'Validate translation keys' \
    ${POETRY_BIN} run python scripts/validate_i18n.py
}

validate_graphql() {
  print_header 'Validate GraphQL Schema'

  if [ -f './app/graphql/schema.py' ]; then
    run_step 'GraphQL schema validation' \
      ${POETRY_BIN} run python scripts/validate_graphql.py
  fi
}

validate_realtime() {
  print_header 'Validate Realtime Events'

  if [ -d './app/websocket' ]; then
    run_step 'Realtime event validation' \
      ${POETRY_BIN} run python scripts/validate_events.py
  fi
}

main() {
  validate_environment
  validate_dependencies
  validate_formatting
  validate_typing
  validate_security
  validate_migrations
  validate_openapi
  validate_i18n
  validate_graphql
  validate_realtime
  validate_tests
  validate_docker

  print_header 'Verification Completed Successfully'
}

main "$@"
