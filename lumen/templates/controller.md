# Controller Standards

Controllers MUST:

- remain thin
- avoid business logic
- orchestrate requests only
- delegate logic to services/actions
- use validation classes
- return typed responses
- use localized messages

---

# Standard API Controller Example

```php
<?php

declare(strict_types=1);

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Http\Requests\StoreUserRequest;
use App\Http\Resources\UserResource;
use App\Models\User;
use App\Services\UserService;
use Illuminate\Http\JsonResponse;

final class UserController extends Controller
{
    public function __construct(
        private readonly UserService $userService,
    ) {
    }

    public function index(): JsonResponse
    {
        return response()->json([
            'success' => true,
            'message' => __('users.UsersFetchedSuccessfully'),
            'data' => UserResource::collection(
                $this->userService->paginate()
            ),
        ]);
    }

    public function store(
        StoreUserRequest $request,
    ): JsonResponse {
        $user = $this->userService->store(
            $request->validated(),
        );

        return response()->json([
            'success' => true,
            'message' => __('users.UserCreatedSuccessfully'),
            'data' => new UserResource($user),
        ], 201);
    }

    public function show(User $user): JsonResponse
    {
        return response()->json([
            'success' => true,
            'message' => __('users.UserFetchedSuccessfully'),
            'data' => new UserResource($user),
        ]);
    }

    public function destroy(User $user): JsonResponse
    {
        $this->userService->delete($user);

        return response()->json([
            'success' => true,
            'message' => __('users.UserDeletedSuccessfully'),
        ]);
    }
}
```

---

# Controller Rules

## Validation

Always use:

- Form Request classes
- reusable validation rules

Never validate large payloads directly in controllers.

---

## Business Logic

Move business logic to:

- services
- actions
- domain layers

Avoid fat controllers.

---

## Response Standards

Controllers should return:

- JsonResponse
- API Resources
- Responsable implementations

Avoid:

- raw arrays
- inconsistent structures
- raw models

---

# API Resource Rules

Always prefer:

```php
new UserResource($user)
```

Avoid:

```php
return $user;
```

---

# Authorization Standards

Controllers should use:

- policies
- gates
- middleware

Always verify permissions server-side.

---

# Error Handling Standards

Controllers should:

- avoid try/catch spam
- rely on centralized exception handling
- use domain exceptions

---

# Pagination Standards

Paginated endpoints should return:

```json
{
  "success": true,
  "message": "Users fetched successfully.",
  "data": [],
  "meta": {}
}
```

---

# Swagger Standards

Controllers should include:

- endpoint documentation
- request schemas
- response schemas
- validation documentation
- authentication requirements

---

# AI Agent Rules

Generated controllers MUST:

- remain thin
- use Form Requests
- use Resources
- use localization
- use enums/constants
- avoid duplicated logic
- avoid hardcoded messages
- avoid direct business logic
