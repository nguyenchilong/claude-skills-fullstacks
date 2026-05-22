
# Module Standards

Modules MUST:

- encapsulate features
- expose minimal public surface area
- group related providers/controllers
- remain scalable
- remain testable

---

# Module Example

```ts
import { Module } from '@nestjs/common';

import { PrismaModule } from '@/prisma/prisma.module';

import { UsersController } from './users.controller';
import { UsersService } from './users.service';

@Module({
  imports: [
    PrismaModule,
  ],
  controllers: [
    UsersController,
  ],
  providers: [
    UsersService,
  ],
  exports: [
    UsersService,
  ],
})
export class UsersModule {}
```

---

# Module Rules

Modules should:

- avoid circular dependencies
- avoid massive shared modules
- expose only necessary providers
- group by domain/features

---

# Shared Module Standards

Shared modules should contain:

- reusable utilities
- shared guards
- shared interceptors
- shared pipes
- shared config

Avoid putting feature business logic inside shared modules.

---

# Config Module Standards

Use centralized config modules.

Prefer:

```ts
ConfigModule.forRoot({
  isGlobal: true,
})
```

Avoid reading process.env everywhere directly.

---

# Microservice Module Standards

Separate:

- HTTP APIs
- websocket gateways
- microservice handlers
- GraphQL resolvers

when complexity grows.

---

# Real-time Module Standards

Real-time features should:

- use dedicated gateways/modules
- validate events
- authenticate connections
- isolate event contracts

---

# AI Agent Rules

Generated modules MUST:

- remain feature-oriented
- avoid circular dependencies
- keep providers encapsulated
- support scalability
- support testing
- support reusable architecture
