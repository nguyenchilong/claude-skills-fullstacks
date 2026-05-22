# SKILL.md

---
name: vue-enterprise-standards
version: 1.1
context: fork
description: Enterprise Vue 3 standards for AI-assisted frontend generation, covering TypeScript, SCSS, Composition API, API-driven configuration, i18n, cursor pagination, and micro-frontend architecture.
allowed-tools: Read Grep Glob Edit MultiEdit Bash
---

# Vue Enterprise Standards Skill

Use this skill for enterprise-grade applications using Vue 3. This skill covers TypeScript-first development, API-driven architecture, security, testing, and modern frontend practices.

---

# Core Principles

- **TypeScript First & Composition API Only:** Use strict TypeScript and the Composition API.
- **API-Driven:** Centralize configuration, localization, and business rules via APIs.
- **Layered Architecture:** Enforce a strict separation of concerns (UI → Composables → Services → Repositories).
- **Security by Design:** Implement security best practices from the start.
- **Automation:** Use scripts for deterministic and repeatable tasks.

---

# Supported Stack

- **Framework:** Vue 3, TypeScript (strict mode)
- **Styling:** SCSS
- **State Management:** Pinia
- **API Clients:** Axios, GraphQL
- **Testing:** Vitest, Playwright, Vue Test Utils

---

# Security Standards

- **PII Handling:** Strictly adhere to PII masking and sanitization rules. Never log or expose raw PII in the frontend.
- **Secure Storage:** Store JWTs securely, preferably in HttpOnly cookies. Avoid `localStorage` for sensitive data.
- **Input Validation:** Sanitize all user inputs and validate data on both the client and server.
- **CSRF Protection:** Implement CSRF token support for applications using cookies.
- **API Interceptors:** Use an Axios interceptor to inject authentication tokens and other security headers.

## PII Types (STRICT CLASSIFICATION)

| Type | Examples |
|------|---------|
| Identity | full name, national ID, passport |
| Contact | email, phone number, address |
| Financial | credit card, bank account |
| Auth | passwords, tokens, JWT payload sensitive fields |
| Device | IP address, device fingerprint |

---

# Professional Skill Enhancements

- **Observability:** Implement structured logging (JSON), distributed tracing (OpenTelemetry), and metrics (Prometheus).
- **API Governance:** Enforce API versioning (`/v1`, `/v2`) and use a contract-first design (OpenAPI/GraphQL).
- **Error Handling:** Use a unified error format and avoid exposing raw stack traces.
- **Feature Flags:** Use a feature flag system for runtime feature toggles and per-user rollouts.
- **Multi-Environment Strategy:** Maintain separate configurations for `dev`, `staging`, and `production`.

---

# Architecture and State Management

- **Layering:** UI Layer → Composables → Service Layer → Repository Layer.
- **State Management:** Use Pinia to isolate stores by domain. Separate server state from UI state.
- **Pagination:** Prefer cursor-based pagination for all list-based data fetching.

---

# Scripting and Automation

Use scripts to automate common development tasks like project initialization, module generation, API and i18n synchronization, building, and verification. All scripts should be CI-safe and support a `--help` flag.

---

# AI Agent Rules

- ALWAYS detect and mask PII before generating code.
- NEVER output raw sensitive fields or store them in insecure storage.
- ALWAYS enforce the layered architecture and security standards.
- NEVER generate insecure defaults or hardcode business logic.
- ALWAYS use composables for reusable logic and services for API calls.

---

# Supporting Files

- reference/architecture.md
- reference/app-config.md
- reference/i18n-api.md
- reference/cursor-pagination.md
- reference/security-model.md
- reference/realtime-architecture.md
- reference/microservices-integration.md
- reference/local-storage-security.md
- reference/testing-standards.md
- reference/performance-standards.md
- reference/graphql-standards.md
- reference/push-notification.md
- reference/accessibility.md
- reference/theme-system.md
- scripts/init-project.sh
- scripts/generate-module.sh
- scripts/sync-api.sh
- scripts/sync-i18n.sh
- scripts/build.sh
- scripts/release.sh
- scripts/verify.sh
- scripts/deps-audit.sh
- scripts/format.sh
- scripts/docker-start.sh
