# Router Template Standards

Routers MUST:

- remain thin
- contain transport concerns only
- delegate business logic to services
- support OpenAPI generation
- support authentication/authorization
- support cursor pagination
- support typed schemas

---

# Example Router

```python
from fastapi import APIRouter
from fastapi import Depends
from fastapi import Query
from fastapi import status

from app.schemas.common.pagination import CursorPaginationQuery
from app.schemas.users.create_user_request import CreateUserRequest
from app.schemas.users.user_response import UserResponse
from app.schemas.users.user_list_response import UserListResponse

from app.services.user_service import UserService

from app.api.dependencies.auth import get_current_user
from app.api.dependencies.services import get_user_service

router = APIRouter(
    prefix='/users',
    tags=['Users'],
)


@router.get(
    '',
    response_model=UserListResponse,
    status_code=status.HTTP_200_OK,
    summary='List users',
)
async def list_users(
    pagination: CursorPaginationQuery = Depends(),
    service: UserService = Depends(get_user_service),
    current_user=Depends(get_current_user),
):
    return await service.list_users(
        pagination=pagination,
    )


@router.post(
    '',
    response_model=UserResponse,
    status_code=status.HTTP_201_CREATED,
    summary='Create user',
)
async def create_user(
    payload: CreateUserRequest,
    service: UserService = Depends(get_user_service),
    current_user=Depends(get_current_user),
):
    return await service.create_user(payload)
```

---

# Router Rules

Routers should:

- remain small
- remain versioned
- remain typed
- avoid ORM queries
- avoid reusable business logic
- support dependency injection

---

# Pagination Standards

Routers should prefer:

```python
cursor: str | None
limit: int
```

Avoid large OFFSET pagination.

---

# Validation Standards

Routers MUST:

- validate body payloads
- validate query params
- validate uploads
- validate headers when required

Use:

- Pydantic
- typed enums
- reusable schemas

---

# Security Standards

Routers should:

- validate JWT auth
- validate permissions
- support rate limiting
- support CSRF for browser flows
- avoid leaking sensitive errors

---

# Response Standards

Routers should:

- return typed schemas
- support localization keys
- support predictable structures
- support pagination metadata

---

# Swagger Standards

Routers MUST:

- define response_model
- define status codes
- define summaries
- define tags
- support OpenAPI generation

---

# GraphQL Standards

Router-equivalent GraphQL resolvers should:

- remain thin
- delegate business logic
- validate authorization
- validate input

---

# WebSocket Standards

Realtime routers should:

- authenticate connections
- validate event payloads
- support event versioning
- avoid leaking sensitive events

---

# Error Handling Standards

Routers should:

- return stable error structures
- avoid stack traces
- return translation keys
- normalize validation errors

---

# Example Error Response

```json
{
  "success": false,
  "message": "Users.UserNotFound"
}
```

---

# AI Agent Rules

Generated routers MUST:

- remain thin
- remain typed
- support OpenAPI generation
- support cursor pagination
- support localization/i18n
- support authentication/authorization
- avoid duplicated business logic
- support scalable architecture
