# GraphQL Standards

---

# Core Principles

GraphQL systems SHOULD:

- remain typed
- remain modular
- remain secure
- remain cache-aware
- remain observable

Applications MUST:

- validate responses
- validate authorization
- handle partial failures safely

---

# Architecture Standards

GraphQL integrations SHOULD separate:

```text
queries
mutations
subscriptions
models
cache
services
```

Avoid:

- inline GraphQL queries across widgets
- duplicated fragments

---

# Schema Standards

Schemas SHOULD:

- remain version-compatible
- remain documented
- avoid breaking changes unnecessarily

---

# Query Standards

Queries SHOULD:

- request only required fields
- avoid oversized payloads
- support pagination

Avoid over-fetching.

---

# Mutation Standards

Mutations SHOULD:

- remain idempotent when appropriate
- validate authorization
- support optimistic updates carefully

---

# Subscription Standards

Subscriptions SHOULD:

- support reconnect handling
- validate auth continuously
- support stale session cleanup

---

# Fragment Standards

Applications SHOULD:

- reuse fragments
- centralize common field definitions
- avoid duplicated entity mappings

---

# Cursor Pagination Standards

GraphQL pagination SHOULD:

- prefer cursor pagination
- support hasNextPage
- support endCursor

Example:

```json
{
  "pageInfo": {
    "hasNextPage": true,
    "endCursor": "abc123"
  }
}
```

---

# Cache Standards

GraphQL caches SHOULD:

- normalize entities
- support cache invalidation
- clear auth-sensitive data on logout
- support offline-safe behavior

---

# Optimistic Update Standards

Optimistic updates SHOULD:

- rollback safely on failure
- avoid duplicate entities
- preserve consistency

---

# Offline Standards

Offline GraphQL systems SHOULD:

- queue mutations
- replay safely after reconnect
- validate stale cache ownership

---

# Error Handling Standards

Applications SHOULD:

- handle GraphQL errors gracefully
- handle partial data safely
- support retry behavior intentionally

---

# Security Standards

GraphQL systems MUST:

- validate authorization
- validate query depth
- validate query complexity
- validate subscription access

Avoid:

- unrestricted nested queries
- exposing admin fields publicly

---

# Authentication Standards

GraphQL clients SHOULD:

- refresh auth safely
- clear stale sessions
- reinitialize subscriptions after refresh

---

# Realtime Standards

GraphQL subscriptions SHOULD:

- coordinate with websocket lifecycle
- support reconnect replay
- avoid duplicate event rendering

---

# Generated Model Standards

Applications SHOULD:

- use typed generated models
- avoid dynamic map-heavy parsing
- centralize schema generation

---

# Logging Standards

Applications SHOULD:

- log GraphQL failures
- avoid sensitive payload logging
- support correlation IDs

---

# Testing Standards

GraphQL systems SHOULD test:

- query parsing
- mutation rollback
- subscription reconnect
- cache invalidation
- auth expiration

---

# Performance Standards

GraphQL systems SHOULD:

- batch requests when appropriate
- minimize duplicated queries
- minimize oversized payloads

---

# Federation Standards

Large systems MAY support:

- GraphQL federation
- gateway routing
- schema composition

---

# AI Agent Rules

Generated GraphQL integrations MUST:

- support typed schemas
- support secure authorization
- support cursor pagination
- support cache normalization
- support reconnect-safe subscriptions
- support scalable GraphQL architecture
