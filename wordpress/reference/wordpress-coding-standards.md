# WordPress Coding Standards

## Purpose

Defines enterprise-level coding standards for WordPress themes, plugins, mu-plugins, REST APIs, and reusable platform components.

---

# Core Principles

- Code MUST remain readable and maintainable.
- Repeated values MUST use constants or enum-like classes.
- Public APIs MUST include PHPDoc.
- All user-facing text MUST use i18n.
- User input MUST always be validated.
- Output MUST always be escaped.
- Business logic MUST NOT live inside templates.

---

# PHP Standards

## PHP Version

- MUST target PHP >= 8.1

---

## Strict Types

Use strict typing where practical.

Example:

```php
<?php

declare(strict_types=1);
```

---

## Naming Standards

### Variables

```php
$user_id
$post_status
```

### Classes

```php
class UserRepository
class SettingsService
```

### Methods

```php
public function getUserById()
```

---

# Architecture Rules

## MUST

- separate business logic from templates
- separate services from controllers/hooks
- isolate reusable helpers
- use namespaces for plugins

## MUST NOT

- use giant functions
- duplicate business logic
- hardcode configuration values

---

# Constants and Enum-Like Rules

Repeated values MUST be centralized.

Examples:

```php
final class UserRoles
{
    public const ADMIN = 'administrator';
    public const EDITOR = 'editor';
}
```

Avoid hardcoded:
- option keys
- API routes
- capability names
- post types
- taxonomy names
- status values

---

# PHPDoc Standards

All public methods MUST contain PHPDoc.

Example:

```php
/**
 * Returns user entity.
 *
 * @param int $user_id
 *
 * @return WP_User|null
 */
public function findById(int $user_id): ?WP_User
{
}
```

---

# Escaping Standards

Use:

```php
esc_html()
esc_attr()
esc_url()
wp_kses_post()
```

Never output raw user content.

---

# Validation Standards

Validate:
- request body
- query params
- shortcode attributes
- uploaded files
- REST payloads
- admin settings

---

# SQL Standards

Use prepared statements.

Example:

```php
$wpdb->prepare(
    'SELECT * FROM table WHERE id = %d',
    $id
);
```

Never concatenate raw user input into SQL.

---

# Frontend Asset Standards

## CSS

- MUST use SCSS instead of plain CSS
- MUST centralize variables/mixins

## JavaScript

- MUST modularize reusable logic
- MUST avoid legacy jQuery patterns where possible

---

# Hook Standards

Hooks SHOULD:
- remain small
- delegate logic to services
- avoid large closures

---

# Logging Standards

Logs MUST:
- avoid exposing PII
- avoid credentials/tokens
- avoid raw payment/customer data

---

# AI Agent Rules

Generated code MUST:
- remain production-safe
- remain secure-by-default
- remain i18n-compatible
- avoid hardcoded business values
- follow WordPress coding style

---

# FINAL RULE

Maintainability and security are mandatory requirements.
