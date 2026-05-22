# Model Template Standards

Models MUST:

- represent database entities
- remain normalized
- support comments/documentation
- support timestamps
- support typing
- support scalable indexing

Use:

- SQLAlchemy 2.x
- typed ORM mappings
- explicit constraints
- enums

---

# Example Model

```python
from datetime import datetime
from enum import Enum

from sqlalchemy import BigInteger
from sqlalchemy import DateTime
from sqlalchemy import Enum as SqlEnum
from sqlalchemy import String
from sqlalchemy import func

from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column

from app.database.base import Base


class UserStatus(str, Enum):
    ACTIVE = 'ACTIVE'
    INACTIVE = 'INACTIVE'


class User(Base):
    __tablename__ = 'users'

    id: Mapped[int] = mapped_column(
        BigInteger,
        primary_key=True,
        autoincrement=True,
        comment='Primary key',
    )

    email: Mapped[str] = mapped_column(
        String(255),
        unique=True,
        nullable=False,
        index=True,
        comment='Unique user email address',
    )

    full_name: Mapped[str] = mapped_column(
        String(255),
        nullable=False,
        comment='User full name',
    )

    status: Mapped[UserStatus] = mapped_column(
        SqlEnum(UserStatus),
        nullable=False,
        default=UserStatus.ACTIVE,
        comment='User status',
    )

    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True),
        nullable=False,
        server_default=func.now(),
        comment='Created timestamp',
    )

    updated_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True),
        nullable=False,
        server_default=func.now(),
        onupdate=func.now(),
        comment='Updated timestamp',
    )
```

---

# Model Design Standards

## General Rules
Models should:
- remain focused
- avoid service-layer logic
- avoid transport-layer logic
- avoid large computed workflows

## Naming and Comments
- Table names should use `snake_case` and be plural (e.g., `users`, `payment_transactions`).
- Columns should have explicit, unambiguous names and include comments, especially for business-critical fields. Avoid generic names like `value` or `status2`.

## Data Types and Constraints
- **Numeric Types**: Never use `FLOAT` or `DOUBLE` for financial calculations. Use `Numeric(20, 8)` or integer minor units (e.g., cents).
- **Enums**: Use uppercase string values for enums (e.g., `ACTIVE`, `PENDING`).
- **JSON Columns**: JSON columns should have a controlled schema and validation, not be used for arbitrary payloads.
- **Constraints**: Define `unique`, `foreign key`, and `check` constraints at the database level, not just in the application.

## Timestamps and Auditing
- **Timestamps**: All models should include `created_at` and `updated_at`. Use a nullable `deleted_at` for soft-delete systems.
- **Audit Fields**: Critical tables should include `created_by`, `updated_by`, and `deleted_by` for audit tracking.

## Relationships and Keys
- **Relationships**: Should be explicit, with intentional cascade behavior defined. Avoid circular dependencies.
- **Primary Keys**: `BIGINT` is preferred for internal systems, while `UUID`/`ULID` can be used for public-facing distributed systems to avoid enumeration risks.

## Performance
- **Indexes**: Should be created intentionally to support query patterns and pagination. Index foreign keys and columns used for ordering.
- **Cursor Pagination**: Ordering columns for cursor pagination should be indexed and immutable if possible (e.g., `id`, `created_at`).

## Special Table Types
- **Settings Table**: A `settings` table can be used for dynamic, runtime configuration like feature flags.
- **File Storage**: Models related to files should store metadata (storage key, mime type, checksum) rather than raw binary data in the database.
- **Event Sourcing**: When using event sourcing, prefer append-only tables with immutable, versioned events.

## System Architecture
- **Multi-Tenancy**: Systems should isolate tenant data, include tenant identifiers in models, and validate tenant boundaries.
- **Security**: Models should not store plaintext secrets and should support encryption where required.

---

# AI Agent Rules

Generated models MUST:

- use typed SQLAlchemy mappings
- include comments
- support timestamps
- support scalable indexing
- support enums/constants
- support localization-ready systems
- support scalable architecture
- avoid duplicated business values
- support deterministic pagination
- support audit workflows
- support financial-safe numeric handling
- support strong relational integrity
- avoid weak typing
- avoid magic string statuses
