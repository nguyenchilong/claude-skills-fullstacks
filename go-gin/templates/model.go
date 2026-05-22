# Model Template

```go
package models

import (
    "time"

    "gorm.io/gorm"
)

// User represents the users table.
type User struct {
    ID uint64 `gorm:"primaryKey;autoIncrement;comment:Primary key" json:"id"`

    Email string `gorm:"column:email;type:varchar(255);not null;uniqueIndex;comment:User email address" json:"email"`

    FullName string `gorm:"column:full_name;type:varchar(255);not null;comment:User full name" json:"fullName"`

    Status string `gorm:"column:status;type:varchar(50);not null;default:ACTIVE;index;comment:User status" json:"status"`

    CreatedAt time.Time `gorm:"column:created_at;not null;comment:Creation timestamp" json:"createdAt"`

    UpdatedAt time.Time `gorm:"column:updated_at;not null;comment:Update timestamp" json:"updatedAt"`

    DeletedAt gorm.DeletedAt `gorm:"index" json:"-"`
}

// TableName returns the table name.
func (User) TableName() string {
    return "users"
}
```

---

# Model Standards

Models SHOULD:

- remain persistence-focused
- avoid business logic
- support explicit tags
- support database comments

---

# Naming Standards

Models MUST use:

```text
PascalCase
```

Tables MUST use:

```text
plural snake_case
```

---

# Tag Standards

Models SHOULD use:

- gorm tags
- json tags
- validation tags when appropriate

Avoid implicit field behavior.

---

# Comment Standards

Database fields MUST include comments.

Critical business fields SHOULD include detailed comments.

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

---

# Enum Standards

Repeated values SHOULD use constants/enums.

Avoid magic strings.

---

# Relationship Standards

Relationships SHOULD:

- remain explicit
- support indexing
- avoid deep preload chains

---

# Security Standards

Sensitive fields SHOULD:

- avoid JSON exposure
- avoid accidental logging
- support encryption when required

---

# Multi-Tenant Standards

Tenant-aware systems SHOULD support:

```text
tenant_id
```

with indexing.

---

# Audit Standards

Critical models SHOULD support:

```text
created_by
updated_by
deleted_by
```

---

# Pagination Standards

Cursor pagination SHOULD use:

- indexed IDs
- indexed timestamps

---

# Performance Standards

Models SHOULD:

- avoid oversized payloads
- avoid unnecessary nullable fields
- avoid hidden preload costs

---

# Testing Standards

Models SHOULD support:

- repository tests
- migration tests
- serialization tests

---

# AI Agent Rules

Generated models MUST:

- include DB comments
- support localization workflows
- support secure serialization
- support scalable indexing
- support cursor pagination
- avoid magic strings

# Validation Standards

Models SHOULD:

- validate critical invariants
- avoid transport-layer validation logic
- avoid request-specific validation

Request validation SHOULD exist in DTOs.

---

# Domain Logic Standards

Models MUST NOT:

- contain HTTP logic
- contain Gin dependencies
- contain transport serialization logic

Models SHOULD remain persistence-focused.

---

# Serialization Standards

Models SHOULD:

- expose only safe fields
- hide sensitive/internal fields
- support explicit JSON serialization

Sensitive fields SHOULD use:

```go
json:"-"
```

---

# Indexing Standards

Frequently queried fields SHOULD:

- support indexes
- support composite indexes when needed
- support cursor pagination patterns

---

# Foreign Key Standards

Foreign keys SHOULD:

- remain explicit
- support referential integrity
- include indexes

---

# Business Constant Standards

Repeated statuses/types SHOULD use:

- constants
- typed enums
- centralized packages

Avoid inline string comparisons.

---

# Query Optimization Standards

Models SHOULD:

- minimize unnecessary nullable fields
- avoid giant JSON columns when normalized structures are better
- avoid over-fetching data

---

# Read Model Standards

Applications MAY support:

- projection models
- read-optimized models
- reporting-specific models

for high-scale systems.

---

# Event Sourcing Compatibility Standards

Models SHOULD:

- remain event-compatible
- support audit history
- support change tracking when required

---

# Cache Compatibility Standards

Models SHOULD:

- support cache-safe serialization
- support Redis-compatible structures
- avoid circular references

---

# Repository Compatibility Standards

Models SHOULD:

- remain repository-friendly
- avoid hidden persistence side effects
- support transaction-safe workflows

---

# AI Agent Rules

Generated models MUST:

- support secure serialization
- support scalable indexing
- support localization workflows
- avoid hardcoded values
- support repository abstraction
- support transaction-safe architecture
