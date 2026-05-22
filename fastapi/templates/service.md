# Service Template Standards

Services MUST:

- contain business logic
- remain framework-light
- remain reusable
- remain testable
- avoid transport concerns
- avoid direct HTTP concerns

Services should:

- orchestrate repositories
- enforce business rules
- handle transactions
- emit events when needed

---

# Example Service

```python
from sqlalchemy.ext.asyncio import AsyncSession

from app.models.user import User

from app.repositories.user_repository import UserRepository

from app.schemas.users.create_user_request import CreateUserRequest


class UserService:
    def __init__(
        self,
        db: AsyncSession,
        user_repository: UserRepository,
    ):
        self.db = db
        self.user_repository = user_repository

    async def create_user(
        self,
        payload: CreateUserRequest,
    ) -> User:
        existing_user = await self.user_repository.find_by_email(
            payload.email,
        )

        if existing_user:
            raise ValueError('Users.EmailAlreadyExists')

        user = User(
            email=payload.email,
            full_name=payload.full_name,
        )

        await self.user_repository.create(user)

        await self.db.commit()
        await self.db.refresh(user)

        return user
```

---

# Service Rules

Services should:

- remain deterministic
- remain focused
- remain composable
- avoid duplicated logic
- avoid ORM leakage into routers

---

# Transaction Standards

Services should:

- manage transactions intentionally
- rollback safely on failure
- avoid partial writes

Large workflows may require:

- saga patterns
- event-driven coordination
- outbox patterns

---

# Repository Standards

Services should access databases via repositories.

Avoid:

- inline SQL in routers
- duplicated ORM queries
- repeated filtering logic

---

# Validation Standards

Services should:

- enforce business validation
- validate ownership rules
- validate permissions
- validate workflow constraints

---

# Event Standards

Services may emit:

- domain events
- websocket events
- queue events
- microservice events

Recommended:

- NATS
- Kafka
- RabbitMQ
- Redis streams

---

# Realtime Standards

Realtime workflows should:

- avoid blocking operations
- support retries
- support idempotency
- support reconnection safety

---

# Security Standards

Services MUST:

- validate authorization
- validate tenant boundaries
- validate ownership
- avoid leaking sensitive data

---

# Cursor Pagination Standards

Services should:

- prefer cursor pagination
- enforce deterministic ordering
- avoid unstable pagination

---

# Settings Standards

Services should use:

- dynamic settings tables
- cached configuration
- centralized config services

Avoid scattered hardcoded business values.

---

# Logging Standards

Services should:

- use structured logging
- include request IDs
- include correlation IDs
- avoid sensitive data exposure

---

# GraphQL Standards

GraphQL resolvers should delegate to services.

Avoid duplicated resolver business logic.

---

# AI Agent Rules

Generated services MUST:

- contain business logic only
- remain reusable
- remain testable
- support transactions
- support scalable architecture
- support cursor pagination
- support localization-ready errors
- avoid transport-layer coupling
