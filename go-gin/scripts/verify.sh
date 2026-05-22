#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "${ROOT_DIR}"

echo "========================================"
echo "Running verification pipeline"
echo "========================================"

run_step() {
  local step_name="$1"
  shift

  echo ""
  echo ">>> ${step_name}"
  echo "----------------------------------------"

  "$@"
}

# -----------------------------------------------------------------------------
# Go fmt
# -----------------------------------------------------------------------------
run_step "Running gofmt" \
  bash -c 'gofmt -w $(find . -type f -name "*.go" -not -path "./vendor/*")'

# -----------------------------------------------------------------------------
# Go vet
# -----------------------------------------------------------------------------
run_step "Running go vet" \
  go vet ./...

# -----------------------------------------------------------------------------
# Static analysis
# -----------------------------------------------------------------------------
run_step "Running golangci-lint" \
  golangci-lint run

# -----------------------------------------------------------------------------
# Vulnerability scan
# -----------------------------------------------------------------------------
run_step "Running govulncheck" \
  govulncheck ./...

# -----------------------------------------------------------------------------
# Unit tests
# -----------------------------------------------------------------------------
run_step "Running unit tests" \
  go test ./... -race -coverprofile=coverage.out

# -----------------------------------------------------------------------------
# Coverage threshold validation
# -----------------------------------------------------------------------------
COVERAGE=$(go tool cover -func=coverage.out | grep total | awk '{print substr($3, 1, length($3)-1)}')
MIN_COVERAGE=80

if (( $(echo "$COVERAGE < $MIN_COVERAGE" | bc -l) )); then
  echo ""
  echo "Coverage threshold failed"
  echo "Current: ${COVERAGE}%"
  echo "Required: ${MIN_COVERAGE}%"
  exit 1
fi

# -----------------------------------------------------------------------------
# Swagger validation
# -----------------------------------------------------------------------------
run_step "Generating Swagger docs" \
  swag init -g cmd/api/main.go

# -----------------------------------------------------------------------------
# Docker validation
# -----------------------------------------------------------------------------
run_step "Validating docker-compose" \
  docker compose config >/dev/null

# -----------------------------------------------------------------------------
# Environment validation
# -----------------------------------------------------------------------------
if [[ ! -f .env ]]; then
  echo ".env file missing"
  exit 1
fi

# -----------------------------------------------------------------------------
# Migration validation
# -----------------------------------------------------------------------------
run_step "Validating migrations" \
  ./scripts/db_migrate.sh validate

# -----------------------------------------------------------------------------
# GORM migration checks
# -----------------------------------------------------------------------------
run_step "Checking migration naming" \
  bash -c 'find db/migrations -type f -name "*.go" | grep -E "[0-9]{14}_.*\.go" >/dev/null'

# -----------------------------------------------------------------------------
# Forbidden pattern checks
# -----------------------------------------------------------------------------
FORBIDDEN_PATTERNS=(
  "fmt.Println"
  "panic("
  "SELECT \*"
)

for pattern in "${FORBIDDEN_PATTERNS[@]}"; do
  if grep -R "$pattern" internal --include="*.go"; then
    echo "Forbidden pattern detected: ${pattern}"
    exit 1
  fi
done

# -----------------------------------------------------------------------------
# Localization validation
# -----------------------------------------------------------------------------
run_step "Checking localization keys" \
  bash -c 'find locales -type f -name "*.json" >/dev/null'

# -----------------------------------------------------------------------------
# Makefile validation
# -----------------------------------------------------------------------------
if [[ ! -f Makefile ]]; then
  echo "Makefile missing"
  exit 1
fi

