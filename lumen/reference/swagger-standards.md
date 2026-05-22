# Swagger / OpenAPI Standards

## Objectives

Swagger documentation MUST:

- remain accurate
- remain versioned
- remain synchronized with implementation
- document all public APIs
- support frontend integration
- support QA testing

---

# OpenAPI Version

Use:

- OpenAPI 3.x

---

# Required Documentation

Document:

- endpoints
- request payloads
- response payloads
- validation errors
- authentication
- pagination
- filters
- sorting
- enums
- examples
- file uploads

---

# Endpoint Naming

Tags should group endpoints logically.

Example:

```php
@OA\Tag(
    name="Users",
    description="User management"
)
```

---

# Request Documentation

Always document:

- required fields
- field types
- enum values
- nullable fields
- examples

Example:

```php
@OA\Property(
    property="status",
    type="string",
    enum={"active", "inactive"}
)
```

---

# Response Documentation

Document:

- success responses
- validation responses
- unauthorized responses
- forbidden responses
- not found responses
- server errors

---

# Standard Success Response

```php
@OA\Response(
    response=200,
    description="Success"
)
```

---

# Validation Error Response

```php
@OA\Response(
    response=422,
    description="Validation failed"
)
```

---

# Authentication Documentation

Document authentication clearly.

Example:

```php
@OA\SecurityScheme(
    securityScheme="bearerAuth",
    type="http",
    scheme="bearer"
)
```

---

# Pagination Documentation

Document:

- page
- perPage
- total
- lastPage

---

# Enum Documentation

All enums should expose:

- possible values
- descriptions

Avoid undocumented states.

---

# File Upload Documentation

Document:

- mime types
- max size
- required status

---

# Example Payload Standards

Examples should:

- use realistic data
- avoid fake invalid structures
- avoid secrets
- avoid production data

---

# API Deprecation Standards

Deprecated endpoints should:

- remain documented
- include deprecation notes
- provide migration guidance

---

# Swagger Generation Standards

Swagger generation should:

- run automatically in CI/CD
- validate schema correctness
- fail on invalid annotations

---

# Swagger Security Rules

Never expose:

- internal endpoints
- admin-only undocumented APIs
- secrets
- internal infrastructure paths

---

# AI Agent Rules

Generated Swagger MUST:

- match actual implementation
- document validation rules
- document enums
- document authentication
- document error responses
- include examples
- avoid outdated schemas
