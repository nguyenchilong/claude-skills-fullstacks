# Scaling Strategy (Enterprise AI System)

## Purpose

Defines autoscaling and capacity management rules for distributed systems.

---

# 1. Scaling Principles

- MUST scale horizontally first
- MUST prefer stateless services
- MUST avoid manual scaling

---

# 2. Autoscaling Rules

- MUST use CPU + memory thresholds
- MUST use request-based scaling (RPS)
- MUST support queue-based scaling

---

# 3. Kubernetes Scaling

- MUST use Horizontal Pod Autoscaler (HPA)
- MUST define resource limits
- MUST define readiness + liveness probes

---

# 4. Load Management

- MUST implement backpressure
- MUST use rate limiting under stress
- MUST queue requests when overloaded

---

# 5. Multi-Region Scaling

- MUST support active-active architecture
- MUST support failover routing

---

# 6. Cost Optimization (FinOps)

- MUST scale down idle resources
- MUST use spot/preemptible instances
- MUST monitor cost per service

---

# 7. Performance Rules

- MUST prevent cold-start bottlenecks
- MUST cache frequently used data
- MUST use CDN for static assets

---

# 8. AI Agent Rules

- ALWAYS recommend scaling improvements
- NEVER hardcode resource limits
