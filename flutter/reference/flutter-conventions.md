# Flutter Conventions

---

# Core Principles

Flutter applications SHOULD:

- remain modular
- remain testable
- remain scalable
- remain API-driven
- remain platform-consistent
- remain reusable

Applications MUST:

- avoid duplicated logic
- avoid duplicated UI components
- avoid hardcoded business values
- avoid large stateful widgets
- avoid business logic inside UI widgets

---

# Flutter Version Standards

Recommended:

```text
Flutter >= 3.x
Dart >= 3.x
```

Applications SHOULD:

- use stable Flutter releases
- avoid outdated packages
- keep dependency versions pinned intentionally

---

# Package Structure Standards

Recommended structure:

```text
lib/
  app/
  core/
  features/
  shared/
  generated/
```

Feature modules SHOULD:

```text
features/
  auth/
    data/
    domain/
    presentation/
```

Avoid:

```text
huge global widget folders
massive utility folders
shared god-services
```

---

# Layer Standards

Applications SHOULD separate:

- presentation layer
- domain layer
- data layer

Rules:

- presentation handles rendering
- domain handles business rules
- data handles APIs/storage

---

# Widget Standards

Widgets SHOULD:

- remain focused
- remain reusable
- remain composable
- remain stateless when possible

Avoid:

- deeply nested widget files
- excessive widget rebuilds
- large build() methods

Recommended:

```text
one responsibility per widget
```

---

# Stateful Widget Standards

Use StatefulWidget ONLY when:

- local UI state exists
- animations require state
- lifecycle hooks are needed

Otherwise prefer:

```dart
StatelessWidget
```

---

# Build Method Standards

Build methods SHOULD:

- remain short
- delegate reusable sections
- avoid heavy computation

Avoid:

- API calls in build()
- business logic in build()
- expensive synchronous operations

---

# State Management Standards

State management SHOULD:

- remain predictable
- remain testable
- remain observable

Recommended:

- Riverpod
- Bloc/Cubit
- Provider
- ValueNotifier for small local state

Avoid:

- global mutable state
- uncontrolled singleton state

---

# Dependency Injection Standards

Applications SHOULD:

- use dependency injection
- avoid hidden dependencies
- support test mocking

Recommended:

- get_it
- Riverpod providers
- injectable

---

# Routing Standards

Routing SHOULD:

- remain centralized
- support guards/middleware
- support auth validation
- support deep links

Avoid:

- inline route duplication
- hardcoded route names across files

---

# Navigation Standards

Navigation SHOULD:

- support typed arguments
- support auth-aware redirects
- support route analytics

---

# Constants Standards

Repeated values MUST use:

- constants
- enums
- centralized config models

Examples:

- route names
- event names
- storage keys
- notification channels
- socket event names

Avoid repeated inline strings.

---

# API-Driven Config Standards

Business config SHOULD come from APIs.

Examples:

- feature flags
- layout config
- labels
- limits
- branding
- onboarding flows

Avoid hardcoding business behavior.

---

# Theme Standards

Themes SHOULD:

- remain centralized
- support dark mode
- support accessibility
- support design tokens

Avoid:

- inline colors
- inline typography duplication

---

# Component Standards

Reusable UI SHOULD exist for:

- buttons
- text fields
- dialogs
- loading states
- empty states
- cards
- list items
- pagination loaders

---

# Responsive Standards

Applications SHOULD support:

- mobile
- tablet
- desktop
- foldables
- web

Avoid fixed pixel assumptions.

---

# Accessibility Standards

Applications SHOULD:

- support semantic labels
- support screen readers
- support dynamic font scaling
- support keyboard navigation on desktop/web

---

# Animation Standards

Animations SHOULD:

- remain subtle
- remain performant
- avoid blocking UI rendering

Avoid excessive animation nesting.

---

# Localization Standards

Applications SHOULD:

- use API-driven i18n
- cache locale payloads
- support fallback locales

Avoid hardcoded user-facing text.

---

# Logging Standards

Logging SHOULD:

- remain structured
- avoid sensitive data
- support environments
- support correlation IDs when available

Avoid:

- debugPrint in production logic
- token logging
- PII logging

---

# Error Handling Standards

Applications SHOULD:

- map backend errors consistently
- support retry UX
- support offline UX
- avoid exposing internal exceptions to users

---

# Cursor Pagination Standards

Pagination SHOULD:

- prefer cursor pagination
- support incremental loading
- support pull-to-refresh
- support infinite scrolling

Avoid large OFFSET pagination.

---

# Network Standards

Network layers SHOULD:

- support retries carefully
- support interceptors
- support auth refresh
- support timeout handling

---

# Offline Standards

Offline systems SHOULD:

- cache minimal necessary data
- validate cache freshness
- support sync recovery

---

# Security Standards

Applications MUST:

- validate JWT expiration
- secure tokens locally
- avoid insecure storage
- avoid leaking secrets
- validate websocket auth

---

# Push Notification Standards

Push systems SHOULD:

- support token refresh
- support deep links
- support silent pushes
- support opt-in settings

---

# GraphQL Standards

GraphQL integrations SHOULD:

- support typed queries
- support cursor pagination
- support cache normalization

---

# Realtime Standards

Realtime systems SHOULD:

- support reconnect handling
- support heartbeat/ping
- support auth validation
- support offline recovery

---

# Microservice Standards

Client integrations SHOULD:

- isolate transport layers
- support retries
- support idempotency
- support tracing headers

---

# Testing Standards

Applications MUST support:

- unit tests
- widget tests
- integration tests
- repository tests
- realtime tests
- storage tests

---

# Documentation Standards

Public APIs SHOULD use:

```dart
/// Example doc comment.
```

Avoid undocumented complex flows.

---

# File Naming Standards

Use:

```text
snake_case.dart
```

Examples:

```text
user_profile_view.dart
login_view_model.dart
notification_service.dart
```

---

# Class Naming Standards

Use:

```text
PascalCase
```

---

# Variable Naming Standards

Use:

```text
camelCase
```

---

# Constant Naming Standards

Use:

```text
camelCase
```

or:

```text
SCREAMING_SNAKE_CASE
```

based on project convention.

---

# Environment Standards

Environment config SHOULD:

- use dotenv/config APIs
- support staging/production/dev
- avoid hardcoded secrets

---

# AI Agent Rules

Generated Flutter code MUST:

- remain modular
- remain reusable
- remain testable
- avoid hardcoded business values
- support API-driven config
- support API-driven i18n
- support secure local storage
- support realtime systems
- support scalable architecture
