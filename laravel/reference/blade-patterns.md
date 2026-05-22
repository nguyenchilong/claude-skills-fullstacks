# Blade Patterns

## Layout Structure

```blade
resources/views/layouts/app.blade.php
resources/views/components/
resources/views/pages/
```

---

## Layout Example

```blade
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>@yield('title')</title>

    @vite(['resources/scss/app.scss', 'resources/js/app.js'])
</head>
<body>
    {{ $slot ?? '' }}

    @yield('content')
</body>
</html>
```

---

## Component Rules

- Prefer reusable components.
- Keep component APIs small.
- Use named slots when needed.
- Avoid business logic in Blade.

---

## Naming Rules

| Type | Convention |
|---|---|
| Blade Component | x-alert |
| Partial | partials.header |
| Layout | layouts.app |
| Page | pages.dashboard.index |

---

## Rendering Rules

```blade
{{ $user->name }}
```

Escaped output.

```blade
{!! $trustedHtml !!}
```

Unescaped output.
Only use for trusted sanitized HTML.
