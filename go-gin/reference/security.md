# Security Standards

This document defines enterprise security standards for Gin applications.

Security MUST be treated as a foundational architecture concern.

---

# Core Principles

Applications MUST:

- follow least privilege principles
- validate all external input
- encrypt sensitive data
- minimize attack surface
- support auditability

Applications MUST NOT:

- trust client input
- expose internal implementation details
- log sensitive secrets

---

# Authentication Standards

Applications SHOULD support:

- JWT authentication
- refresh token rotation
- session invalidation
- MFA when required

JWT systems MUST:

- validate signatures
- validate expiration
- validate issuer/audience when applicable
- support secret rotation

---

# Authorization Standards

Authorization MUST:

- remain server-side enforced
- validate ownership
- validate tenant access
- support role-based access control

Avoid frontend-only authorization.

---

# Password Standards

Passwords MUST:

- use bcrypt or argon2
- enforce minimum complexity
- support reset flows securely
- never be logged
- never be reversible

---

# CSRF Standards

Applications using cookies/session auth SHOULD:

- enable CSRF protection
- validate trusted origins
- protect state-changing endpoints

---

# CORS Standards

CORS configuration MUST:

- whitelist trusted origins
- avoid wildcard production origins
- validate credential usage intentionally

---

# Input Validation Standards

All external input MUST:

- be validated
- be sanitized when necessary
- enforce length limits
- enforce type validation

Validation SHOULD occur:

- at request boundaries
- before persistence
- before external service calls

---

# SQL Injection Standards

Applications MUST:

- use parameterized queries
- avoid unsafe string concatenation
- validate raw SQL usage carefully

---

# XSS Standards

Applications MUST:

- escape HTML output appropriately
- sanitize rich text when required
- validate uploaded HTML content

Avoid rendering untrusted HTML directly.

---

# SSRF Standards

Applications SHOULD:

- validate outbound URLs
- restrict internal network access
- avoid arbitrary URL fetching

---

# File Upload Standards

File uploads MUST:

- validate mime types
- validate extensions
- validate file size
- randomize filenames
- scan for malware when required

Avoid trusting client-provided content types.

---

# Rate Limiting Standards

Applications SHOULD support:

- IP rate limiting
- account rate limiting
- endpoint-specific rate limiting

Critical endpoints:

- login
- password reset
- OTP verification
- file upload

---

# Brute Force Protection Standards

Authentication systems SHOULD:

- throttle repeated attempts
- support temporary lockouts
- support suspicious activity monitoring

---

# Secret Management Standards

Secrets MUST:

- remain outside repositories
- support rotation
- support environment isolation

Recommended:

- Vault
- AWS Secrets Manager
- Doppler
- Kubernetes Secrets

---

# Environment Variable Standards

Use dotenv only for:

- infrastructure config
- long-term static config
- secrets

Avoid storing business-editable configuration in dotenv.

---

# Dynamic Settings Standards

Applications SHOULD support:

```text
settings
  id
  key
  value
  description
  created_at
  updated_at
```

Use settings table for:

- feature flags
- runtime business rules
- admin-editable config

---

# Encryption Standards

Sensitive data SHOULD support:

- encryption at rest
- encryption in transit
- key rotation when required

---

# HTTPS Standards

Production systems MUST:

- use HTTPS
- disable insecure TLS versions
- support secure cookies

---

# Cookie Standards

Cookies SHOULD:

- use HttpOnly
- use Secure
- use SameSite appropriately

---

# Logging Standards

Applications MUST NOT log:

- passwords
- JWT secrets
- API secrets
- OTP values
- payment credentials

---

# Audit Logging Standards

Critical workflows SHOULD log:

- actor
- action
- timestamp
- IP address when appropriate
- resource identifier

---

# Error Handling Standards

Applications MUST:

- avoid exposing stack traces publicly
- avoid leaking internal DB details
- avoid leaking infrastructure details

---

# WebSocket Security Standards

Realtime systems MUST:

- authenticate connections
- validate channel access
- validate message payloads
- rate limit events

---

# SSE Security Standards

SSE systems SHOULD:

- validate authentication
- validate reconnect workflows
- restrict unauthorized subscriptions

---

# GraphQL Security Standards

GraphQL systems SHOULD:

- limit query depth
- limit complexity
- validate authorization per resolver
- disable introspection in production when required

---

# Microservice Security Standards

Microservices SHOULD:

- authenticate inter-service traffic
- use TLS internally when required
- validate message payloads
- support idempotency

---

# NATS Security Standards

NATS SHOULD:

- support auth
- restrict subjects intentionally
- isolate environments

---

# gRPC Security Standards

gRPC SHOULD:

- support TLS
- validate metadata auth
- support deadlines/timeouts

---

# Dependency Security Standards

Dependencies SHOULD:

- remain version-pinned
- support vulnerability scanning
- avoid abandoned packages

Recommended tools:

- govulncheck
- Trivy
- Snyk

---

# Container Security Standards

Containers SHOULD:

- run as non-root
- minimize installed packages
- use minimal base images
- avoid privileged mode

---

# Database Security Standards

Databases SHOULD:

- enforce least privilege users
- separate read/write accounts when needed
- encrypt backups
- restrict public access

---

# Backup Security Standards

Backups MUST:

- remain encrypted
- support retention policies
- support restore verification

---

# Monitoring Standards

Security monitoring SHOULD support:

- suspicious login detection
- anomaly detection
- rate limit monitoring
- audit review

---

# Incident Response Standards

Applications SHOULD support:

- audit traceability
- token revocation
- forced logout workflows
- credential rotation

---

# Compliance Standards

Systems MAY require:

- GDPR
- SOC2
- HIPAA
- PCI-DSS

Architecture SHOULD support compliance requirements.

---

# CI/CD Security Standards

CI pipelines SHOULD:

- scan dependencies
- scan containers
- validate secrets leakage
- validate IaC security

---

# AI Agent Rules

Generated systems MUST:

- validate all external input
- avoid hardcoded secrets
- avoid insecure defaults
- support secure JWT architecture
- support CSRF protection
- support auditability
- support scalable security architecture
