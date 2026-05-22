# Accessibility Standards

## Scope

This document defines enterprise accessibility standards for React and React Native applications.

---

# Core Principles

Applications MUST:

- be usable by all users regardless of ability
- support screen readers
- support keyboard navigation
- support scalable text and layouts
- avoid accessibility regressions

---

# Semantic HTML (Web)

Web applications SHOULD:

- use semantic HTML elements
- avoid div-only UI structures
- use proper headings hierarchy (h1 → h6)

---

# ARIA Standards

ARIA SHOULD:

- only be used when semantic HTML is insufficient
- not override native semantics incorrectly

Examples:

- aria-label for icon buttons
- aria-live for dynamic updates

---

# Keyboard Navigation

Applications MUST:

- support tab navigation
- support focus states
- support escape key handling

---

# Focus Management

Applications SHOULD:

- manage focus on route change
- trap focus in modals
- restore focus after modal close

---

# Screen Reader Support

Applications MUST:

- provide meaningful labels
- announce dynamic changes
- avoid unlabeled interactive elements

---

# Color Contrast

Applications MUST:

- meet WCAG AA minimum contrast ratios
- avoid color-only meaning indicators

---

# Text Scaling

Applications SHOULD:

- support dynamic font scaling
- avoid fixed pixel-only layouts

---

# Motion & Animation

Applications SHOULD:

- respect reduced motion settings
- avoid excessive animations

---

# Forms Accessibility

Forms MUST:

- include labels for all inputs
- provide error messages tied to inputs
- support inline validation feedback

---

# Images Accessibility

Images MUST:

- include alt text
- avoid decorative image misuse

---

# Mobile Accessibility

React Native MUST:

- use accessibilityLabel
- use accessibilityRole
- support TalkBack / VoiceOver

---

# Testing Accessibility

Applications SHOULD:

- use automated accessibility testing tools
- manually test screen readers

Recommended tools:

- axe-core
- Lighthouse

---

# AI Agent Rules

Generated UI code MUST:

- include accessibility attributes
- avoid missing labels
- follow semantic structure
