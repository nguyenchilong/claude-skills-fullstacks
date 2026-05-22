# Offline Sync Standards

## Scope

This document defines offline-first synchronization standards for React and React Native applications.

---

# Core Principles

Applications MUST:

- function without network
- queue mutations locally
- sync automatically when online
- prevent data loss

---

# Offline Storage

Offline data SHOULD:

- be encrypted
- be structured
- be versioned

Recommended:

- IndexedDB (Web)
- AsyncStorage / SecureStore (Mobile)

---

# Sync Strategy

Sync SHOULD:

1. queue local changes
2. retry on reconnect
3. resolve conflicts
4. persist final state

---

# Conflict Resolution

Systems SHOULD support:

- last-write-wins (default)
- server-authoritative resolution
- merge strategies for lists

---

# Queue System

Offline actions MUST:

- be stored in queue
- include retry metadata
- support idempotency keys

---

# Retry Strategy

Systems SHOULD:

- use exponential backoff
- limit retry attempts
- mark failed jobs for review

---

# Data Consistency

Systems SHOULD:

- validate server state after sync
- reconcile differences safely

---

# Cursor Pagination Offline Support

Offline systems SHOULD:

- store last cursor
- resume pagination from last state

---

# Network Detection

Applications SHOULD:

- detect online/offline state
- pause sync when offline

---

# Background Sync

Mobile apps SHOULD:

- sync in background when possible
- respect OS constraints

---

# Security

Offline data MUST:

- be encrypted at rest
- be cleared on logout

---

# Error Handling

Offline sync MUST:

- handle partial failures
- retry safely
- avoid duplicate operations

---

# Observability

Systems SHOULD:

- track sync status
- log failed operations

---

# AI Agent Rules

Generated code MUST:

- never lose offline data
- always implement idempotent operations
- avoid unsafe overwrites
