# WordPress API Standards

## Purpose

Defines enterprise API standards for WordPress REST and headless integrations.

---

# API Principles

APIs SHOULD:
- remain versioned
- remain backward compatible
- remain documented

---

# Response Standards

Success example:

```json
{
  "success": true,
  "data": {}
}
```

Error example:

```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human readable message"
  }
}
```

---

# Authentication Standards

APIs SHOULD support:
- WordPress auth
- JWT
- OAuth when needed

---

# Permission Standards

Every endpoint MUST:
- validate capabilities
- validate permissions
- reject unauthorized requests

---

# Validation Standards

Endpoints MUST:
- validate payloads
- validate query params
- validate schemas

---

# Pagination Standards

List endpoints SHOULD:
- support cursor pagination where practical
- avoid unbounded responses

---

# Rate Limiting Standards

Production APIs SHOULD:
- support throttling
- prevent abuse

---

# Caching Standards

APIs SHOULD:
- support object caching
- support response caching
- invalidate stale cache correctly

---

# Logging Standards

API logs MUST:
- avoid PII
- avoid tokens
- avoid credentials

---

# Documentation Standards

APIs SHOULD:
- remain documented
- include request examples
- include error examples

---

# AI Agent Rules

Generated APIs MUST:
- remain secure
- remain validated
- remain versioned
- remain documented

---

# FINAL RULE

APIs are contracts and MUST remain stable.
