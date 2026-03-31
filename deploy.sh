#!/usr/bin/env bash
set -e

set -o allexport
source .env
set +o allexport

mkdir -p nginx

htpasswd -nb "$LOKI_BASIC_AUTH_USER" "$LOKI_BASIC_AUTH_PASSWORD" > nginx/.htpasswd

docker compose up -d