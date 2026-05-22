# Testing Standards

## Scope

This document defines enterprise testing standards for React + React Native applications.

---

# Core Principles

Applications MUST:

- ensure correctness of business logic
- ensure UI reliability
- ensure API contract safety
- ensure realtime behavior correctness
- ensure offline behavior correctness

---

# Testing Pyramid

Applications SHOULD follow:

1. Unit Tests
2. Integration Tests
3. E2E Tests

---

# Unit Testing Standards

Unit tests SHOULD:

- test pure functions
- test hooks in isolation
- test reducers/stores

Tools:

- Jest
- Vitest

---

# Hook Testing

Hooks MUST:

- be tested with renderHook
- mock external dependencies

---

# Component Testing

Components SHOULD:

- use React Testing Library
- test user behavior not implementation

---

# API Testing

API layers SHOULD:

- mock HTTP clients
- validate request/response contracts

---

# Mocking Standards

Mocks SHOULD:

- be minimal
- be reusable
- avoid over-mocking internal logic

---

# Test Data Standards

Test data SHOULD:

- be centralized
- be deterministic
- avoid real production data

---

# Snapshot Testing

Snapshot tests SHOULD:

- be used sparingly
- avoid fragile UI snapshots

---

# E2E Testing Standards

E2E tests SHOULD:

- validate critical user journeys
- validate authentication flows
- validate checkout flows
- validate realtime flows

Tools:

- Cypress (Web)
- Playwright
- Detox (Mobile)

---

# Realtime Testing

Realtime systems MUST:

- simulate connection lifecycle
- test reconnect behavior
- test event ordering

---

# Offline Testing

Offline systems SHOULD:

- simulate network loss
- validate queued actions
- validate sync recovery

---

# Coverage Standards

Projects SHOULD:

- enforce minimum coverage threshold
- track uncovered critical paths

---

# CI Testing Standards

CI pipelines SHOULD:

- run unit tests
- run integration tests
- run lint checks
- run type checks

---

# Performance Testing

Applications SHOULD:

- test rendering performance
- test API latency behavior

---

# Accessibility Testing

Applications SHOULD:

- test screen reader compatibility
- test keyboard navigation

---

# AI Agent Rules

Generated test code MUST:

- avoid brittle assertions
- focus on behavior
- avoid implementation coupling
