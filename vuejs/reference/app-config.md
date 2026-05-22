# Application Configuration (API-Driven)

## Overview

This file defines the runtime configuration system for Vue 3 enterprise applications.

All configuration MUST be fetched from backend API at runtime.

---

# Core Principles

- NO hardcoded config values in frontend
- ALL feature flags come from API
- Config must support live updates
- Config must be cached with invalidation

---

# Schema

```ts
export interface AppConfig {
  appName: string;
  environment: 'dev' | 'staging' | 'prod';
  features: Record<string, boolean>;
  limits: Record<string, number>;
  ui: {
    theme: string;
    layout: string;
  };
}
```

---

# Bootstrap Flow

1. App starts
2. Fetch `/config` from API
3. Store in global Pinia store
4. Render UI only after config is loaded

---

# Rules

- MUST block UI rendering until config is loaded
- MUST support fallback config for offline mode
- MUST version config schema

---

# AI Agent Rules

- never generate static config files
- always depend on API-driven config layer
