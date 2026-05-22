# NestJS Testing Standards

## Purpose

Defines enterprise testing strategy for NestJS applications.

---

# Testing Pyramid

Applications SHOULD include:
- unit tests
- integration tests
- e2e tests
- contract tests
- load tests

---

# Unit Testing Standards

Unit tests SHOULD validate:
- services
- guards
- interceptors
- pipes
- utility logic

---

# Integration Testing Standards

Integration tests SHOULD validate:
- module integration
- repositories
- message brokers
- database workflows

---

# E2E Standards

E2E tests SHOULD validate:
- authentication flows
- API contracts
- critical business workflows

---

# Mocking Standards

Mock:
- external APIs
- queues
- email systems
- storage systems
- payment providers

---

# Coverage Standards

Projects SHOULD maintain:
- minimum 80% business-logic coverage

---

# Jest Standards

Projects SHOULD use:
- Jest
- Supertest
- Nest testing module

---

# CI Standards

CI MUST:
- fail on test failures
- fail on lint issues
- fail on coverage violations

---

# Security Testing Standards

Security tests SHOULD validate:
- authorization
- JWT validation
- rate limits
- input validation

---

# Performance Testing Standards

Applications SHOULD:
- load test APIs
- test websocket scaling
- validate queue throughput

---

# AI Agent Rules

Generated tests MUST:
- remain deterministic
- remain isolated
- validate edge cases

---

# FINAL RULE

Untested production code is unacceptable.
