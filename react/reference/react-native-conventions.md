# React Native Conventions

## Scope

This document defines enterprise React Native standards for:

- React Native >= 0.76
- Expo and bare workflows
- TypeScript-first applications
- Enterprise mobile systems
- Offline-first mobile platforms

---

# Core Principles

Applications MUST:

- remain TypeScript-first
- remain scalable
- remain offline-capable
- remain localization-ready
- remain accessibility-ready
- remain secure
- remain testable

---

# Recommended Structure

```text
src/
  app/
  assets/
  components/
  config/
  constants/
  enums/
  hooks/
  i18n/
  modules/
  navigation/
  providers/
  repositories/
  screens/
  services/
  stores/
  styles/
  types/
  utils/
```

---

# Navigation Standards

Applications SHOULD:

- centralize navigation
- centralize deep linking
- support auth-aware routing
- support typed routes

Recommended:

- React Navigation

---

# Screen Standards

Screens SHOULD:

- remain lightweight
- avoid transport logic
- avoid heavy business logic
- delegate logic to hooks/services

---

# Component Standards

Components SHOULD:

- remain reusable
- support accessibility
- support localization
- support responsive layouts

---

# Styling Standards

Applications SHOULD:

- centralize theme tokens
- centralize spacing
- centralize typography
- avoid duplicated inline styles

---

# Theme Standards

Applications SHOULD:

- support dark mode
- support runtime theme switching
- support tenant branding

---

# Device Standards

Applications SHOULD:

- support tablets
- support foldables when required
- support orientation changes safely

---

# Secure Storage Standards

Sensitive data SHOULD use:

- Expo SecureStore
- iOS Keychain
- Android EncryptedSharedPreferences

Avoid insecure AsyncStorage usage for JWT.

---

# Offline Standards

Applications SHOULD:

- support offline rendering
- support optimistic updates
- support queued mutations
- support reconnect synchronization

---

# Push Notification Standards

Applications SHOULD support:

- Firebase Cloud Messaging
- APNs
- Expo Push Notifications
- deep linking from notifications
- background notifications

---

# Realtime Standards

Applications SHOULD support:

- Socket.IO
- WebSocket
- SSE
- reconnect-safe subscriptions
- stale connection recovery

---

# API Standards

Applications SHOULD:

- centralize API clients
- centralize JWT handling
- centralize retry logic
- centralize CSRF handling when required

---

# Authentication Standards

Applications SHOULD:

- support token refresh
- support biometric unlock when required
- support multi-device sessions
- support revoked-session cleanup

---

# Security Standards

Applications MUST:

- validate JWT expiration
- avoid sensitive logs
- validate deep links
- validate external URLs

---

# Performance Standards

Applications SHOULD:

- lazy-load screens
- optimize list rendering
- use FlatList virtualization
- minimize rerenders

---

# Memory Standards

Applications SHOULD:

- cleanup subscriptions safely
- cleanup listeners safely
- cleanup intervals/timeouts safely

---

# Background Task Standards

Applications SHOULD:

- support reconnect synchronization
- support safe background processing
- support battery-aware scheduling

---

# Localization Standards

Localization MUST:

- come from API JSON
- support runtime updates
- support lazy loading
- support fallback locales

Translation keys MUST use CamelCase.

---

# Accessibility Standards

Applications MUST:

- support screen readers
- support dynamic font scaling
- support sufficient contrast
- support semantic accessibility labels

---

# GraphQL Standards

Applications SHOULD:

- centralize queries/mutations
- support subscriptions
- support normalized caching

---

# Cursor Pagination Standards

Applications SHOULD:

- prefer cursor pagination
- support infinite scrolling
- support stale-safe merging

---

# Testing Standards

Applications SHOULD test:

- screens
- hooks
- repositories
- auth flows
- offline flows
- realtime flows

Recommended:

- Jest
- React Native Testing Library
- Detox

---

# Logging Standards

Applications SHOULD:

- support structured logging
- support crash reporting
- avoid sensitive payload logging

Recommended:

- Sentry
- Firebase Crashlytics

---

# CI/CD Standards

Pipelines SHOULD:

- run tests automatically
- validate type safety
- validate bundle size
- validate security scans

---

# AI Agent Rules

Generated code MUST:

- remain TypeScript-first
- remain modular
- remain scalable
- remain testable
- remain localization-ready
- remain accessibility-ready
- avoid hardcoded reusable values
- support API-driven configuration
- support offline-first architecture
