# Performance Standards (Vue 3)

## Overview

Defines performance optimization rules for large-scale Vue applications.

---

# Rendering Optimization

- MUST use lazy loading for routes
- MUST use dynamic imports for large components
- MUST avoid unnecessary reactivity

---

# State Optimization

- MUST split Pinia stores by domain
- MUST avoid global reactive pollution

---

# List Rendering

- MUST use virtual scrolling for large datasets
- MUST use cursor pagination

---

# Network Optimization

- MUST debounce API calls
- MUST batch requests where possible
- MUST cache repeated requests

---

# Bundle Optimization

- MUST enable code splitting
- MUST remove unused dependencies
- MUST tree-shake UI components

---

# Caching Strategy

- MUST use memory cache for frequent API calls
- MUST use local storage cache for offline support

---

# Real-Time Optimization

- MUST throttle WebSocket events
- MUST batch event updates

---

# Rules

- NO blocking synchronous operations in UI
- NO unnecessary re-renders
- NO full dataset fetch for lists

---

# AI Agent Rules

- always optimize generated components
- enforce lazy loading by default
- prevent over-fetching patterns
