# Alembic Standards

This document defines standards for:

- Alembic migrations
- filename-based migration execution
- schema management
- rollback strategy
- database safety
- migration automation

This project intentionally replaces Alembic's linked-list execution model with a filename-based migration runner.

Alembic is still used for:

- migration generation
- Operations API
- SQL generation
- dialect abstraction

Runtime migration execution is handled by custom tooling.

Alembic Operations API documentation: [Alembic Operations API](https://alembic.sqlalchemy.org/en/latest/ops.html)

---

# Core Principles

Migration systems MUST:

- remain deterministic
- remain cherry-pick-safe
- support rollback
- support reproducible deploys
- avoid linked-list dependency failures
- support CI/CD automation

---

# Why Filename-Based Execution

Traditional Alembic uses:

```text
down_revision
```

forming a linked-list graph.

Problems:

- cherry-picking breaks chains
- release branches diverge
- missing revisions break deployments
- operational complexity increases

This project instead:

- sorts files by filename
- tracks execution in schema_migrations
- ignores down_revision during runtime

---

# Tracking Table Standards

Required table:

```sql
schema_migrations (
  version VARCHAR(255) PRIMARY KEY,
  checksum VARCHAR(64) NULL,
  applied_at TIMESTAMP NOT NULL
)
```

Purpose:

- track executed files
- validate consistency
- support rollback/history

---

# Migration Filename Standards

Required format:

```text
YYYY_MM_DD_HHMM-<revision>_<description>.py
```

Example:

```text
2026_05_15_1010-a1b2c3d4_create_users_table.py
```

---

# Migration Directory Structure

```text
db/
  migrate.py
  env.py
  script.py.mako
  versions/
  utils/
```

---

# Migration File Standards

Migration files MUST contain:

- upgrade()
- downgrade()
- revision metadata
- comments when needed

Example:

```python
revision = 'a1b2c3d4'
down_revision = 'prev'  # ignored by filename runner
```

---

# Runtime Execution Standards

Migration runners MUST:

1. Read migration files.
2. Sort by filename.
3. Compare against schema_migrations.
4. Execute unapplied upgrade().
5. Record success.

Rollback should:

- execute downgrade()
- remove schema_migrations entry
- process reverse chronological order

---

# Idempotency Standards

Migrations should support re-runs safely.

Recommended helpers:

```python
alembic_check_table_exists()
alembic_check_column_exists()
```

Example:

```python
if alembic_check_column_exists('users', 'email'):
    return
```

---

# Concurrent Index Standards

Large-table indexes should use:

```sql
CREATE INDEX CONCURRENTLY
```

when supported.

Avoid locking large tables.

---

# Table Standards

Tables MUST:

- include comments
- include timestamps
- include indexes intentionally
- support scalability

Recommended timestamps:

```text
created_at
updated_at
```

---

# Database Comment Standards

Use comments for:

- tables
- columns
- complex indexes
- business-specific fields

Avoid undocumented business-critical columns.

---

# Destructive Migration Standards

Avoid destructive operations without review.

Examples:

- DROP TABLE
- DROP COLUMN
- mass updates
- irreversible data transforms

Large migrations should:

- support phased rollout
- support backfill strategy
- support rollback planning

---

# Seed Standards

Seed systems MUST:

- remain deterministic
- support local development
- avoid production secrets
- support idempotency when possible

Recommended structure:

```text
db/
  seed/
    users_seed.py
    roles_seed.py
```

---

# Validation Standards

Migration tooling should support:

- status
- validate
- history
- rollback
- redo
- stamp

Validation MUST:

- detect missing files
- detect out-of-order execution
- validate checksum consistency when used

---

# Transaction Standards

Migrations should:

- use transactions intentionally
- support partial rollback handling
- avoid long-running locks

Large migrations may require:

- chunking
- batching
- online migration strategy

---

# CI/CD Standards

CI pipelines should:

- validate migration ordering
- validate rollback support
- validate schema consistency
- execute migration tests

---

# Docker Standards

Migration containers should:

- run before app startup when required
- support retry strategy
- support health dependencies

Recommended:

```yaml
migrate:
  command: ['./scripts/db_migrate.sh', 'up']
```

---

# SQL Injection Safety Standards

Raw SQL MUST:

- use bound parameters
- avoid user-generated identifiers
- use hardcoded table names only when interpolation is unavoidable

Never concatenate user input directly into SQL.

---

# Example Safe SQL

```python
conn.execute(
    text(
        'DELETE FROM schema_migrations WHERE version = :v'
    ),
    {
        'v': version,
    },
)
```

---

# Operations.context Standards

Filename runners should use:

```python
ctx = MigrationContext.configure(conn)

with Operations.context(ctx):
    module.upgrade()
```

Purpose:

- bind op.xxx() to current connection
- execute Alembic Operations API safely
- bypass Alembic revision-chain runtime

---

# Alembic Version Table Standards

This project does NOT rely on:

```text
alembic_version
```

during runtime execution.

It may still be used:

- for alembic revision tooling
- for compatibility tooling
- for bootstrap workflows

---

# Bootstrap Standards

When migrating existing environments:

```bash
./scripts/db_migrate.sh stamp all
```

should initialize:

```text
schema_migrations
```

without executing SQL.

---

# Troubleshooting Standards

Migration tooling should provide:

- actionable errors
- deterministic rollback
- validation diagnostics
- missing-file detection
- stale-head detection

---

# AI Agent Rules

Generated migration systems MUST:

- remain deterministic
- support cherry-pick-safe workflows
- support rollback
- support CI/CD automation
- support scalable database evolution
- avoid destructive defaults
- support idempotent patterns
- support secure SQL execution
