# Swagger / OpenAPI Standards

This document defines standards for:

- Swagger UI
- OpenAPI generation
- API documentation
- API discoverability
- API integration quality

FastAPI automatically generates OpenAPI schemas from type hints and route metadata. [FastAPI OpenAPI Generation](https://fastapi.tiangolo.com/tutorial/metadata)

---

# Goals

API documentation MUST:

- remain accurate
- remain typed
- remain versioned
- remain consumer-friendly
- support frontend/mobile integration
- support third-party integration

---

# OpenAPI Configuration Standards

Applications should configure:

- title
- description
- version
- contact
- license
- tags

Example:

```python
app = FastAPI(
    title='Enterprise API',
    version='1.0.0',
    description='Enterprise backend services',
)
```

---

# Route Documentation Standards

Every public endpoint MUST:

- include summary
- include description
- include response models
- include status codes
- include tags
- include auth requirements

Example:

```python
@router.get(
    '/users',
    summary='List users',
    response_model=UserListResponse,
)
```

---

# Response Standards

Responses MUST:

- use typed schemas
- avoid raw dict responses
- support pagination metadata
- support predictable structures

Recommended:

```json
{
  "success": true,
  "message": "common.Success",
  "data": []
}
```

---

# Error Documentation Standards

Document:

- validation errors
- auth errors
- permission errors
- rate limit errors
- not found errors
- server errors

Avoid undocumented error formats.

---

# Authentication Standards

Swagger MUST support:

- JWT bearer auth
- cookie auth when applicable
- API key auth when applicable

Example:

```python
from fastapi.security import HTTPBearer
```

---

# Pagination Documentation Standards

Cursor pagination responses should document:

```json
{
  "meta": {
    "nextCursor": "abc123"
  }
}
```

Document:

- cursor format
- limits
- ordering rules

---

# Enum Documentation Standards

Enums MUST:

- use typed Enum classes
- appear in Swagger automatically
- avoid undocumented magic values

---

# Upload Documentation Standards

Document:

- mime types
- max size
- upload constraints
- auth requirements

---

# Versioning Standards

Swagger should support:

- versioned APIs
- deprecated endpoints
- migration guidance when needed

---

# GraphQL Standards

GraphQL documentation should:

- expose schema safely
- avoid exposing internal fields
- support auth guidance
- support subscription docs

---

# WebSocket Standards

Document:

- event names
- payload schemas
- auth requirements
- reconnect behavior

---

# Third-party Integration Standards

Documentation should support:

- frontend teams
- mobile teams
- partners
- SDK generation
- QA automation

---

# Security Standards

Swagger in production should:

- require auth when needed
- avoid exposing hidden endpoints
- avoid exposing internal admin APIs publicly

---

# AI Agent Rules

Generated Swagger/OpenAPI configuration MUST:

- remain typed
- support accurate schema generation
- support cursor pagination
- support auth documentation
- support reusable response schemas
- avoid undocumented endpoints
