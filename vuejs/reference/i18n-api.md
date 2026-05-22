# i18n API System

## Overview

All translations are provided by backend API in JSON format.

No local translation files are allowed.

---

# Format

```json
{
  "HomeTitle": "Welcome",
  "LoginButton": "Sign In",
  "ErrorMessage": "Something went wrong"
}
```

---

# Rules

- MUST use CamelCase keys
- MUST fetch translations from API
- MUST support language switching at runtime
- MUST support fallback language

---

# Loading Flow

1. Detect user locale
2. Fetch `/i18n/{locale}`
3. Store in global i18n store
4. Provide via composable `useI18n()`

---

# API Contract

```ts
interface I18nResponse {
  locale: string;
  messages: Record<string, string>;
}
```

---

# Rules

- MUST NOT hardcode strings in UI
- MUST cache translations locally
- MUST refresh when locale changes

---

# AI Agent Rules

- always replace static text with i18n keys
- enforce API-driven translation only
