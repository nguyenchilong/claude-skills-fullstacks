# Microservices Integration (Vue 3 Frontend)

## Overview

This document defines how Vue frontend integrates with backend microservices architecture.

Supports:

- REST APIs
- GraphQL Federation
- gRPC Gateway
- NATS / Event-driven systems

---

# Core Principles

- Frontend MUST NOT directly couple with individual microservices
- ALL communication MUST go through API Gateway
- SERVICE boundaries MUST be abstracted via repository layer

---

# Architecture

```
Vue App
  ↓
API Client Layer
  ↓
API Gateway
  ↓
Microservices Cluster
    ├── User Service
    ├── Order Service
    ├── Payment Service
    └── Notification Service
```

---

# API Gateway Rules

- MUST be single entry point
- MUST handle authentication
- MUST handle rate limiting
- MUST aggregate microservice responses

---

# Communication Patterns

## REST

- Default communication method
- MUST use cursor pagination

## gRPC (via gateway)

- Used for internal high-performance services
- MUST NOT be directly exposed to frontend

## Event-driven (NATS)

- Used for async updates
- Frontend receives via WebSocket bridge

---

# Event Flow

```
Microservice → Event Bus → Realtime Gateway → Vue Client
```

---

# Error Handling

- MUST normalize all backend errors
- MUST use unified error schema

```ts
interface ApiError {
  code: string;
  message: string;
  details?: any;
}
```

---

# Rules

- MUST NOT call microservices directly
- MUST centralize API calls in service layer
- MUST handle partial failure gracefully

---

# AI Agent Rules

- always generate gateway-based architecture
- never expose internal microservice endpoints
