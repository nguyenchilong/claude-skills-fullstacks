# Testing Standards

This document defines standards for:

- unit tests
- integration tests
- API tests
- GraphQL tests
- websocket tests
- migration tests
- security tests
- performance validation

Applications MUST remain:

- testable
- deterministic
- isolated
- reproducible

---

# Core Principles

Tests MUST:

- validate behavior
- validate edge cases
- validate security boundaries
- remain deterministic
- avoid flaky behavior
- run in CI/CD

Tests MUST NOT:

- depend on external unstable services
- depend on shared mutable state
- depend on test ordering
- leak production credentials

---

# Recommended Test Structure

```text
tests/
  unit/
  integration/
  e2e/
  graphql/
  websocket/
  migrations/
  fixtures/
  factories/
```

---

# Recommended Tooling

Use:

- pytest
- pytest-asyncio
- httpx
- pytest-cov
- faker
- factory-boy

---

# Unit Test Standards

Unit tests should:

- isolate business logic
- mock external systems
- avoid real database usage
- remain fast

Examples:

- service logic
- utility functions
- validation helpers
- business rules

---

# Integration Test Standards

Integration tests should validate:

- DB integration
- Redis integration
- service interaction
- repository behavior
- migrations

Integration tests may use:

- Docker
- test PostgreSQL
- test Redis

---

# API Test Standards

API tests MUST validate:

- status codes
- response schemas
- authentication
- authorization
- validation
- pagination
- rate limiting when applicable

Use:

```python
from httpx import AsyncClient
```

---

# GraphQL Test Standards

GraphQL tests should validate:

- queries
- mutations
- subscriptions
- authorization
- schema consistency
- resolver validation

Avoid untested schema changes.

---

# WebSocket Test Standards

Realtime tests should validate:

- connection auth
- event payloads
- reconnect behavior
- authorization
- event broadcasting

Avoid leaking private events.

---

# Migration Test Standards

Migration tests MUST validate:

- upgrade execution
- downgrade execution
- filename ordering
- schema consistency
- idempotency patterns

Recommended:

```bash
./scripts/db_migrate.sh up
./scripts/db_migrate.sh down 1
```

---

# Security Test Standards

Security tests should validate:

- JWT validation
- CSRF protection
- permission boundaries
- rate limiting
- upload validation
- SQL injection safety
- XSS prevention when applicable

---

# Pagination Test Standards

Pagination tests should validate:

- cursor handling
- ordering consistency
- stable pagination
- invalid cursor handling

Avoid testing OFFSET pagination as primary strategy.

---

# Seed Test Standards

Seed systems should:

- remain deterministic
- support re-runs safely
- avoid production data
- support isolated environments

---

# Fixture Standards

Fixtures should:

- remain reusable
- remain isolated
- avoid hidden coupling
- support async workflows

---

# Factory Standards

Factories should:

- generate deterministic defaults
- support overrides
- support relationship generation

Avoid large hardcoded datasets.

---

# Performance Test Standards

Performance validation should cover:

- high-volume endpoints
- websocket concurrency
- DB-heavy operations
- cache performance
- queue throughput

---

# Observability Test Standards

Tests should validate:

- request IDs
- structured logging
- metrics/tracing integrations
- error normalization

---

# CI/CD Standards

CI pipelines MUST:

- run tests automatically
- fail on validation errors
- fail on typing errors
- fail on lint violations
- validate migrations

Recommended stages:

1. lint
2. typing
3. unit tests
4. integration tests
5. migration validation
6. build

---

# Coverage Standards

Coverage goals should prioritize:

- critical business logic
- security-sensitive flows
- financial logic
- migration logic
- auth systems

Avoid meaningless coverage inflation.

---

# Example Async API Test

```python
import pytest

from httpx import AsyncClient


@pytest.mark.asyncio
async def test_get_users(async_client: AsyncClient):
    response = await async_client.get('/api/v1/users')

    assert response.status_code == 200
```

---

# Example Service Test

```python
async def test_create_user(user_service):
    user = await user_service.create_user(
        email='test@example.com',
    )

    assert user.email == 'test@example.com'
```

---

# AI Agent Rules

Generated tests MUST:

- remain deterministic
- remain isolated
- support async workflows
- validate security boundaries
- validate pagination behavior
- validate migrations
- support scalable CI/CD workflows
- avoid flaky patterns
