# Request Validation Standards

Request classes MUST:

- validate all external input
- centralize validation rules
- centralize authorization
- sanitize input where appropriate
- localize validation messages
- avoid duplicated validation logic

---

# Request Validation Example

```php
<?php

declare(strict_types=1);

namespace App\Http\Requests\Api\V1;

use App\Enums\UserStatus;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

final class StoreUserRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    protected function prepareForValidation(): void
    {
        $this->merge([
            'email' => strtolower((string) $this->email),
        ]);
    }

    /**
     * @return array<string, mixed>
     */
    public function rules(): array
    {
        return [
            'name' => [
                'required',
                'string',
                'max:255',
            ],
            'email' => [
                'required',
                'email',
                'max:255',
                Rule::unique('users', 'email'),
            ],
            'status' => [
                'required',
                Rule::enum(UserStatus::class),
            ],
            'avatar' => [
                'nullable',
                'file',
                'mimes:jpg,jpeg,png,webp',
                'max:2048',
            ],
        ];
    }

    /**
     * @return array<string, string>
     */
    public function messages(): array
    {
        return [
            'name.required' => __('validation.NameRequired'),
            'email.required' => __('validation.EmailRequired'),
            'email.email' => __('validation.EmailInvalid'),
            'avatar.mimes' => __('validation.InvalidImageFormat'),
        ];
    }

    /**
     * @return array<string, string>
     */
    public function attributes(): array
    {
        return [
            'name' => __('fields.Name'),
            'email' => __('fields.Email'),
            'status' => __('fields.Status'),
        ];
    }
}
```

---

# Validation Rules

Always validate:

- route parameters
- pagination
- sorting
- filters
- uploaded files
- nested arrays
- enum values
- API payloads

---

# Security Rules

Never trust:

- request()->all()
- raw JSON payloads
- uploaded file names
- client-generated identifiers

Always use:

```php
$request->validated()
```

---

# Sanitization Standards

Request classes may sanitize:

- emails
- phone numbers
- trimmed strings
- booleans
- date formats

Avoid mutating unrelated fields.

---

# AI Agent Rules

Generated request classes MUST:

- use localized validation messages
- validate enum values
- validate file uploads
- sanitize input where appropriate
- use strict validation
- avoid duplicated rules
