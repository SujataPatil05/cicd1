#!/usr/bin/env bash
set -e

ROOT=$(git rev-parse --show-toplevel 2>/dev/null || dirname "$0")
cd "$ROOT"

if command -v docker-compose >/dev/null 2>&1; then
  DOCKER_CMD="docker-compose"
elif docker compose version >/dev/null 2>&1; then
  DOCKER_CMD="docker compose"
else
  echo "Error: docker or docker-compose is not installed." >&2
  exit 1
fi

$DOCKER_CMD down
$DOCKER_CMD up --build -d
