
# Interceptor Standards

Interceptors MUST:

- remain reusable
- remain framework-focused
- avoid business logic
- support response transformation
- support logging/tracing
- support performance monitoring
- support serialization and security

---

# Response Interceptor Example

```ts
import {
  CallHandler,
  ExecutionContext,
  Injectable,
  NestInterceptor,
} from '@nestjs/common';

import { Observable } from 'rxjs';
import { map } from 'rxjs/operators';

@Injectable()
export class ApiResponseInterceptor<T>
  implements NestInterceptor<T>
{
  intercept(
    context: ExecutionContext,
    next: CallHandler,
  ): Observable<unknown> {
    return next.handle().pipe(
      map((data) => ({
        success: true,
        message: 'common.Success',
        data,
      })),
    );
  }
}
```

---

# Logging Interceptor Example

```ts
import {
  CallHandler,
  ExecutionContext,
  Injectable,
  Logger,
  NestInterceptor,
} from '@nestjs/common';

import { Observable } from 'rxjs';
import { tap } from 'rxjs/operators';

@Injectable()
export class LoggingInterceptor
  implements NestInterceptor
{
  private readonly logger = new Logger(
    LoggingInterceptor.name,
  );

  intercept(
    context: ExecutionContext,
    next: CallHandler,
  ): Observable<unknown> {
    const request = context
      .switchToHttp()
      .getRequest();

    const startedAt = Date.now();

    return next.handle().pipe(
      tap(() => {
        const duration = Date.now() - startedAt;

        this.logger.log({
          method: request.method,
          path: request.url,
          duration,
        });
      }),
    );
  }
}
```

---

# Serialization Interceptor Standards

Serialization interceptors should:

- hide sensitive fields
- normalize response structures
- support versioned APIs
- avoid leaking internal implementation details

---

# Performance Monitoring Standards

Interceptors may support:

- tracing
- metrics
- request timing
- distributed observability
- request IDs

Recommended headers:

```text
X-Request-ID
X-Trace-ID
```

---

# Cache Interceptor Standards

Cache interceptors should:

- use centralized cache keys
- avoid caching sensitive responses
- invalidate intentionally
- support Redis-based caching

Avoid caching:

- authenticated personal data without strategy
- volatile data without expiration

---

# Error Transformation Standards

Interceptors may normalize:

- validation errors
- upstream service errors
- external API errors
- internal exception structures

Avoid exposing:

- stack traces
- internal SQL details
- infrastructure details

---

# WebSocket Standards

WebSocket interceptors should:

- validate event payload structures
- support tracing
- support metrics
- avoid leaking hidden event metadata

---

# GraphQL Standards

GraphQL interceptors should:

- support resolver tracing
- support field-level metrics
- support request correlation

---

# AI Agent Rules

Generated interceptors MUST:

- remain reusable
- avoid business logic
- support observability
- support serialization safety
- avoid leaking sensitive data
- support scalable architecture
- support localization/i18n response messages
