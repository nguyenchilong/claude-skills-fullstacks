# WordPress Docker Stack Standards

## Purpose

Defines enterprise Docker standards for WordPress environments.

---

# Core Containers

Recommended stack:
- nginx
- php-fpm
- mysql/mariadb
- redis
- mailhog/mailpit
- node
- composer

---

# Example Structure

```text
docker/
  nginx/
  php/
  mysql/
  redis/
  mailhog/
```

---

# Environment Standards

Environments SHOULD support:
- local
- development
- staging
- production

---

# Container Standards

Containers MUST:
- remain stateless where practical
- avoid hardcoded secrets
- support environment variables
- support health checks

---

# nginx Standards

nginx SHOULD:
- enable gzip
- support HTTPS
- deny dangerous file access
- restrict PHP execution paths

---

# php-fpm Standards

php-fpm SHOULD:
- disable dangerous functions when possible
- optimize workers
- support opcache

---

# Redis Standards

Redis SHOULD:
- use authentication
- isolate environments
- avoid public exposure

---

# Database Standards

Databases SHOULD:
- use persistent volumes
- support backups
- isolate production access

---

# Mail Standards

Development environments SHOULD:
- use Mailhog or Mailpit
- avoid sending real production emails

---

# Docker Compose Standards

compose files SHOULD:
- remain modular
- use named networks
- use named volumes
- avoid duplicated configuration

---

# Build Standards

Builds SHOULD:
- remain reproducible
- support caching
- minimize image size

---

# AI Agent Rules

Generated Docker stacks MUST:
- remain production-safe
- avoid insecure defaults
- remain environment-aware

---

# FINAL RULE

Infrastructure consistency is mandatory.
