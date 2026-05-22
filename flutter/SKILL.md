# SKILL.md

---
name: flutter-enterprise-standards
version: 1.1
context: fork
description: Enterprise Flutter standards for debugging, testing, code style, cursor pagination, API-driven configuration and i18n, local storage security, real-time systems, microservices, GraphQL, push notifications, and reusable architecture.
allowed-tools: Read Grep Glob Edit MultiEdit Bash
---

# Flutter Enterprise Standards Skill

Use this skill whenever working on Flutter applications for mobile, web, or desktop.

This skill applies to:
- Mobile apps (iOS/Android)
- Web apps
- Desktop apps
- Internal tools and admin portals
- Real-time clients
- App shells with API-driven config

---

# Core Principles

- Follow a layered architecture (UI, Domain, Data).
- Keep widgets lean and business logic out of the UI.
- Prefer unidirectional data flow and a single source of truth.
- Validate all external input and sanitize all output.
- Use API-driven configuration and i18n for user-facing text.
- Keep code testable, secure, and modular.

---

# Supported Stack

- Flutter >= 3.x, Dart >= 3.x
- State Management: Provider, Riverpod, Bloc
- Backend Integration: REST/GraphQL, WebSocket/SSE, gRPC/NATS
- Storage: `flutter_secure_storage`, encrypted local storage
- CI/CD: Fastlane, GitHub Actions, GitLab CI

---

# Architecture and Project Structure

Use a feature-based project structure with clear separation of layers:
```text
lib/
  app/
  core/
  features/
    {feature_name}/
      data/
      domain/
      presentation/ (views, viewmodels)
  shared/
  main.dart
```
- **UI Layer:** Renders state and forwards user actions.
- **Domain Layer:** Contains business logic and entities.
- **Data Layer:** Manages data from local and remote sources.

---

# Security Standards

- **PII Handling:** Strictly adhere to PII masking and sanitization rules. Never log or expose raw PII. Use masking for sensitive data like emails, phone numbers, and financial information.
- **Secure Storage:** Use `flutter_secure_storage` for all sensitive data like tokens, keys, and credentials.
- **Input/Output:** Validate all server responses and user inputs. Sanitize data before displaying it.
- **Authentication:** Use secure JWT handling with token expiration and refresh flows.
- **Transport Security:** Use HTTPS/WSS for all network communication.

## PII Types (STRICT CLASSIFICATION)

| Type | Examples |
|------|---------|
| Identity | full name, national ID, passport |
| Contact | email, phone number, address |
| Financial | credit card, bank account |
| Auth | passwords, tokens, JWT payload sensitive fields |
| Device | IP address, device fingerprint |

---

# Mobile CI/CD with Fastlane

- **Automation:** Use Fastlane to automate builds, tests, and deployments for iOS and Android.
- **Structure:** Organize lanes for different tasks (e.g., `test`, `build`, `deploy`) in the `Fastfile`.
- **Integration:** Run `flutter build` before Fastlane to prepare the app bundle.
- **Security:** Manage secrets and API keys using environment variables and CI vaults, not in the `Fastfile`.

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
- **Error Handling:** Use a unified error format and avoid exposing raw stack traces.
- **Feature Flags:** Use a feature flag system for runtime feature toggles and per-user rollouts.
- **Multi-Environment Strategy:** Maintain separate configurations for `dev`, `staging`, and `production`.

---

# AI Agent Rules

- ALWAYS detect and mask PII before generating code.
- NEVER output raw sensitive fields or store them in insecure storage.
- ALWAYS generate Fastlane lanes for mobile deployment automation.
- NEVER generate manual store upload steps.
- ALWAYS enforce the layered architecture and security standards.
- NEVER generate insecure defaults or hardcode secrets.

---

# Supporting Files

- reference/flutter-conventions.md
- reference/api-config.md
- reference/local-storage-security.md
- reference/realtime.md
- reference/security.md
- reference/testing.md
- reference/push-notification.md
- reference/graphql.md
- templates/view.dart
- templates/viewmodel.dart
- templates/repository.dart
- templates/service.dart
- templates/widget.dart
- templates/interceptor.dart
- scripts/verify.sh
- fastlane/Fastfile
- fastlane/Appfile
