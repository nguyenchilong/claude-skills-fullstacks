# Security Template Standards

Security systems MUST:

- follow least privilege principles
- validate all user input
- centralize security logic
- support auditability
- support scalable authorization

Security is mandatory for:

- APIs
- GraphQL
- WebSocket
- microservices
- admin systems
- realtime systems

---

# Core Principles

Applications MUST:

- validate authentication
- validate authorization
- sanitize inputs
- protect secrets
- validate uploads
- protect infrastructure boundaries

Applications MUST NOT:

- trust client-side validation
- expose stack traces
- expose sensitive config
- hardcode secrets

---

# JWT Standards

JWT systems should:

- use expiration
- use refresh tokens when required
- validate issuer/audience
- support token revocation strategy
- rotate signing keys

Recommended:

```text
RS256
```

for production systems.

Avoid weak shared-secret configurations.

---

# CSRF Standards

Browser-based applications MUST support CSRF protection.

Recommended:

- SameSite cookies
- CSRF token headers
- secure cookies

APIs intended only for machine-to-machine communication may disable CSRF intentionally.

---

# Password Standards

Passwords MUST:

- use bcrypt/argon2
- never store plaintext
- support secure reset workflows

Avoid custom hashing algorithms.

---

# Authorization Standards

Authorization should support:

- RBAC
- ABAC when required
- permission scopes
- tenant isolation

Avoid role-only security for complex enterprise systems.

---

# Input Validation Standards

All input MUST:

- validate type
- validate size
- validate format
- validate ranges
- reject unknown fields when needed

Never trust:

- query params
- headers
- uploads
- websocket payloads

---

# Upload Security Standards

Uploads MUST validate:

- MIME type
- extension
- file size
- malware scanning when required

Avoid trusting client-declared content types.

---

# SQL Injection Standards

Database access MUST:

- use ORM safely
- use bound parameters
- avoid dynamic SQL concatenation

Never concatenate user input directly into SQL.

---

# XSS Standards

Frontend/browser-rendered content should:

- escape output
- sanitize HTML
- validate markdown rendering

Avoid rendering untrusted raw HTML.

---

# CORS Standards

CORS policies should:

- whitelist origins
- avoid wildcard production policies
- validate credentials usage

Avoid:

```text
Access-Control-Allow-Origin: *
```

for authenticated systems.

---

# Rate Limiting Standards

APIs should support:

- IP throttling
- token throttling
- route-level throttling
- abuse prevention

Critical routes:

- login
- password reset
- OTP
- upload

must have strict rate limits.

---

# Secret Management Standards

Secrets MUST:

- use dotenv only for stable infrastructure values
- use secret managers in production
- avoid committing secrets to git

Examples:

- database credentials
- JWT private keys
- API tokens

---

# Dynamic Settings Standards

Business-configurable settings should use:

```text
settings table
```

instead of .env.

Examples:

- feature flags
- rate limits
- maintenance banners
- business rules

---

# WebSocket Security Standards

Realtime systems MUST:

- authenticate connections
- validate event permissions
- validate payloads
- isolate tenant traffic

Avoid anonymous privileged channels.

---

# GraphQL Security Standards

GraphQL systems should:

- limit query depth
- limit query complexity
- validate authorization at resolver level
- disable introspection in production when required

---

# Microservice Security Standards

Microservices should:

- use mTLS when possible
- validate service identities
- isolate internal networks
- support service authorization

Recommended:

- NATS auth
- gRPC TLS
- internal JWT validation

---

# Logging Standards

Security logs should:

- include request IDs
- include actor IDs
- avoid secrets
- support audit analysis

Never log:

- passwords
- JWT secrets
- raw tokens
- sensitive personal data unnecessarily

---

# Audit Standards

Critical actions should generate audit logs.

Examples:

- permission changes
- admin actions
- financial actions
- login events

---

# Dependency Standards

Dependencies MUST:

- remain updated
- undergo vulnerability scanning
- pin versions intentionally

---

# AI Agent Rules

Generated security systems MUST:

- validate all input
- support JWT security
- support CSRF when browser-based
- support RBAC/permissions
- support secure upload validation
- support rate limiting
- support auditability
- avoid insecure defaults
