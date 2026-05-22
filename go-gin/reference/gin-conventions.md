# Gin Enterprise Conventions

This document defines enterprise architecture and coding standards for Gin-based applications.

These conventions apply to:

- REST APIs
- admin portals
- SaaS platforms
- realtime systems
- GraphQL gateways
- internal microservices
- mobile backends

---

# Core Architecture Principles

Applications MUST:

- remain modular
- remain testable
- remain observable
- remain secure
- remain scalable
- remain maintainable

Applications MUST NOT:

- contain fat handlers
- hardcode reusable values
- mix transport logic with business logic
- scatter infrastructure logic across modules

---

# Recommended Project Structure

```text
cmd/
  api/
    main.go

internal/
  app/
    config/
    constants/
    enums/
    middleware/
    pagination/
    response/
    security/
    telemetry/
    validator/

  delivery/
    http/
      dto/
      handlers/
      middleware/
      response/
      routes/

    websocket/
      events/
      handlers/
      manager/

    graphql/
      resolvers/
      loaders/

  domain/
    models/
    repository/
    services/
    events/
    ports/

  infrastructure/
    database/
    cache/
    messaging/
    queue/
    mail/
    storage/

migrations/
seeds/
docker/
scripts/
configs/
tests/
```

---

# Layer Responsibilities

## Handler Layer

Handlers MUST:

- parse requests
- validate payloads
- call services
- map responses
- return HTTP responses

Handlers MUST NOT:

- contain business logic
- contain database queries
- contain reusable workflows

---

## Service Layer

Services MUST:

- contain business rules
- orchestrate repositories
- manage transactions
- emit events when needed

Services SHOULD:

- remain framework-light
- remain reusable
- remain testable

---

## Repository Layer

Repositories MUST:

- isolate database logic
- encapsulate query behavior
- support transactions

Repositories MUST NOT:

- contain transport logic
- contain HTTP concerns

---

# Naming Conventions

## Packages

Use:

```text
snake_case
```

Examples:

```text
user_service
payment_repository
```

---

## Files

Use:

```text
snake_case.go
```

Examples:

```text
user_handler.go
payment_service.go
```

---

## Structs

Use:

```text
PascalCase
```

Examples:

```go
UserService
CreateOrderRequest
PaymentStatus
```

---

## Methods

Use:

```text
PascalCase
```

Examples:

```go
CreateUser
FindByEmail
PublishEvent
```

---

# Handler Standards

Handlers MUST:

- remain thin
- use typed DTOs
- validate request payloads
- validate query params
- validate path params
- validate authentication
- support request context propagation

Recommended flow:

```text
Request
  -> Validation
  -> Service
  -> Response Mapping
  -> JSON Response
```

---

# DTO Standards

DTOs MUST:

- remain transport-only
- contain validation tags
- remain explicit
- avoid ORM coupling

Avoid exposing ORM models directly in API responses.

---

# Validation Standards

All user input MUST be validated.

Validation includes:

- required fields
- lengths
- enums
- ranges
- file types
- pagination values
- JWT claims

Avoid:

- raw map parsing
- dynamic interface{} payloads
- implicit trust of client payloads

---

# Constants and Enum Standards

Never hardcode repeated values.

Use:

- typed constants
- enums
- centralized shared packages

Examples:

```go
const UserStatusActive = "ACTIVE"
```

Avoid magic strings.

---

# Error Handling Standards

Errors MUST:

- remain structured
- remain machine-readable
- support localization
- support tracing

Recommended structure:

```json
{
  "success": false,
  "message": "Users.EmailAlreadyExists",
  "errors": []
}
```

Avoid exposing internal stack traces.

---

# Pagination Standards

Cursor pagination is preferred.

Rules:

- avoid large OFFSET queries
- use indexed cursor columns
- support deterministic ordering
- support stable pagination

Recommended cursor columns:

```text
id
created_at
```

---

# Database Standards

Database systems MUST:

- use migrations
- use comments
- use indexes intentionally
- use explicit constraints
- use transactions intentionally

---

# GORM Standards

GORM usage MUST:

- use explicit table naming when needed
- use typed models
- isolate query logic in repositories
- avoid giant preload chains

Avoid:

- uncontrolled auto-preload
- unbounded queries
- implicit lazy-loading assumptions

---

# Migration Standards

Migration files MUST:

- contain one schema concern per file
- support rollback
- remain deterministic
- support CI/CD

Recommended naming:

```text
2026_05_15_1010_create_users_table.go
```

---

# Seed Standards

Seeds MUST:

- remain deterministic
- support local development
- avoid secrets
- avoid unsafe production behavior

---

# Settings Table Standards

Applications SHOULD support runtime-editable settings.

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
- maintenance mode
- dynamic thresholds
- admin configuration

---

# i18n Standards

All user-facing text MUST support localization.

Rules:

- use translation keys
- use CamelCase translation keys
- avoid inline user-facing strings
- support frontend/mobile translation reuse

Example:

```text
Users.EmailAlreadyExists
Auth.InvalidCredentials
```

---

# Logging Standards

Logs MUST:

- remain structured
- include request IDs
- include trace IDs
- include actor IDs when available

Avoid logging:

- passwords
- tokens
- secrets
- sensitive personal data unnecessarily

---

# Security Standards

Security systems MUST:

- validate authorization server-side
- support JWT auth
- support CSRF where required
- validate uploads
- sanitize output
- support rate limiting

---

# Realtime Standards

Realtime systems MUST:

- authenticate websocket connections
- validate event payloads
- isolate private channels
- support reconnect handling

Supported transports:

- WebSocket
- Socket.IO
- SSE

---

# GraphQL Standards

GraphQL systems SHOULD:

- keep resolvers thin
- delegate to services
- avoid N+1 queries
- validate authorization per resolver

---

# Microservice Standards

Microservices SHOULD:

- use versioned contracts
- support tracing
- support retries intentionally
- support idempotency

Recommended transports:

- NATS
- gRPC
- Kafka
- RabbitMQ

---

# Testing Standards

Applications MUST support:

- unit tests
- integration tests
- API tests
- migration tests
- websocket tests
- GraphQL tests

---

# AI Agent Rules

Generated code MUST:

- remain modular
- remain typed
- remain testable
- remain secure
- avoid hardcoded values
- support cursor pagination
- support localization
- support scalable architecture
