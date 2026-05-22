
# DTO Standards

DTOs MUST:

- validate all external input
- remain strongly typed
- remain reusable
- document API contracts
- support Swagger generation
- support validation pipes

---

# DTO Example

```ts
import {
  ApiProperty,
  ApiPropertyOptional,
} from '@nestjs/swagger';

import {
  IsEmail,
  IsEnum,
  IsOptional,
  IsString,
  MaxLength,
} from 'class-validator';

import { UserStatus } from '@/common/enums/user-status.enum';

export class CreateUserDto {
  @ApiProperty({
    example: 'Long Nguyen',
  })
  @IsString()
  @MaxLength(255)
  name!: string;

  @ApiProperty({
    example: 'long@example.com',
  })
  @IsEmail()
  email!: string;

  @ApiPropertyOptional({
    enum: UserStatus,
  })
  @IsOptional()
  @IsEnum(UserStatus)
  status?: UserStatus;
}
```

---

# Validation Standards

Always validate:

- query params
- body payloads
- headers when required
- nested objects
- arrays
- enums
- uploaded files

---

# Transformation Standards

Use transformation carefully.

Prefer:

```ts
transform: true
```

with strict validation.

---

# Cursor Pagination DTO Example

```ts
import {
  IsOptional,
  IsString,
} from 'class-validator';

export class CursorPaginationDto {
  @IsOptional()
  @IsString()
  cursor?: string;
}
```

---

# DTO Naming Standards

Use:

```text
CreateUserDto
UpdateUserDto
QueryUsersDto
```

Avoid:

```text
UserData
UserPayload
```

---

# Security Standards

DTOs should:

- whitelist fields
- reject unexpected fields
- avoid trusting client-generated values
- validate uploaded content types

---

# AI Agent Rules

Generated DTOs MUST:

- use class-validator
- use Swagger decorators
- validate enums/constants
- validate nested data
- avoid duplicated validation logic
- avoid magic values
- support cursor pagination
