# Service Template

```go
package services

import (
    "context"

    "project/internal/application/dto"
    "project/internal/domain/models"
    "project/internal/domain/repositories"
)

// UserService defines user business operations.
type UserService interface {
    Create(ctx context.Context, request dto.CreateUserRequest) (*models.User, error)
    GetByID(ctx context.Context, userID string) (*models.User, error)
    CursorPagination(ctx context.Context, request dto.CursorPaginationRequest) (interface{}, error)
}

// userService implements UserService.
type userService struct {
    userRepository repositories.UserRepository
}

// NewUserService creates a new UserService.
func NewUserService(userRepository repositories.UserRepository) UserService {
    return &userService{
        userRepository: userRepository,
    }
}

// Create creates a new user.
func (service *userService) Create(
    ctx context.Context,
    request dto.CreateUserRequest,
) (*models.User, error) {
    existingUser, err := service.userRepository.FindByEmail(ctx, request.Email)
    if err != nil {
        return nil, err
    }

    if existingUser != nil {
        return nil, ErrUserAlreadyExists
    }

    user := &models.User{
        Email:    request.Email,
        FullName: request.FullName,
        Status:   UserStatusActive,
    }

    if err := service.userRepository.Create(ctx, user); err != nil {
        return nil, err
    }

    return user, nil
}
```

---

# Service Standards

Services SHOULD:

- contain business logic
- orchestrate workflows
- remain framework-independent
- remain testable

Services MUST NOT:

- contain HTTP logic
- contain Gin dependencies
- contain direct SQL queries

---

# Transaction Standards

Services SHOULD:

- orchestrate transactions intentionally
- coordinate repository operations
- rollback on failures

Avoid transaction handling inside handlers.

---

# Dependency Injection Standards

Services SHOULD:

- receive repositories/interfaces via constructors
- avoid global dependencies
- support mocking

---

# Business Logic Standards

Business rules SHOULD exist in services.

Examples:

- payment processing
- account verification
- order workflows
- permission enforcement

---

# Repository Standards

Services SHOULD:

- delegate persistence to repositories
- avoid ORM leakage
- avoid transport coupling

---

# Validation Standards

Services SHOULD:

- validate business invariants
- validate workflow rules
- validate ownership when required

---

# Error Handling Standards

Services SHOULD:

- return structured domain errors
- avoid leaking infrastructure details
- support localization workflows

---

# Idempotency Standards

Critical workflows SHOULD support:

- idempotent execution
- duplicate protection
- retry-safe behavior

---

# Event Standards

Services MAY:

- publish events
- enqueue jobs
- trigger notifications

Avoid directly coupling to transport layers.

---

# Realtime Standards

Services SHOULD:

- support websocket workflows
- support SSE notifications
- support event-driven architectures

---

# Security Standards

Services MUST:

- validate authorization rules
- validate ownership
- validate tenant boundaries

---

# Multi-Tenant Standards

Tenant-aware services SHOULD:

- enforce tenant isolation
- validate tenant access
- avoid cross-tenant leakage

---

# Performance Standards

Services SHOULD:

- avoid N+1 queries
- minimize blocking workflows
- offload long-running jobs

---

# Queue Standards

Long-running workflows SHOULD:

- use queues/workers
- remain retry-safe
- support dead-letter handling

---

# Localization Standards

Services SHOULD:

- use translation keys
- avoid hardcoded user-facing text

---

# Observability Standards

Services SHOULD support:

- structured logs
- trace propagation
- metrics
- correlation IDs

---

# Testing Standards

Services SHOULD support:

- unit tests
- repository mocks
- workflow validation tests
- transaction tests

---

# AI Agent Rules

Generated services MUST:

- contain business logic only
- avoid HTTP logic
- support transactions
- support localization
- support scalable architecture
- support observability
- support secure workflows
