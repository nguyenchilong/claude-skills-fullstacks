# Theme System (Vue 3 Enterprise)

## Overview

Defines dynamic theme architecture for Vue 3 applications.

Supports:

- light/dark mode
- custom theme tokens
- runtime theme switching

---

# Core Principles

- MUST NOT hardcode colors
- MUST use design tokens from API
- MUST support runtime theme switching

---

# Theme Schema

```ts
interface ThemeConfig {
  mode: 'light' | 'dark' | 'system';
  colors: Record<string, string>;
  spacing: Record<string, string>;
  radius: Record<string, string>;
}
```

---

# Architecture

```
Theme API
  ↓
Theme Store (Pinia)
  ↓
Theme Composable
  ↓
Vue Components
```

---

# Rules

- MUST load theme at app bootstrap
- MUST persist user preference locally
- MUST fallback to default theme if API fails

---

# CSS Strategy

- MUST use SCSS variables mapped to theme tokens
- MUST avoid inline styles

---

# Runtime Switching

- MUST update theme without reload
- MUST apply CSS variables dynamically

---

# AI Agent Rules

- always use API-driven theme system
- never generate hardcoded color values
