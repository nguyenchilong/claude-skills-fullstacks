#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

MIGRATION_DIR="${ROOT_DIR}/db/migrations"

COMMAND="${1:-help}"

print_help() {
  cat <<EOF
Database Migration Commands

Usage:
  ./scripts/db_migrate.sh [command]

Commands:
  status
  up
  down
  create <name>
  validate
EOF
}

migration_status() {
  echo "Migration status"

  find "${MIGRATION_DIR}" -type f -name "*.go" | sort
}

migration_up() {
  echo "Running migrations"

  go run cmd/migrate/main.go up
}

migration_down() {
  echo "Rolling back migrations"

  go run cmd/migrate/main.go down
}

migration_create() {
  local migration_name="$1"

  local timestamp
  timestamp=$(date +%Y%m%d%H%M%S)

  local file_name="${timestamp}_${migration_name}.go"

  cat > "${MIGRATION_DIR}/${file_name}" <<EOF
package migrations

import "gorm.io/gorm"

func Up(database *gorm.DB) error {
    return nil
}

func Down(database *gorm.DB) error {
    return nil
}
EOF

  echo "Created migration: ${file_name}"
}

migration_validate() {
  echo "Validating migration files"

  find "${MIGRATION_DIR}" -type f -name "*.go" | \
    grep -E "[0-9]{14}_.*\.go" >/dev/null
}

case "${COMMAND}" in
  status)
    migration_status
    ;;

  up)
    migration_up
    ;;

  down)
    migration_down
    ;;

  create)
    migration_create "$2"
    ;;

  validate)
    migration_validate
    ;;

  *)
    print_help
    ;;
esac
```

---

# Migration Script Standards

Migration scripts SHOULD:

- remain deterministic
- support rollback
- support validation
- support CI execution

---

# Naming Standards

Migration files SHOULD follow:

```text
YYYYMMDDHHMMSS_description.go
```

---

# Rollback Standards

All migrations SHOULD:

- support rollback
- remain idempotent when possible
- avoid destructive irreversible changes

---

# Validation Standards

Migration validation SHOULD:

- validate naming
- validate ordering
- validate missing files

---

# CI/CD Standards

Migration scripts SHOULD:

- support automated deploys
- support container execution
- support health validation

---

# AI Agent Rules

Generated migration scripts MUST:

- support rollback
- support validation
- support CI/CD
- support deterministic execution
- support enterprise database workflows

# Advanced Migration Standards

Enterprise migration systems SHOULD:

- support deterministic execution
- support rollback safety
- support idempotency
- support zero-downtime deployments
- support distributed deployments

---

# Migration Architecture Standards

Migration systems SHOULD separate:

- schema migrations
- seed data
- data backfills
- operational scripts

Recommended structure:

```text
db/
  migrations/
  seeds/
  backfills/
  scripts/
