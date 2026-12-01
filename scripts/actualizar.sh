#!/usr/bin/env bash
# Instala tu módulo (si aún no lo está) o lo actualiza, y vuelve a arrancar Odoo.
# Uso: bash scripts/actualizar.sh <nombre_del_modulo>      ej.: bash scripts/actualizar.sh fixpoint_adapt
set -e
cd "$(dirname "$0")/.."
M="${1:?Indica el módulo, por ejemplo: bash scripts/actualizar.sh fixpoint_adapt}"
if [ ! -f "addons/$M/__manifest__.py" ]; then
  echo "No encuentro addons/$M/__manifest__.py. Revisa el nombre de la carpeta del módulo."; exit 1
fi
ESTADO=$(docker compose exec -T db psql -U odoo -d sge -tAc \
  "SELECT state FROM ir_module_module WHERE name='$M'" 2>/dev/null || true)
docker compose stop odoo >/dev/null
if [ "$ESTADO" = "installed" ]; then
  echo ">> Actualizando $M…"
  docker compose run --rm odoo odoo -d sge -u "$M" --stop-after-init --no-http
else
  echo ">> Instalando $M…"
  docker compose run --rm odoo odoo -d sge -i "$M" --stop-after-init --no-http
fi
docker compose up -d odoo >/dev/null
echo "LISTO. Recarga Odoo en el navegador (F5). Si ves errores arriba, corrígelos y vuelve a lanzar el script."
