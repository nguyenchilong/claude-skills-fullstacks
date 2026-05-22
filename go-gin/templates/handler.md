# Handler Template

```go
package handlers

import (
    "net/http"

    "github.com/gin-gonic/gin"

    "project/internal/application/dto"
    "project/internal/application/services"
    "project/internal/shared/response"
)

// UserHandler handles user HTTP requests.
type UserHandler struct {
    userService services.UserService
}

// NewUserHandler creates a new UserHandler.
func NewUserHandler(userService services.UserService) *UserHandler {
    return &UserHandler{
        userService: userService,
    }
}

// Create handles user creation.
func (handler *UserHandler) Create(context *gin.Context) {
    var request dto.CreateUserRequest

    if err := context.ShouldBindJSON(&request); err != nil {
        response.ValidationError(context, err)
        return
    }

    createdUser, err := handler.userService.Create(context.Request.Context(), request)
    if err != nil {
        response.Error(context, err)
        return
    }

    response.Success(context, http.StatusCreated, gin.H{
        "message": "Users.CreatedSuccessfully",
        "data":    createdUser,
    })
}

// GetByID handles user detail retrieval.
func (handler *UserHandler) GetByID(context *gin.Context) {
    userID := context.Param("id")

    user, err := handler.userService.GetByID(context.Request.Context(), userID)
    if err != nil {
        response.Error(context, err)
        return
    }

    response.Success(context, http.StatusOK, gin.H{
        "message": "Users.DetailRetrievedSuccessfully",
        "data":    user,
    })
}

// CursorPagination handles paginated listing.
func (handler *UserHandler) CursorPagination(context *gin.Context) {
    var request dto.CursorPaginationRequest

    if err := context.ShouldBindQuery(&request); err != nil {
        response.ValidationError(context, err)
        return
    }

    result, err := handler.userService.CursorPagination(
        context.Request.Context(),
        request,
    )
    if err != nil {
        response.Error(context, err)
        return
    }

    response.Success(context, http.StatusOK, gin.H{
        "message": "Users.ListRetrievedSuccessfully",
        "data":    result,
    })
}
```

---

# Handler Standards

Handlers SHOULD:

- remain thin
- avoid business logic
- delegate to services
- validate request payloads
- return consistent responses

Handlers MUST NOT:

- access DB directly
- contain complex workflows
- contain raw SQL

---

# Dependency Injection Standards

Handlers SHOULD receive dependencies through constructors.

Avoid global service access.

---

# Response Standards

Handlers SHOULD use centralized response helpers.

Examples:

```text
response.Success
response.Error
response.ValidationError
```

---

# Localization Standards

User-facing messages MUST use translation keys.

Example:

```text
Users.CreatedSuccessfully
```

Avoid hardcoded text.

---

# Validation Standards

Handlers SHOULD validate:

- JSON payloads
- query params
- path params
- uploaded files

---

# Security Standards

Handlers MUST:

- validate authentication
- validate authorization
- validate ownership
- avoid exposing sensitive fields

---

# Pagination Standards

Handlers SHOULD:

- prefer cursor pagination
- validate cursor inputs
- validate page limits

---

# File Upload Standards

Upload handlers SHOULD:

- validate mime type
- validate file size
- randomize filenames
- avoid trusting extensions

---

# Logging Standards

Handlers SHOULD:

- include request IDs
- include correlation IDs
- avoid sensitive logs

---

# Testing Standards

Handlers SHOULD support:

- httptest
- mock services
- auth validation tests
- response schema tests

---

# AI Agent Rules

Generated handlers MUST:

- remain thin
- avoid DB logic
- support localization
- support cursor pagination
- support validation
- support secure request handling

# Testing Standards

Handlers SHOULD support:

- unit tests
- integration tests
- auth validation tests
- response schema validation
- pagination validation
- localization validation

Recommended tools:

- httptest
- testify
- gomock

---

# Unit Test Standards

Handler unit tests SHOULD:

- mock services
- validate HTTP status codes
- validate response payloads
- validate validation failures

Avoid testing business logic directly inside handlers.

---

# Integration Test Standards

Handler integration tests SHOULD validate:

- middleware integration
- routing behavior
- serialization behavior
- authentication workflows
- database interaction flows

---

# Error Handling Standards

Handlers MUST:

- return structured errors
- avoid leaking internal implementation details
- use centralized error handlers

Recommended response structure:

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

# HTTP Status Standards

Handlers SHOULD return consistent status codes.

Recommended:

```text
200 OK
201 Created
204 No Content
400 Bad Request
401 Unauthorized
403 Forbidden
404 Not Found
409 Conflict
422 Unprocessable Entity
429 Too Many Requests
500 Internal Server Error
```

