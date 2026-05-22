
# Controller Standards

Controllers MUST:

- remain thin
- avoid business logic
- orchestrate requests only
- delegate logic to services/use-cases
- validate input via DTOs
- use guards/interceptors/pipes
- use localization for messages
- return predictable API responses

---

# REST Controller Example

```ts
import {
  Body,
  Controller,
  Delete,
  Get,
  Param,
  Patch,
  Post,
  Query,
  UseGuards,
} from '@nestjs/common';

import {
  ApiBearerAuth,
  ApiOperation,
  ApiResponse,
  ApiTags,
} from '@nestjs/swagger';

import { JwtAuthGuard } from '@/common/guards/jwt-auth.guard';

import { CreateUserDto } from './dto/create-user.dto';
import { CursorPaginationDto } from '@/common/dto/cursor-pagination.dto';
import { UsersService } from './users.service';

@ApiTags('Users')
@ApiBearerAuth()
@UseGuards(JwtAuthGuard)
@Controller({
  path: 'api/v1/users',
})
export class UsersController {
  constructor(
    private readonly usersService: UsersService,
  ) {}

  @Get()
  @ApiOperation({
    summary: 'Get users',
  })
  @ApiResponse({
    status: 200,
  })
  async findAll(
    @Query() query: CursorPaginationDto,
  ) {
    return this.usersService.findAll(query);
  }

  @Post()
  @ApiOperation({
    summary: 'Create user',
  })
  @ApiResponse({
    status: 201,
  })
  async create(
    @Body() dto: CreateUserDto,
  ) {
    return this.usersService.create(dto);
  }

  @Patch(':id')
  async update(
    @Param('id') id: string,
    @Body() dto: CreateUserDto,
  ) {
    return this.usersService.update(id, dto);
  }

  @Delete(':id')
  async remove(
    @Param('id') id: string,
  ) {
    return this.usersService.remove(id);
  }
}
```

---

# Controller Rules

Controllers should:

- validate DTOs only
- delegate logic to services
- avoid direct Prisma queries
- avoid duplicated logic
- avoid large methods
- avoid inline authorization logic

---

# Response Standards

Prefer predictable responses.

Example:

```json
{
  "success": true,
  "message": "UsersFetchedSuccessfully",
  "data": [],
  "meta": {}
}
```

---

# API Versioning Standards

Use versioned routes.

Example:

```text
/api/v1/users
/api/v2/users
```

Avoid unversioned public APIs.

---

# Pagination Standards

Prefer cursor pagination first.

Avoid expensive offset pagination for large datasets.

---

# Swagger Standards

Controllers MUST document:

- authentication
- request body
- response body
- validation
- enums
- pagination
- file uploads
- possible errors

---

# Security Standards

Controllers should:

- use guards
- use throttling
- avoid leaking internal errors
- validate authorization
- sanitize file uploads

---

# AI Agent Rules

Generated controllers MUST:

- remain thin
- use Swagger decorators
- use DTO validation
- use guards/interceptors/pipes
- avoid hardcoded values
- support versioned APIs
- support localization
