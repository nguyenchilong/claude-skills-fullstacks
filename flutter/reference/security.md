# Security Standards

---

# Core Principles

Applications MUST:

- treat all external input as untrusted
- validate all payloads
- minimize sensitive exposure
- enforce least privilege
- secure communication channels

---

# Authentication Standards

Applications SHOULD support:

- JWT authentication
- OAuth providers
- MFA
- secure refresh flows
- session revocation

Avoid:

- indefinite token reuse
- insecure token persistence

---

# Authorization Standards

Applications MUST:

- validate permissions server-side
- validate roles server-side
- avoid trusting frontend-only authorization

---

# API Security Standards

Applications SHOULD:

- validate API responses
- validate schema compatibility
- support request signing when needed
- support replay protection

---

# HTTPS Standards

Applications MUST:

- use HTTPS
- use WSS for websocket traffic
- reject insecure production transport

---

# CSRF Standards

Flutter web applications using cookies SHOULD:

- support CSRF protection
- support SameSite cookies
- validate CSRF tokens

---

# Input Validation Standards

Applications MUST:

- validate all form input
- validate API payloads
- validate realtime payloads
- validate deep links

Avoid:

- trusting client-side validation only

---

# JWT Standards

JWT systems SHOULD:

- validate expiration
- validate issuer/audience
- support rotation
- support revocation

---

# Secure Storage Standards

Sensitive data SHOULD:

- use secure storage
- avoid plain-text persistence
- support secure cleanup

---

# Session Standards

Applications SHOULD:

- expire stale sessions
- support forced logout
- support multi-device management

---

# Push Notification Security Standards

Push systems SHOULD:

- validate device ownership
- rotate push tokens safely
- avoid exposing sensitive data in notifications

---

# GraphQL Security Standards

GraphQL systems SHOULD:

- validate queries
- limit query complexity
- limit nested query depth
- validate authorization

---

# Realtime Security Standards

Realtime systems MUST:

- validate auth continuously
- isolate channels safely
- support token refresh

---

# Deep Link Security Standards

Deep links SHOULD:

- validate source
- validate parameters
- validate session state

---

# Local Storage Security Standards

Applications MUST:

- protect tokens
- protect cached PII
- support encrypted storage
- clear revoked sessions

---

# Logging Security Standards

Applications MUST NOT log:

- passwords
- OTPs
- JWTs
- secrets
- payment data

---

# Secure Error Handling Standards

User-facing errors SHOULD:

- avoid internal stack traces
- avoid leaking infrastructure details
- use stable i18n keys

---

# Offline Security Standards

Offline systems SHOULD:

- validate stale sessions
- invalidate expired auth
- validate cache ownership

---

# Dependency Security Standards

Applications SHOULD:

- audit dependencies regularly
- remove unused packages
- minimize third-party SDKs

---

# Environment Standards

Applications MUST separate:

- development
- staging
- production

Avoid production secrets in development builds.

---

# Runtime Protection Standards

Applications MAY:

- detect root/jailbreak
- detect emulators
- detect runtime tampering

---

# Device Security Standards

Applications SHOULD:

- support biometric unlock
- support device-bound sessions
- support secure logout

---

# Compliance Standards

Applications SHOULD support:

- GDPR workflows
- consent management
- account deletion
- privacy export workflows

---

# Incident Response Standards

Applications SHOULD:

- support token revocation
- support forced logout
- support emergency config updates

---

# Security Testing Standards

Applications SHOULD test:

- auth bypass
- insecure storage
- replay attacks
- stale sessions
- malformed payloads
- websocket abuse

---

# AI Agent Rules

Generated security implementations MUST:

- validate all external input
- protect local storage
- support secure auth flows
- support token revocation
- support secure realtime systems
- avoid insecure defaults
