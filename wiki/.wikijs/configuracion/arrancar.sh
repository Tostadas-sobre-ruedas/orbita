#!/bin/sh
# Punto de entrada del contenedor de la base de datos: deja aplicar.sh esperando en segundo plano
# y arranca PostgreSQL como siempre.
set -e

# Doble fork: aplicar.sh queda huérfano y lo adopta el init del contenedor (init: true en el
# compose), no PostgreSQL, que no espera procesos hijos ajenos.
( /configuracion/aplicar.sh & )

exec docker-entrypoint.sh "$@"