```

---

# Migration Naming Standards

Migration names SHOULD:

- remain descriptive
- remain chronological
- remain immutable after deployment

Examples:

```text
20260515143000_create_users_table.go
20260515150000_add_status_to_orders.go
```

---

# Zero-Downtime Standards

Production migrations SHOULD:

- avoid table locks
- avoid destructive operations during peak traffic
- support rolling deploys
- support backward compatibility

---

# Expand-Contract Standards

Large schema changes SHOULD follow:

1. expand schema
2. deploy compatible application
3. migrate data
4. remove legacy structures later

Avoid destructive one-step changes.

---

# Idempotency Standards

Migrations SHOULD:

- remain rerunnable when possible
- validate existence before creation
- validate safe rollback operations

---

# Index Standards

Indexes SHOULD:

- support cursor pagination
- support tenant filtering
- support query optimization

Large indexes SHOULD:

- use concurrent creation when supported

---

# Foreign Key Standards

Foreign keys SHOULD:

- remain explicit
- support integrity
- avoid cascade risks unintentionally

---

# Data Backfill Standards

Backfill scripts SHOULD:

- run incrementally
- support retries
- support batching
- support resumability

Avoid massive blocking transactions.

---

# Seed Standards

Seeds SHOULD:

- remain deterministic
- remain environment-safe
- avoid production test data

---

# Rollback Standards

Rollback support SHOULD:

- remain tested
- remain reversible
- avoid data corruption risks

---

# Migration Validation Standards

Migration validation SHOULD detect:

- missing rollback functions
- invalid naming
- duplicate timestamps
- missing comments

---

# GORM Standards

GORM migrations SHOULD:

- include table comments
- include field comments
- include indexes intentionally
- avoid hidden implicit behavior

---

# Multi-Tenant Standards

Tenant-aware migrations SHOULD:

- support tenant isolation
- support tenant indexing
- avoid cross-tenant leakage

---

# Large Table Standards

Large-table migrations SHOULD:

- use batching
- avoid full-table rewrites
- avoid blocking ALTER statements

---

# Online Migration Standards

Online migrations SHOULD support:

- rolling deployments
- traffic-safe execution
- feature-flag compatibility

---

# Observability Standards

Migration systems SHOULD:

- emit structured logs
- emit metrics
- support execution tracing
- support audit trails

---

# Disaster Recovery Standards

Migration systems SHOULD:

- support backups before destructive changes
- support rollback verification
- support recovery workflows

---

# Security Standards

Migration systems MUST:

- avoid unsafe raw SQL
- validate environment targeting
- avoid production-destructive defaults

---

# Environment Isolation Standards

Migration workflows SHOULD support:

- local
- development
- staging
- production

with isolated configurations.

---

# CI/CD Standards

Migration systems SHOULD integrate with:

- deployment pipelines
- init containers
- Kubernetes jobs
- GitOps workflows

---

# Kubernetes Standards

Kubernetes migration jobs SHOULD:

- support retries
- support failure visibility
- support health validation

---

# Microservice Standards

Microservice migration systems SHOULD:

- isolate schemas when appropriate
- avoid cross-service DB coupling
- support independent deployments

---

# Realtime Standards

Realtime systems SHOULD:

- support migration-safe websocket payloads
- support event compatibility during deployments

---

# GraphQL Standards

GraphQL-backed systems SHOULD:

- support backward-compatible schema changes
- avoid breaking resolver expectations

---

# Public API Standards

Public API systems SHOULD:

- maintain backward compatibility during migrations
- avoid breaking payload contracts abruptly

---

# Dynamic Settings Standards

Migration systems SHOULD support:

```text
settings
  id
  key
  value
  description
  created_at
  updated_at
