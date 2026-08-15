#!/usr/bin/env bash

set -eu

archivo="${1:-datos_ejemplo.txt}"

if [[ ! -f "$archivo" ]]; then
  echo "No se encontró el archivo: $archivo" >&2
  exit 1
fi

echo "=== Total de usuarios ==="
wc -l < "$archivo"

echo
echo "=== Usuarios de 18 a 25 años ==="
awk '$4 >= 18 && $4 <= 25' "$archivo"

echo
echo "=== Usuarios de 26 a 35 años ==="
awk '$4 >= 26 && $4 <= 35' "$archivo"

echo
echo "=== Usuarios mayores de 40 años ==="
awk '$4 > 40' "$archivo"

echo
echo "=== Usuarios cuyo username inicia con vocal ==="
awk 'tolower(substr($3, 1, 1)) ~ /^[aeiou]$/' "$archivo"

echo
echo "=== Ordenados por edad ==="
sort -n -k4,4 "$archivo"

echo
echo "=== Ordenados alfabéticamente por nombre ==="
sort -k1,1 -k2,2 "$archivo"

echo
echo "=== Formato: edad, apellido, nombre, usuario, correo ==="
awk '{printf "%s, %s, %s, %s, %s\n", $4, $2, $1, $3, $5}' "$archivo"
