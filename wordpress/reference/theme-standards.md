# WordPress Theme Standards

## Purpose

Defines architecture and implementation rules for enterprise WordPress themes.

---

# Theme Architecture

Themes SHOULD remain presentation-focused.

Business logic SHOULD live in:
- services
- repositories
- helper layers
- plugins where appropriate

---

# Recommended Structure

```text
theme/
  assets/
    css/
    js/
    scss/
    images/
  inc/
  template-parts/
  languages/
  templates/
  functions.php
  style.css
```

---

# Template Rules

Templates MUST:
- remain minimal
- avoid complex queries inline
- avoid duplicated logic

Templates SHOULD:
- use template parts
- use helper functions
- support reusable layouts

---

# Asset Rules

## SCSS

Use:

```text
scss/
  abstracts/
  base/
  components/
  layouts/
  pages/
```

---

# JavaScript Rules

JavaScript MUST:
- remain modular
- avoid inline scripts
- avoid duplicated event handlers

---

# Responsive Standards

Themes MUST:
- support mobile-first layouts
- support accessibility
- support responsive images

---

# Accessibility Standards

Themes MUST:
- support keyboard navigation
- support semantic HTML
- support screen readers
- maintain color contrast accessibility

---

# Performance Standards

Themes SHOULD:
- lazy-load images
- minimize render-blocking assets
- optimize font loading
- minimize DOM complexity

---

# Security Standards

Themes MUST:
- escape output
- sanitize input
- validate nonces

---

# i18n Standards

Themes MUST:
- use translation functions
- load text domains correctly
- avoid hardcoded user-facing text

---

# AI Agent Rules

Generated themes MUST:
- separate layout and business logic
- remain reusable
- remain accessible
- remain responsive
- remain secure

---

# FINAL RULE

Themes are UI systems, not business-logic containers.
