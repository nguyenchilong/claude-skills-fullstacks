# React Conventions

## Scope

This document defines enterprise React frontend conventions for:

- React >= 18
- TypeScript >= 5
- SCSS-based styling
- Enterprise web applications
- Modular scalable systems
- Realtime-enabled applications

---

# Core Principles

Applications MUST:

- remain TypeScript-first
- remain accessibility-ready
- remain localization-ready
- remain modular
- remain scalable
- remain testable
- remain observable
- avoid hardcoded reusable values

---

# Recommended Structure

```text
src/
  app/
  assets/
  components/
  config/
  constants/
  enums/
  hooks/
  i18n/
  layouts/
  modules/
  providers/
  repositories/
  routes/
  services/
  stores/
  styles/
  types/
  utils/
```

---

# Feature Module Standards

Modules SHOULD:

- isolate business domains
- isolate components
- isolate routes
- isolate hooks
- isolate services
- isolate stores

Recommended:

```text
modules/
  users/
    components/
    hooks/
    repositories/
    routes/
    services/
    stores/
    types/
```

---

# File Naming Standards

Use PascalCase for:

- components
- layouts
- pages

Examples:

```text
UserProfileCard.tsx
DashboardLayout.tsx
BillingPage.tsx
```

Use camelCase for:

- hooks
- helpers
- utilities

Examples:

```text
useAuth.ts
formatCurrency.ts
```

---

# Component Standards

Components SHOULD:

- remain presentation-focused
- avoid transport logic
- avoid heavy business logic
- support accessibility
- support localization
- support responsive rendering

Avoid:

```tsx
fetch('/api/users')
```

inside UI components.

---

# Hook Standards

Hooks SHOULD:

- remain reusable
- remain domain-oriented
- isolate side effects
- cleanup subscriptions properly

Example:

```ts
export function useUsers(): UseUsersResponse {
  // implementation
}
```

---

# State Management Standards

Applications SHOULD:

- use React Query for server state
- use Zustand/Redux for client state
- avoid duplicating server cache

---

# Query Standards

Query keys MUST:

- remain centralized
- remain typed
- remain reusable

Example:

```ts
export const QueryKeys = {
  Users: 'Users',
  Notifications: 'Notifications',
} as const;
```

---

# Cursor Pagination Standards

Applications SHOULD:

- prefer cursor pagination
- avoid offset pagination for large datasets
- support infinite scrolling

Example response:

```json
{
  "items": [],
  "nextCursor": "abc123",
  "hasMore": true
}
```

---

# API Standards

Applications SHOULD:

- centralize HTTP clients
- centralize interceptors
- centralize auth refresh
- centralize retry logic

---

# Axios Standards

Applications SHOULD:

- centralize axios instances
- centralize JWT injection
- centralize CSRF handling
- centralize request tracing

---

# Security Standards

Applications MUST:

- validate JWT expiration
- avoid exposing secrets
- sanitize HTML rendering
- validate external URLs
- support CSP policies

---

# SCSS Standards

Applications MUST:

- use SCSS instead of plain CSS
- centralize variables
- centralize spacing
- centralize typography
- centralize colors

Structure:

```text
styles/
  abstracts/
  base/
  components/
  layouts/
  pages/
  themes/
```

---

# Theme Standards

Themes SHOULD:

- support dark mode
- support runtime switching
- support tenant-level branding

---

# i18n Standards

Localization MUST:

- come from API JSON
- support lazy loading
- support runtime updates
- avoid hardcoded user-facing text

Translation keys MUST use CamelCase.

Example:

```json
{
  "UserProfileTitle": "Profile"
}
```

---

# Accessibility Standards

Applications MUST:

- support keyboard navigation
- support semantic HTML
- support screen readers
- support dynamic font scaling
- support sufficient contrast

---

# Realtime Standards

Applications SHOULD support:

- Socket.IO
- WebSocket
- SSE
- reconnect-safe subscriptions
- auth refresh handling

---

# Form Standards

Forms SHOULD:

- use React Hook Form
- support schema validation
- support localized errors

Recommended:

- Zod
- Yup

---

# Validation Standards

Validation MUST:

- happen client-side
- happen server-side
- support localization

---

# Offline Standards

Applications SHOULD:

- support cache-first rendering
- support optimistic updates
- support stale synchronization

---

# Local Storage Standards

Applications MUST:

- encrypt sensitive data
- clear auth data on logout
- hash reusable cache keys

Avoid storing JWT in insecure localStorage.

---

# Performance Standards

Applications SHOULD:

- lazy-load routes
- virtualize large lists
- debounce expensive updates
- optimize bundle size
- minimize unnecessary rerenders

---

# Testing Standards

Applications SHOULD test:

- hooks
- components
- forms
- repositories
- realtime flows
- auth flows
- pagination flows

Recommended:

- Vitest
- Jest
- React Testing Library
- Cypress
- Playwright

---

# Error Handling Standards

Applications SHOULD:

- centralize error handling
- support graceful fallbacks
- support retry handling
- support error boundaries

---

# Logging Standards

Applications SHOULD:

- support structured logging
- support correlation IDs
- avoid sensitive payload logging

---

# Analytics Standards

Analytics SHOULD:

- support consent management
- avoid sensitive data exposure
- support event versioning

---

# Documentation Standards

Projects SHOULD:

- document architecture
- document feature modules
- document API contracts
- document deployment flows

---

# AI Agent Rules

Generated code MUST:

- remain TypeScript-first
- remain SCSS-based
- remain modular
- remain testable
- remain localization-ready
- remain accessibility-ready
- avoid hardcoded reusable values
- support cursor pagination
- support API-driven configuration
