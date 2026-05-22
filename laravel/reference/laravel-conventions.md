# Laravel Conventions

## Application Structure

### app/Actions
Single-purpose business actions.

### app/Console
Artisan commands.

### app/Enums
Application enums.

### app/Events
Domain and system events.

### app/Exceptions
Custom exception handling.

### app/Http/Controllers
Thin controllers.

### app/Http/Middleware
HTTP middleware.

### app/Http/Requests
Form Request validation.

### app/Jobs
Queue jobs.

### app/Listeners
Event listeners.

### app/Mail
Mailables.

### app/Models
Eloquent models.

### app/Notifications
Notification classes.

### app/Policies
Authorization policies.

### app/Providers
Service providers.

### app/Repositories
Optional data abstraction layer.

### app/Services
Business/domain services.

### app/Support
Reusable helpers/utilities.

### app/Traits
Reusable traits.

---

## Naming Rules

| Type | Convention |
|---|---|
| Controller | UserController |
| Service | UserService |
| Request | StoreUserRequest |
| Enum | UserStatus |
| Event | UserCreated |
| Listener | SendWelcomeEmail |
| Job | ProcessInvoiceJob |
| Policy | UserPolicy |
| Migration | create_users_table |

---

## Service Rules

- Services contain business logic.
- Controllers orchestrate only.
- Avoid fat models.
- Keep services stateless.

---

## Configuration Rules

- Use config files.
- Never call env() outside config.
- Keep secrets in environment variables.

---

## Security Rules

- Validate all input.
- Escape output.
- Use CSRF protection.
- Authorize sensitive actions.
- Use policies/gates.
- Sanitize uploaded files.
- Avoid mass assignment issues.
