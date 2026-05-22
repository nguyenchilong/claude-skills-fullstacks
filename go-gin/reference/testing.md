# Testing Standards

This document defines enterprise testing standards for Gin applications.

Applications MUST support:

- unit testing
- integration testing
- API testing
- repository testing
- websocket testing
- GraphQL testing
- migration testing
- security testing

---

# Core Principles

Tests MUST:

- remain deterministic
- remain isolated
- remain repeatable
- remain readable
- remain fast when possible

Tests MUST NOT:

- depend on execution order
- rely on shared mutable state
- rely on external internet access
- contain hidden side effects

---

# Recommended Structure

```text
tests/
  integration/
  fixtures/
  mocks/
  helpers/

internal/
  domain/
    services/
      user_service_test.go
```

---

# Naming Standards

Test names SHOULD describe behavior.

Recommended:

```go
func TestCreateUser_ShouldReturnConflict_WhenEmailAlreadyExists(t *testing.T)
```

Avoid ambiguous names.

---

# Test Framework Standards

Recommended:

- testing
- testify
- httptest

Optional:

- ginkgo
- gomock

---

# Unit Testing Standards

Unit tests SHOULD:

- isolate dependencies
- mock infrastructure
- validate business logic
- validate edge cases

Unit tests MUST NOT:

- require real databases
- require external services

---

# Integration Testing Standards

Integration tests SHOULD validate:

- database integration
- cache integration
- queue integration
- transport integration
- transaction behavior

Integration tests MAY use:

- docker-compose
- testcontainers

---

# API Testing Standards

API tests MUST validate:

- request validation
- authentication
- authorization
- pagination
- response schema
- error responses
- i18n messages

---

# Authentication Testing Standards

Authentication tests SHOULD validate:

- JWT expiration
- invalid signatures
- missing tokens
- revoked tokens
- role restrictions

---

# Authorization Testing Standards

Authorization tests MUST validate:

- permission boundaries
- tenant isolation
- admin-only endpoints
- ownership restrictions

---

# Validation Testing Standards

Validation tests SHOULD validate:

- required fields
- invalid formats
- invalid enums
- invalid pagination
- invalid upload types

---

# Cursor Pagination Testing Standards

Cursor pagination tests MUST validate:

- stable ordering
- next cursor generation
- hasMore behavior
- duplicate prevention
- deterministic results

---

# Repository Testing Standards

Repository tests SHOULD validate:

- query correctness
- transaction handling
- eager loading behavior
- filtering logic
- index-sensitive queries

---

# Database Testing Standards

Database tests SHOULD:

- run migrations automatically
- support rollback cleanup
- isolate datasets per test

Avoid shared test databases.

---

# Migration Testing Standards

Migration tests MUST validate:

- migration execution
- rollback execution
- idempotency where applicable
- index creation
- constraint behavior

---

# Seed Testing Standards

Seed tests SHOULD validate:

- deterministic seed behavior
- duplicate handling
- required baseline data

---

# Mocking Standards

Mocks SHOULD:

- remain minimal
- remain deterministic
- represent real behavior

Avoid over-mocking.

---

# Fixture Standards

Fixtures SHOULD:

- remain small
- remain readable
- avoid sensitive data
- support reuse

---

# WebSocket Testing Standards

Realtime tests SHOULD validate:

- connection auth
- reconnect handling
- event delivery
- channel isolation
- malformed payload handling

---

# SSE Testing Standards

SSE tests SHOULD validate:

- stream lifecycle
- reconnect handling
- auth validation

---

# GraphQL Testing Standards

GraphQL tests SHOULD validate:

- resolver auth
- schema behavior
- query validation
- pagination
- N+1 prevention

---

# Performance Testing Standards

Performance tests SHOULD validate:

- latency
- throughput
- memory usage
- websocket concurrency
- database pressure

Recommended tools:

- k6
- vegeta
- hey

---

# Security Testing Standards

Security tests SHOULD validate:

- rate limiting
- JWT tampering
- CSRF protection
- SQL injection resistance
- XSS resistance
- upload validation

---

# Race Condition Testing Standards

Concurrency-sensitive systems SHOULD use:

```bash
go test -race ./...
```

---

# Coverage Standards

Coverage SHOULD focus on:

- business logic
- auth logic
- security boundaries
- critical workflows

Avoid meaningless coverage inflation.

---

# CI Standards

CI pipelines SHOULD run:

- linting
- formatting
- unit tests
- integration tests
- race detection
- migration validation

---

# Docker Testing Standards

Dockerized tests SHOULD:

- remain reproducible
- support isolated services
- avoid external dependencies

---

# Logging Verification Standards

Tests SHOULD validate:

- structured logs
- request correlation IDs
- audit events when applicable

---

# AI Agent Rules

Generated tests MUST:

- remain deterministic
- remain isolated
- validate edge cases
- validate auth/security
- validate cursor pagination
- validate localization
- support scalable CI/CD workflows
