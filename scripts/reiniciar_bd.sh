#!/usr/bin/env bash
# Borra la base de datos «sge» y la crea de nuevo (pierdes los datos que hayas metido a mano, no tu código).
set -e
cd "$(dirname "$0")/.."
docker compose stop odoo
docker compose exec -T db dropdb -U odoo --if-exists sge
bash scripts/preparar.sh
