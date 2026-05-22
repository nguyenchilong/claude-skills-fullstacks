# WordPress Security Standards

## Purpose

Defines enterprise security requirements for WordPress themes, plugins, APIs, infrastructure, and integrations.

---

# Core Security Principles

- Never trust user input.
- Always validate permissions.
- Always escape output.
- Use least-privilege access.
- Avoid exposing sensitive information.
- Keep dependencies updated.

---

# Authentication Standards

Authentication MUST:
- validate sessions securely
- validate JWTs correctly when used
- expire tokens properly
- invalidate compromised sessions

---

# Authorization Standards

Always validate:

```php
current_user_can()
```

Never rely only on:
- hidden UI controls
- frontend restrictions
- JavaScript-only validation

---

# Nonce Standards

All state-changing requests MUST validate nonces.

Example:

```php
wp_verify_nonce()
```

---

# Input Validation Standards

Validate:
- query parameters
- request body
- uploaded files
- shortcode attributes
- admin forms
- REST payloads

---

# Sanitization Standards

Use:

```php
sanitize_text_field()
sanitize_email()
absint()
esc_url_raw()
```

---

# Output Escaping Standards

Use:

```php
esc_html()
esc_attr()
esc_url()
wp_kses_post()
```

---

# SQL Security Standards

Use prepared statements.

Example:

```php
$wpdb->prepare()
```

Never:
- concatenate raw SQL
- trust request data directly

---

# File Upload Standards

Uploads MUST:
- validate mime type
- validate extension
- validate file size
- restrict executable uploads

---

# API Security Standards

REST APIs MUST:
- validate permissions
- validate schemas
- validate rate limits
- sanitize payloads

---

# Logging Security Standards

Logs MUST NOT contain:
- passwords
- access tokens
- JWTs
- payment information
- PII

---

# Dependency Security Standards

Dependencies MUST:
- remain updated
- avoid abandoned packages
- avoid unmaintained plugins

---

# Infrastructure Security Standards

Infrastructure SHOULD:
- use HTTPS everywhere
- isolate environments
- protect secrets securely
- use Redis auth when enabled
- restrict DB network access

---

# AI Agent Rules

Generated code MUST:
- remain secure-by-default
- validate every user input
- escape every output
- avoid insecure defaults

---

# FINAL RULE

Security validation is mandatory for all production deployments.
