# WordPress Testing Standards

## Purpose

Defines enterprise testing strategy for WordPress projects.

---

# Testing Pyramid

Projects SHOULD include:
- unit tests
- integration tests
- REST API tests
- UI tests where needed
- end-to-end tests for critical workflows

---

# PHPUnit Standards

PHPUnit SHOULD test:
- services
- repositories
- helper logic
- REST controllers
- business rules

---

# Test Isolation Rules

Tests MUST:
- remain deterministic
- avoid shared state
- clean test data properly

---

# Mocking Standards

Mock:
- external APIs
- mail systems
- payment systems
- filesystem operations when appropriate

---

# Database Testing Standards

Use:
- dedicated test DBs
- rollback/reset mechanisms
- isolated fixtures

---

# REST API Testing Standards

REST tests SHOULD validate:
- permissions
- schema validation
- response format
- error handling

---

# UI Testing Standards

UI tests SHOULD cover:
- admin workflows
- critical frontend forms
- checkout/auth flows when applicable

---

# Coverage Standards

Projects SHOULD maintain:
- minimum 80% business-logic coverage

---

# Static Analysis Standards

Projects SHOULD use:
- PHPCS
- PHPStan
- ESLint
- Stylelint

---

# CI Standards

CI MUST:
- run tests automatically
- fail on test failures
- fail on static analysis violations

---

# AI Agent Rules

Generated code MUST:
- include test coverage
- include edge-case validation
- remain testable

---

# FINAL RULE

Untested production code is not acceptable.
