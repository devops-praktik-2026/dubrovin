#!/usr/bin/env bash
set -euo pipefail
read -rsp 'Пароль MinIO (пользователь praktikum, минимум 8 символов): ' PASS; echo
docker volume create praktikum-state-data > /dev/null
docker run -d --name praktikum-state \
  -p 127.0.0.1:9000:9000 -p 127.0.0.1:9001:9001 \
  -v praktikum-state-data:/data \
  -e MINIO_ROOT_USER=praktikum \
  -e MINIO_ROOT_PASSWORD="$PASS" \
  docker.io/pgsty/silo:RELEASE.2026-11-12T00-00-00Z server /data --console-address ":9001"
