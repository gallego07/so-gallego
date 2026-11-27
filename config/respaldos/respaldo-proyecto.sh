#!/bin/bash

set -euo pipefail

DESTINO="/srv/respaldos/proyecto"
FECHA=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVO="$DESTINO/proyecto-$FECHA.tar.gz"

tar --create --gzip \
    --file="$ARCHIVO" \
    --acls \
    --xattrs \
    --numeric-owner \
    --directory=/srv \
    proyecto

echo "Respaldo creado correctamente: $ARCHIVO"
