# Performance Standards

## Scope

This document defines enterprise performance standards for React and React Native applications.

---

# Core Principles

Applications MUST:

- remain responsive under load
- minimize unnecessary renders
- optimize network usage
- reduce bundle size

---

# Rendering Optimization

Applications SHOULD:

- use memoization (React.memo)
- use useMemo and useCallback properly
- avoid inline object creation in JSX

---

# List Performance

Lists MUST:

- use virtualization
- avoid full re-render

Recommended:

- FlatList (React Native)
- react-window / react-virtualized (Web)

---

# Network Performance

Applications SHOULD:

- batch requests
- debounce input calls
- cache API responses

---

# Code Splitting

Applications SHOULD:

- lazy load routes
- split feature modules

---

# Bundle Optimization

Applications SHOULD:

- remove unused dependencies
- tree-shake imports
- avoid heavy libraries when possible

---

# Image Optimization

Applications SHOULD:

- use lazy loading
- use responsive images
- compress assets

---

# State Optimization

Applications SHOULD:

- avoid global state overuse
- isolate state per module

---

# Realtime Performance

Realtime systems SHOULD:

- throttle events
- batch updates
- avoid flooding UI updates

---

# Memory Management

Applications MUST:

- cleanup listeners
- remove subscriptions
- prevent memory leaks

---

# Mobile Performance

React Native SHOULD:

- avoid heavy JS threads
- use native modules when needed
- optimize bridge communication

---

# Profiling

Applications SHOULD:

- use React Profiler
- monitor render times
- detect bottlenecks

---

# Caching Strategy

Applications SHOULD:

- cache API responses
- cache computed values

---

# AI Agent Rules

Generated code MUST:

- avoid unnecessary re-renders
- avoid heavy computations in render
- prefer efficient data structures