```

for runtime-editable configuration.

---

# Audit Standards

Migration systems SHOULD:

- track migration execution history
- track rollback history
- support execution auditing

---

# AI Agent Rules

Generated migration systems MUST:

- support rollback safety
- support deterministic execution
- support zero-downtime deployments
- support enterprise-scale database workflows
- support observability
- support CI/CD integration

# Migration Execution Workflow Standards

Production migration workflows SHOULD:

1. validate environment
2. validate backup readiness
3. validate migration ordering
4. apply schema changes
5. apply backfills separately when needed
6. validate post-migration health
7. emit metrics and audit logs

---

# Pre-Migration Validation Standards

Before running migrations, systems SHOULD validate:

- database connectivity
- schema permissions
- available disk space
- replication lag
- active deployment status

Avoid running destructive migrations blindly.

---

# Post-Migration Validation Standards

After migrations complete, systems SHOULD validate:

- table existence
- index existence
- foreign key consistency
- query performance
- application health checks

---

# Safe Column Addition Standards

When adding columns:

- prefer nullable initially
- avoid large-table rewrites
- avoid default-value rewrites on huge tables

Recommended rollout:

1. add nullable column
2. deploy compatible code
3. backfill incrementally
4. enforce NOT NULL later

---

# Safe Column Removal Standards

Column removals SHOULD follow:

1. stop application usage
2. deploy compatibility layer
3. monitor usage
4. remove column later

Avoid immediate destructive drops.

---

# Enum Migration Standards

Enums SHOULD:

- remain backward-compatible
- avoid deleting enum values immediately
- support staged rollouts

---

# Constraint Migration Standards

Constraints SHOULD:

- be added after data validation
- avoid breaking existing rows
- support phased enforcement

---

# Transaction Standards

Migration systems SHOULD:

- use transactions when safe
- avoid wrapping unsupported DDL operations
- separate long-running operations

---

# Locking Standards

Migration workflows SHOULD:

- minimize table locking
- avoid ACCESS EXCLUSIVE locks on large tables
- monitor lock duration

---

# Batch Processing Standards

Large backfills SHOULD:

- process incrementally
- use configurable batch sizes
- support resume checkpoints

Example:

```text
BATCH_SIZE=1000
```

---

# Retry Standards

Migration workflows SHOULD:

- support retry-safe execution
- support transient failure recovery
- support exponential backoff when required

---

# Migration Timeout Standards

Long-running migrations SHOULD:

- support configurable timeouts
- emit progress logs
- support operational visibility

---

# Audit Logging Standards

Migration systems SHOULD log:

- migration name
- execution duration
- execution status
- rollback status
- operator identity when available

---

# Metrics Standards

Migration systems SHOULD emit:

- execution counters
- duration metrics
- rollback counters
- failure metrics

Recommended integrations:

- Prometheus
- OpenTelemetry
- Datadog
- Grafana

---

# Structured Logging Standards

Migration logs SHOULD:

- use structured JSON logs
- include trace IDs
- include environment metadata

---

# Health Check Standards

Migration systems SHOULD expose:

- readiness validation
- migration completion state
- schema version visibility

---

# Replica Standards

For replicated databases:

- monitor replication lag
- avoid overwhelming replicas
- validate read consistency after migrations

---

# Partitioned Table Standards

Partitioned table migrations SHOULD:

- validate partition routing
- validate index consistency
- avoid global table locks

---

# Sharding Standards

Sharded database systems SHOULD:

- support shard-aware migrations
- support shard sequencing
- support rollback coordination

---

# Multi-Region Standards

Multi-region deployments SHOULD:

- coordinate rollout order
- support regional rollback isolation
- monitor replication consistency

---

# Feature Flag Standards

Large schema migrations SHOULD:

- integrate with feature flags
- support gradual enablement
- support rollback-safe toggles

---

# Blue/Green Deployment Standards

Migration workflows SHOULD support:

- blue/green deployments
- canary deployments
- phased rollouts

---

# Data Integrity Standards

Migration systems MUST:

- validate foreign key integrity
- validate unique constraints
- validate orphaned records

---

# Data Cleanup Standards

Cleanup migrations SHOULD:

- archive data when required
- avoid irreversible deletes without backups
- support dry-run previews

---

# Dry Run Standards

Migration tooling SHOULD support:

- dry-run execution
- SQL preview generation
- execution simulation

---

# CLI UX Standards

Migration CLI tools SHOULD:

- provide colored output
- provide progress visibility
- provide actionable error messages

---

# Rollback Verification Standards

Rollback workflows SHOULD:

- validate rollback compatibility
- validate application compatibility after rollback
- validate data integrity after rollback

---

# Schema Drift Standards

Migration systems SHOULD detect:

- schema drift
- manual DB modifications
- missing indexes
- unexpected constraints

---

# Production Safety Standards

Production workflows SHOULD:

- require explicit confirmation for destructive changes
- block dangerous operations by default
- support approval workflows

---

# Approval Workflow Standards

Critical migrations SHOULD support:

- DBA approvals
- deployment approvals
- audit approval tracking

---

# Runtime Configuration Standards

Migration workflows SHOULD support:

```text
settings
  id
  key
  value
  description
  created_at
  updated_at
```

for operational tuning.

Examples:

- maintenance mode
- batch size
- retry limits
- websocket limits
- queue concurrency

---

# Secret Management Standards

Migration systems SHOULD:

- load secrets from environment variables
- integrate with secret managers
- avoid hardcoded credentials

Recommended:

- Vault
- AWS Secrets Manager
- Doppler
- 1Password Secrets Automation

---

# Kubernetes Job Standards

Migration jobs SHOULD:

- run before application rollout
- support retry policies
- support failure alerts

---

# Container Standards

Migration containers SHOULD:

- remain lightweight
- remain immutable
- avoid development dependencies in production

---

# Queue Coordination Standards

Distributed systems SHOULD:

- pause consumers during breaking migrations when required
- coordinate queue processing safely

---

# Realtime Compatibility Standards

Realtime deployments SHOULD:

- maintain websocket payload compatibility
- avoid event schema breakage
- support phased client upgrades

---

# GraphQL Compatibility Standards

GraphQL schema changes SHOULD:

- remain additive first
- deprecate before removal
- support resolver compatibility

---

# REST API Compatibility Standards

REST APIs SHOULD:

- maintain response compatibility
- maintain field compatibility
- support gradual field deprecation

---

# Testing Standards

Migration testing SHOULD include:

- forward migration tests
- rollback tests
- performance tests
- concurrency tests

---

# AI Agent Rules

Generated migration workflows MUST:

- support enterprise deployment workflows
- support rollback safety
- support observability
- support schema integrity validation
- support deterministic execution
- support zero-downtime deployment strategies
- support distributed system coordination
