#!/usr/bin/env bash
# Crea la base de datos «sge» con datos de demostración e instala Contactos, Ventas y CRM.
# Se ejecuta solo, la primera vez que se crea el codespace.
set -e
cd "$(dirname "$0")/.."
echo ">> Arrancando PostgreSQL…"
docker compose up -d db
until docker compose exec -T db pg_isready -U odoo >/dev/null 2>&1; do sleep 2; done
echo ">> Creando la base de datos «sge» con datos de demostración (tarda unos minutos)…"
docker compose run --rm odoo odoo -d sge --with-demo \
  -i contacts,sale_management,crm --stop-after-init --no-http
echo ">> Arrancando Odoo…"
docker compose up -d odoo
echo ""
echo "LISTO. Pestaña PUERTOS → puerto 8069 (Odoo 19). Usuario: admin · Contraseña: admin"
echo "Para instalar o actualizar tu módulo:   bash scripts/actualizar.sh fixpoint_adapt"
