# Docker Stack Standards

## Objectives

Docker environments MUST:

- remain reproducible
- support onboarding
- support CI/CD
- support testing
- support local development
- isolate services properly

---

# Required Services

## nginx

Responsibilities:

- reverse proxy
- static file serving
- SSL termination

---

## php-fpm

Responsibilities:

- execute Lumen application
- run artisan commands
- run queues
- run scheduler

---

## mysql/postgresql

Responsibilities:

- persistent storage
- migrations
- transactional integrity

---

## redis

Responsibilities:

- caching
- queue storage
- rate limiting
- session storage if applicable

---

## mailpit/mailhog

Responsibilities:

- local email testing
- SMTP capture

---

## node

Responsibilities:

- frontend builds
- Vite
- asset compilation

---

# Recommended Structure

```text
docker/
    nginx/
    php/
    mysql/
    redis/
    supervisor/
```

---

# docker-compose Standards

Rules:

- use named volumes
- use named networks
- use .env variables
- avoid hardcoded secrets
- isolate services
- expose only required ports
- support health checks

---

# PHP Container Standards

PHP containers should include:

- PHP >= 8.2
- Composer
- PDO extensions
- Redis extension
- Opcache
- Xdebug for development

---

# Queue Worker Standards

Queue workers should:

- restart automatically
- support retries
- support failed jobs
- support graceful shutdown

---

# Scheduler Standards

Scheduler containers should:

- run Laravel scheduler
- log execution failures
- avoid duplicate executions

---

# Environment Standards

Separate:

- local
- testing
- staging
- production

Never reuse production secrets.

---

# Security Standards

Never:

- commit secrets
- expose database ports publicly unnecessarily
- run containers as root in production
- disable SSL in production

---

# Performance Standards

Production Docker should support:

- Opcache
- Redis caching
- queue workers
- optimized autoloaders
- production PHP ini tuning

---

# AI Agent Rules

Generated Docker configs MUST:

- support local onboarding
- support CI/CD
- avoid dangerous defaults
- use environment variables
- support reproducibility
- support health checks
- support logs and observability
