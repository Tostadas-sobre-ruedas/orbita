#!/bin/sh
# Aplica la configuración fija de Wiki.js (los .sql de esta carpeta, en orden) en cada arranque
# del contenedor de la base de datos.
#
# Wiki.js crea sus tablas en su primer arranque, así que esto espera a que Wiki.js esté conectado
# (su conexión de eventos) y entonces aplica los .sql en una sola transacción y le avisa que recargue
# la configuración, sin reiniciarlo.

psql_wiki() {
  psql -X -q -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB" "$@"
}

log() {
  echo "configuracion-wikijs: $*"
}

log "esperando a que Wiki.js termine de arrancar..."
until [ "$(psql_wiki -Atc "SELECT count(*) FROM pg_stat_activity WHERE application_name LIKE 'Wiki.js - %:EVENTS'" 2>/dev/null)" -ge 1 ] 2>/dev/null \
  && [ "$(psql_wiki -Atc "SELECT count(*) FROM wiki.storage WHERE module = 'git'" 2>/dev/null)" -ge 1 ] 2>/dev/null; do
  sleep 3
done
# Margen para que la conexión de eventos termine de suscribirse.
sleep 3

set -- $(ls /configuracion/*.sql | sort)
archivos=""
for f in "$@"; do archivos="$archivos -f $f"; done

# Los avisos (NOTIFY) salen al confirmar la transacción. Son los mismos que Wiki.js se manda
# entre instancias cuando un administrador guarda estos ajustes.
if psql_wiki --single-transaction $archivos -c "
  SELECT pg_notify('wiki', json_build_object('source', 'configuracion', 'event', e, 'value', null)::text)
  FROM unnest(ARRAY['reloadConfig', 'reloadSites', 'reloadStorageTargets']) AS e;" >/dev/null; then
  log "configuración aplicada: $(cd /configuracion && ls *.sql | tr '\n' ' ')"
else
  log "ERROR: no se pudo aplicar la configuración; no se cambió nada"
fi
