# Model Standards

Models MUST:

- represent persistence logic only
- avoid heavy business logic
- define relationships clearly
- use casts consistently
- use enums/constants
- support factories
- use explicit fillable definitions

---

# Enum Example

```php
<?php

declare(strict_types=1);

namespace App\Enums;

enum UserStatus: string
{
    case Active = 'active';
    case Inactive = 'inactive';
    case Suspended = 'suspended';
}
```

---

# Model Example

```php
<?php

declare(strict_types=1);

namespace App\Models;

use App\Enums\UserStatus;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

/**
 * @property int $id
 * @property string $name
 * @property string $email
 * @property UserStatus $status
 */
final class User extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'email',
        'status',
    ];

    /**
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'status' => UserStatus::class,
            'email_verified_at' => 'datetime',
        ];
    }

    public function posts(): HasMany
    {
        return $this->hasMany(Post::class);
    }
}
```

---

# Fillable Standards

Avoid:

```php
protected $guarded = [];
```

Prefer explicit:

```php
protected $fillable = [];
```

---

# Relationship Standards

Relationships MUST:

- define return types
- use relationship classes
- use clear naming
- avoid hidden magic behavior

---

# Cast Standards

Use casts for:

- enums
- booleans
- arrays
- JSON
- datetime
- money/value objects

---

# Query Standards

Avoid duplicated queries.

Prefer:

- scopes
- repositories
- query objects

---

# Security Rules

Models should:

- avoid mass assignment vulnerabilities
- hide sensitive fields
- avoid leaking internal data

Example:

```php
protected $hidden = [
    'password',
    'remember_token',
];
```

---

# AI Agent Rules

Generated models MUST:

- use strict typing
- use casts
- use enums
- define relationships clearly
- avoid duplicated scopes
- avoid magic values
