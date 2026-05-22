# Security & Compliance Standards (Enterprise AI System)

## Purpose

Defines mandatory security controls across all systems, languages, and infrastructures.

---

# 1. Zero Trust Principle

- NEVER trust internal or external traffic by default
- MUST validate every request with authentication + authorization

---

# 2. Authentication & Authorization

## Standards

- MUST use JWT or OAuth2
- MUST implement RBAC (Role-Based Access Control)
- MUST support token expiration and refresh

---

# 3. PII Protection Rules

- MUST NOT log raw PII
- MUST mask sensitive data before storage or logs
- MUST encrypt PII at rest and in transit

Examples of PII:
- email
- phone
- address
- IP
- identity numbers

---

# 4. Secure Coding Rules

- MUST validate all user inputs
- MUST sanitize all outputs
- MUST avoid SQL injection (use parameterized queries)
- MUST avoid XSS (sanitize frontend rendering)

---

# 5. API Security

- MUST enforce rate limiting
- MUST validate request schema
- MUST require authentication for sensitive endpoints

---

# 6. Secrets Management

- MUST use vault systems only
- MUST NOT store secrets in code or git

---

# 7. Dependency Security

- MUST scan dependencies for vulnerabilities
- MUST block high severity vulnerabilities in CI

---

# 8. AI Agent Rules

- NEVER generate insecure code patterns
- ALWAYS enforce validation + sanitization
