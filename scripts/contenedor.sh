#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
BUILD_CONTEXT="$PROJECT_DIR/config/estado"

IMAGE="estadoc:1.0"
CONTAINER="estadoc"

echo "Construyendo imagen Docker..."
sudo docker build -t "$IMAGE" "$BUILD_CONTEXT"

echo "Comprobando contenedor anterior..."
if sudo docker container inspect "$CONTAINER" >/dev/null 2>&1; then
    sudo docker rm -f "$CONTAINER"
fi

echo "Iniciando contenedor seguro..."
sudo docker run -d \
    --name "$CONTAINER" \
    --restart unless-stopped \
    --user 65534:65534 \
    --cap-drop ALL \
    --read-only \
    --memory 128m \
    --pids-limit 20 \
    --publish 127.0.0.1:8081:8081 \
    --security-opt no-new-privileges:true \
    "$IMAGE"

echo "Contenedor desplegado correctamente."
sudo docker ps --filter "name=$CONTAINER"