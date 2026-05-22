# Docker Stack Standards

This document defines enterprise Docker and docker-compose standards for Gin applications.

---

# Core Principles

Containers MUST:

- remain reproducible
- remain isolated
- remain immutable
- remain observable
- remain secure

Containers MUST NOT:

- contain secrets hardcoded
- run unnecessary services
- rely on host-specific behavior

---

# Recommended Services

Recommended docker-compose stack:

```text
app
nginx
postgres
redis
mailpit
worker
scheduler
migration
node
bun
nats
```

Optional:

```text
graphql
websocket
minio
prometheus
grafana
kafka
rabbitmq
```

---

# Recommended Structure

```text
docker/
  nginx/
  app/
  postgres/
  redis/
  scripts/

docker-compose.yml
docker-compose.override.yml
```

---

# Application Container Standards

Application containers SHOULD:

- use multi-stage builds
- minimize final image size
- separate build/runtime dependencies
- run as non-root

Recommended:

```dockerfile
FROM golang:1.22 AS builder
```

Final runtime images should remain minimal.

---

# Hot Reload Standards

Development containers SHOULD support:

- hot reload
- live rebuilds
- debugger integration

Recommended tools:

- air
- reflex

---

# PostgreSQL Standards

PostgreSQL containers SHOULD:

- expose health checks
- persist data via volumes
- support initialization scripts
- support migration containers

---

# Redis Standards

Redis SHOULD support:

- cache
- queue
- websocket pub/sub
- distributed locks

Avoid using Redis without memory limits in production.

---

# Mail Standards

Development environments SHOULD use:

```text
Mailpit
```

or:

```text
Mailhog
```

Avoid sending real mail from local development.

---

# Nginx Standards

Nginx SHOULD:

- reverse proxy app containers
- support websocket upgrades
- support gzip/brotli
- support TLS termination
- support rate limiting

---

# Migration Container Standards

Migration containers SHOULD:

- run before application startup
- fail fast on migration errors
- support rollback workflows

---

# Worker Container Standards

Workers SHOULD:

- process queues independently
- support retries
- support graceful shutdown

---

# Realtime Standards

Realtime containers SHOULD support:

- websocket scaling
- Redis pub/sub
- sticky sessions only when necessary

---

# GraphQL Standards

GraphQL containers SHOULD:

- isolate schema services when needed
- support query tracing
- support auth middleware

---

# Environment Variable Standards

Use `.env` for:

- infrastructure secrets
- database credentials
- Redis credentials
- JWT secrets
- SMTP credentials

Avoid storing:

- runtime business config
- feature flags
- dynamic admin config

inside `.env`.

---

# Dynamic Settings Standards

Use a settings table for:

- feature toggles
- maintenance messages
- runtime business config

Avoid redeploying containers for minor business-rule changes.

---

# Volume Standards

Persist:

- postgres data
- redis data when needed
- uploaded files
- local development cache

Avoid unnecessary persistent volumes.

---

# Healthcheck Standards

All critical containers SHOULD support health checks.

Examples:

- postgres readiness
- redis readiness
- app readiness
- migration completion

---

# Observability Standards

Containers SHOULD support:

- structured logs
- metrics
- tracing
- request correlation

Recommended:

- Prometheus
- Grafana
- OpenTelemetry

---

# Security Standards

Containers MUST:

- run minimal images
- avoid privileged mode
- avoid unnecessary ports
- isolate internal networks

---

# CI/CD Standards

CI pipelines SHOULD:

- build containers
- run tests
- run migrations
- scan vulnerabilities
- validate compose files

---

# AI Agent Rules

Generated Docker stacks MUST:

- remain reproducible
- remain secure
- support local development
- support scalable deployment
- support observability
- support migration workflows
- support realtime systems

# Local Development Workflow Standards

Local development environments SHOULD:

- start with a single command
- support deterministic onboarding
- support isolated environments
- avoid dependency conflicts on host machines

Recommended:

```bash
make docker-up
```

---

# Docker Compose Naming Standards

Service names SHOULD remain predictable.

Recommended:

```yaml
services:
  app:
  nginx:
  postgres:
  redis:
  migration:
  worker:
  scheduler:
```

Avoid ambiguous service names.

---

# Internal Network Standards

Use isolated Docker networks.

Recommended:

```yaml
networks:
  backend:
```

Rules:

- expose only required public ports
- keep databases internal
- isolate private services

---

# Port Standards

Recommended ports:

```text
8080  -> app
80    -> nginx
5432  -> postgres
6379  -> redis
8025  -> mailpit
4222  -> nats
9090  -> prometheus
3000  -> grafana
```

Avoid port collisions.

---

# Multi-Stage Build Standards

Production images SHOULD use:

- builder stage
- runtime stage

Example:

```dockerfile
FROM golang:1.22 AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o server ./cmd/api

FROM alpine:latest

WORKDIR /app
COPY --from=builder /app/server ./server

CMD ["./server"]
```

---

# Image Optimization Standards

Production images SHOULD:

- remain minimal
- remove build dependencies
- avoid unnecessary shells/tools
- reduce attack surface

Preferred:

```text
alpine
scratch
```

---

# Build Cache Standards

Docker builds SHOULD:

- maximize layer caching
- separate dependency installation from source copying

Recommended:

```dockerfile
COPY go.mod go.sum ./
RUN go mod download
```

before:

```dockerfile
COPY . .
```

---

# Development Tooling Standards

Development containers MAY include:

- golangci-lint
- air
- dlv
- make
- curl
- grpcurl

Production containers SHOULD avoid unnecessary tooling.

---

# Debugging Standards

Development containers SHOULD support:

- remote debugger attachment
- hot reload
- structured logs
- trace correlation

Recommended debugger:

```text
Delve (dlv)
```

---

# Environment Separation Standards

Separate:

- local
- staging
- production

Rules:

- avoid shared credentials
- avoid shared databases
- isolate secrets

---

# Secret Management Standards

Production secrets SHOULD use:

- Vault
- AWS Secrets Manager
- Doppler
- Kubernetes Secrets
- SOPS

Avoid committing secrets into repositories.

---

# Database Migration Standards

Migrations SHOULD:

- run automatically in CI/CD
- fail deployment on migration failure
- support rollback workflows

Recommended flow:

```text
migration
  -> application startup
```

---

# Seed Execution Standards

Seed containers SHOULD:

- remain optional
- avoid accidental production execution
- support development/demo data

---

# Database Backup Standards

Production systems SHOULD support:

- automated backups
- restore verification
- retention policies

---

# Queue Worker Standards

Worker containers SHOULD:

- process jobs independently
- support horizontal scaling
- support graceful shutdown
- support retry policies

---

# Scheduler Standards

Scheduler containers SHOULD:

- isolate cron execution
- avoid duplicate scheduling
- support distributed locking when needed

---

# NATS Standards

NATS containers SHOULD:

- remain internal-only
- support auth when needed
- support clustering in production

Use NATS for:

- events
- async communication
- pub/sub workflows

---

# gRPC Standards

gRPC services SHOULD:

- support health checks
- support reflection in development
- support TLS in production

---

# Kafka Standards

Kafka containers SHOULD:

- support topic retention policies
- support observability
- support consumer-group monitoring

Avoid Kafka for unnecessarily small/simple systems.

---

# RabbitMQ Standards

RabbitMQ SHOULD:

- support dead-letter queues
- support retries
- support queue observability

---

# WebSocket Scaling Standards

Realtime systems SHOULD:

- support horizontal scaling
- use Redis pub/sub when scaling multiple instances
- support reconnect workflows

---

# SSE Standards

SSE systems SHOULD:

- support long-lived connections
- support auth validation
- support reconnect handling

---

# File Storage Standards

Use object storage for uploads.

Recommended:

```text
S3
MinIO
Cloud Storage
```

Avoid storing uploads directly in containers.

---

# Static Asset Standards

Frontend assets SHOULD:

- use separate build stages
- support cache headers
- support compression

---

# Node/Bun Standards

Frontend tooling containers MAY support:

- Vite
- Tailwind
- TypeScript
- Bun
- Node.js

Avoid bundling frontend tooling into production Go runtime containers.

---

# Reverse Proxy Standards

Reverse proxies SHOULD:

- support websocket upgrades
- support TLS
- support gzip/brotli
- support request size limits
- support rate limiting

---

# HTTPS Standards

Production systems MUST:

- use HTTPS
- support secure cookies
- support HSTS where appropriate

---

# JWT Standards

JWT secrets MUST:

- remain outside repositories
- support rotation strategies
- support expiration

---

# CSRF Standards

Browser-session applications SHOULD:

- enable CSRF middleware
- validate trusted origins
- protect state-changing routes

---

# CORS Standards

CORS SHOULD:

- whitelist trusted origins
- avoid wildcard production origins
- support credential rules intentionally

---

# Health Endpoint Standards

Applications SHOULD expose:

```text
/health
/ready
/live
```

These SHOULD support:

- Kubernetes readiness checks
- Docker health checks
- monitoring systems

---

# Metrics Standards

Applications SHOULD expose:

```text
/metrics
```

Recommended:

- Prometheus metrics
- request duration
- DB latency
- queue metrics
- websocket metrics

---

# Tracing Standards

Distributed systems SHOULD support:

- OpenTelemetry
- trace IDs
- span propagation
- cross-service tracing

---

# Log Aggregation Standards

Applications SHOULD support:

- JSON logs
- centralized log shipping
- correlation IDs

Recommended:

- Loki
- ELK
- Datadog
- CloudWatch

---

# Kubernetes Compatibility Standards

Docker stacks SHOULD remain compatible with:

- Kubernetes
- ECS
- Nomad
- Docker Swarm

Avoid local-only assumptions.

---

# Resource Limit Standards

Containers SHOULD define:

- CPU limits
- memory limits
- restart policies

Avoid unlimited production containers.

---

# Restart Policy Standards

Recommended:

```yaml
restart: unless-stopped
```

---

# Dependency Ordering Standards

Use healthcheck-based startup ordering.

Avoid relying solely on:

```yaml
depends_on
```

without readiness checks.

---

# CI Verification Standards

CI pipelines SHOULD validate:

- docker build
- compose syntax
- migrations
- tests
- linting
- vulnerability scans

---

# Vulnerability Scan Standards

Images SHOULD be scanned using:

- Trivy
- Grype
- Snyk

---

# AI Agent Rules

Generated Docker stacks MUST:

- support enterprise workflows
- support migrations
- support observability
- support realtime systems
- support secure defaults
- support scalable deployments
- avoid hardcoded secrets
- remain reproducible