Avoid inconsistent API semantics.

---

# Middleware Standards

Handlers SHOULD:

- remain middleware-compatible
- avoid middleware duplication
- avoid auth logic duplication

Recommended middleware:

- request ID
- logging
- recovery
- JWT auth
- rate limiting
- CORS
- CSRF when needed

---

# Request Context Standards

Handlers SHOULD:

- pass request context downstream
- support timeout propagation
- support trace propagation

Example:

```go
context.Request.Context()
```

---

# Idempotency Standards

Critical write endpoints SHOULD support:

- idempotency keys
- duplicate request protection

Examples:

- payments
- checkout
- webhook ingestion

---

# Webhook Standards

Webhook handlers SHOULD:

- validate signatures
- validate timestamps
- remain idempotent
- support retry-safe processing

---

# Multipart Upload Standards

Multipart upload handlers SHOULD:

- validate upload size
- validate mime type
- support streaming when required
- avoid loading massive files entirely into memory

---

# Streaming Standards

Streaming handlers SHOULD:

- support cancellation
- support timeout handling
- support backpressure when appropriate

---

# WebSocket Handler Standards

Realtime handlers SHOULD:

- validate auth before connection
- validate room/channel access
- validate incoming payloads
- support disconnect cleanup

---

# SSE Handler Standards

SSE handlers SHOULD:

- support reconnect workflows
- support heartbeat events
- support auth validation

---

# GraphQL Handler Standards

GraphQL handlers SHOULD:

- validate query complexity
- validate authorization per resolver
- support tracing
- support persisted queries when required

---

# Performance Standards

Handlers SHOULD:

- avoid unnecessary allocations
- avoid duplicate serialization
- avoid excessive logging
- avoid blocking operations

Long-running tasks SHOULD:

- move to background jobs
- use queues/workers

---

# Transaction Standards

Handlers MUST NOT:

- manage DB transactions directly
- contain transaction orchestration logic

Transaction handling SHOULD exist in:

- services
- repositories

---

# Service Boundary Standards

Handlers SHOULD:

- delegate business workflows to services
- delegate persistence to repositories
- remain transport-focused

---

# DTO Standards

Handlers SHOULD:

- bind into request DTOs
- return response DTOs
- avoid exposing internal DB models directly

---

# Serialization Standards

Handlers SHOULD:

- serialize consistently
- support versioned APIs when required
- avoid exposing internal-only fields

---

# Cursor Pagination Response Standards

Cursor responses SHOULD follow:

```json
{
  "data": [],
  "pagination": {
    "nextCursor": "abc123",
    "hasMore": true
  }
}
```

Avoid OFFSET-based pagination for large datasets.

---

# OpenAPI Standards

Handlers SHOULD:

- include Swagger annotations
- document auth requirements
- document pagination
- document error responses

---

# Versioning Standards

APIs SHOULD support:

```text
/api/v1
/api/v2
```

Avoid breaking existing clients unexpectedly.

---

# Tenant Isolation Standards

Tenant-aware handlers MUST:

- validate tenant ownership
- prevent cross-tenant access
- support tenant-scoped queries

---

# Observability Standards

Handlers SHOULD support:

- request IDs
- trace IDs
- metrics
- latency tracking
- structured logging

---

# Rate Limiting Standards

Critical handlers SHOULD support:

- per-IP limits
- per-user limits
- abuse detection

---

# Security Standards

Handlers MUST:

- validate all user input
- avoid mass assignment issues
- avoid insecure direct object references
- avoid leaking internal identifiers unintentionally

---

# Background Job Standards

Handlers SHOULD:

- enqueue async work when appropriate
- avoid long synchronous workflows

Examples:

- email sending
- report generation
- video processing

---

# Localization Standards

All user-facing responses MUST:

- support localization
- use translation keys
- avoid hardcoded text

---

# Retry Standards

Handlers SHOULD:

- remain retry-safe when possible
- support idempotent write flows

---

# API Client Compatibility Standards

Handlers SHOULD remain compatible with:

- web frontend
- mobile apps
- admin portals
- third-party integrations

---

# Mobile API Standards

Mobile-facing handlers SHOULD:

- minimize payload size
- support stable contracts
- support backward compatibility

---

# Third-Party Integration Standards

Public APIs SHOULD:

- support API keys/OAuth
- support rate limiting
- support request tracing
- support webhook integrations

---

# AI Agent Rules

Generated handlers MUST:

- remain thin
- remain testable
- support cursor pagination
- support localization
- support observability
- support secure request handling
- avoid DB logic
- avoid hardcoded strings
- support scalable API architecture
