#!/bin/sh
# Aplica la configuración fija de Wiki.js (los .sql de esta carpeta, en orden) en cada arranque
# del contenedor de la base de datos, y después trae las páginas de la rama WIKI_BRANCH.
#
# Wiki.js crea sus tablas en su primer arranque, así que esto espera a que Wiki.js esté conectado
# (su conexión de eventos) y entonces aplica los .sql en una sola transacción y le avisa que recargue
# la configuración, sin reiniciarlo. Luego ejecuta Force Sync e Import Everything del destino Git,
# como un administrador desde Administration → Storage → Git.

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

# Rama de la wiki (02-almacenamiento-git.sql la lee como :'rama'); main si no se indica.
rama="${WIKI_BRANCH:-main}"

# Los avisos (NOTIFY) salen al confirmar la transacción. Son los mismos que Wiki.js se manda
# entre instancias cuando un administrador guarda estos ajustes.
if psql_wiki --single-transaction -v rama="$rama" $archivos -c "
  SELECT pg_notify('wiki', json_build_object('source', 'configuracion', 'event', e, 'value', null)::text)
  FROM unnest(ARRAY['reloadConfig', 'reloadSites', 'reloadStorageTargets']) AS e;" >/dev/null; then
  log "configuración aplicada (rama $rama): $(cd /configuracion && ls *.sql | tr '\n' ' ')"
else
  log "ERROR: no se pudo aplicar la configuración; no se cambió nada"
  exit 1
fi

# Margen para que Wiki.js recargue el destino Git con la rama nueva.
sleep 5

# Force Sync e Import Everything por la API de Wiki.js, con la cuenta de administración
# (ADMIN_EMAIL, ADMIN_PASS): las acciones de almacenamiento solo las ejecuta un usuario con sesión.
# La imagen de PostgreSQL no trae curl; perl y su HTTP::Tiny sí.
WIKI_SITE=$(psql_wiki -Atc "SELECT id FROM wiki.sites LIMIT 1") \
WIKI_TARGET=$(psql_wiki -Atc "SELECT id FROM wiki.storage WHERE module = 'git' LIMIT 1") \
WIKI_AUTH=$(psql_wiki -Atc "SELECT id FROM wiki.authentication WHERE module = 'local' LIMIT 1") \
perl -MHTTP::Tiny -e '
  my $api = "http://wiki:3000/_api/sites/$ENV{WIKI_SITE}";
  my $http = HTTP::Tiny->new(timeout => 600);
  sub cadena { my $t = shift; $t =~ s/(["\\])/\\$1/g; qq("$t") }
  my $r = $http->request("PUT", "$api/auth/login", {
    headers => { "content-type" => "application/json" },
    content => "{\"strategyId\":" . cadena($ENV{WIKI_AUTH}) . ",\"username\":" . cadena($ENV{ADMIN_EMAIL})
      . ",\"password\":" . cadena($ENV{ADMIN_PASS}) . "}" });
  die "no se pudo iniciar sesión: $r->{status} $r->{content}\n" unless $r->{success};
  my $c = $r->{headers}{"set-cookie"};
  my $cookies = join "; ", map { (split /;/)[0] } (ref $c ? @$c : ($c // ()));
  for my $accion ("sync", "importAll") {
    $r = $http->request("POST", "$api/storage/targets/$ENV{WIKI_TARGET}/actions/$accion",
      { headers => { cookie => $cookies } });
    die "$accion falló: $r->{status} $r->{content}\n" unless $r->{success};
    my ($m) = $r->{content} =~ /"message":"((?:[^"\\]|\\.)*)"/;
    print "configuracion-wikijs: $accion: $m\n";
  }
' || log "ERROR: no se pudieron traer las páginas de la rama $rama; hazlo desde Administration → Storage → Git (Force Sync e Import Everything)"
