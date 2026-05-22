# Environment Standards (Enterprise AI System)

## Purpose

Defines environment isolation and deployment rules for all systems.

---

# Environments

- development
- staging
- production

---

# Isolation Rules

- MUST isolate databases per environment
- MUST isolate cache layers per environment
- MUST isolate secrets per environment

---

# Deployment Rules

- MUST deploy production ONLY via CI/CD
- MUST NOT allow manual production changes
- MUST support rollback strategy

---

# Data Rules

- production data MUST NOT be copied to lower environments
- sensitive data MUST be anonymized in non-prod environments

---

# Configuration Binding

- MUST bind environment config from Config Management API
- MUST NOT rely on static .env for business logic

---

# Failure Safety Rules

- MUST support failover environment
- MUST support blue-green deployment

---

# AI Agent Rules

- NEVER deploy directly to production
- ALWAYS validate environment before execution
