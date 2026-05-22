# Database Standards (Enterprise AI System)

## Purpose

Defines database design, migration, and performance rules.

---

# 1. Schema Design

- MUST use normalized schema by default
- MUST avoid duplication of data
- MUST define primary keys for all tables

---

# 2. Naming Conventions

- tables: snake_case plural
- columns: snake_case
- indexes: ix_<table>_<column>

---

# 3. Migration Rules

- MUST use migration system (no manual DB changes)
- MUST support rollback
- MUST be idempotent

---

# 4. Performance Rules

- MUST index frequently queried fields
- MUST avoid N+1 queries
- MUST use caching layer for hot data

---

# 5. Cursor Pagination Support

- MUST support indexed cursor fields
- MUST NOT rely on OFFSET for large tables

---

# 6. Data Integrity

- MUST use foreign keys when applicable
- MUST enforce constraints at DB level

---

# 7. Security Rules

- MUST encrypt sensitive columns
- MUST restrict DB access via roles

---

# 8. AI Agent Rules

- NEVER generate unsafe SQL
- ALWAYS prefer ORM usage
