# SKILL.md

---
name: nest-enterprise-standards
version: 1.1
context: fork
description: Enterprise NestJS standards for Docker, Prisma, testing, Swagger, WebSockets, SSE, GraphQL, microservices, security, validation, i18n, cursor pagination, and reusable architecture.
allowed-tools: Read Grep Glob Edit MultiEdit Bash
---

# Nest Enterprise Standards Skill

Use this skill for developing REST APIs, web applications, and microservices with NestJS. This skill enforces Nest conventions, modular architecture, typed code, and secure, production-ready practices.

---

# Core Principles

- Follow Nest conventions first.
- Keep controllers thin; put business logic in services.
- Validate all input and sanitize all output.
- Use enums, constants, or config for repeated values.
- Use i18n for all user-facing messages.
- Keep code typed, documented, testable, and secure.
- Keep systems observable.

---

# Supported Stack

- NestJS >= 10, Node.js >= 18, TypeScript
- Prisma ORM
- Swagger/OpenAPI
- Socket.IO, WebSocket, SSE
- NATS, gRPC, Kafka, Redis
- GraphQL

---

# Security Standards

- **Input Validation:** Use Nest's `ValidationPipe` with DTOs to validate all incoming payloads.
- **Output Sanitization:** Sanitize all output, especially when dealing with PII.
- **Authentication & Authorization:** Authenticate all requests and authorize sensitive actions.
- **CSRF Protection:** Use CSRF protection for cookie/session-based web flows.
- **Rate Limiting:** Implement rate limiting to prevent abuse.
- **Secrets Management:** Use a config module and `.env` files for secrets; never hardcode them.
- **PII Handling:** Strictly adhere to PII masking and sanitization rules. Never log raw PII. Implement a centralized logger middleware to sanitize requests/responses and exclude sensitive headers like `Authorization` and `Cookie`.

## PII Types (STRICT CLASSIFICATION)

| Type | Examples |
|------|---------|
| Identity | full name, national ID, passport |
| Contact | email, phone number, address |
| Financial | credit card, bank account |
| Auth | passwords, tokens, JWT payload sensitive fields |
| Device | IP address, device fingerprint |

---

# API and Service Standards

- **Routing:** Use modular routing with versioned prefixes (e.g., `/api/v1`).
- **Swagger/OpenAPI:** Document every public endpoint, including request/response schemas, auth, and errors.
- **Pagination:** Prefer cursor pagination over offset pagination for large datasets.
- **Prisma:** Use Prisma for database access. Keep the schema modular and define relations explicitly.
- **i18n:** Localize all user-facing text using translation keys.
- **Real-time:** Use WebSocket gateways for real-time features, with proper authentication and payload validation.
- **Microservices:** Use Nest transporters like NATS or gRPC with clear message contracts.
- **GraphQL:** Keep schemas strongly typed and resolvers thin.

---

# Professional Skill Enhancements

- **Observability:** Implement structured logging (JSON), distributed tracing (OpenTelemetry), and metrics (Prometheus).
- **API Governance:** Enforce API versioning and maintain a deprecation policy.
- **Error Handling:** Use a unified error format and avoid exposing raw stack traces in production.
- **Feature Flags:** Use a feature flag system for runtime feature toggles.
- **Multi-Environment Strategy:** Maintain separate configurations for `dev`, `staging`, and `production`.

---

# CI/CD & Verification

- **Docker:** Provide a full, reproducible development environment using Docker Compose.
- **Makefile:** Centralize common commands (`make setup`, `make test`, `make prisma-migrate`, etc.).
- **Testing:** Write unit, integration, and e2e tests. Mock external systems to keep tests fast and deterministic.

---

# AI Agent Rules

- ALWAYS detect and mask PII before generating code.
- NEVER output raw sensitive fields.
- ALWAYS enforce the layered architecture and security standards.
- NEVER generate insecure defaults or hardcode secrets.
- ALWAYS use DTOs for validation and keep controllers thin.

---

# Supporting Files

- reference/nestjs-conventions.md
- reference/swagger-standards.md
- reference/docker-stack.md
- reference/testing.md
- reference/i18n.md
- reference/prisma-standards.md
- templates/controller.md
- templates/dto.md
- templates/module.md
- templates/service.md
- templates/entity.md
- templates/guard.md
- templates/interceptor.md
- templates/pipe.md
- scripts/verify.sh
