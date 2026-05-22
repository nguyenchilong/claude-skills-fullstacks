# GORM Standards

This document defines enterprise GORM standards for Gin applications.

GORM is the default ORM layer.

---

# Core Principles

GORM usage MUST:

- remain explicit
- remain testable
- remain maintainable
- remain performant

Avoid implicit ORM magic.

---

# One File Per Model Standards

Each table/model SHOULD use one file.

Recommended:

```text
internal/domain/models/user.go
internal/domain/models/order.go
```

---

# Model Naming Standards

Struct names MUST use:

```text
PascalCase
```

Examples:

```go
User
PaymentTransaction
OrderItem
```

---

# Table Naming Standards

Use plural snake_case table names.

Examples:

```text
users
payment_transactions
order_items
```

---

# Column Naming Standards

Use:

```text
snake_case
```

Examples:

```text
created_at
updated_at
user_id
```

---

# Primary Key Standards

Preferred primary key:

```text
id
```

Recommended type:

```text
BIGINT
UUID
```

Avoid inconsistent PK strategies.

---

# Timestamp Standards

Models SHOULD support:

```text
created_at
updated_at
```

Optional:

```text
deleted_at
```

for soft delete support.

---

# Soft Delete Standards

Soft delete SHOULD:

- be intentional
- avoid accidental data leaks
- support auditing workflows

Avoid enabling soft delete globally without business need.

---

# Relationship Standards

Relationships MUST:

- remain explicit
- use foreign keys intentionally
- support indexes

Examples:

```go
UserID uint64
User   User
```

---

# Preload Standards

Use preload intentionally.

Avoid:

- giant preload chains
- unnecessary eager loading
- hidden performance costs

---

# Query Standards

Queries SHOULD:

- remain repository-based
- remain reusable
- support pagination
- support indexes

Avoid inline queries in handlers.

---

# Cursor Pagination Standards

Cursor pagination SHOULD:

- use indexed fields
- avoid OFFSET for large datasets
- support stable ordering

Recommended cursor fields:

```text
id
created_at
```

---

# Enum Standards

Enum-like fields SHOULD use:

- typed constants
- reusable enum packages

Avoid magic strings.

---

# Migration Standards

Migrations MUST:

- use one concern per file
- support rollback
- remain deterministic

Recommended:

```text
2026_05_15_1010_create_users_table.go
```

---

# Database Comment Standards

Databases MUST include comments for:

- tables
- columns
- critical business fields

---

# Index Standards

Indexes SHOULD:

- support pagination
- support filtering
- support joins
- support uniqueness constraints

Avoid unnecessary indexes.

---

# Transaction Standards

Transactions SHOULD:

- remain short-lived
- wrap critical workflows
- rollback on failure

Avoid long-running transactions.

---

# Repository Standards

Repositories SHOULD:

- isolate DB logic
- avoid transport coupling
- support transactions

---

# Seed Standards

Seed systems SHOULD:

- remain deterministic
- avoid production secrets
- support development environments

---

# Dynamic Settings Standards

Applications SHOULD support a settings table.

Recommended structure:

```text
settings
  id
  key
  value
  description
  created_at
  updated_at
```

Use cases:

- feature flags
- runtime business config
- admin-editable thresholds

---

# Audit Standards

Critical systems SHOULD support:

- audit logs
- actor tracking
- change history

---

# Multi-Tenant Standards

Multi-tenant systems SHOULD:

- isolate tenant data
- validate tenant ownership
- support tenant-aware indexes

---

# Performance Standards

Applications SHOULD:

- avoid N+1 queries
- avoid unbounded queries
- use selective columns
- use proper indexes

---

# Security Standards

ORM systems MUST:

- validate ownership
- avoid raw SQL when unnecessary
- parameterize raw queries
- validate uploads before persistence

---

# Testing Standards

Repository tests SHOULD validate:

- transaction behavior
- relationship loading
- cursor pagination
- filtering
- rollback behavior

---

# AI Agent Rules

Generated GORM systems MUST:

- avoid hardcoded values
- support scalable architecture
- support cursor pagination
- support transactions
- support localization workflows
- support repository abstraction
- support secure DB access

# Model Tag Standards

Models SHOULD use explicit GORM tags.

Example:

```go
Email string `gorm:"column:email;type:varchar(255);not null;uniqueIndex;comment:User email address"`
```

Avoid relying entirely on implicit ORM behavior.

---

# JSON Tag Standards

API-facing models SHOULD use explicit JSON tags.

Example:

```go
Email string `json:"email"`
```

Avoid exposing unintended fields.

---

# Nullable Field Standards

Nullable fields SHOULD:

- use pointers
- use sql.Null* types when appropriate
- remain explicit

Examples:

```go
MiddleName *string
DeletedAt  *time.Time
```

Avoid ambiguous zero-value semantics.

---

# Default Value Standards

Default values SHOULD:

- remain explicit
- remain deterministic
- remain database-compatible

Example:

```go
Status string `gorm:"default:ACTIVE"`
```

Avoid hidden application-side defaults when database defaults are required.

---

# UUID Standards

UUID systems SHOULD:

- use indexed UUIDs
- support deterministic generation strategy
- avoid random UUID fragmentation issues when possible

Recommended:

```text
UUIDv7
```

or:

```text
ULID
```

for high-scale systems.

---

# Composite Index Standards

Composite indexes SHOULD:

- support query access patterns
- support tenant isolation
- support pagination

Example:

```go
gorm:"index:idx_tenant_created_at"
```

---

# Unique Constraint Standards

Critical business identifiers SHOULD use unique constraints.

Examples:

- email
- external IDs
- tenant-scoped slugs

