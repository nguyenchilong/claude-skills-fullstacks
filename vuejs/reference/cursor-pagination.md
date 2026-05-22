# Cursor-Based Pagination Standard

## Overview

All list APIs MUST use cursor-based pagination instead of offset pagination.

---

# Schema

```ts
export interface CursorPage<T> {
  items: T[];
  nextCursor?: string;
  prevCursor?: string;
  hasMore: boolean;
}
```

---

# API Contract

```http
GET /items?cursor=abc123&limit=20
```

Response:

```json
{
  "items": [],
  "nextCursor": "xyz789",
  "hasMore": true
}
```

---

# Rules

- MUST use cursor, NOT offset
- MUST support infinite scroll
- MUST support bidirectional navigation if required

---

# Frontend Rules

- MUST store last cursor only
- MUST NOT rely on page numbers
- MUST merge results incrementally

---

# Performance Rules

- MUST limit default page size
- MUST support lazy loading
- MUST avoid full dataset fetch

---

# AI Agent Rules

- always enforce cursor pagination in generated APIs
- reject offset-based pagination patterns

---

# Supporting Notes

This system is designed for:

- large-scale datasets
- real-time feeds
- mobile-first performance optimization
