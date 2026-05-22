
# Pipe Standards

Pipes MUST:

- validate incoming data
- transform incoming data safely
- remain reusable
- avoid business logic
- support strict typing
- support scalable validation architecture

---

# Validation Pipe Configuration Example

```ts
import { ValidationPipe } from '@nestjs/common';

app.useGlobalPipes(
  new ValidationPipe({
    whitelist: true,
    forbidNonWhitelisted: true,
    transform: true,
    transformOptions: {
      enableImplicitConversion: true,
    },
  }),
);
```

---

# Parse UUID Pipe Example

```ts
import {
  ArgumentMetadata,
  BadRequestException,
  Injectable,
  PipeTransform,
} from '@nestjs/common';

@Injectable()
export class ParseUuidPipe
  implements PipeTransform
{
  transform(
    value: string,
    metadata: ArgumentMetadata,
  ): string {
    const uuidRegex =
      /^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

    if (!uuidRegex.test(value)) {
      throw new BadRequestException(
        'validation.InvalidUuid',
      );
    }

    return value;
  }
}
```

---

# Cursor Pagination Pipe Example

```ts
import {
  BadRequestException,
  Injectable,
  PipeTransform,
} from '@nestjs/common';

@Injectable()
export class CursorPipe
  implements PipeTransform
{
  transform(value?: string): string | undefined {
    if (!value) {
      return undefined;
    }

    if (value.length > 255) {
      throw new BadRequestException(
        'pagination.InvalidCursor',
      );
    }

    return value;
  }
}
```

---

# Transformation Standards

Transformation pipes should:

- normalize booleans
- normalize dates
- normalize query params
- normalize arrays carefully

Avoid destructive transformations.

---

# Validation Standards

Pipes should validate:

- route params
- query params
- uploaded metadata
- pagination
- enums
- headers when required

---

# Security Standards

Pipes should:

- reject malformed payloads
- reject oversized values
- reject unexpected fields
- avoid trusting client-generated values

---

# File Upload Standards

File validation pipes should validate:

- mime types
- file size
- extension policies
- image constraints
- security scanning integrations when required

---

# Microservice Standards

Pipes used in microservices should:

- validate message payloads
- validate event contracts
- avoid transport-specific coupling

---

# GraphQL Standards

GraphQL pipes should:

- validate resolver input
- support nested validation
- support typed schema contracts

---

# AI Agent Rules

Generated pipes MUST:

- remain reusable
- avoid business logic
- validate input safely
- support strict typing
- support localization/i18n validation messages
- support scalable validation architecture
