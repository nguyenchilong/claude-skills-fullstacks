# Security Model (Enterprise Vue 3)

## Overview

This document defines the security architecture for Vue 3 applications using API-driven, enterprise-grade patterns.

---

# Core Principles

- NEVER trust frontend validation alone
- ALL sensitive operations MUST be verified on backend
- ALL requests MUST pass through centralized API client
- NO secrets stored in frontend code

---

# Authentication

## JWT Handling

- JWT MUST be stored in secure storage (HttpOnly cookie preferred)
- Frontend MUST NOT directly manipulate token payload

---

# API Security Layer

All requests MUST go through interceptor layer:

```ts
api.interceptors.request.use((config) => {
  config.headers['X-Client-Version'] = APP_VERSION;
  return config;
});
```

---

# CSRF Protection

- CSRF token MUST be provided by backend
- MUST be attached to every mutating request

---

# Input Validation

- ALL inputs MUST be validated before sending request
- MUST use schema validation (zod or equivalent)

---

# Storage Security

## Local Storage Rules

- NEVER store raw passwords
- MUST encrypt sensitive values
- MUST hash identifiers where applicable

```ts
function secureStore(key: string, value: unknown) {
  const encoded = btoa(JSON.stringify(value));
  localStorage.setItem(key, encoded);
}
```

---

# Role-Based Access Control (RBAC)

- MUST be enforced on backend
- Frontend only handles UI visibility

---

# API Protection Rules

- MUST use rate limiting
- MUST use request signing for sensitive endpoints

---

# AI Agent Rules

- NEVER generate insecure direct API calls
- ALWAYS enforce interceptor usage
- NEVER expose secrets in UI code
