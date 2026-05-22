# SKILL.md

---
name: lumen-rest-api-enterprise-standards
version: 1.1
context: fork
description: Enterprise Lumen >= 10.x RESTful API development standards with validation, Swagger/OpenAPI, Docker, PHPUnit, enums, Makefile, i18n, reusable architecture, debugging, and production-ready API practices.
allowed-tools: Read Grep Glob Edit MultiEdit Bash
---

# Lumen Enterprise REST API Skill

Use this skill for developing RESTful APIs and microservices with Lumen >= 10.x. This skill enforces RESTful architecture, Swagger/OpenAPI documentation, typed PHP, validation-first development, and secure API practices.

---

# Core Principles

- Keep APIs stateless and controllers thin.
- Always validate all external input and sanitize all output.
- Never hardcode repeated values; use enums, constants, or config.
- Use i18n translations for all API responses.
- Keep APIs versioned, predictable, and testable.

---

# Supported Stack

- Lumen >= 10.x, PHP >= 8.2
- MySQL / PostgreSQL, Redis
- Docker, Docker Compose
- PHPUnit, Swagger/OpenAPI

---

# Security Standards

- **Input Validation:** Always validate request payloads, route parameters, and query parameters.
- **Output Sanitization:** Sanitize all output, especially when dealing with PII.
- **Authentication:** Authenticate all APIs and authorize sensitive actions.
- **CSRF Protection:** Use CSRF protection for any browser-based session flows.
- **Rate Limiting:** Implement rate limiting to prevent abuse.
- **Secrets Management:** Use `.env` for secrets; never hardcode them.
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

# API and Database Standards

- **API Versioning:** Always version APIs (e.g., `/api/v1`).
- **Response Standards:** Use a consistent JSON structure for all API responses.
- **Pagination:** Prefer cursor pagination over offset pagination for large datasets.
- **Database:** Use migrations for all schema changes. Add comments to tables and columns and use proper indexes.
- **i18n:** Localize all user-facing messages using translation keys.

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
- **Makefile:** Centralize common commands (`make setup`, `make test`, etc.).
- **Verification Scripts:** Create a `scripts/verify.sh` script to run all quality checks.

---

# AI Agent Rules

- ALWAYS detect and mask PII before generating code.
- NEVER output raw sensitive fields.
- ALWAYS enforce the layered architecture and security standards.
- NEVER generate insecure defaults or hardcode secrets.
- ALWAYS keep controllers thin and business logic in services.

---

# Supporting Files

- reference/api-standards.md
- reference/swagger-standards.md
- reference/docker-stack.md
- reference/testing.md
- reference/i18n.md
- templates/controller.md
- templates/request.md
- templates/model.md
- templates/resource.md
- scripts/verify.sh
