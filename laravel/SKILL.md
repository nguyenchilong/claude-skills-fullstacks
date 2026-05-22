# SKILL.md

---
name: laravel-enterprise-standards
version: 2.1
context: fork
description: Enterprise Laravel >= 10.x implementation standards for API, Blade, validation, i18n, Docker, testing, enums, CI/CD, reusable architecture, debugging, and production-ready development workflows.
allowed-tools: Read Grep Glob Edit MultiEdit Bash
---

# Laravel Enterprise Standards Skill

Use this skill whenever working with Laravel >= 10.x applications. This skill enforces Laravel conventions, reusable architecture, typed PHP, API best practices, and secure coding practices.

## Core Workflow

1. **Analyse requirements** — Identify models, relationships, APIs, and queue needs
2. **Design architecture** — Plan database schema, service layers, and job queues
3. **Implement models** — Create Eloquent models with relationships, scopes, and casts; run `php artisan make:model` and verify with `php artisan migrate:status`
4. **Build features** — Develop controllers, services, API resources, and jobs; run `php artisan route:list` to verify routing
5. **Test thoroughly** — Write feature and unit tests; run `php artisan test` before considering any step complete (target >85% coverage)

---

# Core Principles

- Follow existing project conventions first.
- Prefer Laravel-native solutions before custom abstractions.
- Never hardcode reusable values; use enums, constants, or config.
- Always validate all external input and sanitize all output.
- Keep business logic outside controllers; use services or actions.
- Use translation keys instead of hardcoded UI strings.
- Keep code typed, documented, testable, and secure.

---

# Supported Stack

- Laravel >= 10.x, PHP >= 8.2
- MySQL / PostgreSQL, Redis
- Vite, SCSS, Plain JavaScript

---

# Architecture Standards

- **Controllers:** Keep them thin. Delegate business logic to services. Use Form Requests for validation.
- **Services:** Contain stateless business logic.
- **Models:** Represent persistence logic. Use `fillable` for mass assignment protection and casts for data types.
- **Form Requests:** Centralize validation and authorization. Always use `$request->validated()`.

---

# Security Standards

- **Input Validation:** Always validate all external input using Form Requests.
- **Output Sanitization:** Sanitize all output, especially when dealing with PII.
- **CSRF Protection:** Protect all authenticated browser sessions. Do not disable CSRF globally.
- **Secrets Management:** Use `.env` or a secret manager for secrets. Never store them in code or the database.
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

- **API Routes:** Organize routes into versioned files (e.g., `routes/api/v1/`). Use RESTful naming conventions.
- **API Responses:** Standardize JSON responses for success and paginated data.
- **Pagination:** Prefer cursor pagination over offset pagination for large datasets.
- **Database:** Use migrations for all schema changes. Use foreign key constraints and add indexes to frequently queried columns.
- **i18n:** Localize all user-facing text using translation keys.

---

# Professional Skill Enhancements

- **Observability:** Implement structured logging (JSON), distributed tracing (OpenTelemetry), and metrics (Prometheus).
- **API Governance:** Enforce API versioning (`/v1`, `/v2`) and maintain a deprecation policy.
- **Error Handling:** Use a unified error format and avoid exposing raw stack traces in production.
- **Feature Flags:** Use a feature flag system for runtime feature toggles.
- **Multi-Environment Strategy:** Maintain separate configurations for `dev`, `staging`, and `production`.

---

# CI/CD & Verification

- **Docker:** Provide a full, reproducible development environment using Docker Compose.
- **Makefile:** Centralize common commands (`make setup`, `make test`, etc.).
- **Verification Scripts:** Create a `scripts/verify.sh` script to run all quality checks (static analysis, code style, tests).
- **GitHub Actions:** Automate verification on pull requests and pushes.

---

# AI Agent Rules

- ALWAYS detect and mask PII before generating code.
- NEVER output raw sensitive fields.
- ALWAYS enforce the layered architecture and security standards.
- NEVER generate insecure defaults or hardcode secrets.
- ALWAYS use Form Requests for validation and keep controllers thin.

---

# Supporting Files

- templates/controller.md
- templates/form-request.md
- templates/model.md
- reference/laravel-conventions.md
- reference/blade-patterns.md
- reference/docker-stack.md
- reference/testing.md
- reference/i18n.md
- reference/queues.md
- reference/routing.md
- reference/eloquent.md
- reference/livewire.md
- scripts/verify.sh
