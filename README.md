# SGE 0491 · Mi Odoo 19 en Codespaces

Odoo 19 + PostgreSQL en la nube de GitHub. **No hay que instalar nada en el ordenador.**

1. Botón verde **Code → Codespaces → Create codespace on main**. La primera vez tarda 5–10 minutos (se crea la base de datos `sge`).
2. Pestaña **PUERTOS** → puerto **8069** → icono del globo. Usuario `admin`, contraseña `admin`.
3. Tu módulo va dentro de `addons/`. Para instalarlo o aplicar cambios: `bash scripts/actualizar.sh fixpoint_adapt`
4. Los ejercicios de Python general van en `python/` y se ejecutan con `python python/archivo.py`.
5. Al terminar: **Stop codespace** (github.com/codespaces → menú **…**).

| Para… | Comando (terminal del codespace) |
|---|---|
| Instalar o actualizar tu módulo | `bash scripts/actualizar.sh fixpoint_adapt` |
| Ver el registro (errores) de Odoo | `docker compose logs -f odoo` (salir: Ctrl+C) |
| Reiniciar Odoo | `docker compose restart odoo` |
| Empezar con la base de datos limpia | `bash scripts/reiniciar_bd.sh` |

> El Python **dentro de Odoo** (acciones de servidor, Parte 1) se practica en el **Odoo Online de clase**, no aquí.

<!-- Plan de adaptación, registro de adaptaciones, pruebas e incidencias: ver el paso 13 de la práctica guiada -->
