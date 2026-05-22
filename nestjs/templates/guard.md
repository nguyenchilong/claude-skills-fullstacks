
# Guard Standards

Guards MUST:

- protect routes/resources
- remain reusable
- remain focused
- support authorization logic
- support scalable security architecture

---

# JWT Guard Example

```ts
import {
  CanActivate,
  ExecutionContext,
  Injectable,
  UnauthorizedException,
} from '@nestjs/common';

import { JwtService } from '@nestjs/jwt';

@Injectable()
export class JwtAuthGuard implements CanActivate {
  constructor(
    private readonly jwtService: JwtService,
  ) {}

  async canActivate(
    context: ExecutionContext,
  ): Promise<boolean> {
    const request = context
      .switchToHttp()
      .getRequest();

    const authorization = request.headers.authorization;

    if (!authorization) {
      throw new UnauthorizedException(
        'auth.Unauthorized',
      );
    }

    const [, token] = authorization.split(' ');

    if (!token) {
      throw new UnauthorizedException(
        'auth.InvalidToken',
      );
    }

    try {
      request.user = await this.jwtService.verifyAsync(token);
    } catch {
      throw new UnauthorizedException(
        'auth.InvalidToken',
      );
    }

    return true;
  }
}
```

---

# Role Guard Example

```ts
import {
  CanActivate,
  ExecutionContext,
  ForbiddenException,
  Injectable,
} from '@nestjs/common';

@Injectable()
export class AdminGuard implements CanActivate {
  canActivate(
    context: ExecutionContext,
  ): boolean {
    const request = context
      .switchToHttp()
      .getRequest();

    if (request.user.role !== 'ADMIN') {
      throw new ForbiddenException(
        'auth.Forbidden',
      );
    }

    return true;
  }
}
```

---

# Guard Rules

Guards should:

- remain reusable
- avoid business logic
- validate authentication first
- validate authorization separately
- support microservice contexts when needed

---

# Security Standards

Guards should:

- validate JWT signatures
- validate expiration
- validate scopes/roles
- validate tenant isolation
- support revocation strategies when required

---

# CSRF Standards

Browser-session routes should additionally support:

- CSRF validation
- secure cookies
- SameSite policies

---

# WebSocket Standards

WebSocket guards should:

- authenticate socket connections
- validate handshake tokens
- isolate room/channel permissions
- avoid exposing sensitive events

---

# GraphQL Standards

GraphQL guards should:

- support resolver context
- validate user identity
- validate field-level authorization when required

---

# Rate Limiting Standards

Combine guards with:

- throttlers
- IP restrictions
- API key validation
- abuse protection

---

# AI Agent Rules

Generated guards MUST:

- remain reusable
- avoid business logic
- validate authorization securely
- support JWT validation
- support scalable security architecture
- avoid hardcoded secrets
- support localization/i18n messages
