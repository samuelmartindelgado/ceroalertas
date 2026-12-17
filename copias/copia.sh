#!/usr/bin/env bash
# Copia cifrada con restic y prueba de que se puede restaurar.
set -euo pipefail
ORIGEN=$(realpath "${1:?uso: copia.sh CARPETA REPOSITORIO}")
REPO=${2:?uso: copia.sh CARPETA REPOSITORIO}
export RESTIC_PASSWORD_FILE=${RESTIC_PASSWORD_FILE:-$HOME/.restic-clave}

restic -r "$REPO" cat config >/dev/null 2>&1 || restic -r "$REPO" init
restic -r "$REPO" backup "$ORIGEN"
restic -r "$REPO" check

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
restic -r "$REPO" restore latest --path "$ORIGEN" --target "$tmp"
diff -r --no-dereference "$ORIGEN" "$tmp$ORIGEN"
echo "OK: copia hecha y restauración idéntica"
