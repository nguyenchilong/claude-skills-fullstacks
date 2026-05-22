# Docker Stack Standards

This document defines local and production-oriented Docker standards for FastAPI systems.

---

# Goals

Docker environments MUST:

- remain reproducible
- remain isolated
- remain scalable
- remain observable
- support local development
- support CI/CD

---

# Required Services

Recommended docker-compose stack:

- app
- nginx
- postgres
- redis
- migration runner
- worker
- scheduler
- mailpit/mailhog
- websocket service
- node/bun tooling when frontend exists

---

# Recommended Structure

```text
docker/
  nginx/
  postgres/
  redis/
  app/
  worker/

docker-compose.yml
Dockerfile
```

---

# Application Container Standards

Application containers should:

- use slim images
- avoid root user
- support health checks
- support graceful shutdown
- support deterministic builds

Recommended:

```dockerfile
FROM python:3.12-slim

```

---

# Dockerfile Standards

Dockerfiles SHOULD:

- minimize layers
- use pinned dependencies
- support caching
- separate build/runtime concerns
- avoid unnecessary packages

---

# Example Multi-stage Build

```dockerfile
FROM python:3.12-slim AS builder

WORKDIR /app

COPY pyproject.toml poetry.lock ./

RUN pip install poetry
RUN poetry install --no-root

FROM python:3.12-slim

WORKDIR /app

COPY --from=builder /usr/local /usr/local
COPY . .

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
```

---

# docker-compose Standards

Services should support:

- named networks
- named volumes
- health checks
- restart policies
- dependency ordering

---

# Database Standards

PostgreSQL containers should:

- use persistent volumes
- support backups
- support health checks
- use timezone configuration

---

# Redis Standards

Redis containers should:

- support persistence when required
- use auth in non-local environments
- isolate cache namespaces

---

# Migration Runner Standards

Use dedicated migration services.

Recommended:

```yaml
migrate:
  build: .
  command: ["./scripts/db_migrate.sh", "up"]
```

Avoid running migrations manually inside app containers.

---

# Worker Standards

Worker containers should support:

- retries
- graceful shutdown
- observability
- queue isolation

---

# Nginx Standards

Nginx should support:

- reverse proxy
- gzip
- websocket upgrade
- TLS termination
- rate limiting
- static file caching

---

# Health Check Standards

Applications should expose:

```text
/health
/ready
```

Health checks should validate:

- DB connectivity
- Redis connectivity
- worker state when needed

---

# Environment Standards

Use dotenv for:

- infrastructure credentials
- long-term configuration

Avoid placing runtime business settings into dotenv.

---

# Secrets Standards

Never hardcode:

- JWT secrets
- DB passwords
- API keys
- cloud credentials

Use:

- Docker secrets
- CI/CD secrets
- vault systems
- environment injection

---

# Observability Standards

Containers should support:

- structured logs
- metrics
- tracing
- centralized log aggregation

---

# Development Standards

Development environments should support:

- hot reload
- debugger attachment
- mounted source code
- local mail testing
- local Swagger access
- local GraphQL playground when enabled

Recommended:

```bash
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

---

# Production Standards

Production environments should:

- use immutable images
- use resource limits
- use autoscaling
- support rolling deploys
- support zero-downtime deployment
- avoid dev dependencies
- avoid mounted source code
- use health checks
- define CPU and memory limits
- define readiness and liveness probes

---

# Security Standards

Containers should:

- avoid privileged mode
- avoid root execution
- minimize attack surface
- use pinned image versions
- scan dependencies/images
- rotate secrets regularly

---

# SSE / WebSocket Standards

Nginx MUST support:

```nginx
proxy_set_header Upgrade $http_upgrade;
proxy_set_header Connection "upgrade";
```

for:

- WebSocket
- SSE
- realtime subscriptions

---

# Queue Standards

Workers should support:

- queue isolation
- retries
- delayed jobs
- dead-letter queues
- metrics

---

# CI/CD Standards

Docker systems should support:

- deterministic builds
- build caching
- image scanning
- automated testing
- migration execution

---

# AI Agent Rules

Generated Docker stacks MUST:

- remain reproducible
- support scalable architecture
- support CI/CD
- support observability
- support security best practices
- support migration automation
- support FastAPI development workflows
- support local development
- support health checks
- support FastAPI realtime systems

---

# Docker Compose Example

```yaml
version: '3.9'

services:
  app:
    build:
      context: .
      dockerfile: Dockerfile
    container_name: fastapi-app
    restart: unless-stopped
    env_file:
      - .env
    ports:
      - '8000:8000'
    volumes:
      - ./:/app
    depends_on:
      postgres:
        condition: service_healthy
      redis:
        condition: service_healthy
    healthcheck:
      test: ['CMD', 'curl', '-f', 'http://localhost:8000/health']
      interval: 30s
      timeout: 10s
      retries: 5
    networks:
      - backend

  nginx:
    image: nginx:stable
    container_name: fastapi-nginx
    restart: unless-stopped
    ports:
      - '80:80'
      - '443:443'
    volumes:
      - ./docker/nginx/default.conf:/etc/nginx/conf.d/default.conf
    depends_on:
      - app
    networks:
      - backend

  postgres:
    image: postgres:16
    container_name: fastapi-postgres
    restart: unless-stopped
    environment:
      POSTGRES_DB: app
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres
    ports:
      - '5432:5432'
    volumes:
      - postgres-data:/var/lib/postgresql/data
    healthcheck:
      test: ['CMD-SHELL', 'pg_isready -U postgres']
      interval: 10s
      timeout: 5s
      retries: 5
    networks:
      - backend

  redis:
    image: redis:7
    container_name: fastapi-redis
    restart: unless-stopped
    ports:
      - '6379:6379'
    healthcheck:
      test: ['CMD', 'redis-cli', 'ping']
      interval: 10s
      timeout: 5s
      retries: 5
    networks:
      - backend

  mailpit:
    image: axllent/mailpit
    container_name: fastapi-mailpit
    restart: unless-stopped
    ports:
      - '8025:8025'
      - '1025:1025'
    networks:
      - backend

  worker:
    build:
      context: .
      dockerfile: Dockerfile
    command: ['python', '-m', 'app.workers.main']
    restart: unless-stopped
    env_file:
      - .env
    depends_on:
      redis:
        condition: service_healthy
      postgres:
        condition: service_healthy
    networks:
      - backend

  migrate:
    build:
      context: .
      dockerfile: Dockerfile
    command: ['./scripts/db_migrate.sh', 'up']
    env_file:
      - .env
    depends_on:
      postgres:
        condition: service_healthy
    networks:
      - backend

networks:
  backend:

volumes:
  postgres-data:
```

---

# Example Health Endpoint

```python
@router.get('/health')
async def health_check():
    return {
        'status': 'ok',
    }
```
