
# Service Standards

Services MUST:

- contain business logic
- remain reusable
- remain testable
- avoid framework-heavy coupling
- avoid direct HTTP concerns
- avoid duplicated logic
- orchestrate repositories/providers cleanly

---

# Service Example

```ts
import {
  Injectable,
  NotFoundException,
} from '@nestjs/common';

import { PrismaService } from '@/prisma/prisma.service';
import { UserStatus } from '@/common/enums/user-status.enum';

import { CreateUserDto } from './dto/create-user.dto';
import { CursorPaginationDto } from '@/common/dto/cursor-pagination.dto';

@Injectable()
export class UsersService {
  constructor(
    private readonly prisma: PrismaService,
  ) {}

  async findAll(
    query: CursorPaginationDto,
  ) {
    return this.prisma.user.findMany({
      take: 15,
      cursor: query.cursor
        ? {
            id: query.cursor,
          }
        : undefined,
      orderBy: {
        id: 'asc',
      },
    });
  }

  async create(dto: CreateUserDto) {
    return this.prisma.user.create({
      data: {
        name: dto.name,
        email: dto.email,
        status: dto.status ?? UserStatus.Active,
      },
    });
  }

  async update(
    id: string,
    dto: CreateUserDto,
  ) {
    await this.ensureExists(id);

    return this.prisma.user.update({
      where: {
        id,
      },
      data: dto,
    });
  }

  async remove(id: string) {
    await this.ensureExists(id);

    return this.prisma.user.delete({
      where: {
        id,
      },
    });
  }

  private async ensureExists(id: string): Promise<void> {
    const user = await this.prisma.user.findUnique({
      where: {
        id,
      },
      select: {
        id: true,
      },
    });

    if (!user) {
      throw new NotFoundException(
        'users.UserNotFound',
      );
    }
  }
}
```

---

# Service Rules

Services should:

- remain focused
- stay domain-oriented
- separate business rules clearly
- use transactions when needed
- avoid large methods
- avoid controller concerns

---

# Transaction Standards

Use Prisma transactions for:

- financial operations
- inventory updates
- multi-table writes
- consistency-critical logic

Example:

```ts
await this.prisma.$transaction([
  this.prisma.user.create(...),
  this.prisma.profile.create(...),
]);
```

---

# Event Standards

Services may emit:

- domain events
- websocket events
- queue jobs
- microservice messages

Avoid mixing event infrastructure deeply into business rules.

---

# Cache Standards

Services may use cache for:

- settings
- frequently requested resources
- expensive computations

Cache rules:

- use centralized cache keys
- use constants/enums
- invalidate cache intentionally

---

# Error Handling Standards

Prefer domain-aware exceptions.

Avoid:

```ts
throw new Error('error');
```

Prefer:

```ts
throw new NotFoundException(
  'users.UserNotFound',
);
```

---

# Security Standards

Services should:

- validate authorization boundaries
- avoid exposing hidden fields
- sanitize external integration output
- avoid leaking internal infrastructure details

---

# AI Agent Rules

Generated services MUST:

- contain business logic only
- avoid HTTP concerns
- support transactions
- support cursor pagination
- use enums/constants
- avoid duplicated logic
- remain testable
- support scalable architecture
