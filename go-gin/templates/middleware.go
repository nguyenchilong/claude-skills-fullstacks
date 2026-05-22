# Middleware Template

```go
package middleware

import (
    "net/http"

    "github.com/gin-gonic/gin"
)

// AuthMiddleware validates authenticated requests.
func AuthMiddleware() gin.HandlerFunc {
    return func(context *gin.Context) {
        token := context.GetHeader("Authorization")

        if token == "" {
            context.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{
                "message": "Auth.Unauthorized",
            })
            return
        }

        context.Next()
    }
}
```

---

# Middleware Standards

Middleware SHOULD:

- remain reusable
- remain composable
- remain lightweight
- remain transport-focused

Middleware MUST NOT:

- contain business workflows
- contain DB-heavy logic
- contain unrelated responsibilities

---

# Authentication Middleware Standards

Auth middleware SHOULD:

- validate JWTs
- validate expiration
- validate roles/claims
- support token revocation

---

# Authorization Middleware Standards

Authorization middleware SHOULD:

- validate permissions
- validate ownership
- validate tenant access

---

# Logging Middleware Standards

Logging middleware SHOULD:

- inject request IDs
- support correlation IDs
- avoid logging sensitive data

---

# Recovery Middleware Standards

Recovery middleware SHOULD:

- prevent panics from crashing the server
- support structured logging
- avoid leaking stack traces publicly

---

# Rate Limiting Middleware Standards

Rate limiting middleware SHOULD:

- support IP throttling
- support account throttling
- support burst handling

---

# CSRF Middleware Standards

CSRF middleware SHOULD:

- validate trusted origins
- validate CSRF tokens
- protect state-changing requests

---

# CORS Middleware Standards

CORS middleware SHOULD:

- whitelist trusted origins
- avoid wildcard production origins
- validate credential usage intentionally

---

# Security Header Standards

Middleware SHOULD support:

- CSP
- HSTS
- X-Frame-Options
- X-Content-Type-Options

---

# Timeout Middleware Standards

Timeout middleware SHOULD:

- support request cancellation
- prevent hanging requests
- support graceful shutdown

---

# Metrics Middleware Standards

Metrics middleware SHOULD:

- collect latency metrics
- collect error rates
- support Prometheus

---

# Tracing Middleware Standards

Tracing middleware SHOULD:

- propagate trace IDs
- support OpenTelemetry
- support distributed tracing

---

# WebSocket Middleware Standards

Realtime middleware SHOULD:

- validate auth
- validate channel access
- rate limit events

---

# AI Agent Rules

Generated middleware MUST:

- remain reusable
- remain lightweight
- support observability
- support security
- avoid business logic
- support scalable architecture
