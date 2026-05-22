
# Entity Standards

Entities MUST:

- represent domain objects clearly
- remain typed
- remain serialization-safe
- avoid leaking internal fields
- support Swagger/OpenAPI
- support GraphQL when needed

---

# Entity Example

```ts
import { ApiProperty } from '@nestjs/swagger';

import { UserStatus } from '@/common/enums/user-status.enum';

export class UserEntity {
  @ApiProperty({
    example: 'clx123456789',
  })
  id!: string;

  @ApiProperty({
    example: 'Long Nguyen',
  })
  name!: string;

  @ApiProperty({
    example: 'long@example.com',
  })
  email!: string;

  @ApiProperty({
    enum: UserStatus,
  })
  status!: UserStatus;

  @ApiProperty({
    example: '2026-05-15T10:00:00.000Z',
  })
  createdAt!: string;
}
```

---

# Entity Rules

Entities should:

- expose only safe fields
- avoid exposing secrets
- keep response structures predictable
- support versioned APIs
- support localization when needed

---

# Serialization Standards

Use:

- interceptors
- serializers
- explicit DTO/entity mapping

Avoid returning raw Prisma entities directly for complex systems.

---

# Naming Standards

Use:

```text
UserEntity
OrderEntity
ProductEntity
```

Avoid:

```text
UserData
OrderPayload
```

---

# GraphQL Standards

GraphQL-capable entities should:

- use typed fields
- use decorators consistently
- avoid circular references
- separate transport concerns carefully

---

# Security Standards

Never expose:

- password hashes
- internal audit fields
- internal cache fields
- secret tokens
- hidden infrastructure metadata

---

# Pagination Standards

Cursor pagination entity responses should support:

```json
{
  "data": [],
  "meta": {
    "nextCursor": "abc123"
  }
}
```

---

# AI Agent Rules

Generated entities MUST:

- remain typed
- support Swagger
- avoid exposing hidden fields
- support predictable serialization
- support versioned APIs
- avoid duplicated structures
