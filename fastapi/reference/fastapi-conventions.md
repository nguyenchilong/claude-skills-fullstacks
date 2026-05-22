# FastAPI Conventions

This document defines project-wide FastAPI standards for:

- architecture
- API design
- validation
- services
- dependency injection
- pagination
- security
- observability
- scalability

These conventions apply to:

- REST APIs
- admin portals
- SaaS platforms
- internal APIs
- AI backends
- real-time systems
- microservices

---

# Core Principles

Applications MUST:

- remain modular
- remain typed
- remain testable
- remain observable
- remain scalable
- remain secure

Applications MUST NOT:

- hardcode reusable values
- mix business logic into routers
- trust client input
- expose infrastructure details
- bypass validation

---

# Python Standards

Required:

- Python >= 3.11
- type hints everywhere
- Ruff
- Black
- mypy
- Pydantic v2

Avoid:

- implicit typing
- wildcard imports
- global mutable state
- giant utility modules

---

# Recommended Structure

```text
app/
  api/
    v1/
      routers/
      dependencies/
  common/
    constants/
    enums/
    exceptions/
    middleware/
    pagination/
    security/
    telemetry/
    utils/
  config/
  db/
    migrations/
    repositories/
    seed/
  graphql/
  microservices/
  models/
  realtime/
  schemas/
  services/
  settings/
  workers/
  main.py

tests/
  integration/
  unit/
  e2e/

scripts/
docker/
```

---

# Router Standards

Routers MUST:

- remain thin
- contain transport concerns only
- validate input via Pydantic
- delegate business logic to services
- support OpenAPI generation
- support versioning

Avoid:

- SQL queries in routers
- large conditional blocks
- reusable business logic

---

# API Versioning Standards

Use explicit versioning:

```text
/api/v1
/api/v2
```

Avoid unversioned APIs for production systems.

---

# Dependency Injection Standards

Use FastAPI dependency injection consistently.

Examples:

- DB session injection
- authentication injection
- tenant resolution
- request context
- tracing
- rate limiting

Avoid global singleton abuse.

---

# Service Standards

Services MUST:

- contain business logic
- remain framework-light
- remain reusable
- remain testable
- avoid HTTP concerns

Preferred:

```text
services/user_service.py
services/payment_service.py
```

---

# Repository Standards

Repositories SHOULD:

- encapsulate DB access
- avoid leaking ORM details broadly
- support pagination
- support transactions

Avoid duplicated query logic.

---

# Validation Standards

All external input MUST be validated.

Use Pydantic for:

- request bodies
- query params
- pagination
- filtering
- nested objects
- headers when required

Reject:

- unexpected fields
- malformed payloads
- oversized input

---

# Pagination Standards

Prefer cursor pagination first.

Recommended:

```json
{
  "data": [],
  "meta": {
    "nextCursor": "abc123"
  }
}
```

Cursor fields should:

- be indexed
- remain stable
- remain sortable

Avoid OFFSET pagination for large datasets.

---

# Constants and Enum Standards

Never hardcode repeated values.

Use:

- Enum
- constants modules
- typed configuration
- centralized setting keys

Common candidates:

- statuses
- roles
- queue names
- event names
- cache keys
- feature flags

---

# Database Standards

Tables MUST:

- include comments
- include timestamps
- include indexes intentionally
- support scalability
- support soft deletes when required

Recommended timestamps:

```text
created_at
updated_at
```

---

# Dynamic Settings Table Standards

Use runtime-editable settings tables.

Recommended schema:

```sql
settings (
  id BIGSERIAL PRIMARY KEY,
  key VARCHAR(255) UNIQUE NOT NULL,
  value TEXT,
  description TEXT,
  created_at TIMESTAMP NOT NULL,
  updated_at TIMESTAMP NOT NULL
)
```

Use for:

- feature toggles
- maintenance mode
- UI settings
- AI prompt versions
- tenant configuration

Avoid storing:

- DB passwords
- JWT private keys
- infrastructure secrets

---

# Environment Standards

Use dotenv for:

- infrastructure values
- credentials
- long-term environment configuration

Examples:

```text
DATABASE_URL
REDIS_URL
JWT_SECRET
SMTP_HOST
```

Avoid putting business configuration into dotenv when admins need runtime updates.

---

# Security Standards

Applications MUST:

- validate all input
- sanitize outputs
- use JWT securely
- support CSRF where needed
- support rate limiting
- validate uploads
- support audit logs
- support request tracing

Never:

- expose stack traces
- trust frontend permissions
- hardcode secrets
- disable validation globally

---

# JWT Standards

JWT systems should:

- support expiration
- support refresh tokens
- validate issuer/audience when applicable
- support rotation strategies when required

Avoid large JWT payloads.

---

# CSRF Standards

CSRF protection is required for:

- browser sessions
- cookie authentication
- admin portals

Stateless bearer-token APIs may not require CSRF.

---

# Logging Standards

Use structured logging.

Logs should include:

- request ID
- trace ID
- user ID when safe
- latency
- route
- service name

Avoid logging:

- passwords
- secrets
- payment data
- tokens

---

# Observability Standards

Applications should support:

- metrics
- tracing
- distributed tracing
- request correlation
- performance monitoring

Recommended headers:

```text
X-Request-ID
X-Trace-ID
```

---

# Background Job Standards

Background systems should:

- support retries
- support idempotency
- support dead-letter queues
- support observability

---

# GraphQL Standards

GraphQL systems should:

- keep resolvers thin
- validate all input
- avoid N+1 queries
- support subscriptions carefully
- support authorization

---

# Real-time Standards

Real-time systems should support:

- WebSocket
- SSE
- event versioning when needed
- authentication
- authorization

Avoid leaking sensitive events.

---

# Microservice Standards

Microservices should:

- define explicit contracts
- support retries intentionally
- support tracing
- support idempotency
- support schema versioning

Supported transports:

- NATS
- gRPC
- Kafka
- RabbitMQ
- Redis

---

# Testing Standards

Applications MUST support:

- unit tests
- integration tests
- e2e tests
- migration tests
- websocket tests
- GraphQL tests

Use:

- pytest
- pytest-asyncio
- httpx

---

# AI Agent Rules

Generated FastAPI code MUST:

- remain typed
- remain modular
- remain testable
- avoid duplicated logic
- avoid hardcoded values
- support scalable architecture
- support OpenAPI
- support security best practices
- support cursor pagination
- support localization/i18n
