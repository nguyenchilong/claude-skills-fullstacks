# DTO Template

```go
package dto

// CreateUserRequest represents the create user payload.
type CreateUserRequest struct {
    Email string `json:"email" binding:"required,email,max=255"`

    FullName string `json:"fullName" binding:"required,min=2,max=255"`
}

// CursorPaginationRequest represents cursor pagination query params.
type CursorPaginationRequest struct {
    Cursor string `form:"cursor"`

    Limit int `form:"limit" binding:"omitempty,min=1,max=100"`
}
```

---

# DTO Standards

DTOs SHOULD:

- represent transport payloads
- remain validation-focused
- remain serialization-focused
- avoid business logic

---

# Naming Standards

DTO names SHOULD:

- remain explicit
- use PascalCase
- describe intent clearly

Examples:

```text
CreateUserRequest
UpdateProfileRequest
CursorPaginationRequest
```

---

# Validation Standards

DTOs SHOULD validate:

- required fields
- formats
- enum values
- length limits
- pagination limits

---

# Separation Standards

DTOs MUST NOT:

- expose ORM models directly
- contain persistence logic
- contain HTTP handlers

---

# Localization Standards

Validation messages SHOULD support:

- translation keys
- localization workflows

---

# Pagination Standards

Pagination DTOs SHOULD:

- support cursor pagination
- validate limit ranges
- support stable sorting

---

# Upload DTO Standards

Upload DTOs SHOULD:

- validate mime types
- validate file sizes
- support multipart handling

---

# Response DTO Standards

Response DTOs SHOULD:

- expose only safe fields
- avoid sensitive/internal data
- remain API-stable

---

# Versioning Standards

DTOs SHOULD:

- support backward compatibility
- support API versioning when required

---

# Security Standards

DTOs SHOULD:

- prevent mass assignment issues
- validate nested payloads
- validate external identifiers

---

# AI Agent Rules

Generated DTOs MUST:

- support validation
- support localization
- support cursor pagination
- avoid exposing internal models
- support scalable API contracts

# Nested DTO Standards

Nested DTOs SHOULD:

- validate child structures
- validate array payloads
- validate nested object constraints

Example:

```go
package dto

// AddressRequest represents nested address payload.
type AddressRequest struct {
    Country string `json:"country" binding:"required,max=100"`

    City string `json:"city" binding:"required,max=100"`

    AddressLine string `json:"addressLine" binding:"required,max=255"`
}

// CreateCustomerRequest represents customer creation payload.
type CreateCustomerRequest struct {
    FullName string `json:"fullName" binding:"required,max=255"`

    Address AddressRequest `json:"address" binding:"required"`
}
```

---

# Array DTO Standards

Array DTOs SHOULD:

- validate item count
- validate nested item payloads
- enforce maximum limits

Example:

```go
package dto

// BulkCreateUsersRequest represents bulk user creation payload.
type BulkCreateUsersRequest struct {
    Users []CreateUserRequest `json:"users" binding:"required,dive,max=100"`
}
```

---

# Query DTO Standards

Query DTOs SHOULD:

- validate filtering params
- validate sorting params
- validate pagination params

Example:

```go
package dto

// UserListQuery represents user listing query params.
type UserListQuery struct {
    Cursor string `form:"cursor"`

    Limit int `form:"limit" binding:"omitempty,min=1,max=100"`

    Status string `form:"status" binding:"omitempty,oneof=ACTIVE INACTIVE BLOCKED"`
}
```

---

# Path Param DTO Standards

Path param DTOs SHOULD:

- validate UUIDs
- validate numeric IDs
- validate resource identifiers

Example:

```go
package dto

// UserPathParams represents route path params.
type UserPathParams struct {
    ID string `uri:"id" binding:"required,uuid"`
}
```

---

# Header DTO Standards

Header DTOs SHOULD:

- validate required headers
- validate request metadata
- validate idempotency keys

Example:

```go
package dto

// IdempotencyHeaders represents idempotent request headers.
type IdempotencyHeaders struct {
    IdempotencyKey string `header:"Idempotency-Key" binding:"required,max=255"`
}
```

---

# Multipart DTO Standards

Multipart DTOs SHOULD:

- validate file size
- validate file type
- validate upload count

Example:

