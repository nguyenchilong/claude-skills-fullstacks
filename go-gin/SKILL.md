# SKILL.md

---
name: gin-enterprise-standards
version: 1.1
context: fork
description: Enterprise Gin (Golang) standards for Docker, GORM, migrations, testing, Swagger, real-time systems, microservices, security, validation, cursor pagination, i18n, constants/enums, and reusable architecture.
allowed-tools: Read Grep Glob Edit MultiEdit Bash
---

# Gin Enterprise Standards Skill

Use this skill whenever working with Gin-based Go applications for REST APIs, web backends, microservices, and real-time systems.

---

# Core Principles

- Keep handlers thin; put business logic into services.
- Validate all input and sanitize all output.
- Use typed constants and enums instead of hardcoded values.
- Use i18n for user-facing messages.
- Keep code typed, documented, testable, modular, and secure.
- Keep systems observable.

---

# Supported Stack

- Go >= 1.22, Gin >= 1.10
- GORM, PostgreSQL
- Redis
- NATS, gRPC, Kafka, RabbitMQ
- WebSocket, SSE
- GraphQL
- Docker, Docker Compose
- Swagger/OpenAPI

---

# Project Structure Standards

Organize projects by feature and layer:
```text
cmd/api/main.go
internal/
  app/ (config, constants, middleware, etc.)
  delivery/ (http, websocket, graphql)
  domain/ (models, services, repository)
  infrastructure/ (db, cache, queue)
migrations/
scripts/
tests/
```

---

# Security Standards

- **Input Validation:** Validate all input from users (bodies, query params, headers).
- **Output Sanitization:** Sanitize all output, especially when dealing with PII.
- **Authentication:** Use secure JWT handling with expiration, refresh tokens, and rotation.
- **CSRF Protection:** Use CSRF for browser-session and cookie-authenticated flows.
- **Rate Limiting:** Implement rate limiting on sensitive endpoints.
- **Secrets Management:** Never hardcode secrets; use a secure method for storing and accessing them.
- **PII Handling:** Strictly adhere to PII masking and sanitization rules. Never log raw PII. Implement centralized logger middleware to sanitize requests/responses and exclude sensitive headers like `Authorization` and `Cookie`.

## PII Types (STRICT CLASSIFICATION)

| Type | Examples |
|------|---------|
| Identity | full name, national ID, passport |
| Contact | email, phone number, address |
| Financial | credit card, bank account |
| Auth | passwords, tokens, JWT payload sensitive fields |
| Device | IP address, device fingerprint |

---

# Database and Migration Standards

- **GORM:** Use one model file per table, define explicit associations, and use transactions intentionally. Add comments to tables and columns.
- **Migrations:** Keep SQL schema changes isolated per file with corresponding rollback logic.
- **Seeding:** Seed scripts must be deterministic and safe to rerun.

---

# API and Service Standards

- **Versioning:** Use versioned API routes (e.g., `/api/v1`).
- **Swagger/OpenAPI:** Document all public APIs, including request/response payloads, auth requirements, and errors.
- **Pagination:** Prefer cursor pagination over offset pagination for large datasets.
- **i18n:** Use localization for all user-facing messages with CamelCase translation keys.
- **Real-time:** Authenticate WebSocket/SSE connections and validate event payloads.
- **GraphQL:** Keep resolvers thin, validate inputs, and avoid N+1 queries.
- **Microservices:** Define clear contracts, support retries, and enable distributed tracing.

---

# Professional Skill Enhancements

- **Observability:** Implement structured logging (JSON), distributed tracing (OpenTelemetry), and metrics (Prometheus).
- **API Governance:** Enforce API versioning and maintain a deprecation policy.
- **Error Handling:** Use a unified error format and avoid exposing raw stack traces in production.
- **Feature Flags:** Use a feature flag system for runtime feature toggles.
- **Multi-Environment Strategy:** Maintain separate configurations for `dev`, `staging`, and `production`.

---

# AI Agent Rules

- ALWAYS detect and mask PII before generating code.
- NEVER output raw sensitive fields.
- ALWAYS enforce the layered architecture and security standards.
- NEVER generate insecure defaults or hardcode secrets.
- ALWAYS keep handlers thin and delegate business logic to services.

---

# Supporting Files

- reference/gin-conventions.md
- reference/swagger-standards.md
- reference/docker-stack.md
- reference/testing.md
- reference/i18n.md
- reference/gorm-standards.md
- reference/security.md
- templates/handler.md
- templates/model.go
- templates/service.go
- templates/middleware.go
- templates/dto.go
- templates/websocket.go
- scripts/verify.sh
- scripts/db_migrate.sh
