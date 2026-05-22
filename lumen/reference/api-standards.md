# API Standards

## Objectives

The API architecture MUST:

- remain predictable
- remain versioned
- remain stateless
- remain secure
- remain reusable
- remain testable
- support scaling
- support observability
- support backward compatibility

---

# RESTful Standards

Use RESTful naming.

Prefer:

```text
GET    /api/v1/users
GET    /api/v1/users/{id}
POST   /api/v1/users
PUT    /api/v1/users/{id}
PATCH  /api/v1/users/{id}
DELETE /api/v1/users/{id}
```

Avoid:

```text
/api/v1/getUsers
/api/v1/createUser
/api/v1/deleteUser
```

---

# API Versioning

Always version APIs.

Example:

```text
/api/v1
/api/v2
```

Rules:

- never break existing clients silently
- deprecate gradually
- document breaking changes
- support coexistence between versions

---

# Request Standards

Requests MUST:

- validate payloads
- validate route params
- validate query params
- validate filters
- validate sorting
- validate pagination

Never trust:

- raw JSON
- request()->all()
- frontend-generated values

---

# Response Standards

All responses should follow a unified structure.

Success example:

```json
{
  "success": true,
  "message": "User created successfully.",
  "data": {}
}
```

Error example:

```json
{
  "success": false,
  "message": "Validation failed.",
  "errors": {}
}
```

---

# Pagination Standards

Paginated responses should include:

```json
{
  "success": true,
  "data": [],
  "meta": {
    "currentPage": 1,
    "perPage": 15,
    "total": 100,
    "lastPage": 7
  }
}
```

---

# Filtering Standards

Filtering should:

- whitelist allowed fields
- validate filter operators
- prevent SQL injection
- support pagination compatibility

Example:

```text
/api/v1/users?status=active
```

---

# Sorting Standards

Sorting should:

- whitelist sortable fields
- reject unknown columns
- support asc/desc only

Example:

```text
/api/v1/users?sort=name,-created_at
```

---

# Search Standards

Search APIs should:

- sanitize keywords
- limit search scope
- paginate results
- avoid wildcard abuse

---

# Validation Standards

Validation MUST:

- use reusable request classes
- use localized messages
- validate nested arrays
- validate uploaded files
- validate enum values

---

# Error Handling Standards

Do NOT expose:

- stack traces
- SQL errors
- internal implementation
- server paths

Use:

- centralized exception handlers
- domain exceptions
- structured error responses

---

# Authentication Standards

Prefer:

- JWT
- Sanctum
- OAuth2
- API tokens

Rules:

- protect sensitive endpoints
- rotate secrets
- use expiration
- use HTTPS only

---

# Authorization Standards

Always:

- verify permissions server-side
- use policies/gates
- isolate tenant data

Never trust frontend authorization.

---

# Rate Limiting Standards

Protect APIs using:

- request throttling
- IP limiting
- token limiting
- abuse detection

---

# Logging Standards

Log:

- failed requests
- exceptions
- authentication failures
- queue failures
- critical business events

Never log:

- passwords
- secrets
- tokens
- payment card data

---

# API Resource Standards

Use API Resources.

Avoid returning raw models.

Prefer:

```php
return new UserResource($user);
```

---

# Enum Standards

Repeated values MUST use:

- enums
- constants

Avoid magic strings.

---

# Idempotency Standards

Critical APIs should support:

- idempotency keys
- retry-safe operations
- duplicate request protection

---

# Observability Standards

Large APIs should support:

- tracing
- metrics
- request IDs
- structured logs
- distributed monitoring

---

# AI Agent Rules

Generated APIs MUST:

- use validation classes
- use typed responses
- use reusable resources
- avoid duplicated logic
- avoid raw SQL unless required
- avoid hardcoded response messages
- use localization
- use enums/constants
- keep controllers thin
