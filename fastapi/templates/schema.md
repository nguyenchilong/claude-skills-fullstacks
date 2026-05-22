# Schema Template Standards

Schemas MUST:

- remain typed
- remain reusable
- validate input strictly
- avoid business logic
- support OpenAPI generation
- support localization-ready responses
- support cursor pagination

Use:

- Pydantic v2
- explicit typing
- enums
- field validation

---

# Recommended Structure

```text
app/
  schemas/
    common/
    auth/
    users/
    orders/
```

---

# Example Request Schema

```python
from pydantic import BaseModel
from pydantic import ConfigDict
from pydantic import EmailStr
from pydantic import Field


class CreateUserRequest(BaseModel):
    model_config = ConfigDict(
        extra='forbid',
        str_strip_whitespace=True,
    )

    email: EmailStr = Field(
        max_length=255,
        description='User email address',
    )

    full_name: str = Field(
        min_length=1,
        max_length=255,
        description='User full name',
    )
```

---

# Example Response Schema

```python
from datetime import datetime

from pydantic import BaseModel


class UserResponse(BaseModel):
    id: int
    email: str
    full_name: str
    created_at: datetime
```

---

# Cursor Pagination Schema

```python
from pydantic import BaseModel
from pydantic import Field


class CursorPaginationQuery(BaseModel):
    cursor: str | None = None

    limit: int = Field(
        default=20,
        ge=1,
        le=100,
    )
```

---

# Standard Paginated Response

```python
from typing import Generic
from typing import TypeVar

from pydantic import BaseModel


T = TypeVar('T')


class CursorPaginationResponse(BaseModel, Generic[T]):
    items: list[T]
    next_cursor: str | None
    has_more: bool
```

---

# Validation Standards

Schemas MUST:

- validate lengths
- validate enums
- validate ranges
- validate formats
- reject unknown fields when appropriate

Avoid weak validation.

---

# Enum Standards

Use enums for:

- statuses
- roles
- event types
- fixed business values

Avoid magic strings.

---

# Localization Standards

Schemas should support:

- translation keys
- machine-readable errors
- stable response formats

Avoid hardcoded user-facing text.

---

# Security Standards

Schemas should:

- validate uploads
- validate content types
- validate IDs
- validate pagination cursors
- validate JWT payload structures

---

# GraphQL Standards

GraphQL input/output types should:

- mirror validation rules
- remain typed
- avoid duplicated structures

---

# OpenAPI Standards

Schemas MUST:

- include descriptions
- include examples when needed
- support generated documentation

---

# AI Agent Rules

Generated schemas MUST:

- remain typed
- remain reusable
- support strict validation
- support OpenAPI generation
- support localization-ready responses
- support scalable architecture
- avoid duplicated schema logic
