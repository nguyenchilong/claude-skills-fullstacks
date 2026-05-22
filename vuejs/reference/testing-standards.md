# Testing Standards (Vue 3 Enterprise)

## Overview

Defines testing strategy for scalable Vue 3 applications using TypeScript and API-driven architecture.

---

# Testing Layers

## Unit Tests

- Composables
- Utilities
- Store logic (Pinia)

## Component Tests

- Vue components
- UI rendering logic

## E2E Tests

- Full user flows
- Critical business paths

---

# Tools

- Vitest (unit + component)
- Vue Test Utils
- Playwright (E2E)

---

# Rules

- MUST mock API layer
- MUST isolate composables
- MUST avoid testing implementation details

---

# API Mocking

```ts
export const mockApi = {
  get: vi.fn(),
  post: vi.fn(),
};
```

---

# Test Structure

```
/tests
  /unit
  /components
  /e2e
```

---

# Best Practices

- Tests MUST be deterministic
- Tests MUST NOT depend on external APIs
- Tests MUST clean state after execution

---

# AI Agent Rules

- always generate test coverage for new modules
- enforce separation of test layers
