#!/usr/bin/env bash
set -e

echo "Starting Docker environment..."

docker-compose up -d --build

echo "Environment started"
