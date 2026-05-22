
# Prisma Standards

## Objectives

Prisma MUST:

- remain strongly typed
- remain maintainable
- support scalable schemas
- support reviewable migrations
- support reusable enums/constants
- support modular domain design
- support observability and debugging

---

# Prisma Directory Structure

Preferred structure:

```text
prisma/
  schema.prisma
  models/
    user.prisma
    order.prisma
    product.prisma
  migrations/
  seeds/
```

---

# One Table Per File Rule

Each table/model SHOULD live in its own file.

Example:

```text
prisma/models/user.prisma
prisma/models/order.prisma
```

This improves:

- maintainability
- merge conflict reduction
- modularity
- domain ownership

---

# Model Naming Standards

Use singular PascalCase.

Correct:

```prisma
model User
model Order
```

Avoid:

```prisma
model users
model user_table
```

---

# Field Naming Standards

Use camelCase.

Correct:

```prisma
createdAt DateTime
isActive Boolean
```

Avoid:

```prisma
created_at
is_active
```

Database mapping may still use snake_case if required.

---

# Table and Column Comments

Databases MUST include comments.

Example:

```prisma
/// Stores application users
model User {
  /// Primary identifier
  id Int @id @default(autoincrement())

  /// User email address
  email String @unique
}
```

---

# Enum Standards

Use enums for repeated statuses.

Example:

```prisma
enum UserStatus {
  ACTIVE
  INACTIVE
  SUSPENDED
}
```

Avoid magic string values.

---

# Timestamp Standards

All major entities should include:

```prisma
createdAt DateTime @default(now())
updatedAt DateTime @updatedAt
```

Soft-delete capable models should include:

```prisma
deletedAt DateTime?
```

---

# Relation Standards

Always define explicit relations.

Example:

```prisma
model User {
  posts Post[]
}

model Post {
  userId Int
  user User @relation(fields: [userId], references: [id])
}
```

---

# Index Standards

Add indexes for:

- foreign keys
- frequently filtered fields
- cursor pagination fields
- unique business identifiers

Example:

```prisma
@@index([createdAt])
@@index([status])
```

---

# Cursor Pagination Standards

Cursor pagination SHOULD be preferred first.

Recommended fields:

- id
- createdAt
- stable sortable timestamps

Avoid unstable sorting.

---

# Migration Standards

Migration rules:

- keep migrations reviewable
- avoid destructive changes without review
- avoid silent data truncation
- avoid production-dangerous operations
- document risky migrations

---

# Seed Standards

Seed scripts MUST:

- remain deterministic
- support local development
- avoid production secrets
- support idempotent execution when possible

Preferred structure:

```text
prisma/seeds/
  users.seed.ts
  roles.seed.ts
```

---

# Prisma Client Standards

Use a centralized Prisma service.

Avoid:

```ts
new PrismaClient()
```

inside multiple files.

---

# Transaction Standards

Use transactions for:

- financial operations
- inventory updates
- multi-table writes
- consistency-critical operations

Example:

```ts
await prisma.$transaction([
  prisma.user.create(...),
  prisma.profile.create(...),
]);
```

---

# Security Standards

Never expose:

- password hashes
- secret tokens
- internal audit fields
- hidden relations accidentally

Always validate external input before Prisma queries.

---

# AI Agent Rules

Generated Prisma schemas MUST:

- use enums/constants
- include comments
- support cursor pagination
- define indexes intentionally
- avoid duplicated schema logic
- avoid magic values
- support reviewable migrations
- support scalable architecture
