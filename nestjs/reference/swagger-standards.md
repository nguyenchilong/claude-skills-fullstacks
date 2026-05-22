# NestJS Swagger Standards

## Purpose

Defines enterprise API documentation standards for NestJS applications using Swagger/OpenAPI.

---

# Core Principles

- All public APIs MUST be documented.
- DTOs MUST include Swagger decorators.
- Error responses MUST be documented.
- Authentication flows MUST be documented.
- API versioning MUST remain explicit.

---

# Swagger Module Standards

Applications SHOULD initialize Swagger centrally.

Example:

```ts
const config = new DocumentBuilder()
  .setTitle('Enterprise API')
  .setDescription('Enterprise API documentation')
  .setVersion('1.0.0')
  .addBearerAuth()
  .build();
```

---

# Controller Standards

Controllers MUST:
- use `@ApiTags`
- use `@ApiOperation`
- use `@ApiResponse`
- use `@ApiBearerAuth` when secured

Example:

```ts
@ApiTags('users')
@Controller('users')
export class UserController {}
```

---

# DTO Standards

DTOs MUST:
- use `@ApiProperty`
- define examples where practical
- define required/optional states clearly

Example:

```ts
@ApiProperty({
  example: 'john@example.com',
})
email: string;
```

---

# Response Standards

All APIs SHOULD standardize:

```json
{
  "success": true,
  "data": {}
}
```

Error responses SHOULD standardize:

```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Validation failed"
  }
}
```

---

# Security Documentation Standards

Swagger MUST document:
- JWT auth
- API key auth
- OAuth flows when applicable
- permission requirements

---

# Pagination Standards

List endpoints SHOULD document:
- cursor pagination
- sorting
- filters
- limits

---

# Versioning Standards

APIs SHOULD:
- support URI versioning
- remain backward compatible

Example:

```text
/api/v1/users
```

---

# AI Agent Rules

Generated Swagger docs MUST:
- remain accurate
- remain versioned
- remain synchronized with DTOs
- document security requirements

---

# FINAL RULE

Undocumented APIs are not production-ready.
