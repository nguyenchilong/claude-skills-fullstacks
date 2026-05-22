# GraphQL Standards

## Scope

This document defines enterprise GraphQL standards for React + React Native applications.

---

# Core Principles

Applications SHOULD:

- centralize GraphQL queries
- enforce schema consistency
- support typed queries
- support caching strategies

---

# Query Standards

Queries SHOULD:

- remain modular
- remain reusable
- avoid inline query duplication

---

# Mutation Standards

Mutations SHOULD:

- remain explicit
- support optimistic updates
- validate input schemas

---

# Subscription Standards

Subscriptions SHOULD:

- support realtime updates
- support reconnect handling
- support auth validation

---

# Apollo Standards (if used)

Applications SHOULD:

- centralize Apollo client
- configure cache policies
- handle errors globally

---

# Cache Standards

GraphQL cache SHOULD:

- normalize entities
- support invalidation strategies
- avoid stale inconsistencies

---

# Pagination Standards

GraphQL MUST:

- prefer cursor-based pagination
- avoid offset pagination

Example:

```graphql
query Users($cursor: String) {
  users(after: $cursor, first: 20) {
    edges {
      node {
        id
      }
    }
    pageInfo {
      endCursor
      hasNextPage
    }
  }
}
```

---

# Error Handling

GraphQL errors SHOULD:

- be normalized
- be user-friendly
- avoid exposing internal stack traces

---

# Security Standards

GraphQL MUST:

- validate queries server-side
- limit query depth
- prevent introspection in production (optional)

---

# Performance Standards

GraphQL SHOULD:

- avoid overfetching
- batch requests when possible
- use persisted queries for production

---

# Testing Standards

GraphQL SHOULD:

- mock schema responses
- test query contracts
- test mutations and side effects

---

# AI Agent Rules

Generated GraphQL code MUST:

- avoid duplicating queries
- use centralized schema definitions
- enforce type safety
