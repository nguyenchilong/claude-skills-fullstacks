# GraphQL Standards (Vue 3 Enterprise)

## Overview

Defines GraphQL integration rules for Vue 3 applications in enterprise architecture.

---

# Core Principles

- MUST use typed schema (codegen required)
- MUST centralize queries in service layer
- MUST NOT inline GraphQL queries inside components

---

# Architecture

```
Vue Components
  ↓
Composable Layer
  ↓
GraphQL Service Layer
  ↓
Apollo Client / GraphQL Client
  ↓
GraphQL Gateway
  ↓
Microservices
```

---

# Query Rules

- MUST use cursor-based pagination only
- MUST avoid over-fetching
- MUST define fragments for reusable fields

---

# Example

```ts
query GetUsers($cursor: String) {
  users(cursor: $cursor) {
    items {
      id
      name
    }
    nextCursor
    hasMore
  }
}
```

---

# Fragment Rules

```ts
fragment UserCore on User {
  id
  name
  email
}
```

---

# Error Handling

- MUST normalize GraphQL errors
- MUST map to unified API error format

---

# Rules

- NO inline queries in UI components
- MUST use generated types (GraphQL Codegen)
- MUST cache queries where possible

---

# AI Agent Rules

- always generate typed GraphQL layer
- enforce service abstraction layer
