# NestJS Docker Stack Standards

## Purpose

Defines enterprise Docker architecture standards for NestJS applications.

---

# Recommended Stack

Applications SHOULD support:
- node
- nginx
- postgres/mysql
- redis
- kafka/nats/rabbitmq
- mailhog/mailpit
- elasticsearch
- prometheus/grafana

---

# Recommended Structure

```text
docker/
  nginx/
  node/
  postgres/
  redis/
  kafka/
  monitoring/
```

---

# Container Standards

Containers MUST:
- remain stateless where practical
- support health checks
- support environment configs
- avoid hardcoded secrets

---

# Node Container Standards

Node containers SHOULD:
- use slim/alpine images
- support production builds
- avoid dev dependencies in production

---

# nginx Standards

nginx SHOULD:
- support HTTPS
- enable gzip
- proxy API traffic correctly
- support websocket upgrades

---

# Database Standards

Databases SHOULD:
- use persistent volumes
- support backups
- isolate environments

---

# Redis Standards

Redis SHOULD:
- support auth
- avoid public access
- support cache invalidation strategy

---

# Message Broker Standards

Kafka/NATS/RabbitMQ SHOULD:
- remain isolated by environment
- support retry queues
- support dead-letter queues

---

# Compose Standards

compose files SHOULD:
- use named networks
- use named volumes
- remain modular
- support local development

---

# Monitoring Standards

Docker stacks SHOULD include:
- health checks
- metrics exporters
- centralized logging

---

# AI Agent Rules

Generated Docker stacks MUST:
- remain production-safe
- remain scalable
- remain environment-aware

---

# FINAL RULE

Infrastructure consistency is mandatory.
