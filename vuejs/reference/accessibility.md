# Accessibility Standards (Vue 3 Enterprise)

## Overview

Defines accessibility requirements for all Vue 3 applications to ensure WCAG compliance and inclusive UX.

---

# Core Principles

- MUST comply with WCAG 2.1 AA minimum
- MUST support keyboard navigation
- MUST support screen readers
- MUST NOT rely on color alone for meaning

---

# Semantic Rules

- MUST use semantic HTML elements
- MUST avoid div-only UI structure
- MUST use ARIA attributes only when necessary

---

# Keyboard Navigation

- MUST support tab order navigation
- MUST support ESC key for modal close
- MUST support ENTER/SPACE activation

---

# Screen Reader Support

- MUST provide aria-label for interactive elements
- MUST announce dynamic content updates
- MUST use aria-live regions where needed

---

# Focus Management

- MUST manage focus when modals open/close
- MUST trap focus inside modals
- MUST restore focus after navigation

---

# Testing Rules

- MUST test accessibility using automated tools
- MUST validate with screen reader simulation

---

# AI Agent Rules

- always generate accessible components
- enforce semantic HTML by default
- never ignore ARIA requirements
