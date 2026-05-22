# Testing Standards

## Objectives

Testing MUST:

- validate business logic
- prevent regressions
- validate API contracts
- validate authorization
- validate validation rules
- remain deterministic
- support CI/CD pipelines
- support scalable development

---

# Testing Types

## Unit Tests

Unit tests should validate:

- services
- actions
- helpers
- transformers
- DTOs
- enums
- utility classes

Avoid:

- database dependencies
- HTTP dependencies
- queue dependencies

---

## Feature Tests

Feature tests should validate:

- HTTP endpoints
- request validation
- authentication
- authorization
- API responses
- middleware behavior
- pagination
- filters
- sorting

---

## Integration Tests

Integration tests should validate:

- database integration
- Redis integration
- queue integration
- external APIs
- event systems
- cache behavior

---

# PHPUnit Standards

Use:

- PHPUnit
- factories
- RefreshDatabase
- deterministic assertions

Prefer:

```bash
php artisan test
```

---

# Naming Standards

Use descriptive names.

Example:

```php
public function test_user_can_create_order_successfully(): void
```

Avoid:

```php
public function test_1(): void
```

---

# Factory Standards

Factories should:

- remain reusable
- avoid duplicated setup
- support relationship generation

Example:

```php
User::factory()
    ->hasPosts(3)
    ->create();
```

---

# Validation Testing Standards

Always test:

- required fields
- invalid data types
- invalid enum values
- authorization failures
- nested arrays
- uploaded files
- invalid pagination input

---

# API Response Testing

Always validate:

- status code
- response structure
- response messages
- pagination structure
- JSON schema
- enum output
- localization messages

Example:

```php
$response->assertJsonStructure([
    'success',
    'message',
    'data',
]);
```

---

# Authentication Testing

Validate:

- authenticated access
- unauthorized access
- token expiration
- invalid tokens
- role restrictions
- permission restrictions

---

# Authorization Testing

Always verify:

- policies
- gates
- tenant isolation
- ownership validation

Never trust frontend authorization.

---

# Database Testing Standards

Use:

- RefreshDatabase
- transactions
- isolated datasets

Avoid:

- shared mutable state
- depending on execution order

---

# Queue Testing Standards

Validate:

- dispatched jobs
- failed jobs
- retries
- delayed jobs

Example:

```php
Bus::assertDispatched(ProcessOrderJob::class);
```

---

# Event Testing Standards

Validate:

- dispatched events
- listeners
- event payloads

Example:

```php
Event::assertDispatched(UserCreated::class);
```

---

# Notification Testing Standards

Validate:

- mail notifications
- database notifications
- queue notifications

Example:

```php
Notification::assertSentTo(
    $user,
    WelcomeNotification::class
);
```

---

# Performance Testing Standards

Large systems should validate:

- API latency
- queue throughput
- Redis performance
- database query count
- memory usage

---

# Security Testing Standards

Always test:

- authorization bypass
- SQL injection protection
- XSS protection
- file upload restrictions
- rate limiting
- sensitive data exposure

---

# CI/CD Standards

Testing pipelines should:

- fail fast
- support parallel execution
- support multiple PHP versions
- generate reports
- validate coverage

---

# Coverage Standards

Prioritize coverage for:

- business logic
- payment logic
- authentication
- authorization
- API contracts
- security-sensitive logic

Avoid meaningless coverage inflation.

---

# AI Agent Rules

Generated tests MUST:

- remain deterministic
- use factories
- avoid duplicated setup
- validate edge cases
- validate authorization
- validate localization
- validate enum behavior
- validate API contracts
