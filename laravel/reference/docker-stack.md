# Docker Stack

## Services

### nginx
Reverse proxy.

### php-fpm
Laravel runtime.

### mysql/postgresql
Primary database.

### redis
Cache + queue.

### mailpit
Mail testing.

### node
Frontend build.

### composer
Dependency management.

---

## docker-compose Standards

- Use named networks.
- Use named volumes.
- Keep services isolated.
- Avoid host dependency coupling.
- Use .env variables.
- Expose only required ports.

---

## Recommended Structure

```text
docker/
    nginx/
    php/
    mysql/
    supervisor/
```

---

## Required Support

- artisan
- queue workers
- scheduler
- migrations
- PHPUnit
- Vite
- Redis