# -----------------------------------------------------------------------------
# Success
# -----------------------------------------------------------------------------
echo ""
echo "========================================"
echo "Verification completed successfully"
echo "========================================"
```

---

# Verification Standards

Verification pipelines SHOULD:

- fail fast
- remain deterministic
- support CI execution
- validate security constraints

---

# Testing Standards

Verification SHOULD include:

- unit tests
- integration tests
- race detection
- coverage validation

---

# Security Validation Standards

Verification SHOULD validate:

- dependency vulnerabilities
- insecure patterns
- forbidden logging
- secret leakage

---

# Docker Validation Standards

Verification SHOULD validate:

- docker-compose syntax
- environment configuration
- health checks

---

# Migration Validation Standards

Verification SHOULD validate:

- migration ordering
- migration naming
- rollback compatibility

---

# AI Agent Rules

Generated verification scripts MUST:

- support CI/CD
- support security validation
- support deterministic execution
- support migration validation
- support enterprise quality gates

# Advanced Verification Standards

Enterprise verification pipelines SHOULD:

- validate architecture boundaries
- validate dependency rules
- validate API compatibility
- validate generated documentation
- validate localization completeness
- validate container security

---

# API Contract Validation Standards

Verification SHOULD:

- validate Swagger generation
- validate OpenAPI schemas
- validate response compatibility
- validate request validation rules

Recommended tools:

- swagger-cli
- spectral
- openapi-diff

---

# Backward Compatibility Standards

Public APIs SHOULD support:

- schema diff validation
- response compatibility checks
- deprecation validation

Avoid accidental breaking API changes.

---

# Dependency Validation Standards

Verification SHOULD:

- validate unused dependencies
- validate outdated dependencies
- validate vulnerable dependencies

Recommended tools:

- govulncheck
- trivy
- renovate
- dependabot

---

# Secret Detection Standards

Verification SHOULD:

- scan for secrets
- scan for tokens
- scan for credentials

Recommended tools:

- gitleaks
- trufflehog

---

# Static Analysis Standards

Static analysis SHOULD validate:

- nil pointer risks
- race conditions
- unreachable code
- duplicated code
- cyclomatic complexity

---

# Architecture Validation Standards

Verification SHOULD enforce:

- clean architecture boundaries
- repository abstraction
- dependency inversion
- domain isolation

Examples:

- handlers cannot import repositories directly
- services cannot import Gin handlers
- DTOs cannot contain ORM logic

---

# Forbidden Import Standards

Verification SHOULD block:

```text
internal/application -> gin
internal/domain -> gin
internal/domain -> gorm implementation packages
```

---

# SQL Validation Standards

Verification SHOULD:

- detect dangerous raw SQL
- detect SELECT * usage
- detect missing WHERE clauses in deletes/updates

---

# Logging Validation Standards

Verification SHOULD detect:

- fmt.Println
- panic()
- direct stack trace exposure
- sensitive credential logging

---

# Localization Validation Standards

Localization checks SHOULD:

- validate missing keys
- validate invalid JSON/YAML
- validate translation completeness
- validate CamelCase keys

Example:

```json
{
  "Users.CreatedSuccessfully": "User created successfully"
}
```

---

# DTO Validation Standards

Verification SHOULD:

- validate binding tags
- validate required pagination limits
- validate request size constraints

---

# Pagination Validation Standards

Verification SHOULD:

- enforce cursor pagination usage
- warn about OFFSET pagination for large collections

---

# WebSocket Validation Standards

Realtime verification SHOULD:

- validate heartbeat support
- validate auth checks
- validate reconnect handling
- validate rate limiting

---

# Security Header Validation Standards

Verification SHOULD validate:

- CSP headers
- HSTS headers
- secure cookie config
- SameSite config

---

# JWT Validation Standards

Verification SHOULD validate:

- JWT expiration handling
- token rotation support
- secure signing algorithms

Avoid insecure algorithms.

---

# Docker Security Standards

Verification SHOULD validate:

- non-root containers
- minimal base images
- exposed ports
- health checks
- pinned image versions

---

# Compose Validation Standards

Verification SHOULD validate:

- dependency ordering
- network isolation
- persistent volume configuration
- restart policies

---

# Kubernetes Validation Standards

Verification MAY support:

- manifest linting
- security context validation
- readiness/liveness validation

---

# Database Validation Standards

Verification SHOULD validate:

- migration ordering
- rollback safety
- foreign key consistency
- index existence
- comment completeness

---

# GORM Validation Standards

Verification SHOULD validate:

- missing TableName methods
- missing indexes
- missing timestamps
- missing DB comments

---

# Seed Validation Standards

Verification SHOULD:

- validate deterministic seeds
- validate idempotent seeds
- validate environment-safe data

---

# Environment Validation Standards

Verification SHOULD validate:

- required env variables
- invalid env combinations
- production-safe defaults

---

# Config Validation Standards

Verification SHOULD:

- validate dynamic settings keys
- validate duplicate config keys
- validate invalid config values

---

# Queue Validation Standards

Queue validation SHOULD:

- validate retry settings
- validate dead-letter configs
- validate timeout configs

---

# Observability Validation Standards

Verification SHOULD validate:

- structured logging
- metrics endpoints
- tracing middleware
- correlation IDs

---

# Performance Validation Standards

Verification SHOULD:

- detect N+1 queries
- detect large payload responses
- detect missing pagination

---

# File Upload Validation Standards

Verification SHOULD validate:

- upload size limits
- mime validation
- antivirus integration when required

---

# GraphQL Validation Standards

Verification SHOULD:

- validate query depth limits
- validate complexity limits
- validate introspection restrictions

---

# Public API Validation Standards

Public APIs SHOULD:

- support versioning validation
- support rate limit validation
- support auth validation

---

# CI/CD Integration Standards

Verification SHOULD integrate with:

- GitHub Actions
- GitLab CI
- Jenkins
- ArgoCD
- Tekton

---

# Deployment Validation Standards

Verification SHOULD:

- validate production configs
- validate migration readiness
- validate rollback readiness

---

# AI Agent Rules

Generated verification systems MUST:

- support deterministic execution
- support enterprise security validation
- support architecture validation
- support API compatibility checks
- support scalable CI/CD workflows
- support observability validation
