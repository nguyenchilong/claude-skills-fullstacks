# Swagger / OpenAPI Standards

Swagger/OpenAPI documentation is mandatory for all public APIs.

Documentation MUST support:

- frontend web applications
- mobile applications
- third-party integrations
- admin portals
- SDK generation

---

# OpenAPI Version

Preferred:

```text
OpenAPI 3.x
```

---

# Documentation Principles

Swagger documentation MUST:

- remain accurate
- remain versioned
- remain typed
- remain synchronized with implementation

Avoid outdated Swagger definitions.

---

# Required Documentation

Every endpoint MUST document:

- route
- method
- summary
- description
- authentication requirements
- request schema
- response schema
- validation rules
- pagination
- possible errors

---

# Route Naming Standards

Routes SHOULD:

- remain RESTful
- remain versioned
- avoid ambiguous naming

Recommended:

```text
/api/v1/users
/api/v1/orders
```

---

# Response Standards

Responses SHOULD use consistent wrappers.

Recommended:

```json
{
  "success": true,
  "message": "Success",
  "data": {},
  "meta": {}
}
```

---

# Error Documentation Standards

Document all major error responses.

Examples:

- 400 validation errors
- 401 unauthorized
- 403 forbidden
- 404 not found
- 409 conflict
- 422 validation
- 429 rate limit
- 500 internal server error

---

# Authentication Documentation

Swagger MUST document:

- JWT bearer auth
- cookie auth when applicable
- CSRF requirements when applicable
- refresh-token flows when applicable

---

# Cursor Pagination Documentation

Cursor pagination MUST document:

- cursor format
- next cursor behavior
- ordering rules
- limits

Example:

```json
{
  "meta": {
    "nextCursor": "abc123",
    "hasMore": true
  }
}
```

---

# Enum Documentation Standards

Document enum values explicitly.

Examples:

```text
ACTIVE
INACTIVE
PENDING
FAILED
```

Avoid undocumented string states.

---

# File Upload Standards

Upload endpoints MUST document:

- supported mime types
- file size limits
- multipart requirements
- authentication requirements

---

# WebSocket Documentation Standards

Realtime systems SHOULD document:

- websocket endpoints
- auth requirements
- event payloads
- event types
- reconnect behavior

---

# GraphQL Documentation Standards

GraphQL APIs SHOULD document:

- schema overview
- authentication requirements
- subscriptions
- pagination strategy
- error handling

---

# Versioning Standards

Swagger SHOULD support:

- versioned APIs
- deprecation notices
- backward compatibility guidance

---

# Security Documentation Standards

Security documentation SHOULD include:

- rate limiting
- JWT expiration
- permission requirements
- tenant restrictions

---

# Code Generation Standards

Swagger specs SHOULD support:

- frontend SDK generation
- mobile SDK generation
- API client generation

---

# AI Agent Rules

Generated Swagger docs MUST:

- remain accurate
- remain versioned
- support cursor pagination
- support auth documentation
- support reusable schemas
- support frontend/mobile integration
