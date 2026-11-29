#!/usr/bin/env bash
# Instala o actualiza la guía en un proyecto.
#
# Lee:  esta carpeta (AGENTS.md, README.md, guias/, plantillas/)
# Deja: <proyecto>/guia/ (se reemplaza entera) y, si no existen,
#       <proyecto>/AGENTS.md y <proyecto>/CLAUDE.md desde plantillas/.
# Lo usa una persona a mano, al crear un proyecto o para traer cambios de la guía.
#
#     scripts/instalar.sh ../mi-proyecto
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Uso: scripts/instalar.sh <ruta-del-proyecto>" >&2
  exit 1
fi

guia="$(cd "$(dirname "$0")/.." && pwd)"
proyecto="$(cd "$1" && pwd)" || { echo "No existe la carpeta: $1" >&2; exit 1; }
destino="$proyecto/guia"

if [ "$proyecto" = "$guia" ]; then
  echo "El proyecto no puede ser la propia guía." >&2
  exit 1
fi

# guia/ es una copia: se reemplaza entera para que no queden archivos viejos.
rm -rf "$destino"
mkdir -p "$destino"
cp -R "$guia/AGENTS.md" "$guia/README.md" "$guia/guias" "$guia/plantillas" "$destino/"

# Anota de qué versión de la guía viene la copia.
version="$(git -C "$guia" rev-parse --short HEAD 2>/dev/null || echo "sin-git")"
echo "$version" > "$destino/VERSION"

# Los archivos del proyecto solo se crean si faltan: nunca se pisan.
for archivo in AGENTS.md CLAUDE.md; do
  if [ -e "$proyecto/$archivo" ]; then
    echo "Ya existe $archivo: no se toca."
  else
    cp "$guia/plantillas/$archivo" "$proyecto/$archivo"
    echo "Creado $archivo desde la plantilla."
  fi
done

echo "Guía $version instalada en $destino"
