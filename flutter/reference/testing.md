# Testing Standards

---

# Core Principles

Applications MUST:

- remain testable
- remain deterministic
- remain reproducible
- remain isolated

Tests SHOULD:

- validate business behavior
- validate failure handling
- validate edge cases
- avoid hidden dependencies

---

# Testing Layers

Applications SHOULD support:

- unit tests
- widget tests
- integration tests
- repository tests
- realtime tests
- security tests

---

# Unit Testing Standards

Unit tests SHOULD:

- isolate logic
- mock external dependencies
- remain fast
- remain deterministic

Avoid:

- network calls in unit tests
- filesystem dependencies when avoidable

---

# Widget Testing Standards

Widget tests SHOULD:

- validate rendering
- validate interactions
- validate state transitions
- validate accessibility behavior

---

# Integration Testing Standards

Integration tests SHOULD:

- validate full workflows
- validate auth flows
- validate navigation flows
- validate API interactions

---

# Repository Testing Standards

Repository tests SHOULD:

- validate caching behavior
- validate retry handling
- validate cursor pagination
- validate offline fallback

---

# Realtime Testing Standards

Realtime tests SHOULD validate:

- reconnect behavior
- auth expiration
- duplicate events
- offline queue replay
- malformed payload rejection

---

# Security Testing Standards

Security tests SHOULD validate:

- token expiration
- secure logout
- stale session handling
- invalid auth handling

---

# Localization Testing Standards

Localization tests SHOULD:

- validate fallback locales
- validate missing keys
- validate API-driven translations

---

# Cursor Pagination Testing Standards

Pagination tests SHOULD validate:

- nextCursor handling
- hasMore handling
- duplicate prevention
- empty page handling

---

# Offline Testing Standards

Offline tests SHOULD validate:

- cache fallback
- reconnect recovery
- sync replay
- stale cache invalidation

---

# Push Notification Testing Standards

Push tests SHOULD validate:

- token refresh
- notification routing
- deep link handling
- background handling

---

# GraphQL Testing Standards

GraphQL tests SHOULD validate:

- query typing
- mutation behavior
- cache updates
- subscription reconnects

---

# Golden Testing Standards

Golden tests MAY validate:

- visual consistency
- component rendering
- theme correctness

---

# Performance Testing Standards

Performance tests SHOULD validate:

- large lists
- realtime rendering
- startup performance
- memory usage

---

# Error Handling Testing Standards

Tests SHOULD validate:

- API failures
- malformed payloads
- timeout handling
- retry handling

---

# Mocking Standards

Mocks SHOULD:

- remain minimal
- remain deterministic
- avoid unnecessary complexity

---

# Test Data Standards

Test data SHOULD:

- remain isolated
- remain reproducible
- avoid production secrets

---

# Environment Standards

Testing environments SHOULD:

- remain isolated
- avoid production dependencies
- support CI execution

---

# CI Standards

CI pipelines SHOULD run:

- static analysis
- formatting validation
- unit tests
- widget tests
- integration tests when appropriate

---

# Coverage Standards

Applications SHOULD:

- enforce coverage thresholds
- validate critical-path coverage
- avoid meaningless coverage inflation

---

# Regression Testing Standards

Regression tests SHOULD:

- cover historical bugs
- validate fixes permanently
- prevent repeated incidents

---

# AI Agent Rules

Generated tests MUST:

- remain deterministic
- avoid flaky behavior
- support CI execution
- validate edge cases
- validate security-sensitive flows
- validate realtime and offline behavior
