# Global Standards (Enterprise AI System)

## Purpose

Defines universal engineering principles applied across all systems, languages, and infrastructures.

---

# Core Principles

## 1. No Hardcoding Policy

- MUST NOT hardcode:
	- API URLs
	- environment values
	- feature flags
	- business rules

- MUST use:
	- Config API
	- environment injection
	- feature flag service

---

## 2. Layered Architecture Enforcement

All systems MUST follow:

```
UI Layer → Service Layer → Repository Layer → Infrastructure Layer
```

- MUST NOT bypass layers
- MUST isolate business logic from UI

---

## 3. Logging Standards

- MUST use structured JSON logs
- MUST include trace_id in every request
- MUST sanitize PII before logging

---

## 4. Error Handling Standard

- MUST use unified error format:

```json
{
  "code": "ERROR_CODE",
  "message": "Human readable message",
  "trace_id": "uuid"
}
```

- MUST NOT expose stack traces in production

---

## 5. AI Agent Rules

- MUST follow architecture strictly
- MUST NOT generate insecure defaults
- MUST enforce security standards automatically