Avoid relying solely on application validation.

---

# Foreign Key Standards

Foreign keys SHOULD:

- remain indexed
- remain explicit
- support cascading intentionally

Avoid uncontrolled cascade deletes.

---

# Cascade Standards

Use cascading behavior intentionally.

Examples:

```text
CASCADE
RESTRICT
SET NULL
```

Prefer:

```text
RESTRICT
```

unless business rules require otherwise.

---

# Tenant Isolation Standards

Multi-tenant systems SHOULD:

- include tenant_id where appropriate
- enforce tenant-aware queries
- support tenant-aware indexes

Example:

```go
TenantID uint64 `gorm:"index"`
```

---

# Audit Field Standards

Critical entities SHOULD support:

```text
created_by
updated_by
deleted_by
```

for traceability.

---

# Base Model Standards

Applications MAY define shared base models.

Example:

```go
type BaseModel struct {
    ID        uint64
    CreatedAt time.Time
    UpdatedAt time.Time
}
```

Avoid oversized inheritance-like base structures.

---

# Hook Standards

GORM hooks SHOULD:

- remain lightweight
- avoid network calls
- avoid heavy business logic

Examples:

```text
BeforeCreate
AfterCreate
BeforeUpdate
```

Avoid hidden side effects.

---

# Bulk Insert Standards

Bulk inserts SHOULD:

- batch intentionally
- support transactions
- validate payload size

Avoid extremely large single transactions.

---

# Batch Update Standards

Batch updates SHOULD:

- validate filters carefully
- avoid accidental global updates
- support audit logging

Always protect against:

```text
UPDATE without WHERE
```

---

# Delete Standards

Delete operations SHOULD:

- validate ownership
- validate authorization
- support audit workflows

Hard deletes SHOULD remain intentional.

---

# Raw SQL Standards

Raw SQL MAY be used for:

- performance-critical queries
- advanced PostgreSQL features
- reporting queries

Raw SQL MUST:

- remain parameterized
- remain reviewed
- remain isolated

Avoid unsafe string concatenation.

---

# Query Scope Standards

Reusable filters SHOULD use scopes.

Example:

```go
func ActiveUsers(db *gorm.DB) *gorm.DB {
    return db.Where("status = ?", "ACTIVE")
}
```

---

# Search Standards

Search systems SHOULD:

- use indexed fields
- support full-text search when required
- avoid unbounded LIKE queries

Recommended:

```text
PostgreSQL full-text search
Elasticsearch
OpenSearch
```

for advanced workloads.

---

# Read/Write Separation Standards

High-scale systems MAY support:

- read replicas
- write-primary separation
- replica-aware repositories

---

# Connection Pool Standards

Database pools SHOULD configure:

- max open connections
- max idle connections
- connection lifetime

Avoid unlimited pools.

---

# Retry Standards

Transient DB errors MAY support:

- retry policies
- backoff strategies

Avoid infinite retries.

---

# Locking Standards

Critical workflows MAY use:

```text
SELECT FOR UPDATE
```

when consistency is required.

Avoid excessive locking.

---

# Optimistic Locking Standards

High-concurrency systems SHOULD consider:

- optimistic locking
- version columns

---

# Serialization Standards

JSON fields SHOULD:

- remain intentional
- remain indexed when queried heavily
- avoid becoming schema-less dumping grounds

---

# Event Outbox Standards

Distributed systems SHOULD consider:

- transactional outbox patterns
- event persistence
- retryable publishing

---

# Timezone Standards

Applications SHOULD:

- store timestamps in UTC
- convert at presentation layer

Avoid mixed timezone persistence.

---

# Monetary Standards

Financial systems SHOULD:

- avoid floating-point currency storage
- use integers or decimals

Recommended:

```text
BIGINT cents
NUMERIC
```

---

# Boolean Standards

Boolean fields SHOULD:

- remain explicit
- avoid tri-state ambiguity unless required

---

# Sensitive Data Standards

Sensitive fields SHOULD:

- support encryption when required
- avoid unnecessary exposure
- avoid logging raw values

Examples:

- tokens
- secrets
- PII

---

# Password Standards

Passwords MUST:

- remain hashed
- never be reversible
- never be logged

Recommended:

```text
bcrypt
argon2
```

---

# File Metadata Standards

File records SHOULD:

- track ownership
- track mime type
- track size
- track storage location

Avoid storing large binaries directly in PostgreSQL unless intentional.

---

# Soft Delete Query Standards

Queries SHOULD explicitly consider soft-deleted records.

Avoid accidentally exposing deleted records.

---

# Reporting Standards

Heavy reporting queries SHOULD:

- use dedicated read models
- use optimized indexes
- avoid impacting OLTP workloads

---

# Sharding Standards

Large-scale systems MAY support:

- tenant sharding
- region sharding
- hash-based partitioning

---

# Partitioning Standards

Large tables SHOULD consider:

- PostgreSQL partitioning
- time-based partitioning
- tenant-based partitioning

---

# Retention Standards

Applications SHOULD support:

- archival workflows
- retention policies
- cleanup jobs

---

# ORM Upgrade Standards

ORM upgrades SHOULD:

- remain version-pinned
- support migration compatibility testing
- support rollback strategies

---

# CI Validation Standards

CI pipelines SHOULD validate:

- migrations
- model compatibility
- repository tests
- transaction tests
- race conditions

---

# AI Agent Rules

Generated GORM implementations MUST:

- avoid hidden ORM behavior
- avoid N+1 queries
- support repository abstraction
- support transactions
- support scalable indexing
- support multi-tenant systems
- support localization workflows
- support secure persistence architecture
