# Push Notification Standards (Vue 3 + Multi-Platform)

## Overview

Defines push notification architecture for web, mobile, and hybrid applications.

Supports:

- Web Push API
- Firebase Cloud Messaging (FCM)
- SSE-based fallback

---

# Architecture

```
Backend Notification Service
  ↓
Push Gateway
  ↓
Platform Providers
  ├── FCM (Mobile)
  ├── Web Push
  └── SSE Fallback
  ↓
Vue Client
```

---

# Core Principles

- MUST centralize notification logic in backend
- MUST NOT send push directly from frontend
- MUST support multi-channel delivery

---

# Notification Types

- system alerts
- user messages
- transactional updates
- marketing notifications

---

# Payload Schema

```ts
interface NotificationPayload {
  id: string;
  type: 'system' | 'message' | 'transaction' | 'marketing';
  title: string;
  body: string;
  data?: Record<string, any>;
  timestamp: number;
}
```

---

# Rules

- MUST support retry mechanism
- MUST support offline queue
- MUST deduplicate notifications

---

# Frontend Handling

- MUST register service worker for web push
- MUST subscribe via centralized service
- MUST store notification state in Pinia

---

# Security Rules

- MUST validate payload signature
- MUST reject unknown notification types

---

# Performance Rules

- MUST batch notification updates
- MUST throttle UI rendering for high frequency messages

---

# AI Agent Rules

- always use centralized notification service
- never bypass backend push gateway
