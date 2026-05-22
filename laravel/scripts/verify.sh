#!/usr/bin/env bash

set -e

printf "\nRunning code style checks...\n"
composer pint

printf "\nRunning static analysis...\n"
composer phpstan

printf "\nRunning PHPUnit tests...\n"
php artisan test

printf "\nRunning frontend build...\n"
npm run build

printf "\nRunning cache clear...\n"
php artisan optimize:clear

printf "\nVerification completed successfully.\n"
