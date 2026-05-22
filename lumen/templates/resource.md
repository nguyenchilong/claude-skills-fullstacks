# API Resource Standards

Resources MUST:

- standardize API output
- avoid exposing internal structure
- remain reusable
- remain predictable
- support versioned APIs

---

# Resource Example

```php
<?php

declare(strict_types=1);

namespace App\Http\Resources\Api\V1;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

final class UserResource extends JsonResource
{
    /**
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'name' => $this->name,
            'email' => $this->email,
            'status' => $this->status,
            'createdAt' => $this->created_at?->toISOString(),
        ];
    }
}
```

---

# Resource Rules

Resources should:

- hide internal database structure
- avoid exposing hidden fields
- keep field naming consistent
- support backward compatibility

---

# Naming Standards

Prefer:

```text
UserResource
OrderResource
ProductResource
```

Avoid:

```text
UsersTransformer
DataFormatter
```

---

# Pagination Resource Standards

Paginated responses should include:

```json
{
  "success": true,
  "message": "Success",
  "data": [],
  "meta": {
    "currentPage": 1,
    "perPage": 15,
    "total": 100
  }
}
```

---

# Conditional Fields

Resources may conditionally expose fields.

Example:

```php
'email' => $this->when(
    $request->user()?->isAdmin(),
    $this->email,
),
```

---

# Relationship Rules

Resources should:

- lazy load safely
- avoid N+1 queries
- include relationships intentionally

Example:

```php
'posts' => PostResource::collection(
    $this->whenLoaded('posts')
),
```

---

# Localization Standards

Resources should:

- support localized fields if required
- avoid hardcoded messages
- remain language-independent

---

# AI Agent Rules

Generated resources MUST:

- keep output predictable
- avoid exposing hidden data
- support API versioning
- avoid unnecessary fields
- support relationship loading safely
- use consistent field naming