```go
package dto

import "mime/multipart"

// UploadAvatarRequest represents avatar upload payload.
type UploadAvatarRequest struct {
    File *multipart.FileHeader `form:"file" binding:"required"`
}
```

---

# Enum Standards

DTOs SHOULD use centralized constants/enums.

Example:

```go
const (
    UserStatusActive = "ACTIVE"
    UserStatusBlocked = "BLOCKED"
)
```

Avoid repeated inline strings.

---

# Cursor Pagination Standards

Cursor DTOs SHOULD:

- use stable cursors
- use indexed sorting columns
- avoid OFFSET pagination for large datasets

Recommended:

```json
{
  "cursor": "eyJpZCI6MTAwfQ==",
  "limit": 20
}
```

---

# Filter Standards

Filtering DTOs SHOULD:

- whitelist sortable fields
- whitelist filterable fields
- avoid arbitrary raw query injection

---

# Sorting Standards

Sorting DTOs SHOULD:

- validate sort direction
- validate sortable columns

Example:

```go
SortBy string `form:"sortBy" binding:"omitempty,oneof=createdAt updatedAt"`

SortDirection string `form:"sortDirection" binding:"omitempty,oneof=ASC DESC"`
```

---

# Sensitive Field Standards

Sensitive DTO fields SHOULD:

- avoid logs
- avoid accidental serialization
- support masking when required

Examples:

- passwords
- OTPs
- access tokens
- refresh tokens

---

# Authentication DTO Standards

Authentication DTOs SHOULD:

- validate credential formats
- support MFA payloads
- support secure password constraints

---

# JWT DTO Standards

JWT-related DTOs SHOULD:

- validate refresh tokens
- validate token structures
- validate expiration-related workflows

---

# WebSocket DTO Standards

Realtime DTOs SHOULD:

- validate event payloads
- validate room/channel identifiers
- validate message types

---

# SSE DTO Standards

SSE payload DTOs SHOULD:

- remain lightweight
- support incremental updates
- support reconnect-safe structures

---

# GraphQL DTO Standards

GraphQL DTOs SHOULD:

- avoid exposing internal fields
- validate nested input payloads
- support schema stability

---

# Public API DTO Standards

Public-facing DTOs SHOULD:

- remain backward compatible
- avoid leaking implementation details
- support third-party integrations safely

---

# Mobile API DTO Standards

Mobile-facing DTOs SHOULD:

- minimize payload size
- avoid unnecessary nesting
- remain bandwidth-efficient

---

# Internal API DTO Standards

Internal DTOs SHOULD:

- support service communication
- support event-driven systems
- support version compatibility

---

# Kafka/NATS DTO Standards

Message DTOs SHOULD:

- remain immutable
- support versioning
- support retry-safe processing

---

# Idempotency Standards

Critical request DTOs SHOULD support:

- request IDs
- idempotency keys
- replay protection

---

# Audit Standards

Critical DTOs SHOULD support:

- actor tracking
- request tracking
- trace IDs

---

# OpenAPI Standards

DTOs SHOULD:

- support Swagger generation
- support example payloads
- support field descriptions

---

# Database Exposure Standards

DTOs MUST NOT:

- expose internal DB fields unnecessarily
- expose soft-delete fields publicly
- expose internal metadata unintentionally

---

# Naming Consistency Standards

JSON fields SHOULD use:

```text
camelCase
```

Go structs SHOULD use:

```text
PascalCase
```

---

# Time Standards

Date/time DTO fields SHOULD:

- use ISO-8601
- use UTC timestamps
- remain timezone-consistent

---

# Money Standards

Monetary DTOs SHOULD:

- avoid float precision errors
- use integer minor units when possible

Example:

```json
{
  "amount": 1999,
  "currency": "USD"
}
```

---

# Validation Error Standards

Validation errors SHOULD return structured payloads.

Example:

```json
{
  "message": "Validation.InvalidRequest",
  "errors": {
    "email": [
      "Validation.InvalidEmail"
    ]
  }
}
```

---

# DTO Package Structure Standards

Recommended structure:

```text
internal/application/dto/
  auth/
  user/
  payment/
  common/
```

Avoid giant shared DTO files.

---

# AI Agent Rules

Generated DTOs MUST:

- support validation
- support localization
- support secure serialization
- support cursor pagination
- support API versioning
- avoid exposing internal models
- avoid mass assignment risks
- support scalable API contracts
