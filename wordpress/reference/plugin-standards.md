# WordPress Plugin Standards

## Purpose

Defines enterprise architecture rules for WordPress plugins.

---

# Plugin Architecture

Plugins SHOULD:
- isolate domain logic
- remain modular
- remain reusable
- avoid tight coupling with themes

---

# Recommended Structure

```text
plugin/
  assets/
  includes/
  src/
  templates/
  tests/
  languages/
  vendor/
  plugin.php
```

---

# Namespace Standards

All plugin classes SHOULD use namespaces.

Example:

```php
namespace Company\Plugin\Services;
```

---

# Hook Registration Standards

Hooks SHOULD:
- remain centralized
- remain explicit
- avoid hidden auto-registration patterns

---

# Service Layer Standards

Business logic SHOULD:
- remain outside hooks
- remain outside controllers
- remain outside template rendering

---

# REST API Standards

REST endpoints MUST:
- validate permissions
- validate payloads
- sanitize data
- escape responses where applicable

---

# Database Standards

Plugins MUST:
- document schema changes
- support migrations
- avoid destructive DB operations by default

---

# Settings Standards

Settings MUST:
- validate values
- sanitize values
- avoid unsafe defaults

---

# Cache Standards

Plugins SHOULD:
- support object caching
- support transient invalidation
- avoid stale cache states

---

# Logging Standards

Plugins MUST NOT:
- log passwords
- log JWTs/tokens
- log PII
- log payment details

---

# Security Standards

Plugins MUST:
- validate capabilities
- validate nonces
- use prepared SQL
- restrict admin-only functionality

---

# PHPUnit Standards

Plugins SHOULD:
- test business logic
- test REST endpoints
- test integrations

---

# AI Agent Rules

Generated plugins MUST:
- remain namespaced
- remain testable
- remain secure
- remain modular
- remain reusable

---

# FINAL RULE

Plugins are application modules and MUST remain maintainable long-term.
