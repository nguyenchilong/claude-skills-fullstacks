```bash
#!/usr/bin/env bash

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

readonly ROOT_DIR
readonly COMPOSER_BIN="composer"
readonly PHP_BIN="php"
readonly ARTISAN_BIN="php artisan"
readonly NPM_BIN="npm"

cd "$ROOT_DIR"

print_header() {
    printf "\n========================================\n"
    printf "%s\n" "$1"
    printf "========================================\n"
}

run_step() {
    local description="$1"
    shift

    printf "\n→ %s\n" "$description"

    "$@"
}

failure_handler() {
    printf "\n❌ Verification pipeline failed.\n"
}

trap failure_handler ERR

print_header "Lumen Enterprise Verification"

run_step "Composer validation" \
    $COMPOSER_BIN validate --strict

run_step "Composer install" \
    $COMPOSER_BIN install --prefer-dist --no-interaction

run_step "Environment validation" \
    test -f .env

run_step "Clear caches" \
    php artisan cache:clear

run_step "Run migrations" \
    php artisan migrate --force

run_step "Run PHPUnit tests" \
    php artisan test

run_step "Run PHPStan" \
    ./vendor/bin/phpstan analyse

run_step "Run Laravel Pint" \
    ./vendor/bin/pint --test

run_step "Generate Swagger documentation" \
    php artisan l5-swagger:generate

run_step "Install frontend dependencies" \
    npm ci

run_step "Run frontend build" \
    npm run build

run_step "Run Composer security audit" \
    composer audit

run_step "Application diagnostics" \
    php artisan about

print_header "Verification Completed Successfully"
```

---

# verify.sh Standards

The verification pipeline MUST:

- fail fast
- support CI/CD
- support local development
- support Docker execution
- validate backend and frontend
- validate tests and static analysis
- validate Swagger generation
- validate security checks

---

# Recommended Composer Scripts

```json
{
    "scripts": {
        "test": [
            "php artisan test"
        ],
        "lint": [
            "./vendor/bin/pint",
            "./vendor/bin/phpstan analyse"
        ],
        "verify": [
            "bash scripts/verify.sh"
        ]
    }
}
```

---

# Recommended Makefile Integration

```makefile
verify:
	bash scripts/verify.sh
```

---

# Recommended CI/CD Integration

The verification pipeline should run in:

- GitHub Actions
- GitLab CI
- Jenkins
- Bitbucket Pipelines
- Docker pipelines

---

# Security Verification Rules

Verification should validate:

- APP_DEBUG disabled in production
- queue configuration
- cache configuration
- no leaked secrets
- Swagger generation integrity
- dependency vulnerabilities

---

# AI Agent Rules

Generated verification pipelines MUST:

- remain deterministic
- avoid destructive database resets
- support containerized environments
- support monorepo structures when detected
- reuse existing tooling
- avoid production-only assumptions
