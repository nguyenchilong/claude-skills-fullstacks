# SKILL.md

---
name: react-enterprise-standards
version: 1.1
context: fork
description: Enterprise React and React Native standards for architecture, coding, security, testing, realtime, GraphQL, offline-first, and more.
allowed-tools: Read Grep Glob Edit MultiEdit Bash
---

# React & React Native Enterprise Skill

Use this skill for enterprise-grade applications using React (Web) and React Native (Mobile). This skill covers TypeScript-first development, API-driven architecture, security, testing, and modern frontend practices.

---

# Core Principles

- **Modularity:** Build applications with domain-driven, feature-isolated modules.
- **API-Driven:** Centralize configuration, localization, and business rules via APIs.
- **Offline-First:** Support cache-first rendering and queued mutations.
- **Security by Design:** Implement security best practices from the start.
- **TypeScript First:** Use strict TypeScript to ensure type safety.

---

# Supported Stack

- **Frameworks:** React >= 18, React Native >= 0.76
- **Language:** TypeScript >= 5
- **Styling:** SCSS Modules, Styled Components
- **State Management:** Zustand, Redux Toolkit, TanStack Query
- **API:** Axios, GraphQL (Apollo/Request)
- **Forms:** React Hook Form with Zod for validation

---

# Security Standards

- **PII Handling:** Strictly adhere to PII masking and sanitization rules. Never log or expose raw PII. Use masking for sensitive data like emails and phone numbers.
- **Secure Storage:** For React Native, use `react-native-keychain` for sensitive data. For web, use secure, HttpOnly cookies. Avoid `localStorage` for sensitive data.
- **Input Validation:** Sanitize all user input and validate data on both the client and server.
- **CSRF Protection:** Implement CSRF token support for web applications.
- **Authentication:** Use secure JWT handling with robust token refresh logic.

## PII Types (STRICT CLASSIFICATION)

| Type | Examples |
|------|---------|
| Identity | full name, national ID, passport |
| Contact | email, phone number, address |
| Financial | credit card, bank account |
| Auth | passwords, tokens, JWT payload sensitive fields |
| Device | IP address, device fingerprint |

---

# Mobile CI/CD with Fastlane (React Native)

- **Automation:** Use Fastlane to automate builds, tests, and deployments for iOS and Android.
- **Structure:** Organize lanes for different tasks (e.g., `test`, `build`, `deploy`) in the `Fastfile`.
- **Integration:** Ensure Hermes build compatibility and run the JS bundle pre-build.
- **Security:** Manage secrets and API keys using environment variables and CI vaults.

### Fastlane Structure
```
fastlane/
  Appfile
  Fastfile
  lanes/
    ios.rb
    android.rb
```

---

# Professional Skill Enhancements

- **Observability:** Implement structured logging (JSON), distributed tracing (OpenTelemetry), and metrics (Prometheus).
- **API Governance:** Enforce API versioning (`/v1`, `/v2`) and use a contract-first design (OpenAPI/GraphQL).
- **Error Handling:** Use a unified error format and React Error Boundaries to handle crashes gracefully.
- **Feature Flags:** Use a feature flag system for runtime feature toggles and per-user rollouts.
- **Multi-Environment Strategy:** Maintain separate configurations for `dev`, `staging`, and `production`.

---

# Architecture and State Management

- **Layered Architecture:** Isolate concerns into UI (Components), Hooks, Services, and Repositories.
- **State Management:** Use TanStack Query for server state and Zustand/Redux Toolkit for client state.
- **Pagination:** Prefer cursor-based pagination for all list-based data fetching.

---

# AI Agent Rules

- ALWAYS detect and mask PII before generating code.
- NEVER output raw sensitive fields or store them in insecure storage.
- ALWAYS generate Fastlane lanes for React Native deployment automation.
- ALWAYS enforce the layered architecture and security standards.
- NEVER generate insecure defaults or hardcode secrets.

---

# Supporting Files

- reference/accessibility.md
- reference/api-config.md
- reference/architecture.md
- reference/graphql.md
- reference/i18n.md
- reference/offline-sync.md
- reference/performance.md
- reference/push-notification.md
- reference/react-conventions.md
- reference/react-native-conventions.md
- reference/realtime.md
- reference/security.md
- reference/testing.md
- scripts/build-release.sh
- scripts/generate-module.sh
- scripts/sync-i18n.sh
- scripts/verify.sh
- templates/component.tsx
- templates/dto.ts
- templates/form.tsx
- templates/graphql.ts
- templates/hook.ts
- templates/interceptor.ts
- templates/layout.tsx
- templates/modal.tsx
- templates/notification.tsx
- templates/provider.tsx
- templates/repository.ts
- templates/screen.tsx
- templates/service.ts
- templates/store.ts
- templates/table.tsx
- templates/theme.ts
- templates/websocket.ts
- fastlane/Fastfile
- fastlane/Appfile
