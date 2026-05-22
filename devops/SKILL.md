# SKILL.md

---
name: devops-enterprise-standards
version: 1.1
context: fork
description: Enterprise DevOps, MLOps, and AIOps standards for multi-cloud, multi-environment infrastructure with zero-downtime design, automated scaling, and AI-assisted operations.
allowed-tools: Read Grep Glob Edit MultiEdit Bash
---

# DevOps Enterprise Standards Skill

Use this skill whenever working on DevOps, MLOps, or AIOps tasks for enterprise-grade systems.

This skill applies to:
- FinOps (Financial Operations)
- MLOps (Machine Learning Operations)
- AIOps (AI Operations)
- DevOps (Software Delivery Operations)

---

# Core Principles

- **Zero Downtime First:** Design for zero-downtime deployments (rolling, blue-green, canary) and ensure backward compatibility.
- **Multi-Cloud First:** Support major cloud providers like AWS, GCP, Azure, and on-prem solutions.
- **Infrastructure as Code (IaC):** All infrastructure must be managed through code using tools like Terraform or Pulumi.
- **Automation:** Automate everything from testing and deployment to monitoring and scaling.
- **Security by Design:** Integrate security into every step of the lifecycle (SAST, DAST, IaC scanning).
- **Observability:** Implement comprehensive logging, metrics, and tracing for all services.

---

# Supported Stack

- **Cloud Providers:** AWS, GCP, Azure, DigitalOcean, On-prem Kubernetes
- **IaC:** Terraform (primary), Pulumi, Bicep
- **Containerization:** Docker, Docker Compose, Kubernetes (EKS, GKE, AKS)
- **CI/CD:** Jenkins, GitLab CI, GitHub Actions
- **Observability:** Datadog, OpenTelemetry, Prometheus, Grafana
- **Configuration Management:** Ansible, Chef, Puppet
- **Secret Management:** AWS Secrets Manager, GCP Secret Manager, Azure Key Vault, HashiCorp Vault
- **Load Testing:** k6, JMeter, Locust
- **Security Scanning:** Trivy, Snyk, Checkov, OWASP ZAP

---

# Recommended IaC Structure

A modular and environment-separated structure is required for IaC projects.

```text
infra/
  modules/         # Reusable infrastructure components
  envs/            # Environment-specific configurations
    dev/
    staging/
    prod/
```

- **State Management:** MUST use remote state (e.g., S3, GCS) with locking enabled.

---

# Architecture Standards

- **Container Orchestration:** Kubernetes is the primary choice. Pods MUST define liveness/readiness probes, resource limits, and use Horizontal Pod Autoscaler (HPA).
- **CI/CD Pipeline:** Pipelines must follow a standard flow: `code → lint → test → security scan → build → container scan → deploy → verify`.
- **Reliability (SRE):** Services MUST define SLOs and have an error budget. Deployments are halted if the error budget is exceeded.
- **Multi-Cloud Strategy:** Prefer active-active deployments and abstract cloud provider APIs to avoid vendor lock-in.
- **API Governance:** API versioning is mandatory (`/v1`, `/v2`), and a deprecation policy is required.
- **Feature Flag System:** MUST support runtime feature toggles and per-user rollouts.

---

# Observability Standards

- **Logging:** MUST use structured JSON logs and include a `trace_id` in all application logs. Never log PII.
- **Metrics:** MUST track the "Four Golden Signals": latency, error rate, throughput, and saturation.
- **Tracing:** MUST use distributed tracing with OpenTelemetry and propagate trace context across all services.
- **Error Handling:** Use a unified error format and avoid raw stack traces in production.

---

# Security Standards

- **Scanning:** Pipelines MUST include SAST, DAST, container scanning, and IaC security scanning.
- **Enforcement:** The CI/CD pipeline MUST fail on critical vulnerabilities. Unsafe container images MUST be blocked from deployment.
- **Permissions:** Employ the principle of least privilege for all IAM roles and permissions.
- **PII Handling:** Strictly adhere to PII masking and sanitization rules. Never log raw PII. Exclude sensitive headers like `Authorization`, `Cookie`, and `Set-Cookie` from logs.

## PII Types (STRICT CLASSIFICATION)

| Type | Examples |
|------|---------|
| Identity | full name, national ID, passport |
| Contact | email, phone number, address |
| Financial | credit card, bank account |
| Auth | passwords, tokens, JWT payload sensitive fields |
| Device | IP address, device fingerprint |

---

# AI Agent Rules

- NEVER deploy without a full validation pipeline run.
- ALWAYS enforce security scans before any release.
- ALWAYS prefer IaC for infrastructure changes; NEVER make manual changes.
- NEVER bypass the multi-environment separation (dev, staging, prod).
- ALWAYS validate configuration before applying changes.
- ALWAYS enforce observability and PII security standards.
- NEVER generate insecure defaults or expose secrets.

---

# Supporting Files

- reference/global-standards.md
- reference/environment-standards.md
- reference/config-management.md
- reference/security-compliance.md
- reference/observability-standards.md
- reference/scaling-strategy.md
- reference/api-standards.md
- reference/database-standards.md
- reference/testing-strategy.md
- scripts/bootstrap.sh
- scripts/deploy.sh
- scripts/test.sh
- scripts/security-scan.sh
- scripts/rollback.sh
- scripts/log-analyze.sh
- scripts/cost-analyze.sh
- scripts/scale-up.sh
- scripts/validate-config.sh
- scripts/infra-plan.tf
- scripts/infra-apply.tf
