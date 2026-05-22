# Architecture Standards

## Scope

This document defines enterprise architecture standards for React and React Native systems.

---

# Core Principles

Applications MUST:

- remain modular
- remain scalable
- remain testable
- remain maintainable
- remain API-driven

---

# Layered Architecture

Applications SHOULD follow:

1. Presentation Layer (UI)
2. Domain Layer (business logic)
3. Data Layer (API / storage)

---

# Feature-Based Structure

Applications SHOULD:

- organize code by domain
- avoid type-based folder grouping

Example:

```
modules/
  auth/
  users/
  payments/
```

---

# Dependency Direction

Dependencies MUST flow:

UI → Domain → Data

NOT reverse.

---

# State Architecture

Applications SHOULD:

- separate server state and client state
- use React Query for server state
- use Zustand/Redux for client state

---

# API Layer

API layer MUST:

- be centralized
- be reusable
- support interceptors
- support retry logic

---

# Service Layer

Services SHOULD:

- contain business logic
- avoid UI coupling
- be reusable across modules

---

# Repository Layer

Repositories SHOULD:

- abstract API calls
- abstract caching
- provide typed interfaces

---

# Configuration Architecture

Applications MUST:

- use API-driven config
- avoid hardcoded values
- support runtime updates

---

# Realtime Architecture

Applications SHOULD:

- centralize socket connections
- isolate event handlers
- support reconnect logic

---

# Offline Architecture

Applications SHOULD:

- queue actions locally
- sync on reconnect
- resolve conflicts safely

---

# Authentication Architecture

Applications SHOULD:

- centralize auth provider
- handle token refresh globally

---

# Error Handling Architecture

Applications SHOULD:

- use global error boundary
- centralize API error handling

---

# Routing Architecture

Applications SHOULD:

- use centralized route definitions
- support lazy loading

---

# Multi-Tenancy Architecture

Applications SHOULD:

- isolate tenant config
- isolate tenant data
- support tenant-specific branding

---

# Performance Architecture

Applications SHOULD:

- optimize rendering pipeline
- minimize global state usage

---

# Security Architecture

Applications MUST:

- enforce backend authorization
- never trust frontend state

---

# Testing Architecture

Applications SHOULD:

- separate unit/integration/E2E tests
- test at module boundaries

---

# Observability Architecture

Applications SHOULD:

- include logging layer
- include tracing IDs
- support monitoring tools

---

# AI Agent Rules

Generated architecture MUST:

- remain modular
- avoid tight coupling
- support scaling patterns
