# SKILL.md

---
name: fastapi-enterprise-standards
version: 1.1
context: fork
description: Enterprise FastAPI standards for Docker, Alembic filename-based migrations, testing, Swagger/OpenAPI, GraphQL, WebSockets, microservices, security, i18n, Prisma-style migration workflow, and scalable backend architecture.
allowed-tools: Read Grep Glob Edit MultiEdit Bash
---

# FastAPI Enterprise Standards Skill

Use this skill whenever working with FastAPI applications.

This skill applies to:
- REST APIs
- Admin portals
- Internal systems
- GraphQL APIs
- Real-time systems
- AI backends
- Microservices
- SaaS platforms

---

# Core Principles

- Follow FastAPI conventions first.
- Keep routers thin; put business logic into services/use-cases.
- Validate all external input and sanitize all output.
- Prefer typed Python and avoid duplicated logic.
- Use enums/constants/configuration instead of hardcoded values.
- Use i18n/localization for user-facing text.
- Keep architecture modular, scalable, observable, and testable.

---

# Supported Stack

- Python >= 3.11
- FastAPI >= 0.110
- Pydantic v2
- SQLAlchemy 2.x
- Alembic
- PostgreSQL preferred
- Redis
- Celery/RQ/Arq when needed
- WebSocket/SSE
- GraphQL
- NATS/gRPC/Kafka/RabbitMQ
- Docker/docker-compose

---

# Project Structure Standards

Preferred structure:
```text
app/
  api/v1/{routers,dependencies}
  common/{constants,enums,exceptions,middleware,pagination,security,utils}
  config/
  db/{migrations,repositories,seed,session.py}
  graphql/
  realtime/
  microservices/
  models/
  schemas/
  services/
  settings/
  workers/
  main.py
docker/
scripts/
tests/
```

---

# Security Standards

- **Input Validation:** Validate all input using Pydantic models.
- **Output Sanitization:** Sanitize all output, especially when dealing with PII.
- **Authentication:** Use secure JWT handling with expiration, refresh tokens, and rotation.
- **CSRF Protection:** Use CSRF for browser-cookie flows.
- **Rate Limiting:** Implement rate limiting to prevent abuse.
- **Error Handling:** Hide internal errors and stack traces in production.
- **Secrets Management:** Never hardcode secrets; use a secure method for storing and accessing them.
- **PII Handling:** Strictly adhere to PII masking and sanitization rules. Never log raw PII. Exclude sensitive headers like `Authorization`, `Cookie`, and `Set-Cookie` from logs.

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

- **SQLAlchemy:** Use comments, intentional indexes, and enums. Avoid duplicated schema logic.
- **Alembic Migrations:** Use a filename-based migration runner. Migrations must be idempotent and support `upgrade()`/`downgrade()`. Use `CREATE INDEX CONCURRENTLY` for large tables.
- **Seeding:** Seed systems must be deterministic and support re-runs safely.

---

# API and Service Standards

- **Versioning:** Use versioned APIs (e.g., `/api/v1`).
- **Swagger/OpenAPI:** Document all public APIs, authentication, pagination, errors, and examples.
- **Pagination:** Prefer cursor pagination over offset pagination.
- **i18n:** Use localization for all user-facing text with CamelCase translation keys.
- **Real-time:** Authenticate WebSocket/SSE connections and validate events.
- **GraphQL:** Use typed schemas, keep resolvers thin, and avoid N+1 queries.
- **Microservices:** Use clear contracts, version messages, and support idempotency and tracing.

---

# Observability Standards

- **Logging:** Use structured JSON logging.
- **Tracing:** Implement distributed tracing with OpenTelemetry.
- **Metrics:** Track key performance indicators (e.g., latency, error rate).
- **Request IDs:** Include `X-Request-ID` and `X-Trace-ID` in logs and responses.

---

# AI Agent Rules

- ALWAYS detect and mask PII before generating code.
- NEVER output raw sensitive fields.
- ALWAYS enforce the layered architecture and security standards.
- NEVER generate insecure defaults or hardcode secrets.
- ALWAYS use dependency injection and keep routers thin.

---

# Supporting Files

- reference/fastapi-conventions.md
- reference/swagger-standards.md
- reference/docker-stack.md
- reference/testing.md
- reference/i18n.md
- reference/alembic-standards.md
- templates/router.md
- templates/schema.md
- templates/service.md
- templates/model.md
- templates/security.md
- templates/websocket.md
- scripts/verify.sh
- scripts/db_migrate.sh
