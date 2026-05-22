# Security Standards

## Scope

This document defines enterprise security standards for React + React Native applications.

---

# Core Security Principles

Applications MUST:

- never expose secrets in frontend
- validate all external input
- sanitize all user-generated content
- enforce backend authorization

---

# Authentication Security

Applications SHOULD:

- use short-lived access tokens
- use refresh token rotation
- support multi-device revocation

Avoid storing JWT in insecure storage.

---

# Authorization

Frontend MUST NOT:

- enforce security rules alone
- rely on UI-based protection

Backend is always the source of truth.

---

# Token Storage

Secure storage SHOULD use:

- Keychain (iOS)
- EncryptedSharedPreferences (Android)
- SecureStore (Expo)

---

# CSRF Protection

Web applications SHOULD:

- use CSRF tokens for state-changing requests
- inject CSRF headers via API client interceptor

---

# Input Validation

All inputs MUST:

- be validated client-side
- be validated server-side
- be schema-based (Zod/Yup/etc)

---

# XSS Prevention

Applications MUST:

- avoid dangerouslySetInnerHTML unless sanitized
- sanitize HTML content
- escape dynamic rendering output

---

# API Security

API clients SHOULD:

- centralize auth headers
- centralize retry logic
- detect unauthorized responses globally

---

# Rate Limiting

Applications SHOULD:

- handle 429 responses
- implement retry-backoff
- show user-friendly error states

---

# Secure Logging

Applications MUST:

- never log passwords
- never log tokens
- never log sensitive payloads

---

# Deep Link Security

Mobile applications MUST:

- validate deep links
- prevent open-redirect vulnerabilities

---

# External URL Security

Applications MUST:

- validate external URLs
- prevent malicious redirects

---

# Content Security Policy (Web)

Web apps SHOULD:

- define CSP headers
- restrict script sources
- avoid unsafe-inline

---

# Dependency Security

Applications SHOULD:

- regularly audit dependencies
- remove unused packages
- avoid vulnerable libraries

---

# Secrets Management

Frontend MUST NOT:

- store API secrets
- store private keys

---

# Mobile Security

Mobile apps SHOULD:

- detect rooted/jailbroken devices (optional)
- encrypt local storage
- protect runtime memory leaks

---

# Session Security

Applications SHOULD:

- support session expiration
- invalidate sessions on logout
- support token revocation

---

# AI Security Considerations

If AI features exist:

- sanitize prompts
- avoid prompt injection
- validate AI outputs
- restrict sensitive data exposure

---

# AI Agent Rules

Generated code MUST:

- never expose sensitive config
- never bypass auth logic
- always validate external input
