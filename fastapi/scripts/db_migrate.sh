#!/usr/bin/env bash

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "${ROOT_DIR}"

readonly PYTHON_BIN="${PYTHON_BIN:-python}"
readonly POETRY_BIN="${POETRY_BIN:-poetry}"
readonly MIGRATION_RUNNER='db.migrate'

print_help() {
  cat <<'EOF'
Filename-based migration runner.

Commands:
  status
  up [N]
  down [N]
  run FILENAME
  rollback FILENAME
  redo
  stamp all
  stamp FILENAME
  validate
  history
  create NAME
EOF
}

run_python() {
  ${POETRY_BIN} run ${PYTHON_BIN} -m ${MIGRATION_RUNNER} "$@"
}

cmd_status() {
  run_python status
}

cmd_up() {
  local limit="${1:-}"

  if [ -n "${limit}" ]; then
    run_python up --limit "${limit}"
    return
  fi

  run_python up
}

cmd_down() {
  local limit="${1:-1}"

  run_python down --limit "${limit}"
}

cmd_run() {
  local filename="${1:-}"

  if [ -z "${filename}" ]; then
    echo 'Missing migration filename'
    exit 1
  fi

  run_python run --filename "${filename}"
}

cmd_rollback() {
  local filename="${1:-}"

  if [ -z "${filename}" ]; then
    echo 'Missing migration filename'
    exit 1
  fi

  run_python rollback --filename "${filename}"
}

cmd_redo() {
  run_python redo
}

cmd_stamp() {
  local value="${1:-}"

  if [ -z "${value}" ]; then
    echo 'Missing stamp target'
    exit 1
  fi

  run_python stamp --target "${value}"
}

cmd_validate() {
  run_python validate
}

cmd_history() {
  run_python history
}

cmd_create() {
  local name="${1:-}"

  if [ -z "${name}" ]; then
    echo 'Missing migration name'
    exit 1
  fi

  run_python create --name "${name}"
}

main() {
  local command="${1:-help}"

  shift || true

  case "${command}" in
    status)
      cmd_status "$@"
      ;;

    up)
      cmd_up "$@"
      ;;

    down)
      cmd_down "$@"
      ;;

    run)
      cmd_run "$@"
      ;;

    rollback)
      cmd_rollback "$@"
      ;;

    redo)
      cmd_redo "$@"
      ;;

    stamp)
      cmd_stamp "$@"
      ;;

    validate)
      cmd_validate "$@"
      ;;

    history)
      cmd_history "$@"
      ;;

    create)
      cmd_create "$@"
      ;;

    help|--help|-h)
      print_help
      ;;

    *)
      echo "Unknown command: ${command}"
      echo
      print_help
      exit 1
      ;;
  esac
}

main "$@"

---

# db.migrate Standards

The migration runner MUST:

- remain deterministic
- remain filename-based
- avoid linked-list dependency execution
- support cherry-picking
- support CI/CD
- support auditability

---

# Migration Tracking Standards

The migration system MUST use:

```text
schema_migrations
```

instead of:

```text
alembic_version
```

for runtime execution tracking.

---

# Migration Filename Standards

Migration filenames should use:

```text
YYYY_MM_DD_HHMM-<revision>_<name>.py
```

Examples:

```text
2026_05_15_1030-a1b2c3_create_users_table.py
2026_05_15_1100-b2c3d4_add_user_status.py
```

---

# Migration Rules

Migrations MUST:

- remain idempotent
- support rollback
- support comments
- support transactional safety

Avoid:

- destructive changes without rollback
- implicit data loss
- non-deterministic migration logic

---

# Concurrent Index Standards

Large PostgreSQL indexes should use:

```sql
CREATE INDEX CONCURRENTLY
```

when possible.

---

# Migration Validation Standards

Validation should detect:

- missing files
- out-of-order migrations
- checksum mismatches
- invalid rollback chains

---

# Seed Standards

Seed systems should:

- remain deterministic
- support idempotency
- avoid production corruption

Recommended:

```text
reference data
roles
permissions
countries
currencies
```

---

# Docker Standards

Migration containers should:

- wait for PostgreSQL readiness
- fail fast on migration errors
- expose clear logs

---

# CI/CD Standards

CI pipelines should:

- validate migrations
- run rollback tests
- verify schema consistency
- verify generated SQL

---

# Security Standards

Migration systems MUST:

- avoid dynamic SQL injection risks
- use bound parameters
- validate migration ownership

---

# AI Agent Rules

Generated migration systems MUST:

- support filename-based execution
- support rollback
- support validation
- support deterministic execution
- support CI/CD workflows
- support PostgreSQL best practices
- avoid linked-list runtime dependency
