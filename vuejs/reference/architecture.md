# Architecture Standards (Vue 3 Enterprise)

## Overview

Defines system-wide architecture principles for scalable Vue 3 applications.

---

# Layered Architecture

```
Presentation Layer (UI Components)
  ↓
Composable Layer (Hooks)
  ↓
Service Layer (Business Logic)
  ↓
Repository Layer (API Access)
  ↓
API Gateway
```

---

# Folder Structure

```
src/
  components/
  composables/
  services/
  repositories/
  stores/
  views/
  router/
  utils/
```

---

# Core Principles

- MUST separate UI from business logic
- MUST isolate API calls in repository layer
- MUST reuse logic via composables

---

# Dependency Rules

- UI → Composables → Services → Repositories
- MUST NOT bypass layers

---

# State Management

- MUST use Pinia
- MUST isolate domain stores
- MUST avoid global mutable state

---

# API Communication

- MUST use centralized API client
- MUST handle errors globally

---

# Real-Time Integration

- MUST go through realtime manager
- MUST NOT create ad-hoc sockets

---

# Scalability Rules

- MUST support micro-frontend extension
- MUST support modular feature architecture

---

# Performance Rules

- MUST use lazy loading
- MUST split routes by feature

---

# AI Agent Rules

- always enforce layered architecture
- never generate monolithic components
- always isolate business logic
